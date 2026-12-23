"""Cel Lean Etapu A: EtapA.lean importuje tylko moduly ustaw z zakresu (ELI inForce=1, results/eli_w_mocy.json), Refs #106.

`lake build EtapA` = Basic, Ext, Graph, Cycles + PlLaw/Acts i PlLaw/ExtActs tych ustaw. Moduly aktow spoza zakresu
(uchylone, rozporzadzenia) zostaja na dysku i w celu PlLaw. Ustawa bez zadnego modulu = kod 1 i brak pliku.
Uzycie: python tools/gen_etap_a.py [--root KAT] [--proba N]   (--proba: EtapAProba.lean z co k-ta ustawa, do testu przed pelnym buildem)
"""
import argparse
import json
import sys
from pathlib import Path

ROOT = Path(__file__).resolve().parent.parent
WSPOLNE = ("Basic", "Ext", "Graph", "Cycles")


def importy(ustawy: list[str], acts: set[str], ext: set[str]) -> tuple[list[str], list[str]]:
    """(moduly do importu, ustawy bez modulu); kolejnosc wg roku i pozycji."""
    out, brak = [], []
    for e in sorted(ustawy, key=lambda x: tuple(int(q) for q in x.split("/")[1:])):
        s = e.replace("/", "_")
        m = [f"PlLaw.{kat}.{s}" for kat, zb in (("Acts", acts), ("ExtActs", ext)) if s in zb]
        out += m
        if not m:
            brak.append(e)
    return out, brak


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--root", type=Path, default=ROOT)
    ap.add_argument("--proba", type=int, default=0)
    a = ap.parse_args()
    ustawy = [i["ELI"] for i in json.loads((a.root / "results" / "eli_w_mocy.json").read_text(encoding="utf-8"))["items"]]
    acts, ext = ({p.stem for p in (a.root / "PlLaw" / k).glob("DU_*.lean")} for k in ("Acts", "ExtActs"))
    mod, brak = importy(ustawy, acts, ext)
    if brak:
        print(f"ustawy bez modulu Lean ({len(brak)}): {', '.join(brak[:20])}", file=sys.stderr)
        return 1
    nazwa = "EtapA"
    if a.proba:
        nazwa, mod = "EtapAProba", mod[::max(1, len(mod) // a.proba)]
    wspolne = [f"PlLaw.{m}" for m in WSPOLNE if (a.root / "PlLaw" / f"{m}.lean").is_file()]
    tresc = "".join(f"import {m}\n" for m in wspolne + mod)
    (a.root / f"{nazwa}.lean").write_text(tresc + f"\n/-! {nazwa}: {len(ustawy)} ustaw w mocy (wygenerowane przez tools/gen_etap_a.py, nie edytuj) -/\n",
                                          encoding="utf-8", newline="\n")
    print(f"{nazwa}: ustawy {len(ustawy)}, moduly aktow {len(mod)}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
