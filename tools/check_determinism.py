"""Dwa przebiegi `run.sh --samples` -> results/*.json (poza meta.json) maja byc identyczne.

Uzycie: python tools/check_determinism.py [--raz]   (--raz: porownaj z juz istniejacym results/)
Kod 0 = identyczne, 1 = roznice (wypisane), 2 = przebieg sie nie udal.
"""
import argparse
import hashlib
import json
import os
import pathlib
import subprocess
import sys

ROOT = pathlib.Path(__file__).resolve().parent.parent
POMIN = {"meta.json", "build_times.json"}  # czasy budowy z natury zmienne


def tresc(p: pathlib.Path) -> bytes:
    """diagnostics.json niesie w lean.build czasy budowy (jak build_times.json): porownywana jest reszta pliku."""
    if p.name != "diagnostics.json":
        return p.read_bytes()
    d = json.loads(p.read_text(encoding="utf-8"))
    if isinstance(d.get("lean"), dict):
        d["lean"].pop("build", None)
    return json.dumps(d, ensure_ascii=False).encode("utf-8")


def sumy(kat: pathlib.Path) -> dict[str, str]:
    return {p.relative_to(kat).as_posix(): hashlib.sha256(tresc(p)).hexdigest()
            for p in sorted(kat.rglob("*.json")) if p.name not in POMIN}


def przebieg(seed: str) -> dict[str, str]:
    r = subprocess.run(["bash", str(ROOT / "run.sh"), "--samples"], cwd=ROOT, env={**os.environ, "PYTHONHASHSEED": seed})  # rozne hashe wykrywaja kolejnosc zbiorow
    if r.returncode != 0:
        sys.exit(2)
    return sumy(ROOT / "results")


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--raz", action="store_true", help="jeden przebieg, porownanie z results/ sprzed niego")
    a = ap.parse_args()
    res = ROOT / "results"
    if a.raz:
        pierwszy = sumy(res)
    else:
        pierwszy = przebieg("1")
    drugi = przebieg("2")
    roznice = [k for k in sorted(set(pierwszy) | set(drugi)) if pierwszy.get(k) != drugi.get(k)]
    if roznice:
        print("NIEDETERMINIZM:", *roznice, sep="\n  ")
        sys.exit(1)
    print(f"Determinizm OK: {len(drugi)} plikow results/*.json identycznych")


if __name__ == "__main__":
    main()
