"""Migawka tekstu jednolitego (TJ) do walidacji cytatow norm (Refs #41).

Dla kodeksow, ktorych TJ nie ma w API Sejmu jako HTML (tylko PDF), tekst bierzemy z drzewa HF
(`tools/tree_to_html.py`) i zapisujemy w `samples/` tylko artykuly z zakresu pilota, zeby repo nie niosło
calych kodeksow, a walidacja cytatow (`tools/waliduj_normy.py`) dzialala bez `data/hf`.

Uzycie: python tools/migawka_tj.py [--dane data]      (wymaga data/hf i pyarrow; odtwarza wszystkie migawki)
"""
import argparse
import os
import re
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, KAT)
KORZEN = os.path.dirname(KAT)

# (plik wyjsciowy, ELI tekstu jednolitego, ELI aktu, art. od, art. do)
MIGAWKI = [
    ("kp_tj_art128-151.html", "DU/2026/1245", "DU/1974/141", 128, 151),
    ("kpa_tj_art39-66.html", "DU/2025/1691", "DU/1960/168", 39, 66),
    ("kk_tj_art1-44.html", "DU/2026/1342", "DU/1997/553", 1, 44),
    ("ord_tj_art66-72.html", "DU/2026/622", "DU/1997/926", 66, 72),
    ("prd_tj_art19-30.html", "DU/2024/1251", "DU/1997/602", 19, 30),
    ("pit_tj_art41-42.html", "DU/2026/592", "DU/1991/350", 41, 42),
    ("cit_tj_art16.html", "DU/2026/554", "DU/1992/86", 16, 16),
    ("kpc_tj_art730-752.html", "DU/2026/468", "DU/1964/296", 730, 752),
]
POCZATEK = re.compile(r'^<div class="unit unit_arti ', re.M)
NUMER = re.compile(r'id="arti_(\d+)')


def wytnij(html: str, od: int, do: int) -> str:
    """Naglowek + artykuly najwyzszego poziomu o numerze (czesc calkowita) w [od, do]."""
    miejsca = [m.start() for m in POCZATEK.finditer(html)]
    koniec = html.rindex("</body>")
    granice = miejsca + [koniec]
    wynik = []
    widziane = set()
    for i, p in enumerate(miejsca):
        blok = html[p:granice[i + 1]]
        m = NUMER.search(blok)
        if not m or not od <= int(m.group(1)) <= do:
            continue
        idb = re.search(r'id="(arti_[^"]+)"', blok).group(1)
        if idb in widziane:
            raise ValueError(f"zdublowany artykul w zrodle: {idb}")
        widziane.add(idb)
        wynik.append(blok.rstrip("\n"))
    return "\n".join(wynik)


def main() -> None:
    import tree_to_html
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.path.join(KORZEN, "data"))
    a = ap.parse_args()
    drzewa = tree_to_html.wczytaj_drzewa(a.dane)
    for plik, tj, akt, od, do in MIGAWKI:
        html = tree_to_html.tree_do_html(drzewa[tj])
        tresc = (f"<html><body>\n<!-- migawka tools/migawka_tj.py: tekst jednolity {tj} (akt {akt}), art. {od}-{do}; "
                 f"zrodlo: drzewo HF -->\n{wytnij(html, od, do)}\n</body></html>\n")
        with open(os.path.join(KORZEN, "samples", plik), "w", encoding="utf-8", newline="\n") as f:
            f.write(tresc)
        print(f"{plik}: {tresc.count('unit_arti')} art.")


if __name__ == "__main__":
    main()
