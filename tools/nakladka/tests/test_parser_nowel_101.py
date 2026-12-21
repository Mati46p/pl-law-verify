"""Listy tiret w nowelach (ul xEnum) i dlugie litery numeru artykulu (Refs #101)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import eli  # noqa: E402
from jednostki import Tekst  # noqa: E402

HTML = """<div class="unit unit_arti" id="arti_1"><h3>Art. 1.</h3><div class="unit-inner">
<div data-template="xText" class="pro-text">W ustawie w art. 22:</div>
<div class="unit unit_lett" id="arti_1-lett_a"><h3>a)</h3><div class="unit-inner">
<div data-template="xText" class="pro-text">w ust. 1:</div>
<ul data-template="xEnum" class="enum pro-text">
<li><DIV CLASS="pro-text">&nbsp;&nbsp;-&nbsp;&nbsp;</DIV><DIV CLASS="pro-text"><div CLASS="pro-text">
<div data-template="xText" class="pro-text">pkt 1 otrzymuje brzmienie:</div>
<DIV CLASS="cite-box pro-rplc-text"><DIV class="qmark-opn">x</DIV><DIV class="cite-body">
<div class="unit unit_pint" id="arti_1-lett_a-pint_1"><h3>1)</h3><div class="unit-inner"><div data-template="xText" class="pro-rplc-text">nowy tekst;</div></div></div>
</DIV></DIV></div></DIV></li>
<li><DIV CLASS="pro-text">&nbsp;-&nbsp;</DIV><DIV CLASS="pro-text"><div data-template="xText" class="pro-text">pkt 2 uchyla się;</div></DIV></li>
</ul></div></div></div></div>"""


def test_tiret_z_listy_xenum_trafia_do_dzieci():
    lit = eli.parsuj(HTML)[0]["dzieci"][0]
    assert lit["tekst"] == "w ust. 1:"
    t = lit["dzieci"]
    assert [x["rodzaj"] for x in t] == ["tire", "tire"]
    assert t[0]["tekst"] == "pkt 1 otrzymuje brzmienie:"  # bez znacznika '-'
    assert len(t[0]["cytaty"]) == 1
    assert t[1]["tekst"] == "pkt 2 uchyla się;" and t[1]["id"].endswith("tire_2")


def test_numer_artykulu_z_dluga_litera():
    T = Tekst("Art. 15zzzzl. Tresc.\nArt. 15zzzzm. Inna.\n")
    assert [u.sciezka for u in T.jednostki] == [(("art", "15zzzzl"),), (("art", "15zzzzm"),)]
