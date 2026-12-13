"""Pobiera zbiory z gita z aktualnymi tekstami ustaw: LawCodex/pl -> data/lawcodex, lexifina/poland-law -> data/lexifina_pl.

Plytki klon (--depth 1). Dane sa niezaufane: nic z nich nie jest uruchamiane (czytamy tylko pliki tekstowe i CSV).
Uzycie: python -I tools/fetch_lawcodex.py [--historia]
  --historia  dociaga cala historie LawCodex (potrzebna do mierzenia czestotliwosci aktualizacji).
Licencje (sprawdzone w repozytoriach 2026-12-13):
  LawCodex/pl: brak pliku LICENSE; README mowi tylko, ze akty normatywne nie sa przedmiotem prawa
    autorskiego (art. 4 ustawy o prawie autorskim); ELI API jest otwarta usluga Kancelarii Sejmu.
  lexifina/poland-law: LICENSE: tekst aktow nie jest chroniony (art. 4), reszta (historia, tabele,
    dokumentacja, narzedzia) CC0 1.0.
"""
import argparse
import subprocess
import sys
from pathlib import Path

DANE = Path(__file__).resolve().parent.parent / "data"
ZRODLA = {
    "lawcodex": "https://github.com/LawCodex/pl.git",
    "lexifina_pl": "https://github.com/lexifina/poland-law.git",
}


def git(*a: str) -> None:
    subprocess.run(["git", *a], check=True)


def pobierz(nazwa: str, url: str, historia: bool) -> str:
    cel = DANE / nazwa
    if (cel / ".git").exists():
        git("-C", str(cel), "fetch", "--quiet", "origin")
        git("-C", str(cel), "reset", "--quiet", "--hard", "origin/HEAD")
    else:
        git("clone", "--quiet", "--depth", "1", url, str(cel))
    if historia and (cel / ".git" / "shallow").exists():
        git("-C", str(cel), "fetch", "--quiet", "--unshallow")
    kommit = subprocess.run(["git", "-C", str(cel), "rev-parse", "HEAD"], check=True,
                            capture_output=True, text=True).stdout.strip()
    return kommit


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--historia", action="store_true")
    a = ap.parse_args()
    for nazwa, url in ZRODLA.items():
        print(f"{nazwa}: commit {pobierz(nazwa, url, a.historia)[:10]}")
    return 0


if __name__ == "__main__":
    sys.exit(main())
