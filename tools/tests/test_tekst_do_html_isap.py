# -*- coding: utf-8 -*-
"""Refs #112: tekst aktualny w stylu ISAP (literalne &nbsp;, etykieta sama w wierszu, przypis sklejony z "Art. N")."""
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
from tekst_do_html import konwertuj  # noqa: E402


def ids(h):
    return re.findall(r'id="([^"]*)"', h)


def test_nbsp_w_naglowku_artykulu():
    t = "\n \n Art.&nbsp;5.\n\n \n Przepis o rzeczy z dnia 17 sierpnia 2015&nbsp;r.\n\n Art.&nbsp;6.\n \n Inny przepis.\n"
    assert ids(konwertuj(t)) == ["arti_5", "arti_6"]
    assert "&nbsp;" not in konwertuj(t)


def test_etykieta_ustepu_punktu_i_litery_sama_w_wierszu():
    t = "Art.&nbsp;3.\n\n 1.\n\n Tresc ustepu:\n\n 1)\n\n punkt pierwszy:\n\n a)\n\n litera a\n\n 2.\n\n Drugi ustep\n"
    assert ids(konwertuj(t)) == [
        "arti_3", "arti_3-para_1", "arti_3-para_1-pint_1", "arti_3-para_1-pint_1-lett_a", "arti_3-para_2"]


def test_przypis_sklejony_z_numerem_artykulu():
    t = ("Art.&nbsp;10.\n Tresc.\n Art.&nbsp;1112)W brzmieniu ustalonym przez art. 1 pkt 5 ustawy.\n Tresc jedenastego.\n"
         "Art.&nbsp;12.\n Tresc.\n Art.&nbsp;12a2)Dodany przez art. 2 ustawy.\n Tresc.\n")
    assert ids(konwertuj(t)) == ["arti_10", "arti_11", "arti_12", "arti_12a"]


def test_markdown_bez_nbsp_bez_zmian():
    t = "### Art. 1.\n\n1.\n\nTresc\n"
    assert ids(konwertuj(t)) == ["arti_1"]
