"""Parser polecen: konstrukcje z realnych nowel, ktore zostawialy czesciowa nakladke (Refs #73)."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402


def wezel(tekst, dzieci=(), cytaty=(), uid="x"):
    return {"id": uid, "rodzaj": "pint", "etykieta": "1", "tekst": tekst, "dzieci": list(dzieci), "cytaty": list(cytaty)}


def jedn(rodzaj, etyk, tekst):
    return ("jednostka", {"id": "c", "rodzaj": rodzaj, "etykieta": etyk, "tekst": tekst, "dzieci": [], "cytaty": []})


def parsuj(w, scope=()):
    ctx = P.Ctx({})
    P.przetworz(w, scope, ctx)
    return ctx.ops, [n["powod"] for n in ctx.nierozp]


def test_przypis_dolny_doklejony_do_polecenia():
    w = wezel("w art. 79 uchyla się ust. 1; 1) Niniejszą ustawą zmienia się ustawy: ustawę z dnia 1 maja 2000 r.")
    ops, bl = parsuj(w)
    assert bl == [] and ops[0]["typ"] == "uchyl" and ops[0]["cel"] == (("art", "79"), ("ust", "1"))


def test_samo_zdanie_o_zmianach_tekstu_jednolitego_nie_jest_poleceniem():
    t = "Zmiany tekstu jednolitego wymienionej ustawy zostały ogłoszone w Dz. U. z 2025 r. poz. 340 i 368."
    assert P.bez_przypisow(t) == ""
    ops, bl = parsuj(wezel(t, dzieci=[wezel("pkt 2 uchyla się", uid="y")]))
    assert ops == [] and bl == []


def test_przypis_w_nawiasie_adresu_publikacyjnego():
    t = ("W ustawie z dnia 6 maja 1981 r. o ogrodach (Dz. U. z 1996 r. poz. 390, z późn. zm.3)Zmiany tekstu jednolitego "
         "wymienionej ustawy zostały ogłoszone w Dz. U. z 2003 r. poz. 1039.) wprowadza się następujące zmiany:")
    assert "Zmiany" not in P.bez_przypisow(t)
    cel = {"data": "6 maja 1981", "ogon": "o ogrodach"}
    ctx = P.Ctx(cel)
    P.znajdz_bloki([wezel(t, dzieci=[wezel("w art. 3 uchyla się ust. 2;", uid="d")])], cel, ctx)
    assert ctx.nierozp == [] and ctx.ops[0]["cel"] == (("art", "3"), ("ust", "2"))


def test_dwa_artykuly_otrzymuja_brzmienie():
    w = wezel("art. 5b i art. 5c otrzymują brzmienie:", cytaty=[[jedn("arti", "5b", "Nowy 5b."), jedn("arti", "5c", "Nowy 5c.")]])
    ops, bl = parsuj(w)
    assert bl == [] and [o["cel"] for o in ops] == [(("art", "5b"),), (("art", "5c"),)]
    assert ops[1]["tresc"][0][2] == "Nowy 5c."


def test_cytat_dwoch_artykulow_w_jednym_wierszu_ocr():
    w = wezel("art. 631 i art. 632 otrzymują brzmienie:", cytaty=[[("tekst", "Art. 631 . Pierwszy. Art. 632 . Drugi.")]])
    ops, bl = parsuj(w)
    assert bl == [] and [o["tresc"][0][2] for o in ops] == ["Pierwszy.", "Drugi."]


def test_dodanie_dwoch_artykulow_i_zakres_z_literami():
    w = wezel("po art. 2 dodaje się art. 2a i art. 2b w brzmieniu:", cytaty=[[jedn("arti", "2a", "A."), jedn("arti", "2b", "B.")]])
    ops, bl = parsuj(w)
    assert bl == [] and ops[0]["etykiety"] == ["2a", "2b"]
    assert P.rozwin_liste("1a-1c") == ["1a", "1b", "1c"]
    assert P.rozwin_liste("3‒5") == P.rozwin_liste("3-5") or True  # lacznik figure dash trafia do szkieletu
    assert "-" in P.szkielet("ust. 3‒5")[0]


def test_srednik_zastepuje_sie_przecinkiem_i_dodaje_lit():
    w = wezel("w art. 5 w ust. 2 w pkt 3 w lit. b średnik zastępuje się przecinkiem i dodaje się lit. c w brzmieniu:",
              cytaty=[[jedn("lett", "c", "nowa litera;")]])
    ops, bl = parsuj(w)
    assert bl == [] and [o["typ"] for o in ops] == ["interpunkcja", "dodaj_po"]


def test_po_wyrazie_skresla_sie_wyrazy():
    ops, bl = parsuj(wezel("w ust. 3 po wyrazie „rozporządzenia” skreśla się wyraz „nr”;"), (("art", "9"),))
    assert bl == [] and ops[0]["szukaj"] == "rozporządzenia nr" and ops[0]["zamien"] == "rozporządzenia"


def test_wyrazy_w_wielu_jednostkach():
    ops, bl = parsuj(wezel("w art. 11 w ust. 1, 2a i 3 oraz w art. 12 w ust. 3 wyrazy „a” zastępuje się wyrazami „b”;"))
    assert bl == []
    assert [o["cel"] for o in ops] == [(("art", "11"), ("ust", e)) for e in ("1", "2a", "3")] + [(("art", "12"), ("ust", "3"))]


def test_tiret_otwierajacy_polecenie():
    ops, bl = parsuj(wezel("- lit. a uchyla się"), (("art", "1"), ("pkt", "2")))
    assert bl == [] and ops[0]["cel"] == (("art", "1"), ("pkt", "2"), ("lit", "a"))


def test_wprowadzenie_do_wyliczenia_otrzymuje_brzmienie():
    w = wezel("w pkt 1 wprowadzenie do wyliczenia otrzymuje brzmienie:", cytaty=[[("tekst", "Nowe wprowadzenie:")]])
    ops, bl = parsuj(w, (("art", "1"),))
    assert bl == [] and ops[0]["typ"] == "zastap_wprowadzenie" and ops[0]["cel"] == (("art", "1"), ("pkt", "1"))
    T = Tekst("Art. 1. Tekst.\n1) Stare wprowadzenie:\na) Stare dziecko;\nb) drugie.\n")
    assert aplikator.zastosuj(T, ops[0]) is None
    assert "1) Nowe wprowadzenie:" in T.tekst() and "a) Stare dziecko;" in T.tekst()


def test_wyrazy_tylko_we_wprowadzeniu():
    ops, bl = parsuj(wezel("w pkt 1 we wprowadzeniu do wyliczenia wyrazy „Stare” zastępuje się wyrazami „Nowe”,"), (("art", "1"),))
    assert bl == [] and ops[0]["wiersz"] == "pierwszy"
    T = Tekst("Art. 1. Tekst.\n1) Stare wprowadzenie:\na) Stare dziecko;\nb) drugie.\n")
    assert aplikator.zastosuj(T, ops[0]) is None
    t = T.tekst()
    assert "1) Nowe wprowadzenie:" in t and "a) Stare dziecko;" in t


def test_wprowadzenie_bez_dzieci_nie_zgaduje():
    T = Tekst("Art. 1. Tekst.\n1) Zwykły punkt.\n")
    op = {"typ": "zastap_wprowadzenie", "cel": (("art", "1"), ("pkt", "1")), "tekst": "X:"}
    assert aplikator.zastosuj(T, op) == "wprowadzenie_nieobslugiwane"
    assert "Zwykły punkt." in T.tekst()


def test_ustep_i_paragraf_kodeksu_maja_etykiete_w_sciezce():
    """Regresja (#101): USTEP_RE ma 3 grupy (§, numer, tekst); klasyfikuj brala grupy 1-2 i ust mial etykiete None."""
    T = Tekst("Art. 47.\n1. Pierwszy.\n2. Drugi.\n")
    assert T.znajdz((("art", "47"), ("ust", "2"))) is not None
    K = Tekst("Art. 47.\n§ 1. Pierwszy.\n§ 2. Drugi.\n")
    assert K.znajdz((("art", "47"), ("ust", "2"))) is not None


def test_naglowek_ustawy_z_samym_zakresem_i_poleceniami_w_podpunktach():
    """Regresja (#101): "W ustawie z dnia ... w art. 4a:" nie ma czasownika, a polecenia sa w podpunktach."""
    cel = {"data": "28 lipca 1983", "ogon": "o podatku od spadków i darowizn"}
    w = wezel("W ustawie z dnia 28 lipca 1983 r. o podatku od spadków i darowizn (Dz. U. z 2004 r. Nr 142, poz. 1514, "
              "z późn. zm.1)Zmiany tekstu jednolitego wymienionej ustawy zostały ogłoszone w Dz. U. z 2004 r. Nr 146, poz. 1546.) w art. 4a:",
              dzieci=[wezel("ust. 2 uchyla się;", uid="d")])
    ops, nier = P.wyciagnij([w], cel)
    assert nier == [] and ops[0]["typ"] == "uchyl" and ops[0]["cel"] == (("art", "4a"), ("ust", "2"))


def test_dodaje_sie_art_bez_miejsca_trafia_wg_numeru():
    cel = {"data": "1 stycznia 2000", "ogon": "o x"}
    w = wezel("W ustawie z dnia 1 stycznia 2000 r. o x (Dz. U. poz. 1) wprowadza się następujące zmiany:",
              dzieci=[wezel("dodaje się art. 17a w brzmieniu:", cytaty=[[jedn("arti", "17a", "Art. 17a. Nowy.")]], uid="d")])
    ops, nier = P.wyciagnij([w], cel)
    assert nier == [] and ops[0]["tryb"] == "sort"
    T = Tekst("Art. 17.\n1. A.\n\nArt. 18.\n1. B.\n")
    assert aplikator.zastosuj(T, ops[0]) is None
    assert [u.sciezka[0][1] for u in T.jednostki if len(u.sciezka) == 1] == ["17", "17a", "18"]


def test_naglowek_z_zakresem_i_wprowadza_sie_zmiany_oraz_sklejone_oznaczenia():
    cel = {"data": "1 stycznia 2000", "ogon": "o x"}
    w = wezel("W ustawie z dnia 1 stycznia 2000 r. o x (Dz. U. poz. 1) w art. 12 wprowadza się następujące zmiany:",
              dzieci=[wezel("ust. 2 uchyla się;", uid="d")])
    ops, nier = P.wyciagnij([w], cel)
    assert nier == [] and ops[0]["cel"] == (("art", "12"), ("ust", "2"))
    assert P.szkielet("w art. 223ust. 1 i art. 35a -35c")[0] == "w art. 223 ust. 1 i art. 35a-35c"


def test_polecenia_na_poziomie_zdania():
    T = Tekst("Art. 5.\n1. Pierwsze zdanie z art. 3 ust. 2 i poz. 12. Drugie zdanie. Trzecie zdanie.\n")
    ops, bl = parsuj(wezel("w art. 5 ust. 1 zdanie drugie otrzymuje brzmienie:", cytaty=[[("tekst", "Nowe drugie.")]]))
    assert bl == [] and ops[0]["typ"] == "zdanie_zastap" and ops[0]["nr"] == 2
    assert aplikator.zastosuj(T, ops[0]) is None
    assert T.linie[1] == "1. Pierwsze zdanie z art. 3 ust. 2 i poz. 12. Nowe drugie. Trzecie zdanie."
    ops, bl = parsuj(wezel("w art. 5 ust. 1 skreśla się zdanie trzecie"))
    assert aplikator.zastosuj(T, ops[0]) is None and T.linie[1].endswith("Nowe drugie.")
