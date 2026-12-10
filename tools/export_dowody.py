"""Eksport dowodow: results/dowody.json (normy z blokiem Lean, kandydaci z twierdzeniem konfliktu) (Refs #29).

Uzycie: python tools/export_dowody.py
Nazwy Lean norm bierze z tools/gen_norms_lean.ident; nazwy twierdzen numeruje jak gen_norms_lean (kandydat k = k-ty, od 1).
"""
import json
import os
import re
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
from gen_norms_lean import ident  # noqa: E402

PLIK_LEAN = "PlLaw/NormsKC.lean"


def wczytaj(sciezka: str):
    with open(os.path.join(KORZEN, sciezka), encoding="utf-8") as f:
        return json.load(f)


def bloki_def(linie: list[str]) -> dict[str, tuple[int, str]]:
    """nazwa def -> (linia startu 1-indexed, kod). Blok = opcjonalny komentarz `/-- ... -/` + def do pustej linii/nastepnego bloku."""
    wynik = {}
    for i, l in enumerate(linie):
        m = re.match(r"def (n_\w+) ", l)
        if not m:
            continue
        start = i
        if i > 0 and linie[i - 1].lstrip().startswith("/--"):
            start = i - 1
        koniec = i + 1
        while koniec < len(linie) and linie[koniec].startswith((" ", "\t")):
            koniec += 1
        wynik[m.group(1)] = (start + 1, "\n".join(linie[start:koniec]))
    return wynik


def nazwy_twierdzen(linie: list[str]) -> set[str]:
    return {m.group(1) for l in linie if (m := re.match(r"theorem (\w+) ", l))}


def zbuduj() -> dict:
    normy_zr = wczytaj("data/norms/kc_535_602.json")
    kand_zr = wczytaj("results/norm_candidates.json")
    with open(os.path.join(KORZEN, PLIK_LEAN), encoding="utf-8") as f:
        linie = f.read().split("\n")
    bloki = bloki_def(linie)
    tw = nazwy_twierdzen(linie)
    normy = {}
    for n in normy_zr:
        nazwa = ident(n["id"])
        linia, kod = bloki[nazwa]
        normy[n["id"]] = {
            "id": n["id"], "przepis": n["przepis"], "cytat": n["cytat"], "modalnosc": n["modalnosc"],
            "podmiot": n["podmiot"], "czynnosc": n["czynnosc"], "warunki": n["warunki"],
            "lean": {"plik": PLIK_LEAN, "nazwa": nazwa, "linia": linia, "kod": kod},
        }
    kandydaci = []
    for k, c in enumerate(kand_zr, 1):
        nazwa = f"konfliktPelny_{k}" if c["klasa"] == "sprzecznosc" else f"pozorny_{k}"
        kandydaci.append({
            "a": c["a"], "b": c["b"], "klasa": c["klasa"], "czynnosc": c["czynnosc"], "podmiot": c["podmiot"],
            "modalnosci": c["modalnosci"], "przepisy": c["przepisy"], "model": c["model"], "cytaty": c["cytaty"],
            "lean_konflikt": nazwa if nazwa in tw else None,
        })
    return {"wersja": 1, "normy": normy, "kandydaci": kandydaci}


def main() -> None:
    dane = zbuduj()
    cel = os.path.join(KORZEN, "results", "dowody.json")
    with open(cel, "w", encoding="utf-8", newline="\n") as f:
        json.dump(dane, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"normy: {len(dane['normy'])}, kandydaci: {len(dane['kandydaci'])}, "
          f"z twierdzeniem: {sum(1 for k in dane['kandydaci'] if k['lean_konflikt'])}")


if __name__ == "__main__":
    main()
