"""Zgodnosc tekstu jednostek naszego parsera (HTML ELI) z tekstami z Hugging Face (data/hf, drzewa struktury).

Jednostki parujemy po adresie (id bez segmentow tytul/rozdzial/dzial, bo drzewo HF ich nie koduje).
Dla kazdego aktu, ktory mamy w HTML i ktory ma wiersz w data/hf/*.parquet (TJ: wiersz o ELI tekstu jednolitego
z data/tj_index.json; inaczej ELI samego aktu), porownujemy jednostki o tym samym id: tekst po normalizacji
bialych znakow (kazdy ciag bialych znakow, takze NBSP -> jedna spacja). Wynik: results/parser_zgodnosc.json.

Uzycie: python tools/parser_zgodnosc.py [--dane data] [--out results/parser_zgodnosc.json] [--prog 0.95]
        [--prog-mediany 0.95] [--limit N] [--najgorszych 5]
Kod wyjscia: 0 gdy brak alarmow, 1 gdy jakis akt ma zgodnosc < --prog albo mediana < --prog-mediany.
"""
import argparse
import difflib
import json
import os
import pathlib
import statistics
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import parse_act  # noqa: E402
from tree_to_html import tree_do_html, wczytaj_drzewa  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent


NAGLOWKI_ID = ("book_", "part_", "titl_", "chpt_", "bran_", "schp_", "sect_", "none_")
TYPO = {cp: "-" for cp in (0x2013, 0x2014, 0x2212, 0x2011)}
TYPO.update({cp: '"' for cp in (0x201e, 0x201d, 0x201c, 0xab, 0xbb)})
TYPO[0x2019] = "'"


def norm(t: str) -> str:
    return " ".join((t or "").split())


def norm_luzna(t: str) -> str:
    """Jak norm, ale myslniki i cudzyslowy ujednolicone, a spacje usuniete (roznice drukarskie, nie tresci)."""
    return "".join(norm(t).translate(TYPO).split())


def klucz_id(jid: str) -> str:
    """Adres jednostki bez segmentow naglowkowych (tytul, rozdzial, dzial...): drzewo HF ich nie koduje w id."""
    return "-".join(seg for seg in jid.split("-") if not seg.startswith(NAGLOWKI_ID))


def porownaj(nasze: list[dict], hf: list[dict], najgorszych: int = 5) -> dict:
    """nasze/hf: listy {"id", "tekst"}. Porownanie po adresie (id bez naglowkow); pierwsza jednostka o danym adresie.

    zgodnosc = rowne po normalizacji bialych znakow; zgodnosc_luzna = rowne tez po ujednoliceniu myslnikow,
    cudzyslowow i usunieciu spacji."""
    a: dict[str, str] = {}
    b: dict[str, str] = {}
    for j in nasze:
        a.setdefault(klucz_id(j["id"]), j["tekst"])
    for j in hf:
        b.setdefault(klucz_id(j["id"]), j["tekst"])
    wspolne = [i for i in a if i in b]
    zle = []
    zgodne = luzne = 0
    for i in wspolne:
        if norm(a[i]) == norm(b[i]):
            zgodne += 1
            luzne += 1
        elif norm_luzna(a[i]) == norm_luzna(b[i]):
            luzne += 1
        else:
            na, nb = norm(a[i]), norm(b[i])
            zle.append({"id": i, "podobienstwo": round(difflib.SequenceMatcher(None, na, nb, autojunk=False).ratio(), 3),
                        "nasz": na[:160], "hf": nb[:160]})
    zle.sort(key=lambda x: (x["podobienstwo"], x["id"]))
    return {
        "jednostki_nasze": len(a), "jednostki_hf": len(b), "wspolne_id": len(wspolne),
        "zgodne": zgodne, "zgodne_luzno": luzne,
        "zgodnosc": round(zgodne / len(wspolne), 4) if wspolne else None,
        "zgodnosc_luzna": round(luzne / len(wspolne), 4) if wspolne else None,
        "pokrycie_id": round(len(wspolne) / len(a), 4) if a else None,
        "najgorsze": zle[:najgorszych],
    }


