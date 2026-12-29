"""Wszystkie akty z data/html (+ samples) -> PlLaw/Acts/DU_RRRR_POZ.lean, PlLaw/Acts.lean, results/faults.json.

Uzycie: python tools/build_all.py [--samples-only]
Katalog danych: zmienna LEAN_PL_LAW_DATA (domyslnie <repo>/data); tam data/html/RRRR_POZ.html
oraz acts/RRRR/POZ.json (metadane: title, address).
Gdy plik tekstu (TJ albo pierwotny) nie istnieje lub ma 0 bajtow (API Sejmu zwraca pusty HTML dla tekstow
tylko w PDF), a w data/hf/*.parquet jest drzewo struktury dla wlasciwego ELI (TJ, gdy akt ma tj), HTML jest
generowany z drzewa (tree_do_html); takie akty sa liczone jako "z drzewa HF".
Akt bez jednostek: tylko usterka zrodla, bez pliku Lean; ELI takich aktow trafiaja do results/diagnostics.json
(pola `bez_tekstu` z ELI i `akty_bez_tekstu` z nazwami RRRR_POZ, jedna spojna liczba).
`--times LOG`: po `lake build` uaktualnia results/build_times.json (scalone z poprzednimi pomiarami, tylko dla
istniejacych modulow) oraz pole `lean` w diagnostics.json (bledy modulow z ostatnimi ~2000 znakami wyjscia lean).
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
import cel_w_zrodle  # noqa: E402
import przeterminowanie  # noqa: E402
import rodziny  # noqa: E402
import zrodla_tekstu  # noqa: E402
from gen_lean import generuj_pelny  # noqa: E402
import wyroki_tk  # noqa: E402
from parse_act import parsuj  # noqa: E402
from tree_to_html import tree_do_html, wczytaj_drzewa  # noqa: E402
from tekst_do_html import konwertuj as tekst_do_html  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
ISAP = "https://isap.sejm.gov.pl/isap.nsf/DocDetails.xsp?id="
NAZWA_RE = re.compile(r"^(\d{4})_(\d+)$")


def znajdz_html(tylko: set[str] | None = None) -> dict[str, pathlib.Path]:
    """RRRR_POZ -> plik; data/html ma pierwszenstwo przed samples (tools/zrodla_tekstu.py)."""
    return zrodla_tekstu.znajdz_html(ROOT, DATA, tylko)


def znajdz_tj() -> dict[str, pathlib.Path]:
    """RRRR_POZ aktu -> plik tekstu jednolitego (data/html_tj); TJ ma pierwszenstwo przed pierwotnym."""
    return zrodla_tekstu.znajdz_tj(DATA)


def znajdz_tekst_aktualny() -> dict[str, dict]:
    """RRRR_POZ -> {plik, czy_aktualny, zrodlo, data_wersji}; zob. zrodla_tekstu.znajdz_tekst_aktualny."""
    return zrodla_tekstu.znajdz_tekst_aktualny(ROOT, DATA)


def niepusty(p: pathlib.Path | None) -> bool:
    return bool(p) and p.is_file() and p.stat().st_size > 0


def dodatkowe_z_drzew(html: dict[str, pathlib.Path], tj_pliki: dict[str, pathlib.Path], drzewa,
                      tylko: set[str] | None = None) -> list[str]:
    """Akty z data/acts bez pliku w data/html, ktore dzis sa pomijane, a maja drzewo HF:
    TJ pusty albo niepobrany (tekst z drzewa TJ), albo akt bez tj i bez textHTML (drzewo aktu).
    Niepusty TJ wchodzi bez pierwotnego HTML; akty z textHTML niepobranym nie wchodza."""
    wynik = []
    for p in (DATA / "acts").glob("*/*.json"):
        stem = f"{p.parent.name}_{p.stem}"
        if stem in html or not NAZWA_RE.match(stem) or (tylko is not None and stem not in tylko):
            continue
        meta = metadane(p.parent.name, p.stem)
        tj = aktualnosc.najnowszy_tj(meta)
        if tj:
            if niepusty(tj_pliki.get(stem)) or tj in drzewa:  # niepusty TJ ma pierwszenstwo, pierwotny zbedny
                wynik.append(stem)
        elif not meta.get("textHTML") and f"DU/{p.parent.name}/{p.stem}" in drzewa:
            wynik.append(stem)
    return sorted(wynik, key=klucz)


def tekst_z_ocr_zapasowy(stem: str, tmp: pathlib.Path) -> pathlib.Path | None:
    """OCR zapasowo dla aktu bez jednostek (#76); zob. zrodla_tekstu.tekst_z_ocr_zapasowy."""
    return zrodla_tekstu.tekst_z_ocr_zapasowy(DATA, stem, tmp)


def zrodlo_z_drzewa(stem: str, meta: dict, drzewa, tmp: pathlib.Path) -> tuple[pathlib.Path, bool] | None:
    """Drzewo HF -> plik HTML w katalogu tymczasowym. (sciezka, czy_tj) albo None, gdy drzewa brak."""
    tj = aktualnosc.najnowszy_tj(meta)
    eli = tj or "DU/" + stem.replace("_", "/")
    if eli not in drzewa:
        return None
    plik = tmp / f"{stem}.html"
    plik.write_text(tree_do_html(drzewa[eli]), encoding="utf-8", newline="\n")
    return plik, bool(tj)


def status_aktu(meta: dict, plik_tj: pathlib.Path | None, na_dzien: str | None = None,
                ogloszenia: dict | None = None, uchylenia: dict | None = None) -> dict:
    """Aktualnosc tekstu: TJ liczy sie tylko gdy plik faktycznie pobrany (inaczej jak brak TJ).
    `na_dzien` (#19): stan na dzien, zob. aktualnosc.py; bez niego wynik jak dotad."""
    if not meta.get("references") and not meta.get("ELI"):
        return {"status": "brak_metadanych", "tj": None, "zmiany_po_tj": []}  # np. samples/ bez data/acts
    tj = aktualnosc.najnowszy_tj(meta, na_dzien, ogloszenia) if plik_tj else None
    return aktualnosc.ocena(meta, tj, na_dzien, ogloszenia, uchylenia)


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


LIMIT_BLEDU = 2000
# "Rozporządzenie obowiązuje do dnia 30 czerwca 2021 r.": termin calego aktu, nie jednego przepisu
CALY_AKT_DO_RE = re.compile(r"\b(?:Rozporządzenie|Ustawa|Dekret)\s+(?:niniejsz\w+\s+)?obowiązuje\s+do\s+dnia\b")
ANSI_RE = re.compile(r"\x1b\[[0-9;]*[A-Za-z]")
BUDUJE_RE = re.compile(r"^\W*\[\d+/\d+\]\s+Building\s+(\S+)")
KONIEC_BLOKU_RE = re.compile(r"^(\W*\[\d+/\d+\]|Some required builds|Build failed|error: build failed)")


def bledy_z_logu(tekst: str) -> list[dict]:
    """Wyjscie `lake build` -> moduly, ktore sie nie zbudowaly: [{modul, rc, blad}].
    `blad` to ostatnie ~2000 znakow wyjscia lean tego modulu (stderr/stdout), a gdy lake niczego nie wypisal
    (np. proces ubity przez brak pamieci) jawny komunikat, nie puste pole."""
    wynik, nazwa, buf = [], None, []

    def zamknij():
        if nazwa is None:
            return
        tresc = chr(10).join(buf).strip()
        rc = re.search(r"exited with code (\d+)", tresc)
        wynik.append({"modul": nazwa, "rc": int(rc[1]) if rc else None,
                      "blad": tresc[-LIMIT_BLEDU:] if tresc else "(lake nie wypisal komunikatu; mozliwy brak pamieci lub przerwanie procesu)"})

    for linia in ANSI_RE.sub("", tekst).splitlines():
        m = BUDUJE_RE.match(linia) if linia.startswith("\u2716") else None
        if m:
            zamknij()
            nazwa, buf = m[1], []
        elif nazwa is not None and KONIEC_BLOKU_RE.match(linia):
            zamknij()
            nazwa, buf = None, []
        elif nazwa is not None:
            buf.append(linia)
    zamknij()
    return wynik


def czasy_z_tekstu(tekst: str) -> dict[str, float]:
    t = {}
    for m in re.finditer(r"Built (PlLaw\S*) \((?:(\d+)m\s*)?(\d+(?:\.\d+)?)(ms|s)\)", tekst):
        sek = float(m[3]) / (1000 if m[4] == "ms" else 1) + 60 * int(m[2] or 0)
        t[m[1]] = round(sek, 2)
    return t


def scal_czasy(stare: dict, nowe: dict, istniejace: set[str]) -> dict:
    """Nowe pomiary nadpisuja stare; stare zostaja tylko dla modulow Acts, ktore nadal istnieja
    (lake nie wypisuje modulow z cache, wiec bez scalania pelny przebieg z cache gubilby czasy)."""
    wynik = {k: v for k, v in stare.items() if not k.startswith("PlLaw.Acts.DU_") or k in istniejace}
    wynik.update(nowe)
    return dict(sorted(wynik.items()))


def aktualizuj_diagnostyke(sciezka: pathlib.Path, **pola) -> dict:
    """Wczytuje diagnostics.json (jesli jest), nakłada pola, zapisuje. Zwraca wynik.
    Klucz `lean` scala sie plytko; nieaktualne pole `faza` (wpis o pauzie diagnostyki) jest usuwane."""
    d = {}
    if sciezka.is_file():
        try:
            d = json.loads(sciezka.read_text(encoding="utf-8"))
        except ValueError:
            d = {}
    for k, v in pola.items():
        if k == "lean":
            d["lean"] = {**(d.get("lean") or {}), **v}
        else:
            d[k] = v
    if isinstance(d.get("lean"), dict):
        d["lean"].pop("faza", None)
    sciezka.parent.mkdir(parents=True, exist_ok=True)
    sciezka.write_text(json.dumps(d, ensure_ascii=False, indent=1) + chr(10), encoding="utf-8", newline=chr(10))
    return d


def zapisz_bez_tekstu(sciezka: pathlib.Path, bez_tekstu: list[str], usterki: list[dict]) -> dict:
    """Jedna spojna lista aktow bez tekstu: ELI (`bez_tekstu`) i RRRR_POZ (`akty_bez_tekstu`, uzywane przez raport),
    a liczba usterek zrodla `brak_tekstu` ma z nia sie zgadzac. Diagnostyka (tools/diagnose.py) liczyla tylko
    data/html (pierwotne), wiec akt z pustym pierwotnym HTML, ale z tekstem jednolitym (DU/2005/1538), byl w niej
    dodatkowym 11. aktem bez tekstu."""
    eli = sorted(set(bez_tekstu), key=lambda e: klucz(e.split("/", 1)[1].replace("/", "_")))
    rodzaje: dict[str, int] = {}
    for u in usterki:
        if u.get("kategoria") == "zrodlo":
            rodzaje[u["rodzaj"]] = rodzaje.get(u["rodzaj"], 0) + 1
    return aktualizuj_diagnostyke(
        sciezka, bez_tekstu=eli, akty_bez_tekstu=[e.split("/", 1)[1].replace("/", "_") for e in eli],
        usterki_zrodla_wg_rodzaju=dict(sorted(rodzaje.items())))


def czasy_z_logu(log: str, katalog_wyniki: pathlib.Path | None = None, katalog_akty: pathlib.Path | None = None) -> None:
    """Wyjscie `lake build` -> results/build_times.json (sekundy na modul, scalone z poprzednimi)
    oraz results/diagnostics.json (pole lean: bledy modulow z koncowka wyjscia lean, pokrycie czasow)."""
    wyniki = katalog_wyniki or ROOT / "results"
    akty = katalog_akty or ROOT / "PlLaw" / "Acts"
    tekst = pathlib.Path(log).read_text(encoding="utf-8", errors="replace")
    nowe = czasy_z_tekstu(tekst)
    bledy = bledy_z_logu(tekst)
    out = wyniki / "build_times.json"
    stare = {}
    if out.is_file():
        try:
            stare = json.loads(out.read_text(encoding="utf-8"))
        except ValueError:
            stare = {}
    istniejace = {f"PlLaw.Acts.{p.stem}" for p in akty.glob("DU_*.lean")}
    t = scal_czasy(stare, nowe, istniejace)
    wyniki.mkdir(exist_ok=True)
    if nowe:
        out.write_text(json.dumps(t, indent=1) + chr(10), encoding="utf-8", newline=chr(10))
        najdluzszy = max(t.items(), key=lambda x: x[1])
        print(f"czasy: {len(nowe)} przebudowanych, {len(t)} modulow w pliku, najdluzszy {najdluzszy[0]} {najdluzszy[1]} s")
        if najdluzszy[1] > 60:
            print("UWAGA: modul powyzej 60 s", file=sys.stderr)
    else:
        print("czasy: nic nie przebudowano, build_times.json bez zmian")
    z_czasem = sum(1 for m in istniejace if m in t)
    aktualizuj_diagnostyke(wyniki / "diagnostics.json", lean={
        "bledy": bledy,
        "build": {"akty_z_lean": len(istniejace), "akty_z_czasem": z_czasem,
                  "bez_pomiaru": sorted(m.rsplit(".", 1)[1] for m in istniejace if m not in t),
                  "przebudowane_w_przebiegu": len(nowe),
                  "najdluzszy_s": max(t.values()) if t else None}})
    for b in bledy:
        print(f"BLAD {b['modul']} rc={b['rc']}: {b['blad'][-200:]}", file=sys.stderr)


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--times", metavar="LOG", help="zamiast budowac: wyciagnij czasy z logu lake build")
    ap.add_argument("--limit", type=int, help="oprocz samples: tylko tyle pierwszych aktow z data/html (do prob)")
    ap.add_argument("--samples-only", action="store_true")
    ap.add_argument("--tylko-sledzone", action="store_true",
                    help="tylko akty, ktorych PlLaw/Acts/DU_*.lean sa sledzone w git (pomiar bez aktow pobranych pozniej)")
    ap.add_argument("--tekst-pierwotny", action="store_true",
                    help="wylacz tekst aktualny (data/tekst_aktualny) jako pierwsze zrodlo: html_tj/html/drzewa HF jak dawniej")
    ap.add_argument("--akty", metavar="RRRR_POZ,...", help="tylko te akty (pomiar poprawki); wymaga --wyjscie")
    ap.add_argument("--wyjscie", type=pathlib.Path,
                    help="katalog na PlLaw/ i results/ zamiast repo (przebieg pomiarowy nie rusza kanonicznych plikow)")
    aktualnosc.dodaj_flage(ap)
    a = ap.parse_args()
    if a.akty and not a.wyjscie:
        ap.error("--akty wymaga --wyjscie: czesciowy przebieg skasowalby pozostale moduly z PlLaw/Acts")
    wyj = a.wyjscie or ROOT
    if a.times:
        return czasy_z_logu(a.times)
    tylko = set(a.akty.split(",")) if a.akty else None
    html = znajdz_html(tylko)
    tekst_akt = {} if a.tekst_pierwotny or a.samples_only or a.limit is not None else znajdz_tekst_aktualny()
    dowiedzione = zrodla_tekstu.dowiedzione_urzedowe(ROOT) if tekst_akt else set()
    if tylko is not None:
        tekst_akt = {k: v for k, v in tekst_akt.items() if k in tylko}
    tmp_obj = tempfile.TemporaryDirectory(prefix="pl-law-drzewa-")
    tmp = pathlib.Path(tmp_obj.name)
    for stem, ta in tekst_akt.items():  # tekst aktualny -> HTML jednostek; wchodzi tez do aktow bez pliku w data/html
        plik = tmp / f"{stem}.html"
        plik.write_text(tekst_do_html(ta["plik"].read_text(encoding="utf-8"), ocr=ta["zrodlo"] == "ocr_uklad"), encoding="utf-8", newline=chr(10))
        html[stem] = plik
    html.update(zrodla_tekstu.lawcodex_zapasowy(ROOT, DATA, tmp, html, tylko))  # zaslepka ISAP -> lawcodex (#105)
    tj_pliki = znajdz_tj()
    drzewa = wczytaj_drzewa(DATA) if (DATA / "hf").is_dir() else {}
    dodatkowe = set(dodatkowe_z_drzew(html, tj_pliki, drzewa, tylko)) if drzewa else set()
    for stem in dodatkowe:
        html[stem] = DATA / "hf"  # znacznik: tekst z drzewa (bez pliku HTML)
    ocr_bez_pliku: set[str] = set()
    if not a.samples_only and a.limit is None:  # ustawa z samym OCR skanu (textHTML=false, np. DU/2008/59) tez dostaje modul (#105)
        for stem in zrodla_tekstu.ocr_bez_pliku_tekstu(DATA, set(html) | set(tj_pliki) | dodatkowe, tylko):
            zap = tekst_z_ocr_zapasowy(stem, tmp)
            if zap:
                (tmp / "ocr").mkdir(exist_ok=True)
                cel = tmp / "ocr" / f"{stem}.html"
                cel.write_bytes(zap.read_bytes())
                html[stem] = cel
                ocr_bez_pliku.add(stem)
    if a.samples_only:
        html = {k: v for k, v in html.items() if v.parent.name == "samples"}
    if a.limit is not None:
        dane = sorted((k for k, v in html.items() if v.parent.name != "samples"), key=klucz)[: a.limit]
        html = {k: v for k, v in html.items() if v.parent.name == "samples" or k in dane}
    if a.tylko_sledzone:
        import subprocess
        sledzone = set(subprocess.run(["git", "ls-files", "PlLaw/Acts"], cwd=ROOT, capture_output=True, text=True,
                                      check=True).stdout.split())
        html = {k: v for k, v in html.items()
                if v.parent.name == "samples" or "PlLaw/Acts/DU_{}_{}.lean".format(*klucz(k)) in sledzone}
    if not html:
        sys.exit("Brak plikow HTML (samples/ ani data/html/)")

    acts_dir = wyj / "PlLaw" / "Acts"
    acts_dir.mkdir(parents=True, exist_ok=True)
    for stary in acts_dir.glob("DU_*.lean"):
        stary.unlink()  # zbior aktow = zbior tekstow; stare pliki nie zostaja

    usterki: list[dict] = []
    ogloszenia = aktualnosc.daty_ogloszen(DATA) if a.na_dzien else None
    uchylenia = aktualnosc.indeks_uchylen(
        json.loads(p.read_text(encoding="utf-8")) for p in (DATA / "acts").glob("*/*.json")) if a.na_dzien else None
    held_tk = wyroki_tk.wczytaj_held(DATA, wszystkie=True)  # wyroki TK (data/tk/held.json z tools/wyroki_tk.py); brak pliku = brak wyrokow
    moduly: list[str] = []
    z_drzewa = 0
    bez_tekstu: list[str] = []  # ELI aktow bez jednostek (brak tekstu), bez pliku Lean
    for stem in sorted(html, key=klucz):
        rok, poz = (str(x) for x in klucz(stem))
        eli = f"DU/{rok}/{poz}"
        meta = metadane(rok, poz)
        tytul = meta.get("title") or eli
        lnk = link(rok, poz, meta)
        plik_tj = tj_pliki.get(stem)
        sciezka = str(plik_tj or html[stem])
        skad_drzewo = False
        ta = tekst_akt.get(stem)
        if ta:
            sciezka = str(html[stem])
            plik_tj = None
        # brak/0 bajtow w pliku wlasciwego tekstu (TJ, gdy akt ma tj) -> drzewo HF, jesli jest
        wlasciwy = plik_tj if aktualnosc.najnowszy_tj(meta) else (None if stem in dodatkowe else html.get(stem))
        if drzewa and meta and not ta and not niepusty(wlasciwy):
            zd = zrodlo_z_drzewa(stem, meta, drzewa, tmp)
            if zd:
                sciezka, skad_drzewo = str(zd[0]), True
                plik_tj = zd[0] if zd[1] else None
        if stem in dodatkowe and not ta and not skad_drzewo and not niepusty(plik_tj):
            print(f"{eli}: brak drzewa HF, pomijam")
            continue
        z_drzewa += skad_drzewo
        st = status_aktu(meta, plik_tj, a.na_dzien, ogloszenia, uchylenia)
        if ta and st["status"] != "brak_metadanych":  # ocena aktualnosci wprost z tools/tekst_aktualny.py (wersja tekstu vs nowele)
            st["status"] = "aktualny_tj" if ta["czy_aktualny"] else "tj_nieaktualny"
        elif stem in dowiedzione:  # tekst urzedowy bez nakladki: dowod mowi, ze nowele go nie zmieniaja
            st["status"] = "aktualny_tj" if plik_tj else "pierwotny_bez_zmian"
        akt = {"aktualnosc": st["status"]}
        if ta:
            akt["tekst"] = "tekst_aktualny"
        if a.na_dzien:
            akt["na_dzien"] = a.na_dzien
            akt["obowiazuje_na_dzien"] = st["obowiazuje_na_dzien"]
        if st["status"] == "tj_nieaktualny":
            akt["do_weryfikacji"] = True  # zmiany ogloszone po TJ: tekst moze byc nieaktualny
        kat = kategoria_prawa(st["status"])
        if skad_drzewo:
            # drzewa HF gubia jednostki (DU/2020/1086: 49 z 103 art.), wiec "nieistniejaca jednostka"
            # moze byc brakiem w zbiorze, nie w prawie: 326 usterek w 713 aktach HF vs 128 w 2964 z HTML
            kat = "niepewne"
            akt["tekst"] = "drzewo_hf"
        # tekst pierwotny nie pomija numerow, a drzewo HF gubi jednostki: tam niewyjasniona luka to blad odczytu (#123)
        luka_to_odczyt = skad_drzewo or st["status"].startswith("pierwotny")
        w = parsuj(sciezka)
        if stem in ocr_bez_pliku and w["jednostki"] and not ta:  # jedyne zrodlo to OCR: usterki jako niepewne (#105)
            ta = {"zrodlo": "ocr_uklad", "data_wersji": meta.get("announcementDate") or "brak daty", "czy_aktualny": False}
            akt["tekst"], kat = "ocr_uklad", "niepewne"
        if not w["jednostki"] and not ta:  # tekst pusty albo zaslepka ELI ("w przygotowaniu"): zapasowo OCR skanu aktu (#76)
            zap = tekst_z_ocr_zapasowy(stem, tmp)
            if zap:
                sciezka, w = str(zap), parsuj(str(zap))
                if w["jednostki"]:
                    ta = {"zrodlo": "ocr_uklad", "data_wersji": meta.get("announcementDate") or "brak daty", "czy_aktualny": False}
                    akt["tekst"], kat = "ocr_uklad", "niepewne"  # OCR to najslabsze zrodlo: usterki jako niepewne
        od_usterek = len(usterki)  # usterki zrodla tego aktu leza w usterki[od_usterek:]
        for u in w["usterki_zrodla"]:
            usterki.append({"eli": eli, "przepis": u["id_html"], "cytat": u["cytat"], "link": lnk,
                            "twierdzenie": "", "kategoria": "zrodlo", "rodzaj": u["rodzaj"], **akt})
        if not w["jednostki"]:
            print(f"{eli}: 0 jednostek, bez pliku Lean")
            bez_tekstu.append(eli)
            continue
        duble: list = []
        luki_art: list = []
        held_art: list = []
        regula_art: list = []
        held_eli = held_tk.get(eli, [])
        kod, ok, zle, szczegoly, uchylone = generuj_pelny(sciezka, eli, tytul, duble, luki_art,
                                                          [x for x in held_eli if not x.get("pominiety")], held_art, w,
                                                          regula_art, [x for x in held_eli if x.get("pominiety")])
        if ta:
            nota = (f"-- Tekst zrodlowy: tekst aktualny ({ta['zrodlo']}, wersja {ta['data_wersji']}), aktualnosc: {st['status']}."
                    + chr(10) + chr(10))
            kod = kod.replace("-/" + chr(10) + chr(10) + "namespace ", "-/" + chr(10) + chr(10) + nota + "namespace ", 1)
        elif plik_tj:
            nota = (f"-- Tekst zrodlowy: tekst jednolity {st['tj']} (obwieszczenie), aktualnosc: {st['status']}; "
                    "ELI aktu = akt pierwotny." + chr(10) + chr(10))
            kod = kod.replace("-/" + chr(10) + chr(10) + "namespace ", "-/" + chr(10) + chr(10) + nota + "namespace ", 1)
        nazwa = f"DU_{rok}_{poz}"
        # id_zdublowany (zrodlo) -> twierdzenie `dup_k` o dwoch jednostkach o tym samym adresie
        dup_id = {i: k for k, ids in duble for i in ids}
        for u in usterki[od_usterek:]:
            if u["rodzaj"] == "id_zdublowany" and u["przepis"] in dup_id:
                u["twierdzenie"] = f"PlLaw.Acts.{nazwa}.dup_{dup_id[u['przepis']]}"
        (acts_dir / f"{nazwa}.lean").write_text(kod, encoding="utf-8", newline="\n")
        moduly.append(nazwa)
        # brak artykulu to usterka prawa dopiero, gdy nie ma go tez w innym tekscie tego aktu (#123)
        for s in szczegoly:
            gdzie = cel_w_zrodle.artykul_w_zrodle(stem, s["brak_artykulu"], DATA) if s["brak_artykulu"] else None
            if gdzie and ":" in gdzie:  # artykul uchylony, w naszym tekscie juz go nie ma
                if s["jednorazowy"]:
                    continue
                usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                                "twierdzenie": f"PlLaw.Acts.{nazwa}.faults_broken", "kategoria": kat,
                                "rodzaj": "odeslanie_do_uchylonego", **akt})
                continue
            if not gdzie and s["zgubiony"] and (not s["brak_artykulu"] or luka_to_odczyt):
                usterki.append({"eli": eli, "przepis": s["cel"], "cytat": "brak w odczycie: luka w numeracji bez śladu uchylenia",
                                "link": lnk, "twierdzenie": "", "kategoria": "zrodlo",
                                "rodzaj": "artykul_zgubiony_w_odczycie", **akt})
                continue
            if gdzie:
                usterki.append({"eli": eli, "przepis": f"art. {s['brak_artykulu']}", "cytat": f"brak w odczycie, jest w: {gdzie}",
                                "link": lnk, "twierdzenie": "", "kategoria": "zrodlo",
                                "rodzaj": "artykul_zgubiony_w_odczycie", **akt})
                continue
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.faults_broken", "kategoria": kat,
                            "rodzaj": "odeslanie_do_nieistniejacej_jednostki", **akt})
        for s in uchylone:
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.dead_faults", "kategoria": kat,
                            "rodzaj": "odeslanie_do_uchylonego", **akt})
        for s in regula_art:  # zdjete regula (#126): Lean ich nie obejmuje; pokazuje je tylko ocena "trafne"
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": "", "kategoria": "regula", "rodzaj": s["rodzaj"], "zrodlo": "mechaniczne",
                            "regula": s["regula"], **({"dopasowanie": s["dopasowanie"]} if "dopasowanie" in s else {}), **akt})
        for s in luki_art:  # luka w numeracji artykulow: dowodzi jej `gaps_real` (Basic.lean: gapList)
            gdzie = {n: cel_w_zrodle.artykul_w_zrodle(stem, str(n), DATA) for n in s["brakuje"]}
            if all(gdzie.values()):  # kazdy brakujacy numer jest w innym tekscie aktu: uchylony (nie wada) albo zgubiony w odczycie
                for n, g in gdzie.items():
                    if ":" not in g:
                        usterki.append({"eli": eli, "przepis": f"art. {n}", "cytat": f"brak w odczycie, jest w: {g}", "link": lnk,
                                        "twierdzenie": "", "kategoria": "zrodlo", "rodzaj": "artykul_zgubiony_w_odczycie", **akt})
                continue
            # luka bez wyjasnienia: prawodawca nie pomija numerow, a z 18 skontrolowanych luk zadna nie byla wada prawa (0/18);
            # Lean nadal dowodzi luki w danych, ale to sprawa zrodla, nie znalezisko o prawie
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.gaps_real", "kategoria": "zrodlo",
                            "rodzaj": "luka_numeracji", "zrodlo": "dowod_lean", **akt})
        for s in [x for x in held_art if x["rodzaj"] == "niezgodny_w_zakresie"]:  # bez twierdzenia Lean
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": "", "kategoria": kat, "rodzaj": s["rodzaj"], "zrodlo": "mechaniczne",
                            "dopasowanie": s["dopasowanie"], **akt})
        for s in [x for x in held_art if x["rodzaj"] != "niezgodny_w_zakresie"]:  # wyrok TK: dowodzi `held_faults` (fakt zewnetrzny, poza Act.sound); dopasowanie mechaniczne
            usterki.append({"eli": eli, "przepis": s["przepis"], "cytat": s["cytat"], "link": lnk,
                            "twierdzenie": f"PlLaw.Acts.{nazwa}.held_faults", "kategoria": kat,
                            "rodzaj": s["rodzaj"], "zrodlo": "dowod_lean", "dopasowanie": s["dopasowanie"], **akt})
        # przepisy z miniona data koncowa (tools/przeterminowanie.py): z tekstu wybranego jak w przeterminowane_korpusu; ten sam
        # plik co wyzej = gotowe jednostki, zeby nie czytac aktu drugi raz
        plik_daty = tj_pliki.get(stem) if stem not in tekst_akt and niepusty(tj_pliki.get(stem)) else html[stem]
        if not niepusty(plik_daty):
            przet = []
        elif str(plik_daty) == sciezka:
            przet = przeterminowanie.przeterminowane_jednostek(w["jednostki"], eli)
        else:
            przet = przeterminowanie.przeterminowane_aktu(plik_daty, eli)
        for p in przet:  # bez twierdzenia Lean: data końcowa wyłuskana wzorcem
            # caly akt "obowiazuje do dnia D", a wedlug ELI nadal obowiazuje: przedluzono go, wiec stary jest tekst z drzewa HF
            stary_tekst = skad_drzewo and meta.get("inForce") == "IN_FORCE" and CALY_AKT_DO_RE.search(p["cytat"])
            usterki.append({"eli": eli, "przepis": re.sub(r"^(?:[a-z]{4}_[^-]+-)+(?=arti_)", "", p["adres"]),  # bez rozdzialu/dzialu: "arti_13-para_2"
                             "cytat": p["cytat"], "link": lnk,
                            "twierdzenie": "", "kategoria": "zrodlo" if stary_tekst else kat, "rodzaj": p["rodzaj"], "zrodlo": "mechaniczne",
                            "data_konca": p["data_konca"], **akt})
        print(f"{eli}{' [drzewo HF]' if skad_drzewo else ''}: odeslania poprawne {ok}, usterki prawa {zle}, usterki zrodla {len(w['usterki_zrodla'])}")

    agregat = [f"import PlLaw.Acts.{m}" for m in moduly]
    agregat += ["", "/-! Wszystkie akty (wygenerowane przez tools/build_all.py, nie edytuj) -/"]
    (wyj / "PlLaw" / "Acts.lean").write_text("\n".join(agregat) + "\n", encoding="utf-8", newline="\n")

    zgubione: set[tuple] = set()  # jeden zgubiony artykul = jeden wpis, chocby wskazywalo go wiele odeslan
    usterki = [u for u in usterki if u["rodzaj"] != "artykul_zgubiony_w_odczycie"
               or not ((u["eli"], u["przepis"]) in zgubione or zgubione.add((u["eli"], u["przepis"])))]
    usterki.sort(key=lambda u: (klucz(u["eli"].split("/", 1)[1].replace("/", "_")), u["kategoria"],
                                u["rodzaj"], u["przepis"], u["cytat"]))
    for u in usterki:
        u["rodzina"] = rodziny.rodzina(u["rodzaj"])
    out = wyj / "results" / (f"faults_{a.na_dzien}.json" if a.na_dzien else "faults.json")  # z data nie nadpisuje kanonicznego
    out.parent.mkdir(exist_ok=True)
    out.write_text(json.dumps(usterki, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    pr = sum(1 for u in usterki if u["kategoria"] == "prawo")
    nie = sum(1 for u in usterki if u["kategoria"] == "niepewne")
    reg = sum(1 for u in usterki if u["kategoria"] == "regula")
    if not a.samples_only and a.limit is None and not a.wyjscie:  # czesciowy przebieg nie nadpisuje diagnostyki pelnego zbioru
        zapisz_bez_tekstu(ROOT / "results" / "diagnostics.json", bez_tekstu, usterki)
    print(f"z drzewa HF: {z_drzewa}, bez tekstu (bez pliku Lean): {len(bez_tekstu)}")
    print(f"akty z Lean: {len(moduly)}, usterki prawa: {pr}, niepewne: {nie}, usterki zrodla: {len(usterki) - pr - nie - reg}, zdjete regula: {reg}")


if __name__ == "__main__":
    main()
