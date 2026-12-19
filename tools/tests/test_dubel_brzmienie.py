# -*- coding: utf-8 -*-
"""Dubel brzmienia przyszlego (przypis "obowiazuje do wejscia w zycie") wyciszany dokladnie raz na id (Refs #105)."""
import sys
from pathlib import Path
from types import SimpleNamespace

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import parse_act

GL = {"gloss-0:1:": "[W tym brzmieniu] obowiązuje do wejścia w życie zmiany"}


def jed(surowe, gloss=None, nad=None):
    j = {"_surowe": surowe, "id": surowe, "rodzaj": "pkt", "tekst": "1) x", "_nadrzedna": nad}
    if gloss:
        j["_gloss"] = [gloss]
    return j


def usterki(js):
    return [x["id_html"] for x in parse_act.usterki_zrodla(SimpleNamespace(bez_id=[], jednostki=js, glosy=GL), js)
            if x["rodzaj"] == "id_zdublowany"]


def test_trzy_kopie_druga_wyciszona_trzecia_usterka():
    assert usterki([jed("arti_1", "gloss-0:1:"), jed("arti_1"), jed("arti_1")]) == ["arti_1"]


def test_dwie_kopie_z_przypisem_zero_usterek():
    assert usterki([jed("arti_1", "gloss-0:1:"), jed("arti_1")]) == []


def test_dubel_bez_przypisu_to_usterka():
    assert usterki([jed("arti_1"), jed("arti_1")]) == ["arti_1"]


def test_potomek_przodka_z_przypisem_wyciszony_raz():
    a = jed("arti_2", "gloss-0:1:")
    p1 = jed("arti_2-pint_1", nad=a)
    b = jed("arti_2")
    p2 = jed("arti_2-pint_1", nad=b)
    p3 = jed("arti_2-pint_1", nad=b)
    assert usterki([a, p1, b, p2, p3]) == ["arti_2-pint_1"] and usterki([a, p1, b, p2]) == []




def test_href_i_id_przypisu_o_roznej_wielkosci_liter(tmp_path):
    h = ('<div class="unit unit_arti pro-text" id="arti_1">Art. 1. Tresc <a class="gloss-link" href="#GLOSS-0:1:">[1]</a></div>'
         '<div class="unit unit_arti pro-text" id="arti_1">Art. 1. Nowa</div>'
         '<div class="gloss" id="Gloss-0:1:">[W tym brzmieniu] obowiązuje do wejścia w życie zmiany</div>')
    f = tmp_path / "a.html"
    f.write_text(h, encoding="utf-8")
    p = parse_act.Parser()
    p.feed(h)
    p.close()
    assert [x for x in parse_act.usterki_zrodla(p, p.jednostki) if x['rodzaj'] == 'id_zdublowany'] == []
    assert p.jednostki[0]["_gloss"] == ["gloss-0:1:"] and "gloss-0:1:" in p.glosy


def test_lancuch_kilku_zmian_kolejne_brzmienia_wyciszone():
    """1997/602, 2005/202: stare + dwa kolejne brzmienia ("Ze zmiana wprowadzona...") to nie usterka numeracji."""
    GL.update({"gloss-0:2:": "Ze zmianą wprowadzoną przez art. 1 ustawy", "gloss-0:3:": "W brzmieniu ustalonym przez art. 2"})
    assert usterki([jed("arti_1", "gloss-0:1:"), jed("arti_1", "gloss-0:2:"), jed("arti_1", "gloss-0:3:")]) == []
    # trzecia kopia bez przypisu wersji nadal usterka
    assert usterki([jed("arti_1", "gloss-0:1:"), jed("arti_1", "gloss-0:2:"), jed("arti_1")]) == ["arti_1"]


def test_obowiazuje_do_dnia_z_odnosnika():
    GL["gloss-0:4:"] = "W tym brzmieniu obowiązuje do dnia, o którym mowa w odnośniku 11."
    GL["gloss-0:5:"] = "Wejdzie w życie z dniem 1 grudnia 2020 r."
    s = jed("arti_7-para_2", "gloss-0:4:")
    assert parse_act._brzmienie_do_zmiany(SimpleNamespace(glosy=GL), s)
    assert usterki([s, jed("arti_7-para_2", "gloss-0:5:")]) == []


def test_drugi_nienumerowany_zalacznik_obwieszczenia_ma_prefiks():
    """2001/761, 2005/202, 2019/1214: pierwszy nienumerowany "Zalacznik" = tekst aktu, drugi = prawdziwy zalacznik (lokalne id)."""
    def czesc(tytul, jid):
        return (f'<div class="part"><h2 class="part"><span>{tytul}</span></h2>'
                f'<div class="unit unit_pass pro-text" id="{jid}" data-id="{jid}">1. x</div></div>')
    h = czesc("Treść obwieszczenia", "pass_9") + czesc("Załącznik", "pass_1") + czesc("Załącznik", "pass_1")
    p = parse_act.Parser()
    p.feed(h)
    p.close()
    ids = [j["_surowe"] for j in p.jednostki]
    assert ids[1] == "pass_1" and ids[2].startswith("zal_") and ids[2].endswith("pass_1")
    assert not [x for x in parse_act.usterki_zrodla(p, p.jednostki) if x["rodzaj"] == "id_zdublowany"]


def test_trzy_kopie_pod_jednym_przodkiem_z_przypisem_to_usterka():
    GL["gloss-0:2:"] = "Ze zmianą wprowadzoną przez art. 1 ustawy"
    a = jed("arti_2", "gloss-0:1:")
    b = jed("arti_2", "gloss-0:2:")
    k = [a, jed("arti_2-pint_1", nad=a), b, jed("arti_2-pint_1", nad=b), jed("arti_2-pint_1", nad=b)]
    assert usterki(k) == ["arti_2-pint_1"]
