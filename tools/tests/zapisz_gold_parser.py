"""Odswieza zlote probki parsera: kopiuje wejscia HTML z data/ do fixtures/parser i zapisuje snapshot wyjscia.

Uzycie: python tools/tests/zapisz_gold_parser.py [--dane KATALOG_DATA]
Snapshot zapisujemy dopiero po recznym przegladzie wyjscia z tekstem zrodlowym (patrz test_parse_gold.py).
Akty duze (kodeks, KPC-podobne) sa przycinane do pelnej jednostki artykulu tuz przed limitem bajtow, bo parser
toleruje niedomkniete znaczniki; przyciecie jest czescia wejscia (plik fixture jest juz przyciety).
"""
import argparse
import json
import os
import re
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
FIX = os.path.join(KAT, "fixtures", "parser")
sys.path.insert(0, os.path.dirname(KAT))
import parse_act  # noqa: E402

# nazwa fixture -> (podkatalog data, plik, limit bajtow albo None, rodzaj probki)
PROBKI = {
    "kodeks_kro": ("html", "1964_59", 60000, "kodeks (Kodeks rodzinny i opiekunczy, poczatek)"),
    "nowela_mini": ("html", "2001_1686", None, "krotka ustawa zmieniajaca"),
    "rozdzialy": ("html", "1997_673", None, "ustawa z rozdzialami"),
    "dzial": ("html", "2015_35", None, "ustawa z dzialem"),
    "tytuly": ("html", "2011_735", None, "ustawa z tytulami"),
    "uchylenia_tj": ("html_tj", "1977_163", None, "tekst jednolity z uchyleniami"),
    "cytaty_tj": ("html_tj", "2006_649", None, "tekst jednolity z cytowanym tekstem"),
    "zalaczniki": ("html", "2024_1754", None, "ustawa z zalacznikami"),
    "oddzialy": ("html", "2001_1069", None, "ustawa z oddzialami"),
    "ksiega_dzialy": ("html", "2015_2", 50000, "nowela KPC z ksiega i dzialami (poczatek)"),
}


def przytnij(h: str, limit: int) -> str:
    if len(h.encode("utf-8")) <= limit:
        return h
    cut = h.rfind('<div class="unit unit_arti', 0, limit)
    return h[:cut] + "\n</body></html>\n"


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.path.join(os.path.dirname(os.path.dirname(KAT)), "data"))
    a = ap.parse_args()
    os.makedirs(FIX, exist_ok=True)
    for nazwa, (kat, plik, limit, _) in PROBKI.items():
        h = open(os.path.join(a.dane, kat, plik + ".html"), encoding="utf-8", errors="replace").read()
        if limit:
            h = przytnij(h, limit)
        we = os.path.join(FIX, nazwa + ".html")
        with open(we, "w", encoding="utf-8", newline="\n") as f:
            f.write(h)
        wynik = parse_act.parsuj(we)
        with open(os.path.join(FIX, nazwa + ".json"), "w", encoding="utf-8", newline="\n") as f:
            json.dump(wynik, f, ensure_ascii=False, indent=1, sort_keys=True)
            f.write("\n")
        print(nazwa, len(wynik["jednostki"]), len(wynik["odeslania"]), len(wynik["odeslania_obce"]), len(wynik["usterki_zrodla"]))


if __name__ == "__main__":
    main()
