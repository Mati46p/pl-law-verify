"""Pobiera zbior MikolajKondej/polish-law (CC0) do data/kondej: teksty ujednolicone podzielone na jednostki.

Drugi, niezalezny parser tekstow ujednoliconych do porownania z naszym (data/pdf_u).
Klon git przypiety do commita KOMMIT; bez git = blad. Istniejacy klon jest przestawiany na KOMMIT.
Uzycie: python -I tools/fetch_kondej.py [commit]
"""
import subprocess
import sys
from pathlib import Path

CEL = Path(__file__).resolve().parent.parent / "data" / "kondej"
REPO = "https://github.com/MikolajKondej/polish-law.git"
KOMMIT = "b3094312567ddd95da09a04c55ea2b88aa41bc4a"


def git(*a: str) -> None:
    subprocess.run(["git", *a], check=True)


def main() -> int:
    kommit = sys.argv[1] if len(sys.argv) > 1 else KOMMIT
    if not (CEL / ".git").exists():
        git("clone", "--depth", "1", REPO, str(CEL))
    git("-C", str(CEL), "fetch", "--depth", "1", "origin", kommit)
    git("-C", str(CEL), "checkout", "--quiet", kommit)
    akty = sum(1 for _ in (CEL / "unified" / "akty").rglob("*.md"))
    print(f"kondej: commit {kommit[:10]}, aktow md: {akty}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
