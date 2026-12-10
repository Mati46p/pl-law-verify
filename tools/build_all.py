"""Wszystkie akty z data/html (+ samples) -> PlLaw/Acts/DU_RRRR_POZ.lean, PlLaw/Acts.lean, results/faults.json.

Uzycie: python tools/build_all.py [--samples-only]
Katalog danych: zmienna LEAN_PL_LAW_DATA (domyslnie <repo>/data); tam data/html/RRRR_POZ.html
oraz acts/RRRR/POZ.json (metadane: title, address).
Gdy plik tekstu (TJ albo pierwotny) nie istnieje lub ma 0 bajtow (API Sejmu zwraca pusty HTML dla tekstow
tylko w PDF), a w data/hf/*.parquet jest drzewo struktury dla wlasciwego ELI (TJ, gdy akt ma tj), HTML jest
generowany z drzewa (tree_do_html); takie akty sa liczone jako "z drzewa HF".
Akt bez jednostek: tylko usterka zrodla, bez pliku Lean.
Wynik deterministyczny: akty i usterki posortowane.
"""
import argparse
import json
import os
import pathlib
import re
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import aktualnosc  # noqa: E402
from gen_lean import generuj_pelny  # noqa: E402
from parse_act import parsuj  # noqa: E402
from tree_to_html import tree_do_html, wczytaj_drzewa  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
ISAP = "https://isap.sejm.gov.pl/isap.nsf/DocDetails.xsp?id="
NAZWA_RE = re.compile(r"^(\d{4})_(\d+)$")


def znajdz_html() -> dict[str, pathlib.Path]:
    """RRRR_POZ -> plik; data/html ma pierwszenstwo przed samples."""
    wynik: dict[str, pathlib.Path] = {}
    for katalog in (ROOT / "samples", DATA / "html"):
        if katalog.is_dir():
            for p in katalog.glob("*.html"):
                if NAZWA_RE.match(p.stem):
                    wynik[p.stem] = p
    return wynik


def znajdz_tj() -> dict[str, pathlib.Path]:
    """RRRR_POZ aktu -> plik tekstu jednolitego (data/html_tj); TJ ma pierwszenstwo przed pierwotnym."""
    k = DATA / "html_tj"
    return {p.stem: p for p in k.glob("*.html") if NAZWA_RE.match(p.stem)} if k.is_dir() else {}


def niepusty(p: pathlib.Path | None) -> bool:
    return bool(p) and p.is_file() and p.stat().st_size > 0


def dodatkowe_z_drzew(html: dict[str, pathlib.Path], tj_pliki: dict[str, pathlib.Path], drzewa) -> list[str]:
    """Akty z data/acts bez pliku w data/html, ktore dzis sa pomijane, a maja drzewo HF:
    TJ pusty albo niepobrany (tekst z drzewa TJ), albo akt bez tj i bez textHTML (drzewo aktu).
    Niepusty TJ wchodzi bez pierwotnego HTML; akty z textHTML niepobranym nie wchodza."""
    wynik = []
    for p in (DATA / "acts").glob("*/*.json"):
        stem = f"{p.parent.name}_{p.stem}"
        if stem in html or not NAZWA_RE.match(stem):
            continue
        meta = metadane(p.parent.name, p.stem)
        tj = aktualnosc.najnowszy_tj(meta)
        if tj:
            if niepusty(tj_pliki.get(stem)) or tj in drzewa:  # niepusty TJ ma pierwszenstwo, pierwotny zbedny
                wynik.append(stem)
        elif not meta.get("textHTML") and f"DU/{p.parent.name}/{p.stem}" in drzewa:
            wynik.append(stem)
    return sorted(wynik, key=klucz)


def zrodlo_z_drzewa(stem: str, meta: dict, drzewa, tmp: pathlib.Path) -> tuple[pathlib.Path, bool] | None:
    """Drzewo HF -> plik HTML w katalogu tymczasowym. (sciezka, czy_tj) albo None, gdy drzewa brak."""
    tj = aktualnosc.najnowszy_tj(meta)
    eli = tj or "DU/" + stem.replace("_", "/")
    if eli not in drzewa:
        return None
    plik = tmp / f"{stem}.html"
    plik.write_text(tree_do_html(drzewa[eli]), encoding="utf-8", newline="\n")
    return plik, bool(tj)


