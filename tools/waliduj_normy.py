"""Walidacja cytatow norm: kazdy cytat musi wystepowac doslownie (po normalizacji spacji) w tekscie
artykulu wskazanego polem `przepis`. Norma bez takiego cytatu jest odrzucona (kod wyjscia 1).

Uzycie: python tools/waliduj_normy.py [--normy plik_albo_katalog] [--html samples/2024_1061.html]
"""
import argparse
import json
import os
import re
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, KAT)
import extract_norms  # noqa: E402
import z3_check  # noqa: E402

KORZEN = os.path.dirname(KAT)


def spacje(t: str) -> str:
    return re.sub(r"\s+", " ", t).strip()


def artykul(przepis: str) -> str:
    return przepis.split(" §")[0].split(" pkt")[0].split(" lit.")[0]


def waliduj(normy: list[dict], teksty: dict[str, str]) -> list[tuple[str, str]]:
    """Lista (id normy, powod) dla odrzuconych norm."""
    odrzucone = []
    for n in normy:
        cytat = spacje(n.get("cytat", ""))
        art = artykul(n.get("przepis", ""))
        if not cytat:
            odrzucone.append((n["id"], "brak cytatu"))
        elif art not in teksty:
            odrzucone.append((n["id"], f"nie ma artykulu: {art}"))
        elif cytat not in teksty[art]:
            odrzucone.append((n["id"], f"cytat nie wystepuje w {art}: {cytat[:70]}"))
    return odrzucone


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--normy", default=os.path.join(KORZEN, "data", "norms"))
    ap.add_argument("--html", default=os.path.join(KORZEN, "samples", "2024_1061.html"))
    a = ap.parse_args()
    teksty = extract_norms.teksty_artykulow(a.html)
    razem = 0
    odrzuconych = 0
    for p in z3_check.pliki_norm(a.normy):
        with open(p, encoding="utf-8") as f:
            normy = json.load(f)
        odr = waliduj(normy, teksty)
        razem += len(normy)
        odrzuconych += len(odr)
        print(f"{os.path.basename(p)}: normy: {len(normy)}, odrzucone: {len(odr)}")
        for nid, powod in odr:
            print(f"  ODRZUCONA {nid}: {powod}")
    print(f"lacznie: normy: {razem}, odrzucone: {odrzuconych}")
    sys.exit(1 if odrzuconych else 0)


if __name__ == "__main__":
    main()
