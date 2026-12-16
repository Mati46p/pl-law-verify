"""Luki w numeracji artykulow w generatorze Lean (Refs #53): fixtury HTML -> kod Lean."""
import os
import re
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import gen_lean  # noqa: E402
import rodziny  # noqa: E402


def html(*arty):
    """Minimalny akt: kazdy art. to (id, tekst), np. ("5", "tresc") albo ("5a", "(uchylony)")."""
    cz = []
    for n, t in arty:
        cz.append(f'<div class="unit unit_arti pro-text false" id="arti_{n}" data-id="arti_{n}">'
                  f'<h3><B>Art.&nbsp;{n}.</B></h3><div class="unit-inner">'
                  f'<div data-template="xText" CLASS="pro-text">{t}</div></div></div>')
    return ('<!DOCTYPE HTML><html><body><h1><span class="head-title">Test</span></h1>'
            '<div class="parts"><section id="part_1"><div class="block">' + "".join(cz) +
            "</div></section></div></body></html>")


def gen(tmp_path, *arty):
    p = tmp_path / "a.html"
    p.write_text(html(*arty), encoding="utf-8")
    luki: list = []
    kod, *_ = gen_lean.generuj_pelny(str(p), "DU/2000/1", "Test", None, luki)
    return kod, luki


def pole(kod, nazwa):
    return re.search(rf"^  {nazwa} := \[(.*)\]$", kod, re.M).group(1)


def test_luka_wykryta_i_udowodniona(tmp_path):
    kod, luki = gen(tmp_path, ("1", "a"), ("2", "b"), ("4", "c"))
    assert pole(kod, "artNums") == "1, 2, 4"
    assert pole(kod, "gaps") == "(2, 4)"
    assert [l["przepis"] for l in luki] == ["art. 2"]
    assert "brak art. 3" in luki[0]["cytat"]
    assert "theorem gaps_real" in kod
    assert "∀ g ∈ act.gaps, act.gapAt g" in kod.split("theorem sound_or_faults")[1]


def test_bez_luki_akt_sound(tmp_path):
    kod, luki = gen(tmp_path, ("1", "a"), ("2", "b"), ("3", "c"))
    assert luki == [] and pole(kod, "gaps") == ""
    assert "theorem sound_or_faults : act.sound own faults deadFaults" in kod


def test_art_5a_nie_jest_luka_ani_wypelnieniem(tmp_path):
    # 5a nie wypelnia luki 5..7, a 4, 5, 5a, 6 to ciag bez luki
    kod, luki = gen(tmp_path, ("4", "a"), ("5", "b"), ("5a", "c"), ("7", "d"))
    assert pole(kod, "artNums") == "4, 5, 7" and pole(kod, "gaps") == "(5, 7)"
    kod, luki = gen(tmp_path, ("4", "a"), ("5", "b"), ("5a", "c"), ("6", "d"))
    assert pole(kod, "artNums") == "4, 5, 6" and luki == []


def test_uchylony_nie_jest_luka(tmp_path):
    kod, luki = gen(tmp_path, ("1", "a"), ("2", "(uchylony)"), ("3", "c"))
    assert pole(kod, "artNums") == "1, 2, 3" and luki == []


def test_numeracja_od_wiekszej_niz_1_to_nie_luka(tmp_path):
    kod, luki = gen(tmp_path, ("5", "a"), ("6", "b"))
    assert luki == [] and pole(kod, "gaps") == ""


def test_numeracja_w_czesciach_nie_daje_falszywych_luk(tmp_path):
    # numer wraca do 1: osobna numeracja czesci, luk nie badamy
    kod, luki = gen(tmp_path, ("1", "a"), ("2", "b"), ("1", "c"), ("5", "d"))
    assert luki == [] and pole(kod, "artNums") == ""
    assert "luk nie badamy" in kod


def test_taksonomia():
    assert rodziny.rodzina("luka_numeracji") == "numeracja"


def test_zbiorcze_uchylone_art_3_9_nie_jest_luka(tmp_path):
    # tekst jednolity ISAP zwija uchylone artykuly do jednej jednostki "arti_3-9" (#77): 4..9 nie sa brakiem
    kod, luki = gen(tmp_path, ("1", "a"), ("2", "b"), ("3-9", "(uchylone)"), ("10", "c"))
    assert luki == [] and pole(kod, "gaps") == ""
    assert pole(kod, "artNums") == "1, 2, 3, 4, 5, 6, 7, 8, 9, 10"


def test_prawdziwa_luka_za_zakresem_zostaje(tmp_path):
    kod, luki = gen(tmp_path, ("1", "a"), ("2-4", "(uchylone)"), ("7", "c"))
    assert pole(kod, "gaps") == "(4, 7)"
