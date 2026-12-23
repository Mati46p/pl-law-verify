"""Reczne rozstrzygniecia nowel przechodza tylko z dowodem w zrodle (Refs #105)."""
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import nakladka_reczna as R  # noqa: E402

NOWELA = ["W ustawie z dnia 1 stycznia 2000 r. o przykładach w art. 2 wyrazy „stary” zastępuje się wyrazami „nowy”."]
BAZA = "Art. 1. Pierwszy.\nArt. 2. Tekst stary.\n"
DOBRY = {"nowela": "DU/2001/1", "wynik": "zmienia", "cytat": "w art. 2 wyrazy „stary” zastępuje się wyrazami „nowy”", "uzasadnienie": "x",
         "sprawdzil": "y", "operacje": [{"stary": "Tekst stary.", "nowy": "Tekst nowy."}]}


def test_dobry_wpis():
    assert R.bledy_wpisu(DOBRY, NOWELA, BAZA) == [] and R.naloz(BAZA, [DOBRY]).endswith("Tekst nowy.\n")


@pytest.mark.parametrize("zmiana, powod", [
    ({"cytat": "w art. 2 wyrazy „inny” zastępuje się wyrazami „nowy” i „kolejny”"}, "cytatu nie ma"),
    ({"cytat": "w art. 2"}, "za krotki"), ({"sprawdzil": ""}, "drugiego odczytu"), ({"operacje": []}, "operacje niezgodne"),
    ({"wynik": "nie_zmienia"}, "operacje niezgodne"), ({"operacje": [{"stary": "Art.", "nowy": "x"}]}, "2 razy"),
    ({"operacje": [{"stary": "Nie ma.", "nowy": "x"}]}, "0 razy")])
def test_wpis_bez_dowodu_odpada(zmiana, powod):
    assert any(powod in b for b in R.bledy_wpisu({**DOBRY, **zmiana}, NOWELA, BAZA))
