"""Testy nakladki nowel (Refs #70): przyklady syntetyczne oraz zlote wzorce (tekst pierwotny + nowele vs t.j. z ELI).

Zlote wzorce wymagaja danych z LEAN_PL_LAW_DATA (data/html, data/html_tj, nowele_html); bez nich sa pomijane.
"""
import os
import sys
from pathlib import Path

import pytest

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aktualnosc  # noqa: E402
import aplikator  # noqa: E402
import eli  # noqa: E402
import nakladka as N  # noqa: E402
import nowele_po_tj  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402
from pobierz import sciezka  # noqa: E402

DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or r"C:\Users\mati0\pl-law-verify\data")


def test_zamiana_wyrazow_i_art_z_litera():
    T = Tekst("Art. 1. Minister Skarbu wydaje zarzadzenie.\n2. Drugi ustep.\nArt. 2. Koniec.\n")
    assert aplikator.zastosuj(T, {"typ": "zamien_wyrazy", "cel": (("art", "1"),), "szukaj": "Minister Skarbu",
                                  "zamien": "minister wlasciwy"}) is None
    assert aplikator.zastosuj(T, {"typ": "dodaj_po", "cel": (("art", "1"),), "tryb": "po", "nowe": "art",
                                  "etykiety": ["1a"], "tresc": [("art", "1a", "Nowy przepis.")]}) is None
    t = T.tekst()
    assert "minister wlasciwy wydaje" in t
    assert t.index("Art. 1a. Nowy przepis.") < t.index("Art. 2.")


def test_brak_celu_nie_zgaduje():
    T = Tekst("Art. 1. Tekst.\n")
    assert aplikator.zastosuj(T, {"typ": "uchyl", "cel": (("art", "9"),)}) == "cel_nie_znaleziony"
    assert aplikator.zastosuj(T, {"typ": "zamien_wyrazy", "cel": (("art", "1"),), "szukaj": "brak", "zamien": "x"}) == "wyrazy_nie_znalezione"
    assert T.tekst() == "Art. 1. Tekst.\n"


def test_zlaczenie_po_wyrazach_z_przecinkiem():
    assert P.zlacz("medalu", ", o ktorym") == "medalu, o ktorym"


ZLOTE = [("DU/2006/546", "DU/2017/1008", ["DU/2016/1228"], 3),
         ("DU/2005/2251", "DU/2021/688", ["DU/2020/1747", "DU/2017/191", "DU/2009/100", "DU/2007/136"], 5),
         ("DU/2006/1411", "DU/2021/2205", ["DU/2019/1655", "DU/2014/1662", "DU/2006/1775"], 4),
         ("DU/2001/168", None, None, 30),
         ("DU/2000/1188", None, None, 8)]


@pytest.mark.parametrize("akt,tj,noweli,min_naprawione", ZLOTE)
def test_zloty_wzorzec(akt, tj, noweli, min_naprawione):
    _, r, p = akt.split("/")
    orig, tjp = DANE / "html" / f"{r}_{p}.html", DANE / "html_tj" / f"{r}_{p}.html"
    if not (orig.exists() and tjp.exists()):
        pytest.skip("brak danych")
    meta = nowele_po_tj.pobierz(akt, True)
    wej = aktualnosc.wejscia_zmian(meta)
    if noweli is None:
        t_j = aktualnosc.najnowszy_tj(meta)
        noweli = [z for z in wej if aktualnosc.pozycja(akt) < aktualnosc.pozycja(z) < aktualnosc.pozycja(t_j)]
    if not all(sciezka(z) for z in noweli):
        pytest.skip("brak tekstow nowel")
    base = Tekst(eli.do_linii(eli.wczytaj_artykuly(orig)))
    b0 = N.slownik(base, True)
    oczek = N.slownik(Tekst(eli.do_linii(eli.wczytaj_artykuly(tjp))), True)
    cel = P.cel_z_tytulu(nowele_po_tj.wczytaj_listy()[akt]["title"])
    for z in sorted(noweli, key=lambda z: (wej.get(z) or "", aktualnosc.pozycja(z))):
        N.nakladaj(base, sciezka(z), cel, z)
    c = N.ocena(b0, N.slownik(base, True), oczek)
    assert c["szkody"] == 0
    assert c["naprawione"] >= min_naprawione
