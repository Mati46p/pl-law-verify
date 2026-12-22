"""Testy poprawek przeniesionych z feat/silnik-zgodnosc-2 (Refs #103, #101): przypisy redakcyjne ELI w srodku zdania, sasiednia
kursywa, "Dz. Urz." bez granicy zdania, "(uchylona)" dla lit., "kropke na koncu zastepuje sie". Fragmenty z realnych aktow ELI.
"""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import eli  # noqa: E402
import polecenia as P  # noqa: E402
import weryfikacja_nakladki as W  # noqa: E402
from jednostki import Tekst  # noqa: E402


def _ops(tekst):
    ctx = P.Ctx({})
    st = P._segment(tekst, [], (), {"id": "x", "tekst": "", "dzieci": [], "cytaty": []}, ctx)
    return st, [(o["typ"], o["cel"]) for o in ctx.ops]


def test_interpunkcja_z_kropka_na_koncu_i_uchyleniem():
    st, ops = _ops("w art. 5 w ust. 1 w pkt 4 kropkę na końcu zastępuje się przecinkiem i uchyla się pkt 5")
    assert st == ("ok", None)
    assert [o[0] for o in ops] == ["interpunkcja", "uchyl"]
    assert ops[1][1][-1] == ("pkt", "5")


def test_uchylenie_lit_w_rodzaju_zenskim():
    # t.j. ELI: "c) (uchylona)", ale "3) (uchylony)" (DU/2001/18, art. 3 pkt 41 lit. c)
    T = Tekst("Art. 1.\n1. Wstep:\n1) a:\na) x;\nb) y;\n2) z.\n")
    assert aplikator.zastosuj(T, {"typ": "uchyl", "cel": (("art", "1"), ("ust", "1"), ("pkt", "1"), ("lit", "b"))}) is None
    assert aplikator.zastosuj(T, {"typ": "uchyl", "cel": (("art", "1"), ("ust", "1"), ("pkt", "2"))}) is None
    t = T.tekst()
    assert "b) (uchylona)" in t and "2) (uchylony)" in t


TJ_Z_PRZYPISEM = """<html><body>
<div class="unit unit_arti pro-text false" id="arti_9" data-id="arti_9"><h3>Art. 9.</h3><div class="unit-inner">
<div class="unit unit_para pro-text false" id="arti_9-para_1" data-id="para_1"><h3>1.</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">Kwota wynosi 10 zł<A class="gloss-link tooltip" href="#gloss-0:7:"><sup>7)</sup><span class="tooltip-text"><span class="pro-gloss-inner">Zmiana wymieniona w odnośniku 6 weszła w życie.</span></span></A> miesięcznie.</div>
</div></div></div></div></body></html>"""


def test_przypis_gloss_link_nie_jest_trescia_przepisu():
    # t.j. ELI wkleja tekst przypisu w srodek zdania; parse_act.py pomija ten element, silnik nakladki tez
    linie = eli.do_linii(eli.parsuj(TJ_Z_PRZYPISEM)).split("\n")
    assert "1. Kwota wynosi 10 zł miesięcznie." in linie


def test_zdania_nie_dziela_adresu_dz_urz_ue():
    # DU/2007/427 art. 24 ust. 2: "(Dz. Urz. UE L 227 z 31.07.2014, str. 69, z pozn. zm.)" nie jest granica zdania
    t = ("Wniosek, o ktorym mowa w rozporzadzeniu (Dz. Urz. UE L 227 z 31.07.2014, str. 69, z pozn. zm.), sklada sie na formularzu. "
         "Wlasciwym organem jest kierownik.")
    zd = aplikator.zdania(t)
    assert len(zd) == 2 and zd[1].startswith("Wlasciwym")


