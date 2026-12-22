"""Krok 0 nakladki: ktore nowele trzeba nalozyc na tekst bazowy aktu (Refs #70).

Wejscie: wpis z results/tekst_aktualny_nieaktualne.json (nakladka_potrzebna=true), metadane ELI (references).
Nowela do nalozenia = akt zmieniajacy po bazie (porzadek Dz.U.), ktorego data wejscia w zycie jest pozniejsza
niz data wersji tekstu bazowego i nie pozniejsza niz DZIS. Nowele z wejsciem > DZIS (`przyszle`) nie sa brakiem.
"""
import json
import os
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent.parent
if str(TOOLS) not in sys.path:
    sys.path.insert(0, str(TOOLS))
import aktualnosc  # noqa: E402
import nowele_po_tj  # noqa: E402
import pokrycie_tekstu as pt  # noqa: E402

ROOT = TOOLS.parent
DZIS = aktualnosc.STAN_NA
DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")


def baza_wpisu(w: dict) -> str | None:
    """t.j./akt, od ktorego liczymy nowele; None = tekst ujednolicony bez bazy (liczy sie sama data)."""
    b = w.get("baza")
    return None if b is None or b == w["akt"] else b


def nowele_wpisu(w: dict, meta: dict, ogl: dict, dzis: str = DZIS) -> dict:
    wej = aktualnosc.wejscia_zmian(meta)
    if "do_nalozenia" in w:  # lista z dowodu aktualnosci (dowod_aktualnosci.py): tylko nowele bez dowodu
        do = [{"id": z, "wejscie": wej.get(z) or ogl.get(z) or ""} for z in w["do_nalozenia"]]
        return {"do_nalozenia": sorted(do, key=lambda n: (n["wejscie"], aktualnosc.pozycja(n["id"]))), "przyszle": []}
    po = aktualnosc.nowele_po(meta, baza_wpisu(w))
    dv = w["data_wersji"]
    rel = [(z, wej.get(z) or ogl.get(z)) for z in po]
    rel = [(z, e) for z, e in rel if e and e > dv]
    return {"do_nalozenia": [{"id": z, "wejscie": e} for z, e in sorted(rel, key=lambda t: (t[1], aktualnosc.pozycja(t[0]))) if e <= dzis],
            "przyszle": [{"id": z, "wejscie": e} for z, e in rel if e > dzis]}


def krok0(nieaktualne: list[dict], dane: Path, dzis: str = DZIS) -> list[dict]:
    ogl = pt.daty_ogloszen(dane / "lists")
    wyn = []
    for w in nieaktualne:
        if not w.get("nakladka_potrzebna"):
            continue
        meta = nowele_po_tj.pobierz(w["akt"], True) or {}
        n = nowele_wpisu(w, meta, ogl, dzis)
        wyn.append({**w, **n, "odpada_krok0": not n["do_nalozenia"]})
    return wyn


if __name__ == "__main__":
    from collections import Counter
    nie = json.loads((ROOT / "results" / "tekst_aktualny_nieaktualne.json").read_text(encoding="utf-8"))
    k = krok0(nie, DANE)
    print(len(k), "odpada:", sum(x["odpada_krok0"] for x in k),
          "z_przyszlymi:", sum(1 for x in k if x["przyszle"]))
    print(Counter(len(x["do_nalozenia"]) for x in k))
