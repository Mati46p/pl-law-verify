"""Eksport dowodow: results/dowody.json (normy z blokiem Lean, kandydaci z twierdzeniem konfliktu) (Refs #29).

Uzycie: python tools/export_dowody.py
Nazwy Lean norm bierze z tools/gen_norms_lean.ident; nazwy twierdzen numeruje jak gen_norms_lean (kandydat k = k-ty, od 1).
"""
import csv
import json
import os
import re
import sqlite3
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
from gen_norms_lean import ident  # noqa: E402
import rodziny  # noqa: E402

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
            "rodzina": rodziny.rodzina(c["klasa"]), "modalnosci": c["modalnosci"], "przepisy": c["przepisy"], "model": c["model"], "cytaty": c["cytaty"],
            "lean_konflikt": nazwa if nazwa in tw else None,
        })
    return {"wersja": 1, "normy": normy, "kandydaci": kandydaci}


def kolumny(rekordy: list[dict]) -> list[str]:
    """Klucze pierwszego poziomu wszystkich rekordow, w kolejnosci pierwszego wystapienia."""
    kol: dict[str, None] = {}
    for r in rekordy:
        kol.update(dict.fromkeys(r))
    return list(kol)


def zapisz_faults(rekordy: list[dict], katalog: str) -> tuple[str, str]:
    """results/faults.csv (UTF-8 z BOM dla Excela) i results/faults.sqlite (tabela faults), te same kolumny."""
    kol = kolumny(rekordy)
    cel_csv = os.path.join(katalog, "faults.csv")
    with open(cel_csv, "w", encoding="utf-8-sig", newline="") as f:
        w = csv.DictWriter(f, fieldnames=kol, restval="")
        w.writeheader()
        w.writerows(rekordy)
    cel_db = os.path.join(katalog, "faults.sqlite")
    if os.path.exists(cel_db):
        os.remove(cel_db)
    con = sqlite3.connect(cel_db)
    try:
        cols = ", ".join(f'"{k}"' for k in kol)
        con.execute(f"CREATE TABLE faults ({cols})")
        marks = ", ".join("?" for _ in kol)
        con.executemany(
            f"INSERT INTO faults ({cols}) VALUES ({marks})",
            [tuple(r.get(k) for k in kol) for r in rekordy])
        con.commit()
    finally:
        con.close()
    return cel_csv, cel_db


def main() -> None:
    dane = zbuduj()
    katalog = os.path.join(KORZEN, "results")
    cel = os.path.join(katalog, "dowody.json")
    with open(cel, "w", encoding="utf-8", newline="\n") as f:
        json.dump(dane, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"normy: {len(dane['normy'])}, kandydaci: {len(dane['kandydaci'])}, "
          f"z twierdzeniem: {sum(1 for k in dane['kandydaci'] if k['lean_konflikt'])}")
    faults = [{**f, "rodzina": rodziny.rodzina(f["rodzaj"])} for f in wczytaj("results/faults.json")]
    zapisz_faults(faults, katalog)
    print(f"faults: {len(faults)} wierszy -> results/faults.csv, results/faults.sqlite")


if __name__ == "__main__":
    main()