def status_aktu(meta: dict, plik_tj: pathlib.Path | None) -> dict:
    """Aktualnosc tekstu: TJ liczy sie tylko gdy plik faktycznie pobrany (inaczej jak brak TJ)."""
    if not meta.get("references") and not meta.get("ELI"):
        return {"status": "brak_metadanych", "tj": None, "zmiany_po_tj": []}  # np. samples/ bez data/acts
    tj = aktualnosc.najnowszy_tj(meta) if plik_tj else None
    return aktualnosc.ocena(meta, tj)


def kategoria_prawa(status: str) -> str:
    """Usterki ze starego tekstu zmienionej ustawy nie sa dowodem na usterke prawa."""
    return "niepewne" if status == "pierwotny_zmieniony" else "prawo"


def klucz(stem: str) -> tuple[int, int]:
    r, p = NAZWA_RE.match(stem).groups()
    return int(r), int(p)


def metadane(rok: str, poz: str) -> dict:
    p = DATA / "acts" / rok / f"{poz}.json"
    if p.is_file():
        try:
            return json.loads(p.read_text(encoding="utf-8"))
        except ValueError:
            pass
    return {}


def link(rok: str, poz: str, meta: dict) -> str:
    # adres ISAP z metadanych (zawiera numer dziennika), a gdy ich brak: WDU + rok + 7 cyfr pozycji
    return ISAP + (meta.get("address") or f"WDU{rok}{int(poz):07d}")


