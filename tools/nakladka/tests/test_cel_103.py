"""Rozwiazywanie celu polecen (Refs #103): niedomkniety cudzyslow we wstawianym tekscie nie moze zaslepiac dalszych jednostek."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
from jednostki import Tekst  # noqa: E402

OTW, ZAM = "„", "”"


def test_domknij_cudzyslow_przed_kropka():
    assert aplikator.domknij_cudzyslow(f"zwanych dalej {OTW}dokumentami platniczymi.") == f"zwanych dalej {OTW}dokumentami platniczymi{ZAM}."


def test_zbalansowany_tekst_bez_zmian():
    t = f"zwanych dalej {OTW}x{ZAM}."
    assert aplikator.domknij_cudzyslow(t) == t
    assert aplikator.domknij_cudzyslow("bez cudzyslowow.") == "bez cudzyslowow."


def test_niedomkniety_cytat_nie_zaslepia_dalszych_artykulow():
    T = Tekst("Art. 1.\n1. Pierwszy.\nArt. 2. Drugi.\nArt. 3. Trzeci.\n")
    op = {"typ": "dodaj_po", "cel": (("art", "1"), ("ust", "1")), "tryb": "po", "nowe": "ust", "etykiety": ["1a"],
          "tresc": [("ust", "1a", f"Skladki, zwanych dalej {OTW}dokumentami.")]}
    assert aplikator.zastosuj(T, op) is None
    assert T.znajdz((("art", "3"),)) is not None
    assert aplikator.zastosuj(T, {"typ": "uchyl", "cel": (("art", "3"),)}) is None
