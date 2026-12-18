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
