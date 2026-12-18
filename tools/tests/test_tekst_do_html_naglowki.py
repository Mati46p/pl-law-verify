# -*- coding: utf-8 -*-
"""Naglowki markdown '### Art. N.' i niedomkniety cudzyslow w obwieszczeniu (DU/2024/858, Refs #105)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
from tekst_do_html import konwertuj

WYCINEK = """# Ustawa

2\. Podany w zalaczniku tekst nie obejmuje:

1\) art. 57–74 ustawy

„Art. 57. W ustawie z dnia 17 listopada 1964 r. (Dz. U. poz. 1550) w art. 833:

1\) skresla sie wyrazy „rodzinny kapital”, a takze

### Art. 58.

W ustawie z dnia 17 czerwca 1966 r. wprowadza sie zmiany:

1\) w art. 10 w § 4:

### Art. 59.

1\. Tresc ustepu.
"""


def test_naglowek_art_po_niedomknietym_cudzyslowie():
    h = konwertuj(WYCINEK)
    assert 'id="arti_58"' in h
    assert 'id="arti_59"' in h
    assert 'id="arti_59-para_1"' in h
    assert 'id="arti_57"' not in h  # art. 57 to cytat obwieszczenia


def test_wewnetrzny_naglowek_w_cytacie_nowelizacji_zostaje_cytatem():
    t = """# Ustawa

## Art. 12.

W ustawie wprowadza sie zmiany:

„Art. 1. Tresc nowego artykulu:

### Art. 5.

Tresc cytowana.”.

## Art. 13.

Inna tresc.
"""
    h = konwertuj(t)
    assert 'id="arti_12"' in h and 'id="arti_13"' in h
    assert 'id="arti_5"' not in h
    assert "Tresc cytowana" in h.split('id="arti_13"')[0]


def test_naglowek_z_litera_po_tym_samym_numerze_resetuje_cytat():
    t = """# Ustawa

## Art. 57.

Tresc: „niedomkniety

### Art. 57a.

Tresc nowa.
"""
    assert 'id="arti_57a"' in konwertuj(t)


def test_naglowek_z_litera_po_wyzszym_numerze_resetuje_cytat():
    t = "# Ustawa\n\n### Art. 68.\n\nTresc: „niedomkniety\n\n### Art. 63c.\n\nTresc nowa.\n"
    assert 'id="arti_63c"' in konwertuj(t)
