"""Odmiana wyrazow w poleceniach noweli: dopasowanie po lematach i forma docelowa (Refs #101)."""
import sys
from pathlib import Path

import pytest

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import odmiana  # noqa: E402
import polecenia  # noqa: E402
from jednostki import Tekst  # noqa: E402

pytestmark = pytest.mark.skipif(not odmiana.dostepna(), reason="brak morfeusz2")


def test_podmiot_gospodarczy_w_narzedniku():
    r = odmiana.zamien_odmienione("umowa z podmiotem gospodarczym.", "podmiot gospodarczy", "przedsiębiorca")
    assert r == "umowa z przedsiębiorcą."


def test_liczba_mnoga_i_cala_fraza():
    r = odmiana.zamien_odmienione("dla podmiotów gospodarczych", "podmiot gospodarczy", "organ podatkowy")
    assert r == "dla organów podatkowych"


def test_dopelnienie_zostaje_w_formie_z_polecenia():
    r = odmiana.zamien_odmienione("nadzór Urzędu Ochrony Państwa", "Urząd Ochrony Państwa", "Agencja Bezpieczeństwa Wewnętrznego")
    assert r == "nadzór Agencji Bezpieczeństwa Wewnętrznego"


def test_skreslenie_odmienionej_frazy():
    assert odmiana.zamien_odmienione("w urzędzie skarbowym i izbie", "urząd skarbowy", None) == "w  i izbie"


def test_zero_zgadywania_obcy_wyraz_i_inna_wielkosc_liter():
    assert odmiana.zamien_odmienione("dom drewniany", "podmiot gospodarczy", "x") is None
    # wielka litera w srodku zdania to inna nazwa; na poczatku zdania to ta sama ("Minister wlasciwy ..." przy "minister wlasciwy ...")
    assert odmiana.zamien_odmienione("wraz z Podmiotem gospodarczym", "podmiot gospodarczy", "przedsiębiorca") is None
    assert odmiana.zamien_odmienione("Podmiotem gospodarczym", "podmiot gospodarczy", "przedsiębiorca") == "Przedsiębiorcą"


def test_nieodmienialny_zamiennik_nie_zamienia():
    assert odmiana.zamien_odmienione("z podmiotem gospodarczym", "podmiot gospodarczy", "xyzzy") is None


def test_aplikator_odmiana_tylko_gdy_flaga():
    tresc = ["Art. 1.", "1. Umowa z podmiotem gospodarczym jest ważna."]
    op = {"typ": "zamien_wyrazy", "cel": [("art", "1"), ("ust", "1")], "szukaj": "podmiot gospodarczy", "zamien": "przedsiębiorca"}
    T = Tekst("\n".join(tresc))
    assert aplikator.zastosuj(T, dict(op)) == "wyrazy_nie_znalezione"
    assert aplikator.zastosuj(T, {**op, "odmiana": True}) is None
    assert "z przedsiębiorcą jest" in T.tekst()


def test_znakowanie_polecenia_kwalifikatorem_odmiany():
    m = polecenia.DOPUSZCZA_ODMIANE
    assert m.search("w art. 2 użyte w różnych przypadkach wyrazy Q0 zastępuje się")
    assert m.search("użyte w odpowiednich przypadkach wyrazy Q0")
    assert not m.search("użyte w tych samych przypadkach wyrazy Q0")
