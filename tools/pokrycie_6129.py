"""Pokrycie lokalnym tekstem wszystkich ustaw ELI (inForce=1, ok. 6129) – per ustawa: status ELI, zrodlo tekstu, brak.

Uzycie: python tools/pokrycie_6129.py [--lista PLIK] [--dane KAT] [--repo KAT] [--wyjscie PLIK]
Wejscie: wykaz ELI (JSON {"DU": [...]} lub sama lista; bierzemy type == "Ustawa"; domyslnie data/eli_wszystko_inforce.json),
  zrodla tekstu w katalogu danych (zmienna PLV_DATA, domyslnie <repo>/data):
  html (niepusty RRRR_POZ.html), html_tj (niepusty), pdf_tekst (RRRR_POZ.txt), ocr_uklad / ocr_poprawione
  (katalog RRRR_POZ z p-*.txt), lawcodex (du-RRRR-POZ-*.md w dowolnym podkatalogu).
Wyjscie: results/pokrycie_6129.json = {"akty": [{"akt": "DU/R/P", "zrodlo": html|html_tj|lawcodex|ocr|pdf_tekst|tekst_reczny|brak,
  "sparsowany": bool, ...}], "podsumowanie": {...}}; sparsowany = istnieje PlLaw/Acts/DU_R_P.lean.
Dodatkowe pola: status, tylko_pdf (ELI nie ma HTML), zrodla (wszystkie znalezione), pdf (PDF pobrany), brak (powod).
Zrodlo = pierwsze wg kolejnosci html, html_tj, ocr, pdf_tekst, lawcodex.
"""
import argparse
import json
import os
import pathlib
import re
from collections import Counter

import zrodla_tekstu

ROOT = pathlib.Path(__file__).resolve().parent.parent
KOLEJNOSC = ("html", "html_tj", "ocr", "pdf_tekst", "lawcodex", "tekst_reczny")
LAWCODEX_RE = re.compile(r"^du-(\d{4})-(\d+)(?:-|\.md$)")


def dane_dir() -> pathlib.Path:
    return pathlib.Path(os.environ.get("PLV_DATA") or ROOT / "data")


def wczytaj_lista(sciezka: pathlib.Path) -> list[dict]:
    """Ustawy z wykazu ELI (type == Ustawa), bez powtorzen, posortowane po (rok, poz)."""
    d = json.loads(pathlib.Path(sciezka).read_text(encoding="utf-8"))
    if isinstance(d, dict):
        d = d.get("DU", d.get("items", []))
    wyn = {}
    for x in d:
        if x.get("type", "Ustawa") != "Ustawa":
            continue
        eli = x.get("ELI") or f"DU/{x['year']}/{x['pos']}"
        wyn[eli] = {**x, "ELI": eli}
    return sorted(wyn.values(), key=lambda x: tuple(int(c) for c in x["ELI"].split("/")[1:]))


def dopelnij_z_eli_w_mocy(lista: list[dict], sciezka: pathlib.Path) -> list[dict]:
    """Zakres spojny z bramka: ELI z results/eli_w_mocy.json, ktorych nie ma w (starszym) wykazie, dochodza do listy
    (nowe ustawy po dacie wykazu, np. DU/2026/1686 – bez wpisu pokrycie nie widzialo ich w ogole, #105).
    Nie znamy wtedy textHTML, wiec zakladamy HTML (tylko_pdf=False)."""
    p = pathlib.Path(sciezka)
    if not p.is_file():
        return lista
    d = json.loads(p.read_text(encoding="utf-8"))
    ma = {x["ELI"] for x in lista}
    dod = [{"ELI": i["ELI"], "status": i.get("status"), "textHTML": True, "type": "Ustawa"}
           for i in (d.get("items", []) if isinstance(d, dict) else d) if i["ELI"] not in ma]
    return sorted(lista + dod, key=lambda x: tuple(int(c) for c in x["ELI"].split("/")[1:]))


def _niepuste_pliki(kat: pathlib.Path, rozsz: str) -> set[str]:
    wyn = set()
    if kat.is_dir():
        with os.scandir(kat) as it:
            for e in it:
                if e.name.endswith(rozsz) and e.is_file() and e.stat().st_size > 0:
                    wyn.add(e.name[: -len(rozsz)])
    return wyn


def _niepuste_html(kat: pathlib.Path) -> set[str]:
    """Niepuste pliki HTML bez zaslepek ISAP (zaslepka to brak tekstu, #105)."""
    return {k for k in _niepuste_pliki(kat, ".html") if not zrodla_tekstu.jest_zaslepka(kat / f"{k}.html")}


