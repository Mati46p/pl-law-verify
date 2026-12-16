"""Testy silnika nakladki, etap 2 (Refs #103, kontynuacja #101): zrodla tekstu noweli, duble id w t.j., polecenia z interpunkcja,
oznaczenie tresci artykulu z podpunktami. Fragmenty odwzorowuja realne konstrukcje ELI (t.j. DU/2001/18 w wersji DU/2019/1792:
jednostka pint_15 wystepuje dwa razy, pierwsze wystapienie ma przypis "W tym brzmieniu obowiazuje do wejscia w zycie zmiany").
"""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import eli  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402

TJ_Z_DUBLEM = """<html><body>
<div class="unit unit_arti pro-text false" id="chpt_1-arti_3" data-id="arti_3"><h3>Art. 3.</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">Ilekroc w ustawie jest mowa o:</div>
<div class="unit unit_pint pro-text false" id="chpt_1-arti_3-pint_15" data-id="pint_15"><h3>15)</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">narazenie - proces, w ktorym organizm podlega dzialaniu promieniowania;</div></div></div>
<div class="unit unit_pint pro-text false" id="chpt_1-arti_3-pint_15" data-id="pint_15"><h3>15)</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">narazenie - proces, w ktorym organizm podlega napromienieniu:</div>
<div class="unit unit_lett pro-text false" id="chpt_1-arti_3-pint_15-lett_a" data-id="lett_a"><h3>a)</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">wersja przyszla;</div></div></div></div></div>
<div class="unit unit_pint pro-text false" id="chpt_1-arti_3-pint_16" data-id="pint_16"><h3>16)</h3><div class="unit-inner">
<div data-template="xText" CLASS="pro-text">narazenie wyjatkowe - inne;</div></div></div>
</div></div></body></html>"""


def test_dubel_id_czyta_wersje_obowiazujaca():
    arts = eli.parsuj(TJ_Z_DUBLEM)
    assert eli._id_dubli(arts)["chpt_1-arti_3-pint_15"] == 2
    linie = eli.do_linii(arts).split("\n")
    assert "15) narazenie - proces, w ktorym organizm podlega dzialaniu promieniowania;" in linie
    assert not any("napromienieniu" in w or "wersja przyszla" in w for w in linie)  # drugie wystapienie z poddrzewem pominiete
    assert "16) narazenie wyjatkowe - inne;" in linie
    # bez dedupu (stare zachowanie) dubel dokleja sie do poprzedniej jednostki
    assert any("napromienieniu" in w for w in eli.do_linii(arts, bez_dubli=False).split("\n"))


def test_tekst_z_dublem_ma_komplet_jednostek_bez_scalania():
    T = Tekst(eli.do_linii(eli.parsuj(TJ_Z_DUBLEM)))
    pkt15 = T.znajdz((("art", "3"), ("pkt", "15")))
    assert "napromienieniu" not in T.tekst_calosci(pkt15)
    assert T.znajdz((("art", "3"), ("pkt", "16"))) is not None


def _ops(tekst):
    ctx = P.Ctx({})
    st = P._segment(tekst, [], (), {"id": "x", "tekst": "", "dzieci": [], "cytaty": []}, ctx)
    return st, [(o["typ"], o["cel"]) for o in ctx.ops]


def test_interpunkcja_i_skreslenie_kolejnego_punktu():
    # realne polecenia z nowel (np. DU/2021/1641): "w pkt 2 przecinek zastepuje sie kropka oraz skresla sie pkt 3"
    st, ops = _ops("w art. 3 w ust. 1 w pkt 2 przecinek zastępuje się kropką oraz skreśla się pkt 3")
    assert st == ("ok", None)
    assert ops == [("interpunkcja", (("art", "3"), ("ust", "1"), ("pkt", "2"))),
                   ("usun", (("art", "3"), ("ust", "1"), ("pkt", "3")))]


def test_interpunkcja_z_kropka_na_koncu_i_uchyleniem():
    st, ops = _ops("w art. 5 w ust. 1 w pkt 4 kropkę na końcu zastępuje się przecinkiem i uchyla się pkt 5")
    assert st == ("ok", None)
    assert [o[0] for o in ops] == ["interpunkcja", "uchyl"]
    assert ops[1][1][-1] == ("pkt", "5")


def test_oznaczenie_tresci_artykulu_z_podpunktami():
    # art. 60 ustawy o srodkach ochrony roslin (DU/2013/455): tresc z pkt staje sie ust. 1, pkt zostaja pod nim
    T = Tekst("Art. 60. Podmiot jest obowiazany:\n1) udostepniac dokumenty;\n2) zglaszac zmiany.\nArt. 61. Inny.\n")
    assert aplikator.zastosuj(T, {"typ": "oznacz_tresc", "cel": (("art", "60"),), "nowe": "ust", "etykieta": "1"}) is None
    assert T.znajdz((("art", "60"), ("ust", "1"), ("pkt", "2"))) is not None
    assert T.znajdz((("art", "60"), ("pkt", "1"))) is None


def test_oznaczenie_tresci_nie_rusza_artykulu_z_ustepami():
    T = Tekst("Art. 7. 1. Pierwszy.\n2. Drugi.\n")
    assert aplikator.zastosuj(T, {"typ": "oznacz_tresc", "cel": (("art", "7"),), "nowe": "ust", "etykieta": "1"}) == "oznaczenie_nieobslugiwane"


def test_zrodlo_noweli_kolejnosc_html_pdf_ocr(tmp_path, monkeypatch):
    sys.path.insert(0, str(AQ.parent))
    import weryfikacja_nakladki as W
    import ocr_nowela
    kat = tmp_path / "ocr_uklad"
    (kat / "2001_5").mkdir(parents=True)
    (kat / "2001_5" / "p-1.txt").write_text("USTAWA\nz dnia 1 stycznia 2001 r.\nArt. 1. W ustawie skreśla się art. 2.\nPrezydent Rzeczypospolitej Polskiej:\n", encoding="utf-8")
    (tmp_path / "pdf_tekst").mkdir()
    (tmp_path / "pdf_tekst" / "2002_7.txt").write_text("USTAWA\nArt. 1. Tekst.\nPrezydent Rzeczypospolitej Polskiej:\n", encoding="utf-8")
    monkeypatch.setattr(ocr_nowela, "KAT", kat)
    monkeypatch.setattr(W, "sciezka", lambda z: None)
    assert W.zrodlo_noweli("DU/2002/7")[2] == "pdf_tekst"
    assert W.zrodlo_noweli("DU/2001/5")[2] == "ocr"
    assert W.zrodlo_noweli("DU/2003/9")[2] is None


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
