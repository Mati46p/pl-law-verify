"""Rozstrzygniecia nowel czytanych recznie (Refs #105): wpis bez dowodu w zrodle jest odrzucany.

Plik na ustawe: data/nakladka_reczna/RRRR_POZ.json, lista wpisow:
  {"nowela": "DU/R/P", "wynik": "nie_zmienia" | "zmienia" | "przyszla",
   "cytat": "doslowny fragment noweli", "uzasadnienie": "jedno zdanie",
   "operacje": [{"stary": "doslowny, jednokrotny fragment tekstu bazy", "nowy": "tekst po zmianie"}],
   "sprawdzil": "kto niezaleznie potwierdzil"}
Zasady sprawdzane skryptem:
  - `cytat` (min. 40 znakow alfanumerycznych) jest w tekscie noweli (data/html, nowele_html, pdf_tekst, OCR; porownanie po literach i cyfrach),
  - "zmienia" ma operacje, a kazdy `stary` wystepuje w tekscie bazy dokladnie raz; "nie_zmienia" i "przyszla" nie maja operacji,
  - `sprawdzil` niepuste (drugi, niezalezny odczyt).
Wpis z bledem = ustawa zostaje bez dowodu.
Uzycie: python tools/nakladka_reczna.py [--teksty KAT]   (sama kontrola wszystkich wpisow, kod 1 przy bledzie)
"""
import argparse
import json
import os
import re
import sys
import unicodedata
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import dowod_braku_zmiany as DB  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
KAT = ROOT / "data" / "nakladka_reczna"
DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
WYNIKI = ("nie_zmienia", "zmienia", "przyszla")
MIN_CYTAT = 40


def litery(t: str) -> str:
    """Same litery i cyfry bez diakrytykow: spacje, przeniesienia i cudzyslowy roznia sie miedzy zrodlami."""
    t = unicodedata.normalize("NFKD", t.replace("ł", "l").replace("Ł", "L"))
    return "".join(c for c in t.lower() if c.isalnum())


def bledy_wpisu(w: dict, teksty_noweli: list[str], baza: str | None) -> list[str]:
    """Czysta funkcja: lista powodow odrzucenia wpisu (pusta = wpis dobry). `baza` None = operacji nie da sie sprawdzic."""
    zle = []
    if w.get("wynik") not in WYNIKI:
        zle.append("nieznany wynik")
    c = litery(w.get("cytat") or "")
    if len(c) < MIN_CYTAT:
        zle.append("cytat za krotki")
    elif not any(c in litery(t) for t in teksty_noweli):
        zle.append("cytatu nie ma w tekscie noweli")
    if not w.get("uzasadnienie") or not w.get("sprawdzil"):
        zle.append("brak uzasadnienia albo drugiego odczytu")
    op = w.get("operacje") or []
    if (w.get("wynik") == "zmienia") != bool(op):
        zle.append("operacje niezgodne z wynikiem")
    for o in op:
        if not o.get("stary") or o.get("nowy") is None or o["stary"] == o["nowy"]:
            zle.append("operacja bez zmiany")
        elif baza is None:
            zle.append("brak tekstu bazy")
        elif (n := baza.count(o["stary"])) != 1:
            zle.append(f"fragment wystepuje w bazie {n} razy: {o['stary'][:60]}")
        else:
            baza = baza.replace(o["stary"], o["nowy"])
    return zle


def naloz(baza: str, wpisy: list[dict]) -> str:
    for w in wpisy:
        for o in w.get("operacje") or []:
            baza = baza.replace(o["stary"], o["nowy"], 1)
    return baza


def plik(akt: str) -> Path:
    return KAT / f"{akt[3:].replace('/', '_')}.json"


def wczytaj(akt: str) -> list[dict]:
    f = plik(akt)
    return json.loads(f.read_text(encoding="utf-8")) if f.is_file() else []


def tekst_noweli(z: str) -> list[str]:
    return [t for _, t in DB.teksty(DANE, z)]


def rozstrzygnij(akt: str, nowele: list[str], baza: str) -> tuple[str | None, list[dict]]:
    """Tekst po recznych zmianach, gdy wszystkie `nowele` maja dobry wpis; inaczej (None, bledy). Kolejnosc jak w `nowele`."""
    wpisy = {w["nowela"]: w for w in wczytaj(akt)}
    zle = []
    for z in nowele:
        w = wpisy.get(z)
        b = ["brak wpisu"] if w is None else bledy_wpisu(w, tekst_noweli(z), baza)
        if b:
            zle.append({"nowela": z, "powod": "nakladka_reczna", "tekst": "; ".join(b)})
        else:
            baza = naloz(baza, [w])
    return (None, zle) if zle else (baza, [])


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--teksty", type=Path, default=DANE / "tekst_aktualny")
    a = ap.parse_args()
    zle = n = 0
    for f in sorted(KAT.glob("*.json")):
        akt = "DU/" + f.stem.replace("_", "/")
        b = next((p for p in (a.teksty / f"{f.stem}.baza.txt", a.teksty / f"{f.stem}.txt") if p.is_file()), None)
        baza = b.read_text(encoding="utf-8") if b else None
        for w in wczytaj(akt):
            n += 1
            for x in bledy_wpisu(w, tekst_noweli(w["nowela"]), baza):
                zle += 1
                print(f"{akt} <- {w['nowela']}: {x}")
            if baza is not None:
                baza = naloz(baza, [w])
    print(f"wpisy {n}, bledy {zle}")
    return 1 if zle else 0


if __name__ == "__main__":
    sys.exit(main())