def _katalogi_z_tekstem(kat: pathlib.Path) -> set[str]:
    wyn = set()
    if kat.is_dir():
        with os.scandir(kat) as it:
            for e in it:
                if e.is_dir() and any(f.name.startswith("p-") and f.name.endswith(".txt") and f.stat().st_size > 0
                                      for f in os.scandir(e.path)):
                    wyn.add(e.name)
    return wyn


def _lawcodex(kat: pathlib.Path) -> set[str]:
    wyn = set()
    for _, _, pliki in os.walk(kat):
        for n in pliki:
            m = LAWCODEX_RE.match(n)
            if m:
                wyn.add(f"{m.group(1)}_{int(m.group(2))}")
    return wyn


def indeks_zrodel(dane: pathlib.Path) -> dict[str, set[str]]:
    """zrodlo -> zbior kluczy RRRR_POZ, dla ktorych istnieje tekst."""
    ocr = _katalogi_z_tekstem(dane / "ocr_uklad") | _katalogi_z_tekstem(dane / "ocr_poprawione")
    return {
        "html": _niepuste_html(dane / "html"),
        "html_tj": _niepuste_pliki(dane / "html_tj", ".html"),
        "ocr": ocr,
        "pdf_tekst": _niepuste_pliki(dane / "pdf_tekst", ".txt"),
        "lawcodex": _lawcodex(dane / "lawcodex"),
        "tekst_reczny": _niepuste_pliki(dane / "tekst_reczny", ".txt"),
    }


def klucz(eli: str) -> str:
    _, r, p = eli.split("/")
    return f"{r}_{p}"


def zrodla_aktu(k: str, idx: dict[str, set[str]]) -> list[str]:
    return [z for z in KOLEJNOSC if k in idx[z]]


def pdfy(dane: pathlib.Path) -> set[str]:
    """Klucze RRRR_POZ z pobranym niepustym PDF (data/pdf, data/pdf_u)."""
    return _niepuste_pliki(dane / "pdf", ".pdf") | _niepuste_pliki(dane / "pdf_u", ".pdf")


def zbuduj(lista: list[dict], idx: dict[str, set[str]], pdf: set[str], lean: set[str]) -> dict:
    akty = []
    for x in lista:
        k = klucz(x["ELI"])
        zr = zrodla_aktu(k, idx)
        tylko_pdf = not x.get("textHTML")
        w = {
            "akt": x["ELI"],
            "status": x.get("status"),
            "zrodlo": zr[0] if zr else "brak",
            "zrodla": zr,
            "sparsowany": k in lean,
            "tylko_pdf": tylko_pdf,
            "pdf": k in pdf,
        }
        if not zr:
            w["brak"] = ("PDF pobrany, czeka na OCR" if k in pdf else
                         "tylko PDF, PDF niepobrany" if tylko_pdf else "HTML w ELI, niepobrany")
        akty.append(w)
    zrodla = Counter(a["zrodlo"] for a in akty)
    return {
        "akty": akty,
        "podsumowanie": {
            "ustaw": len(akty),
            "bez_tekstu": zrodla["brak"],
            "czeka_na_ocr": sum(1 for a in akty if a["zrodlo"] == "brak" and a["pdf"]),
            "sparsowanych": sum(1 for a in akty if a["sparsowany"]),
            "wg_zrodla": dict(sorted(zrodla.items())),
            "wg_statusu": dict(sorted(Counter(a["status"] for a in akty).items())),
        },
    }


def main() -> None:
    ap = argparse.ArgumentParser()
    dane = dane_dir()
    ap.add_argument("--lista", default=str(dane / "eli_wszystko_inforce.json"))
    ap.add_argument("--repo", default=str(ROOT), help="katalog z PlLaw/Acts (sparsowane moduly)")
    ap.add_argument("--wyjscie", default=str(ROOT / "results" / "pokrycie_6129.json"))
    a = ap.parse_args()
    lean_kat = pathlib.Path(a.repo) / "PlLaw" / "Acts"
    lean = {n[3:-5] for n in os.listdir(lean_kat) if n.startswith("DU_") and n.endswith(".lean")} if lean_kat.is_dir() else set()
    lista = dopelnij_z_eli_w_mocy(wczytaj_lista(a.lista), ROOT / "results" / "eli_w_mocy.json")
    wynik = zbuduj(lista, indeks_zrodel(dane), pdfy(dane), lean)
    out = pathlib.Path(a.wyjscie)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(wynik, ensure_ascii=False, indent=1), encoding="utf-8")
    print(json.dumps(wynik["podsumowanie"], ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
