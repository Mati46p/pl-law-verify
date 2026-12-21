import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import weryfikacja_nakladki as W  # noqa: E402


def test_klasy_roznicy():
    k = W.klasa_roznicy
    assert k(None, "x") == "brakujaca"
    assert k("x", None) == "nadmiarowa"
    assert k("tekst", "(uchylony)") == "rozna:nie_uchylona_a_tj_uchylona"
    assert k("(uchylony)", "tekst") == "rozna:uchylona_a_tj_nie"
    assert k("ala ma kota", "ala ma kota,") == "rozna:tylko_interpunkcja"
    assert k("ala", "ala ma kota") == "rozna:wynik_krotszy"
    assert k("ala ma kota psa", "ala ma kota") == "rozna:wynik_dluzszy"
    assert k("abc def", "xyz uvw") == "rozna:inna_tresc"


def test_porownaj_zgodnosc():
    a = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Drugi.\n")
    b = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Inny.\nArt. 3. Trzeci.\n")
    r = W.porownaj(a, b)
    assert r["jednostek"] == 3 and r["zgodne"] == 1
    assert r["klasy"]["brakujaca"] == 1
    assert r["zgodnosc"] == round(1 / 3, 4)


def test_porownaj_typografia_nie_liczy_sie():
    a = W.Tekst("Art. 1. Ala  ma kota.\n")
    b = W.Tekst("Art. 1. Ala ma kota.\n")
    assert W.porownaj(a, b)["zgodnosc"] == 1.0


def test_zrodla_historia_kolejne_tj(tmp_path, monkeypatch):
    monkeypatch.setattr(W, "DANE", tmp_path)
    k = tmp_path / "html_tj_hist" / "2000_5"
    k.mkdir(parents=True)
    (k / "2005_3.html").write_text("<p>x</p>", encoding="utf-8")
    (k / "2010_9.html").write_text("<p>y</p>", encoding="utf-8")
    (k / "2012_1.html").write_text("", encoding="utf-8")  # pusty: pomijany
    (k / "2012_1.pdf").write_bytes(b"%PDF")
    zr = W.zrodla_historia("DU/2000/5")
    assert sorted(zr) == ["DU/2005/3", "DU/2010/9"]
    assert W.zrodla_historia("DU/1999/1") == {}


# --- przyczyny rozbieznosci (Refs #101, decyzja #115) ---
def _p(a, b, baza=None, akt="DU/1/1", brak=(), cele=(), niepewna=False, k=(("art", "1"),)):
    sl = {w for w in W._tok(b)}
    return W.przyczyna(akt, k, a, b, {k: a} if baza is None else {k: baza}, sl, list(brak), list(cele), niepewna)[0]


def test_ocr_bazy_regula():
    assert _p("kara rnorza", "kara morza") == "dane_ocr_bazy"
    assert _p("sprawy sadowe", "sprawy sądowe") == "dane_ocr_bazy"


def test_ocr_negatywne_prawdziwy_blad_silnika():
    # slowo bazy wystepuje w t.j. (nie jest nie-slowem): zmiana tresci, nie OCR
    assert _p("kara nalezna", "kara należna nalezna") != "dane_ocr_bazy"
    # zamiana spoza zbioru OCR (e->y: modernizacja pisowni, nie OCR)
    assert _p("grobami wojennemi", "grobami wojennymi") != "dane_ocr_bazy"
    # inna liczba slow
    assert _p("kara morza", "kara na morzu") != "dane_ocr_bazy"
    # nakladka zmienila jednostke: wynik != baza, to silnik
    assert _p("kara rnorza", "kara morza", baza="kara inna") == "silnik"


def test_brak_noweli_regula_i_negatywne():
    assert _p("tekst bazy", "tekst nowy", brak=["DU/1938/612"]) == "dane_brak_noweli"
    # bez brakujacej noweli: nieustalona (liczy sie jak silnik)
    assert _p("tekst bazy", "tekst nowy") == "nieustalona"
    # nieudana operacja na tej jednostce: silnik, nie dane
    assert _p("tekst bazy", "tekst nowy", brak=["DU/1938/612"], cele=["art:1"]) == "silnik"
    # nieudana operacja bez celu w parze: brak pewnosci, nie dane
    assert _p("tekst bazy", "tekst nowy", brak=["DU/1938/612"], niepewna=True) == "nieustalona"
    # nakladka zmienila jednostke mimo braku noweli: silnik
    assert _p("tekst po zmianie", "tekst nowy", baza="tekst bazy", brak=["DU/1938/612"]) == "silnik"


def test_usterka_zrodla_wyjatek():
    k = (("art", "59"), ("ust", "3"), ("pkt", "2"))
    assert _p("a", "b", akt="DU/2016/64", k=k) == "dane_usterka_zrodla"
    assert _p("a", "b", akt="DU/2016/65", k=k) != "dane_usterka_zrodla"  # inny akt
    k2 = (("art", "59"), ("ust", "3"), ("pkt", "3"))
    assert _p("a", "b", akt="DU/2016/64", k=k2) != "dane_usterka_zrodla"  # inna jednostka


def test_porownaj_zgodnosc_silnika_i_przyczyny():
    a = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Drugi tekst.\n")
    b = W.Tekst("Art. 1. Pierwszy.\nArt. 2. Inny tekst.\n")
    baza = W.N.slownik(a, True)
    r = W.porownaj(a, b, baza=baza, akt="DU/1/1", brak_nowel=["DU/1938/612"])
    assert r["przyczyny"] == {"dane_brak_noweli": 1} and r["bledy_silnika"] == 0 and r["zgodnosc_silnika"] == 1.0
    assert r["zgodnosc"] == 0.5 and r["roznice"][0]["dowod"]
    r2 = W.porownaj(a, b, baza=baza, akt="DU/1/1")
    assert r2["przyczyny"] == {"nieustalona": 1} and r2["zgodnosc_silnika"] == 0.5


def test_ocr_koncowka_to_fleksja_nie_ocr():
    assert W.roznica_ocr("objete wspolna cena", "objete wspólną ceną", {"objete", "wspólną", "ceną"}) is None
    assert W.roznica_ocr("ewidencje", "ewidencję", {"ewidencję"}) is None


def test_brak_noweli_nie_dla_samej_interpunkcji():
    assert _p("kul tura", "kultura", brak=["DU/1938/612"]) == "nieustalona"
    assert _p(None, "nowa tresc", baza=None, brak=["DU/1938/612"]) == "dane_brak_noweli"
