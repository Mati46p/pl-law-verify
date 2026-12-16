"""Normalizacja typografii miernika (Refs #103): zrownuje tylko typografie, nigdy roznicy slow."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import weryfikacja_nakladki as W  # noqa: E402


def test_przypis_po_interpunkcji_i_literze():
    assert W.wzorzec_typografii("po zm.)2)zmiana tekstu", "po zm.) zmiana tekstu") == "przypis_po_interpunkcji"
    assert W.wzorzec_typografii("rozporzadzenia:2) tresc", "rozporzadzenia: tresc") == "przypis_po_interpunkcji"
    assert W.wzorzec_typografii("w ust.2) tresc", "w ust. tresc") == "przypis_po_interpunkcji"
    assert W.wzorzec_typografii("nieruchomosci1)do", "nieruchomosci do") == "przypis_po_literze"


def test_indeks_gorny_i_daszek_i_myslnik():
    assert W.wzorzec_typografii("m² powierzchni", "m2 powierzchni") == "nfkc_indeksy_gorne"
    assert W.wzorzec_typografii("art. 7^a ust. 1", "art. 7a ust. 1") == "daszek_w_indeksie"
    assert W.wzorzec_typografii("a – b", "a - b") == "myslniki"


def test_roznica_slow_zostaje_roznica():
    assert W.wzorzec_typografii("kwota 1% wzrasta", "kwota 1,5% wzrasta") is None
    assert W.wzorzec_typografii("art. 2021 r.", "art. 2023 r.") is None
    assert W.wzorzec_typografii("wysokosc 5) kwota", "wysokosc kwota inna") is None
    # numer przyklejony do cyfry (etykieta scalonej jednostki) nie jest przypisem
    assert W.wzorzec_typografii("17927)artykul", "179398)artykul") is None


def test_porownaj_liczy_typografie_jako_zgodna():
    from jednostki import Tekst
    a = Tekst("Art. 1." + chr(10) + "1. Tresc zm.)2)zmiana.")
    b = Tekst("Art. 1." + chr(10) + "1. Tresc zm.) zmiana.")
    r = W.porownaj(a, b)
    assert r["zgodnosc"] == 1.0 and r["typografia_wzorce"]
