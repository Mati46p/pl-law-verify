"""Artefakty odczytu t.j. ELI, ktore dawaly rozna:wynik_krotszy (Refs #101): zakres pominietych artykulow, litery
podwojne i druga wersja czasowa tej samej jednostki doklejona do tresci poprzedniej."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import eli  # noqa: E402
from jednostki import Tekst, klasyfikuj  # noqa: E402


def j(rodzaj, uid, et, tekst="", dzieci=""):
    return (f'<div class="unit unit_{rodzaj}" id="{uid}"><h3>{et}</h3><div class="unit-inner">'
            f'<div data-template="xText" class="pro-text">{tekst}</div>{dzieci}</div></div>')


def tekst(html):
    return eli.do_linii(eli.wczytaj_artykuly_z_tekstu(html)) if hasattr(eli, "wczytaj_artykuly_z_tekstu") else \
        eli.do_linii(eli.artykuly(eli.parsuj(html)))


def test_zakres_pominietych_to_osobna_jednostka():
    t = tekst(j("arti", "arti_22", "Art. 22.", "Rzecznik.") + j("arti", "arti_23-27", "Art. 23-27.", "(pominięte)")
              + j("arti", "arti_28", "Art. 28.", "Wchodzi w życie."))
    assert "Art. ." not in t
    assert "Art. 23-27. (pominięte)" in t
    T = Tekst(t)
    assert [u.sciezka for u in T.jednostki] == [(("art", "22"),), (("art", "23-27"),), (("art", "28"),)]
    assert T.tekst_wlasny(T.znajdz((("art", "22"),))) == "Art. 22. Rzecznik."


def test_zakres_z_literami_i_rozdzialem():
    t = tekst(j("arti", "chpt_5a-arti_62d-62u", "Art. 62d-62u.", "(uchylone)"))
    assert t.startswith("Art. 62d-62u. (uchylone)")
    assert klasyfikuj("Art. 16-29a. (pominięte)") == ("art", "16-29a", "(pominięte)")


def test_litery_podwojne_sa_jednostkami():
    assert klasyfikuj("da) tekst") == ("lit", "da", "tekst")
    assert klasyfikuj("aa) tekst") == ("lit", "aa", "tekst")
    assert klasyfikuj("a) tekst") == ("lit", "a", "tekst")
    T = Tekst("Art. 1. Treść:\n1) pkt:\na) pierwsza;\nda) wstawiona;\nb) druga.\n")
    assert [u.sciezka[-1] for u in T.jednostki if u.sciezka[-1][0] == "lit"] == [("lit", "a"), ("lit", "da"), ("lit", "b")]


def test_litera_podwojna_z_html():
    lit = j("lett", "arti_3-pass_2-pint_5-lett_aa", "aa)", "tekst aa")
    pkt = j("pint", "arti_3-pass_2-pint_5", "5)", "pkt", lit)
    t = tekst(j("arti", "arti_3", "Art. 3.", "", j("pass", "arti_3-pass_2", "2.", "ust", pkt)))
    assert "aa) tekst aa" in t
    T = Tekst(t)
    assert T.znajdz((("art", "3"), ("ust", "2"), ("pkt", "5"), ("lit", "aa"))) is not None


def test_druga_wersja_jednostki_nie_skleja_sie_z_pierwsza():
    t = tekst(j("arti", "arti_8a", "Art. 8a.", "", j("pass", "arti_8a-pass_1a", "1a.", "Koszty.")
                                                  + j("pass", "arti_8a-pass_1a", "1a.", "(uchylony)6)Przez art. 68.")
                                                  + j("pass", "arti_8a-pass_2", "2.", "Dalej.")))
    assert "(uchylony)" not in t
    T = Tekst(t)
    assert T.tekst_wlasny(T.znajdz((("art", "8a"), ("ust", "1a")))) == "1a. Koszty."
    assert len(T.jednostki) == 3


def test_pliki_bez_wzorcow_bez_zmian():
    html = j("arti", "arti_1", "Art. 1.", "", j("pass", "arti_1-pass_1", "1.", "Ust.", j("pint", "arti_1-pass_1-pint_1", "1)", "Pkt.",
                                                  j("lett", "arti_1-pass_1-pint_1-lett_a", "a)", "Lit.")))
              + j("pass", "arti_1-pass_2", "2.", "Drugi."))
    assert tekst(html) == "Art. 1.\n1. Ust.\n1) Pkt.\na) Lit.\n2. Drugi.\n"


def test_druga_wersja_z_nowymi_jednostkami_zostaje():
    """Wersja o tym samym id, ale z potomkiem, ktorego nie ma w pierwszej, nie moze zgubic jednostki."""
    p1 = j("pint", "arti_5-pass_1-pint_1", "1)", "a")
    p2 = j("pint", "arti_5-pass_1-pint_2", "2)", "b")
    t = tekst(j("arti", "arti_5", "Art. 5.", "", j("pass", "arti_5-pass_1", "1.", "Wstęp:", p1)
                + j("pass", "arti_5-pass_1", "1.", "Wstęp:", p1 + p2)))
    T = Tekst(t)
    assert T.znajdz((("art", "5"), ("ust", "1"), ("pkt", "2"))) is not None


def test_druga_wersja_jedynym_nosnikiem_punktow_zostaje():
    """Druga wersja ze scalonym tekstem '1) a; 2) b' (punkt 2 tylko tam) nie moze zgubic jednostek: tekst jak bez pomijania."""
    t = tekst(j("arti", "arti_5", "Art. 5.", "", j("pass", "arti_5-pass_1", "1.", "Wstęp:", j("pint", "arti_5-pass_1-pint_1", "1)", "a"))
                + j("pass", "arti_5-pass_1", "1.", "Wstęp:", j("pint", "arti_5-pass_1-pint_1", "1)", "a; 2) b; 3) c."))))
    T = Tekst(t)
    assert T.znajdz((("art", "5"), ("ust", "1"), ("pkt", "2"))) is not None


def test_zakres_nie_pochlania_ustepow_poprzedniego_artykulu():
    """Ustepy przed linia zakresu zostaja w art. 98; ustepy-zaslepki bedace dziecmi wezla zakresu naleza do zakresu."""
    t = tekst(j("arti", "arti_98", "Art. 98.", "", j("pass", "arti_98-pass_1", "1.", "Jeden.") + j("pass", "arti_98-pass_2", "2.", "Dwa."))
              + j("arti", "arti_99-102", "Art. 99-102.", "(pominięte)", j("pass", "arti_99-102-pass_2", "2.", "(pominięty)")))
    T = Tekst(t)
    assert T.znajdz((("art", "98"), ("ust", "1"))) is not None
    assert T.znajdz((("art", "98"), ("ust", "2"))) is not None
    assert T.znajdz((("art", "99-102"), ("ust", "2"))) is not None
