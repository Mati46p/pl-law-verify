"""Dzielenie akapitow ze scalonymi jednostkami (Refs #103)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from jednostki import Tekst, podziel_scalone  # noqa: E402


def test_ustepy_z_literami():
    w = "7a. Pierwszy przepis. 7b. Drugi przepis. 8. Trzeci."
    assert podziel_scalone(w) == ["7a. Pierwszy przepis.", "7b. Drugi przepis.", "8. Trzeci."]


def test_punkty_po_dwukropku():
    w = "2. Wniosek zawiera: 1) imie; 2) nazwisko; 3) adres."
    assert podziel_scalone(w) == ["2. Wniosek zawiera:", "1) imie;", "2) nazwisko;", "3) adres."]


def test_odeslanie_nie_dzieli():
    w = "3. Przepisy stosuje sie zgodnie z art. 7a. Stosuje sie takze ust. 2. Inne."
    assert podziel_scalone(w) == [w]


def test_poz_i_cytat_nie_dziela():
    w = "1. Zmiana (Dz. U. Nr 5, poz. 12. 2) tekst; w brzmieniu: „a. x. 2. y”."
    assert podziel_scalone(w) == [w]


def test_zla_kolejnosc_nie_dzieli():
    w = "5. Tekst jeden. 9. Tekst dwa."
    assert podziel_scalone(w) == [w]


def test_tekst_buduje_jednostki():
    T = Tekst("Art. 1. Tresc.\n7a. Jeden. 7b. Dwa.\n")
    assert len(T.linie) == 3
