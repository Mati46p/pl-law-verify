"""Miara porownywalna PL vs lean-us-law: artykul ustawy <-> sekcja USC/CFR.

Uzycie: python tools/benchmark_jednostki.py [--repo .] [--benchmark data/benchmark_lean_us_law.json] [--zapisz]
Liczy z plikow PlLaw/**/*.lean (bez lake build): pliki .lean, artykuly (units rodzaju .art w PlLaw/Acts),
twierdzenia (^(theorem|lemma)\b, jak po stronie lean-us-law), sorry (\bsorry\b, jak po stronie lean-us-law).
--zapisz dopisuje blok "pl" i "miara" do pliku benchmarku.
"""
import argparse
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
KROTKA = "⟨"
TW_RE = re.compile(r"^(theorem|lemma)\b")
SORRY_RE = re.compile(r"\bsorry\b")
ART_RE = re.compile(re.escape(KROTKA) + r"\d+, \.art⟩")

OPIS = (
    "Jednostka porownania = najmniejsza adresowalna jednostka kodeksowa: artykul ustawy (PL) <-> sekcja "
    "USC/CFR (lean-us-law). PL: liczba jednostek rodzaju .art w polu units plikow PlLaw/Acts/*.lean "
    "(ust., pkt, lit i tiret to jednostki nizsze niz sekcja i NIE sa liczone; 'jednostki_wszystkie' w licznik.json "
    "to inna, szersza miara). Pliki, twierdzenia i sorry liczone ta sama regula po obu stronach: pliki *.lean, "
    "linie ^(theorem|lemma)\b, wystapienia \bsorry\b (wlicza komentarze, gorna granica). Strona PL obejmuje "
    "caly katalog PlLaw (Acts, ExtActs i pliki glowne). Strona lean-us-law: wartosci z tego pliku, bez ponownego pobrania."
)


def licz_plik(tekst):
    art = tw = sorry = 0
    for l in tekst.splitlines():
        if TW_RE.match(l):
            tw += 1
        if l.startswith("  units :="):
            art += len(ART_RE.findall(l))
        sorry += len(SORRY_RE.findall(l))
    return art, tw, sorry


def policz(repo):
    repo = pathlib.Path(repo)
    kat = repo / "PlLaw"
    w = {"pliki_lean": 0, "pliki_aktow": 0, "artykuly": 0, "twierdzenia": 0, "sorry": 0}
    for p in sorted(kat.rglob("*.lean")):
        art, tw, so = licz_plik(p.read_text(encoding="utf-8"))
        w["pliki_lean"] += 1
        w["twierdzenia"] += tw
        w["sorry"] += so
        if p.parent.name == "Acts":
            w["pliki_aktow"] += 1
            w["artykuly"] += art
    return w


def blok_pl(w):
    zr = "policzone z PlLaw/**/*.lean przez tools/benchmark_jednostki.py"
    return {
        "metoda": OPIS,
        "jednostka": "artykul ustawy (units rodzaju .art w PlLaw/Acts)",
        "pliki_lean": {"wartosc": w["pliki_lean"], "zrodlo": zr + " (wszystkie *.lean w PlLaw)"},
        "jednostki": {"wartosc": w["artykuly"], "zrodlo": zr + " (suma .art w units, " + str(w["pliki_aktow"]) + " plikow PlLaw/Acts)"},
        "twierdzenia": {"wartosc": w["twierdzenia"], "zrodlo": zr + " (linie ^(theorem|lemma)\b)"},
        "sorry": {"wartosc": w["sorry"], "zrodlo": zr + " (\bsorry\b)"},
    }


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--repo", default=str(ROOT))
    ap.add_argument("--benchmark", default=str(ROOT / "data" / "benchmark_lean_us_law.json"))
    ap.add_argument("--zapisz", action="store_true")
    a = ap.parse_args()
    w = policz(a.repo)
    print(json.dumps(w, indent=1))
    if a.zapisz:
        bp = pathlib.Path(a.benchmark)
        d = json.loads(bp.read_text(encoding="utf-8"))
        d["miara"] = OPIS
        d["pl"] = blok_pl(w)
        d["lean_us_law_zrodlo_liczb"] = "pola pliki_lean, jednostki, twierdzenia, sorry tego pliku (summary.json repo i grep po tarballu commit " + d["commit"][:7] + ")"
        bp.write_text(json.dumps(d, ensure_ascii=False, indent=2) + "\n", encoding="utf-8", newline="\n")


if __name__ == "__main__":
    main()
