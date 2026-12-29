"""Pomiar poprawek silnika na znaleziskach ocenionych recznie (results/kontrola_100_2026-12-28.json, Refs #123).

Uzycie: python tools/pomiar_kontroli.py [--roboczy KATALOG]
Przelicza tylko akty z probki (build_all --akty) do osobnego katalogu i mowi, ktore z ocenionych znalezisk zostaly:
falszywe i pozorne maja znikac, trafne maja zostac. Nowe znaleziska w tych aktach wypisuje osobno: zmiana reguly
moze je dorobic, a w probce nie maja oceny. Nie zmienia PlLaw/ ani results/.
"""
import argparse
import collections
import json
import pathlib
import subprocess
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from export_prawo import id_wniosku  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--probka", type=pathlib.Path, default=ROOT / "results" / "kontrola_100_2026-12-28.json")
    ap.add_argument("--przed", type=pathlib.Path, default=ROOT / "results" / "faults.json",
                    help="usterki sprzed poprawki: z nich liczymy nowe znaleziska")
    ap.add_argument("--roboczy", type=pathlib.Path)
    ap.add_argument("--gotowe", type=pathlib.Path, help="katalog z gotowym przebiegiem build_all --wyjscie: tylko porownanie")
    ap.add_argument("--wypisz-akty", action="store_true", help="lista aktow probki dla build_all --akty")
    a = ap.parse_args()
    probka = json.loads(a.probka.read_text(encoding="utf-8"))["znaleziska"]
    elis = {z["eli"] for z in probka}
    akty = ",".join(sorted(e[3:].replace("/", "_") for e in elis))
    if a.wypisz_akty:
        return print(akty)
    with tempfile.TemporaryDirectory(prefix="pomiar-kontroli-") as t:
        kat = a.gotowe or a.roboczy or pathlib.Path(t)
        r = None if a.gotowe else subprocess.run([sys.executable, str(ROOT / "tools" / "build_all.py"), "--akty", akty, "--wyjscie", str(kat)],
                           capture_output=True, text=True, encoding="utf-8", errors="replace")
        if r and r.returncode:
            sys.exit(r.stdout[-1000:] + r.stderr[-3000:])
        po = json.loads((kat / "results" / "faults.json").read_text(encoding="utf-8"))
    prawo = lambda us: {id_wniosku(u): u for u in us if u["eli"] in elis and u["kategoria"] in ("prawo", "niepewne")}
    po, przed = prawo(po), prawo(json.loads(a.przed.read_text(encoding="utf-8")))
    licz = collections.Counter((z["werdykt"], z["id"] in po) for z in probka)
    for w in ("trafne", "pozorne", "fałszywe"):
        print(f"{w}: zostalo {licz[(w, True)]}, zniklo {licz[(w, False)]}")
    for z in probka:
        jest = z["id"] in po
        if jest != (z["werdykt"] == "trafne"):
            print(("ZOSTALO " if jest else "ZGUBIONE") + f" {z['werdykt']} | {z['rodzaj']} | {z['eli']} {z['przepis']} | {z['powod']}")
    print(f"wszystkie znaleziska w aktach probki: przed {len(przed)}, po {len(po)}")
    for i in sorted(set(po) - set(przed), key=lambda i: (po[i]["eli"], po[i]["przepis"])):
        print(f"NOWE {po[i]['rodzaj']} | {po[i]['eli']} {po[i]['przepis']} | {po[i]['cytat'][:160]}")


if __name__ == "__main__":
    main()
