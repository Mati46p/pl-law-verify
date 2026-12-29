import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
from cel_w_zrodle import artykul_w_zrodle, artykuly_z_tekstu, rozbij_zakres  # noqa: E402


def test_lancuch_naglowkow_ze_stanem_i_zakresem():
    a = artykuly_z_tekstu("Art. 1. A.\nArt. 2. (uchylony)\nArt. 3–5. (pominięte)\n<Art. 6. Nowy.>\nArt.\n7. Dalej.\n")
    assert a["1"] == "" and a["2"] == "uchylony" and a["4"] == "pominięty" and a["6"] == "" and a["7"] == ""


def test_cytat_w_noweli_i_obcy_numer_nie_potwierdzaja():
    a = artykuly_z_tekstu("Art. 1. W ustawie x wprowadza się następujące zmiany:\n1) art. 2 otrzymuje brzmienie:\n"
                          "Art. 2a. Cytat.\n2) po art. 80 dodaje się art. 81 w brzmieniu:\nArt. 81. Cytat.\nArt. 2. Ustawa.\n")
    assert set(a) == {"1", "2"}


def test_indeks_gorny_sklejony_tylko_po_kolei():
    assert "53^1" in artykuly_z_tekstu("Art. 1. a\nArt. 2. b\n" + "".join(f"Art. {n}. x\n" for n in range(3, 54)) + "Art. 531. y\n")
    a = artykuly_z_tekstu("Art. 1. a\nArt. 2. b\nArt. 3. c\nArt. 30. d\nArt. 31. e\nArt. 32. f\n")
    assert {"30", "31"} <= set(a) and "3^0" not in a  # duza luka potwierdzona dalszym ciagiem


def test_tekst_ujednolicony_ma_ostatnie_slowo(tmp_path):
    for kat, tresc in (("html_tj", "<p>Art. 1. a</p><p>Art. 3. c</p>"), ("html", "<p>Art. 1. a</p><p>Art. 2. b</p>")):
        (tmp_path / kat).mkdir()
        (tmp_path / kat / "2000_1.html").write_text(tresc, encoding="utf-8")
    assert artykul_w_zrodle("2000_1", "3", tmp_path) == "html_tj"
    assert artykul_w_zrodle("2000_1", "2", tmp_path) is None


def test_zgubiona_kreska_zakresu():
    ist = {str(n) for n in range(1, 15)}
    assert rozbij_zakres("1113", ist) == ("11", "13")
    assert rozbij_zakres("12", ist) is None
    assert rozbij_zakres("999", ist) is None