def zrodla(dane: pathlib.Path) -> list[tuple[str, pathlib.Path, str]]:
    """(RRRR_POZ, plik HTML, ELI wiersza HF). TJ ma pierwszenstwo, jak w build_all.py."""
    try:
        with open(dane / "tj_index.json", encoding="utf-8") as f:
            tj = json.load(f)
    except OSError:
        tj = {}
    wynik: dict[str, tuple[pathlib.Path, str]] = {}
    for kat in (ROOT / "samples", dane / "html"):
        if kat.is_dir():
            for p in kat.glob("*.html"):
                if p.stat().st_size and "_" in p.stem:
                    r, poz = p.stem.split("_", 1)
                    wynik[p.stem] = (p, f"DU/{r}/{poz}")
    kat = dane / "html_tj"
    if kat.is_dir():
        for p in kat.glob("*.html"):
            if p.stat().st_size and "_" in p.stem:
                r, poz = p.stem.split("_", 1)
                eli = (tj.get(f"DU/{r}/{poz}") or {}).get("tj")
                if eli:
                    wynik[p.stem] = (p, eli)
    return [(k, p, e) for k, (p, e) in sorted(wynik.items())]


def main() -> int:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    ap.add_argument("--out", default=str(ROOT / "results" / "parser_zgodnosc.json"))
    ap.add_argument("--prog", type=float, default=0.95, help="alarm dla aktu o zgodnosci jednostek ponizej progu")
    ap.add_argument("--metryka", choices=("luzna", "scisla"), default="luzna",
                    help="ktora zgodnosc porownywac z progami (luzna: bez roznic myslnikow, cudzyslowow i spacji)")
    ap.add_argument("--prog-mediany", type=float, default=0.95, help="alarm, gdy mediana zgodnosci ponizej progu")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--najgorszych", type=int, default=5)
    a = ap.parse_args()
    dane = pathlib.Path(a.dane)
    drzewa = wczytaj_drzewa(dane)
    akty = {}
    for klucz, plik, eli in zrodla(dane):
        if eli not in drzewa:
            continue
        if a.limit and len(akty) >= a.limit:
            break
        with tempfile.TemporaryDirectory() as tmp:
            p = pathlib.Path(tmp) / "hf.html"
            p.write_text(tree_do_html(drzewa[eli]), encoding="utf-8")
            hf = parse_act.parsuj(str(p))["jednostki"]
        w = porownaj(parse_act.parsuj(str(plik))["jednostki"], hf, a.najgorszych)
        w["eli_hf"] = eli
        akty[klucz] = w
    pole = "zgodnosc_luzna" if a.metryka == "luzna" else "zgodnosc"
    zg = [v[pole] for v in akty.values() if v[pole] is not None]
    alarmy = sorted(k for k, v in akty.items() if v[pole] is not None and v[pole] < a.prog)
    mediana = round(statistics.median(zg), 4) if zg else None
    mediana_scisla = [v["zgodnosc"] for v in akty.values() if v["zgodnosc"] is not None]
    wynik = {
        "metryka": a.metryka, "prog": a.prog, "prog_mediany": a.prog_mediany,
        "akty_wspolne": len(akty), "akty_z_porownaniem": len(zg),
        "akty_bez_wspolnych_id": sorted(k for k, v in akty.items() if v[pole] is None),
        "mediana_zgodnosci": mediana,
        "mediana_zgodnosci_scisla": round(statistics.median(mediana_scisla), 4) if mediana_scisla else None,
        "alarm_mediany": bool(mediana is not None and mediana < a.prog_mediany),
        "alarmy": alarmy,
        "najgorsze_akty": sorted(((k, v[pole]) for k, v in akty.items() if v[pole] is not None),
                                 key=lambda x: (x[1], x[0]))[:10],
        "akty": akty,
    }
    pathlib.Path(a.out).parent.mkdir(parents=True, exist_ok=True)
    with open(a.out, "w", encoding="utf-8", newline="\n") as f:
        json.dump(wynik, f, ensure_ascii=False, indent=1, sort_keys=True)
        f.write("\n")
    print(f"akty wspolne: {len(akty)}, porownane: {len(zg)}, mediana ({a.metryka}): {mediana}, alarmy (< {a.prog}): {len(alarmy)}")
    return 1 if alarmy or wynik["alarm_mediany"] else 0


if __name__ == "__main__":
    sys.exit(main())
