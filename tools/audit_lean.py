#!/usr/bin/env python3
"""Audyt Lean: szuka zakazanych słów w kodzie PlLaw/**/*.lean i Pilot/**/*.lean.

Przed szukaniem usuwa komentarze (`--` do końca linii, `/- ... -/` z zagnieżdżeniem)
i literały stringów, więc `sorry` w komentarzu nie jest błędem, a `sorry` w kodzie jest.
Numery linii są zachowane. Kod wyjścia 1, gdy coś znaleziono; 0 gdy czysto.
"""
import pathlib
import re
import sys
from concurrent.futures import ThreadPoolExecutor

KORZEN = pathlib.Path(__file__).resolve().parent.parent
ZAKAZANE = ("sorry", "admit", "axiom", "native_decide", "extern", "implemented_by")
WZORZEC = re.compile(r"(?<![\w'.])(" + "|".join(ZAKAZANE) + r")(?![\w'!?])")


def _maska(znak: str) -> str:
    return "\n" if znak == "\n" else " "


def wytnij(tekst: str) -> str:
    """Zamienia komentarze i literały stringów na spacje; znaki nowej linii zostają."""
    wynik = []
    i, n = 0, len(tekst)
    glebia = 0  # poziom zagnieżdżenia /- -/
    while i < n:
        c = tekst[i]
        para = tekst[i:i + 2]
        if glebia:
            if para == "/-":
                glebia += 1
                wynik.append("  ")
                i += 2
            elif para == "-/":
                glebia -= 1
                wynik.append("  ")
                i += 2
            else:
                wynik.append(_maska(c))
                i += 1
            continue
        if para == "/-":
            glebia = 1
            wynik.append("  ")
            i += 2
            continue
        if para == "--":
            while i < n and tekst[i] != "\n":
                wynik.append(" ")
                i += 1
            continue
        if tekst[i:i + 3] in ("'\"'", "'\\\"'"):  # literał znaku z cudzysłowem
            length = 3 if tekst[i:i + 3] == "'\"'" else 4
            wynik.append(" " * length)
            i += length
            continue
        if c == '"':
            wynik.append(" ")
            i += 1
            while i < n and tekst[i] != '"':
                if tekst[i] == "\\" and i + 1 < n:
                    wynik.append(" " + _maska(tekst[i + 1]))
                    i += 2
                else:
                    wynik.append(_maska(tekst[i]))
                    i += 1
            wynik.append(" ")
            i += 1
            continue
        wynik.append(c)
        i += 1
    return "".join(wynik)


def skanuj(plik: pathlib.Path) -> list[tuple[int, str]]:
    tekst = plik.read_text(encoding="utf-8")
    if not any(z in tekst for z in ZAKAZANE):  # brak slowa nawet w komentarzu: bez wycinania znak po znaku (#113)
        return []
    trafienia = []
    for nr, linia in enumerate(wytnij(tekst).splitlines(), 1):
        for m in WZORZEC.finditer(linia):
            trafienia.append((nr, m.group(1)))
    return trafienia


def main(argv: list[str]) -> int:
    korzen = pathlib.Path(argv[0]).resolve() if argv else KORZEN
    pliki = sorted(p for k in ("PlLaw", "Pilot") for p in (korzen / k).rglob("*.lean"))
    znaleziska = 0
    with ThreadPoolExecutor(8) as watki:  # ponad 20 tys. malych plikow: czas to otwieranie, nie skan (#113)
        for plik, trafienia in zip(pliki, watki.map(skanuj, pliki)):
            for nr, slowo in trafienia:
                znaleziska += 1
                print(f"{plik.relative_to(korzen).as_posix()}:{nr}: {slowo}")
    if znaleziska:
        print(f"audit_lean: {znaleziska} trafień w {len(pliki)} plikach", file=sys.stderr)
        return 1
    print(f"audit_lean: OK, {len(pliki)} plików .lean, 0 trafień")
    return 0


if __name__ == "__main__":
    sys.exit(main(sys.argv[1:]))
