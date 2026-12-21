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


# --- runda 4 (#101): doprecyzowanie "nieustalona" regulami diagnozy ---
class _Ctx(W.Kontekst):
    def __init__(self, wersje: dict, ta: str, tb: str, nowele=(), baza=None):
        super().__init__({t: None for t in wersje}, ta, tb, list(nowele), baza or {})
        self.cache = wersje


_K = (("art", "3"), ("pkt", "30"))


def test_odczyt_tj_spacje_tylko_spacje_i_przypisy():
    assert W.odczyt_tj_spacje("osoba nie karana, w życie", "osoba niekarana, wżycie")
    assert W.odczyt_tj_spacje("ustawy 12) dalej", "ustawy dalej")


def test_odczyt_tj_spacje_nie_zmiana_slow_ani_etykiety():
    assert W.odczyt_tj_spacje("podatnik placi podatek", "podatnik placi oplate") is None
    assert W.odczyt_tj_spacje("podatnik placi podatek oraz", "podatnik placi podatek oraz odsetki") is None


def test_baza_zepsuta_jednostki_brak_w_bazie_jest_w_poprzednim_i_nastepnym():
    c = _Ctx({"DU/2001/1": {_K: "pkt trzydziesty"}, "DU/2016/672": {}, "DU/2020/5": {_K: "pkt trzydziesty"}}, "DU/2016/672", "DU/2020/5")
    assert "poprzednim t.j. DU/2001/1" in W.baza_zepsuta(_K, None, "pkt trzydziesty", {}, c)
    assert W.doprecyz_nieustalona(_K, None, "pkt trzydziesty", {}, {_K: "pkt trzydziesty"}, {}, c)[0] == "dane_baza_zepsuta"


def test_baza_zepsuta_nie_gdy_poprzedni_tez_nie_ma_albo_jednostka_jest_w_bazie():
    c = _Ctx({"DU/2001/1": {}, "DU/2016/672": {}, "DU/2020/5": {_K: "x y z"}}, "DU/2016/672", "DU/2020/5")
    assert W.baza_zepsuta(_K, None, "x y z", {}, c) is None
    c2 = _Ctx({"DU/2001/1": {_K: "x y z"}, "DU/2016/672": {_K: "stary"}, "DU/2020/5": {_K: "x y z"}}, "DU/2016/672", "DU/2020/5")
    assert W.baza_zepsuta(_K, "stary", "x y z", {_K: "stary"}, c2) is None


def test_doprecyz_id_przesuniete_zostaje_nieustalona_i_blokuje_dalsze_reguly():
    k2 = (("art", "3"), ("pkt", "31"))
    tekst = "podatnik sklada deklaracje w terminie trzydziestu dni"
    c = _Ctx({"DU/2001/1": {_K: tekst}, "DU/2016/672": {}, "DU/2020/5": {_K: tekst}}, "DU/2016/672", "DU/2020/5")
    assert W.doprecyz_nieustalona(_K, "inna tresc jednostki", tekst, {k2: tekst, _K: "inna tresc jednostki"}, {_K: tekst, k2: "zupelnie co innego"}, {}, c)[0] == "nieustalona"


def test_rozstrzygnij_3gramy_nowela_z_pary_zawiera_tekst(tmp_path, monkeypatch):
    f = tmp_path / "n.html"
    f.write_text("<p>art 1 wprowadza obowiazek zlozenia deklaracji elektronicznej w urzedzie skarbowym</p>", encoding="utf-8")
    monkeypatch.setattr(W, "sciezka", lambda z: f if z == "DU/2020/9" else None)
    c = _Ctx({"DU/2016/672": {}, "DU/2020/5": {}}, "DU/2016/672", "DU/2020/5", nowele=["DU/2020/9"], baza={_K: "stary tekst"})
    poz = [{"a": "stary tekst", "b": "obowiazek zlozenia deklaracji elektronicznej w urzedzie skarbowym"},
           {"a": "stary tekst", "b": "zupelnie inne slowa nigdzie niewystepujace w zadnej noweli pary"}]
    W.rozstrzygnij_3gramy(poz, c)
    assert poz[0]["z"][0] == "DU/2020/9" and "z" not in poz[1]


def test_porownaj_bez_kontekstu_bez_zmian():
    a = W.Tekst("Art. 1. Tresc jeden dwa trzy." + chr(10))
    b = W.Tekst("Art. 1. Zupelnie inna tresc cztery piec." + chr(10))
    r = W.porownaj(a, b, baza=W.N.slownik(a, True), akt="DU/1/1")
    assert r["przyczyny"] == {"nieustalona": 1}