def test_sasiednie_kursywy_w_tj_maja_spacje_ale_laczniki_nie():
    # DU/1974/117 w wersji DU/2022/2287: <I>I grupy</I><I>inwalidow </I>; w wersji DU/2020/1790 "13-18" z <I>13</I>-18 zostaje zlaczone
    html = ('<div class="unit unit_arti" id="arti_1"><h3>Art. 1.</h3><div class="unit-inner"><div data-template="xText" CLASS="pro-text">'
            'z tytulu do <I CLASS="i">I grupy</I><I CLASS="i">inwalidow </I>przysluguje; art. <I CLASS="i">13</I>-18.</div></div></div>')
    linie = eli.do_linii(eli.parsuj(html)).split("\n")
    assert linie[0] == "Art. 1. z tytulu do I grupy inwalidow przysluguje; art. 13-18."


def test_przypis_przed_interpunkcja_nie_zostawia_odstepu():
    # DU/1997: "(..., z pozn. zm.<A class="gloss-link">2)...</A>)" i przypis na koncu "(skreslony)"
    e = eli._P()
    e.feed('<p>z pozn. zm.<a class="gloss-link tooltip"><sup>2)</sup>Zmiany ustawy</a>), <b>(skreslony)</b><a class="gloss-link">1)</a></p>')
    assert eli.spacja(eli.plaski(e.st[0])) == "z pozn. zm.), (skreslony)"


def test_wynik_miernika_nie_zalezy_od_liczby_procesow(monkeypatch):
    monkeypatch.setattr(W, "_wczytaj_wspolne", lambda *_: None)
    monkeypatch.setattr(W, "policz_akt", lambda a: (a, [], False))
    assert [x[0] for x in W.policz(["DU/2001/2", "DU/1999/1"], 1, False)] == ["DU/2001/2", "DU/1999/1"]


def test_zmiana_wprowadzenia_nie_kasuje_czesci_wspolnej():
    # DU/2018/947 art. 1 ust. 5 -> DU/2019/1384: nowela zmienia tylko wprowadzenie, "- majac na wzgledzie" zostaje
    T = Tekst("Art. 1.\n5. Minister okresli: - majac na wzgledzie zadania.\n1) zakres,\n2) organizacje\n")
    op = {"typ": "zastap_wprowadzenie", "cel": (("art", "1"), ("ust", "5")), "tekst": "Minister nauki okresli:"}
    assert aplikator.zastosuj(T, op) is None
    assert "5. Minister nauki okresli: - majac na wzgledzie zadania." in T.tekst()
    assert aplikator.koncowka_wspolna("w tym: a: b:") == "" and aplikator.koncowka_wspolna("Bez wyliczenia.") == ""
    # przeglad: tresc po dwukropku bez myslnika i drugie wprowadzenie nie sa czescia wspolna
    assert aplikator.koncowka_wspolna("Organ wydaje zgode: w przypadkach okreslonych, chyba ze zachodza") == ""
    assert aplikator.koncowka_wspolna("Okreslenia: - bank oznacza:") == ""


def _wz(rodzaj, ident, etykieta, tekst="", dzieci=()):
    return {"id": ident, "rodzaj": rodzaj, "etykieta": etykieta, "tekst": tekst, "dzieci": list(dzieci)}


def test_dubel_w_jednym_artykule_nie_wylacza_pomijania_w_innych():
    # DU/2020/1228: art. 168 traci jednostke przy pomijaniu, a art. 13 i 157 maja zwykle duble wersji czasowych
    a1 = _wz("arti", "arti_1", "1", "", [_wz("para", "p1", "1", "Raz."), _wz("para", "p1", "1", "Wersja przyszla.")])
    a2 = _wz("arti", "arti_2", "2", "", [_wz("para", "q1", "1", "Raz."), _wz("para", "q1", "1", "Dwa. 2. Trzy.")])
    t = eli.do_linii([a1, a2])
    assert "Wersja przyszla" not in t and "Raz." in t
    assert {u.sciezka for u in Tekst(t).jednostki} == {u.sciezka for u in Tekst(eli.do_linii([a2])).jednostki} | {
        (("art", "1"),), (("art", "1"), ("ust", "1"))}
