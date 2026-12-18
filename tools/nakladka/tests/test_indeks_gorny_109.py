"""Refs #109: indeks gorny (art. 449^1) i zbedny cudzyslow w tekscie bazowym."""
from tools.nakladka import eli
from tools.nakladka.jednostki import Tekst

HTML = ('<div class="unit unit_arti" id="book_T-titl_VI_1-arti_449_1" data-id="arti_449_1">'
        '<h3><B>Art.&nbsp;449<SUP>1</SUP>.</B></h3><div class="unit-inner"><div data-template="xText" class="pro-text">'
        'Zob. art. 449<sup>1</sup> oraz art. 5.</div></div></div>')


def test_etykieta_i_tekst_z_indeksem():
    a = eli.parsuj(HTML)[0]
    assert a["etykieta"] == "449^1"
    assert "art. 449^1 oraz" in a["tekst"]
    T = Tekst(eli.do_linii([a]))
    assert T.znajdz((("art", "449^1"),)) is not None


def test_zbedny_cudzyslow_nie_przecieka():
    t = "Art. 619. Tekst z „zbednym cudzyslowem.\nArt. 620. Kolejny.\n1. Ustep.\n"
    T = Tekst(t)
    assert T.znajdz((("art", "620"),)) is not None
    assert T.znajdz((("art", "620"), ("ust", "1"))) is not None


def test_cytat_wieloartykulowy_zostaje_cytatem():
    t = "Art. 1. Dodaje sie:\n„Art. 5. Pierwszy.\nArt. 6. Drugi.”\nArt. 2. Inny.\n"
    T = Tekst(t)
    assert T.znajdz((("art", "6"),)) is None
    assert T.znajdz((("art", "2"),)) is not None


def test_indeks_gorny_tylko_po_numerze_nie_po_slowie_ani_jednostce():
    def tekst(wnetrze):
        h = ('<div class="unit unit_arti" id="book_T-arti_1" data-id="arti_1"><h3>Art. 1.</h3><div class="unit-inner">'
             '<div data-template="xText" class="pro-text">' + wnetrze + '</div></div></div>')
        return eli.parsuj(h)[0]["tekst"]
    assert "art. 449^1" in tekst("art. 449<sup>1</sup>")
    assert "^" not in tekst("slowo<sup>1</sup> dalej")
    assert "^" not in tekst("powierzchnia 5 m<sup>2</sup>")
    assert "^" not in tekst("10 km<sup>2</sup>")
    assert "^" not in tekst("10km<sup>2</sup> i 3m<sup>3</sup>")


def test_blakany_zamykajacy_cudzyslow_daleko_nie_blokuje_resetu():
    # zbedny „ w srodku zdania + zbedny ” w innym miejscu (blad zrodla) nie moga ukryc reszty aktu
    t = ("Art. 1. Tekst z „otwarciem bez zamkniecia.\nArt. 2. Drugi.\n1. Ustep.\n"
         "Art. 3. Trzeci.\n1. Ustep z zamknieciem.”\n")
    T = Tekst(t)
    assert T.znajdz((("art", "2"), ("ust", "1"))) is not None