def czasy_z_logu(log: str) -> None:
    """Wyjscie `lake build` -> results/build_times.json (sekundy na modul; tylko przebudowane)."""
    t = {}
    for m in re.finditer(r"Built (PlLaw\S*) \((\d+(?:\.\d+)?)(ms|s)\)", pathlib.Path(log).read_text(encoding="utf-8", errors="replace")):
        t[m[1]] = round(float(m[2]) / (1000 if m[3] == "ms" else 1), 2)
    if not t:
        print("czasy: nic nie przebudowano, build_times.json bez zmian")
        return
    out = ROOT / "results" / "build_times.json"
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(dict(sorted(t.items())), indent=1) + "\n", encoding="utf-8", newline="\n")
    najdluzszy = max(t.items(), key=lambda x: x[1]) if t else ("-", 0)
    print(f"czasy: {len(t)} modulow, najdluzszy {najdluzszy[0]} {najdluzszy[1]} s")
    if najdluzszy[1] > 60:
        print("UWAGA: modul powyzej 60 s", file=sys.stderr)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--times", metavar="LOG", help="zamiast budowac: wyciagnij czasy z logu lake build")
    ap.add_argument("--limit", type=int, help="oprocz samples: tylko tyle pierwszych aktow z data/html (do prob)")
    ap.add_argument("--samples-only", action="store_true")
    a = ap.parse_args()
    if a.times:
        return czasy_z_logu(a.times)
    html = znajdz_html()
    tj_pliki = znajdz_tj()
    drzewa = wczytaj_drzewa(DATA) if (DATA / "hf").is_dir() else {}
    dodatkowe = set(dodatkowe_z_drzew(html, tj_pliki, drzewa)) if drzewa else set()
    for stem in dodatkowe:
        html[stem] = DATA / "hf"  # znacznik: tekst z drzewa (bez pliku HTML)
    if a.samples_only:
        html = {k: v for k, v in html.items() if v.parent.name == "samples"}
    if a.limit is not None:
        dane = sorted((k for k, v in html.items() if v.parent.name != "samples"), key=klucz)[: a.limit]
        html = {k: v for k, v in html.items() if v.parent.name == "samples" or k in dane}
    if not html:
        sys.exit("Brak plikow HTML (samples/ ani data/html/)")

    acts_dir = ROOT / "PlLaw" / "Acts"
    acts_dir.mkdir(parents=True, exist_ok=True)
    for stary in acts_dir.glob("DU_*.lean"):
        stary.unlink()  # zbior aktow = zbior tekstow; stare pliki nie zostaja

    usterki: list[dict] = []
    moduly: list[str] = []
    z_drzewa = 0
    tmp_obj = tempfile.TemporaryDirectory(prefix="pl-law-drzewa-")
    tmp = pathlib.Path(tmp_obj.name)
    for stem in sorted(html, key=klucz):
        rok, poz = (str(x) for x in klucz(stem))
        eli = f"DU/{rok}/{poz}"
        meta = metadane(rok, poz)
        tytul = meta.get("title") or eli
        lnk = link(rok, poz, meta)
        plik_tj = tj_pliki.get(stem)
        sciezka = str(plik_tj or html[stem])
        skad_drzewo = False
        # brak/0 bajtow w pliku wlasciwego tekstu (TJ, gdy akt ma tj) -> drzewo HF, jesli jest
        wlasciwy = plik_tj if aktualnosc.najnowszy_tj(meta) else (None if stem in dodatkowe else html.get(stem))
        if drzewa and meta and not niepusty(wlasciwy):
            zd = zrodlo_z_drzewa(stem, meta, drzewa, tmp)
            if zd:
                sciezka, skad_drzewo = str(zd[0]), True
                plik_tj = zd[0] if zd[1] else None
        if stem in dodatkowe and not skad_drzewo and not niepusty(plik_tj):
            print(f"{eli}: brak drzewa HF, pomijam")
            continue
        z_drzewa += skad_drzewo
        st = status_aktu(meta, plik_tj)
        akt = {"aktualnosc": st["status"]}
        if st["status"] == "tj_nieaktualny":
            akt["do_weryfikacji"] = True  # zmiany ogloszone po TJ: tekst moze byc nieaktualny
        kat = kategoria_prawa(st["status"])
        if skad_drzewo:
            # drzewa HF gubia jednostki (DU/2020/1086: 49 z 103 art.), wiec "nieistniejaca jednostka"
            # moze byc brakiem w zbiorze, nie w prawie: 326 usterek w 713 aktach HF vs 128 w 2964 z HTML
            kat = "niepewne"
            akt["tekst"] = "drzewo_hf"
        w = parsuj(sciezka)
        for u in w["usterki_zrodla"]:
            usterki.append({"eli": eli, "przepis": u["id_html"], "cytat": u["cytat"], "link": lnk,
                            "twierdzenie": "", "kategoria": "zrodlo", "rodzaj": u["rodzaj"], **akt})
        if not w["jednostki"]:
            print(f"{eli}: 0 jednostek, bez pliku Lean")
            continue
        kod, ok, zle, szczegoly, uchylone = generuj_pelny(sciezka, eli, tytul)
        if plik_tj:
            nota = (f"-- Tekst zrodlowy: tekst jednolity {st['tj']} (obwieszczenie), aktualnosc: {st['status']}; "
                    "ELI aktu = akt pierwotny." + chr(10) + chr(10))
            kod = kod.replace("-/" + chr(10) + chr(10) + "namespace ", "-/" + chr(10) + chr(10) + nota + "namespace ", 1)
        nazwa = f"DU_{rok}_{poz}"
        (acts_dir / f"{nazwa}.lean").write_text(kod, encoding="utf-8", newline="\n")
        moduly.append(nazwa)
        for s in szczegoly:
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.faults_broken", "kategoria": kat,
                            "rodzaj": "odeslanie_do_nieistniejacej_jednostki", **akt})
        for s in uchylone:
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.dead_faults", "kategoria": kat,
                            "rodzaj": "odeslanie_do_uchylonego", **akt})
        print(f"{eli}{' [drzewo HF]' if skad_drzewo else ''}: odeslania poprawne {ok}, usterki prawa {zle}, usterki zrodla {len(w['usterki_zrodla'])}")

    agregat = [f"import PlLaw.Acts.{m}" for m in moduly]
    agregat += ["", "/-! Wszystkie akty (wygenerowane przez tools/build_all.py, nie edytuj) -/"]
    (ROOT / "PlLaw" / "Acts.lean").write_text("\n".join(agregat) + "\n", encoding="utf-8", newline="\n")

    usterki.sort(key=lambda u: (klucz(u["eli"].split("/", 1)[1].replace("/", "_")), u["kategoria"],
                                u["rodzaj"], u["przepis"], u["cytat"]))
    out = ROOT / "results" / "faults.json"
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(usterki, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    pr = sum(1 for u in usterki if u["kategoria"] == "prawo")
    nie = sum(1 for u in usterki if u["kategoria"] == "niepewne")
    print(f"z drzewa HF: {z_drzewa}")
    print(f"akty z Lean: {len(moduly)}, usterki prawa: {pr}, niepewne: {nie}, usterki zrodla: {len(usterki) - pr - nie}")


if __name__ == "__main__":
    main()
