"""Silnik nakladki, runda 4: ust. 1 domyslny, zakres z odstepem, przypis sklejony ze slowem (Refs #101)."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
from jednostki import Tekst  # noqa: E402


def test_ust1_domyslny_gdy_artykul_bez_ustepow():
    T = Tekst(chr(10).join(["Art. 17. Za przychody uważa się:", "1) odsetki,", "2) dywidendy,"]))
    assert T.znajdz((("art", "17"), ("ust", "1"), ("pkt", "2"))) is T.znajdz((("art", "17"), ("pkt", "2")))
    assert T.znajdz((("art", "17"), ("ust", "1"), ("pkt", "2"))) is not None


def test_ust1_nie_wymyslany_gdy_sa_ustepy():
    T = Tekst(chr(10).join(["Art. 5.", "2. Tekst.", "1) a"]))
    assert T.znajdz((("art", "5"), ("ust", "1"))) is None


def test_zakres_z_odstepem_w_bazie():
    T = Tekst(chr(10).join(["Art. 1.", "1. Odliczeń z art. 26 ust. 1 pkt 1, 2, 4 i 6- 9 oraz w art. 27a."]))
    op = {"typ": "zamien_wyrazy", "cel": [("art", "1"), ("ust", "1")], "szukaj": "pkt 1, 2, 4 i 6-9", "zamien": "pkt 1"}
    assert aplikator.zastosuj(T, op) is None
    assert "pkt 1 oraz" in T.tekst()


def test_wyrazy_przed_przypisem_sklejonym():
    T = Tekst(chr(10).join(["Art. 1.", "1. Proporcja 10 000 EURO137)Zgodnie z art. 30."]))
    op = {"typ": "zamien_wyrazy", "cel": [("art", "1"), ("ust", "1")], "szukaj": "10 000 EURO", "zamien": "10 000 euro"}
    assert aplikator.zastosuj(T, op) is None
    assert "euro137)" in T.tekst()


def test_dodanie_art_po_nieistniejacym_wg_numeru():
    T = Tekst(chr(10).join(["Art. 26.", "1. a", "Art. 27.", "1. b"]))
    op = {"typ": "dodaj_po", "cel": [("art", "26a")], "nowe": "art", "etykiety": ["26b"], "tryb": "po",
          "tresc": [("art", "26b", "1. nowy")]}
    assert aplikator.zastosuj(T, op) is None
    assert T.znajdz((("art", "26b"),)) is not None and T.znajdz((("art", "26b"),)).start < T.znajdz((("art", "27"),)).start


def test_dodanie_ust_1a_w_artykule_bez_ustepow():
    T = Tekst(chr(10).join(["Art. 17. Za przychody uważa się:", "1) odsetki,", "2) dywidendy."]))
    op = {"typ": "dodaj_po", "cel": [("art", "17"), ("ust", "1")], "nowe": "ust", "etykiety": ["1a"], "tryb": "po",
          "tresc": [("ust", "1a", "Dodatek.")]}
    assert aplikator.zastosuj(T, op) is None
    assert T.znajdz((("art", "17"), ("ust", "1"), ("pkt", "2"))) is not None
    assert T.znajdz((("art", "17"), ("ust", "1a"))) is not None
