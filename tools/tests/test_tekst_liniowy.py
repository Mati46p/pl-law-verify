# -*- coding: utf-8 -*-
"""Wielokrotny handle_data na jednej jednostce daje ten sam tekst co konkatenacja; _po_cytacie -> _ogon (Refs #105)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import parse_act

HTML = ('<div class="unit unit_arti pro-text" id="arti_1">Art. 1. <b>Tekst</b> dalej'
        '<div class="pro-cite-text">cytat pomijany</div> ogon a <i>ogon</i> b</div>')


def test_kawalki_sklejone_w_tekst_i_ogon():
    p = parse_act.Parser()
    p.feed(HTML)
    p.close()
    p.domknij_teksty()
    j = p.jednostki[0]
    assert j["tekst"] == "Art. 1. Tekst dalej"
    assert j["_ogon"] == " ogon a ogon b"
    assert "_tk" not in j and "_ok" not in j


def test_wiele_kawalkow_rowne_konkatenacji():
    p = parse_act.Parser()
    kaw = [str(i) for i in range(5000)]
    p.feed('<div class="unit unit_arti pro-text" id="arti_2">')
    for k in kaw:
        p.handle_data(k)
    p.close()
    p.domknij_teksty()
    assert p.jednostki[0]["tekst"] == "".join(kaw)
