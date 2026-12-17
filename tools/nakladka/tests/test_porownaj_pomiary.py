import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
import porownaj_pomiary as P  # noqa: E402


def para(a, b, zg, nowele=("n1",), jed=10, klasy=None):
    return {"tj_a": a, "tj_b": b, "zgodnosc": zg, "nowele": list(nowele), "jednostek": jed, "klasy": klasy or {}}


def test_porownanie_i_przyczyny():
    przed = {("a", "b"): para("a", "b", 1.0), ("c", "d"): para("c", "d", 0.9), ("e", "f"): para("e", "f", 0.9),
             ("g", "h"): para("g", "h", 0.9, klasy={"rozna:tylko_interpunkcja": 1})}
    po = {("a", "b"): para("a", "b", 0.8, nowele=("n1", "n2")), ("c", "d"): para("c", "d", 0.7, jed=12),
          ("e", "f"): para("e", "f", 0.95), ("g", "h"): para("g", "h", 0.5, klasy={"rozna:tylko_interpunkcja": 3}),
          ("x", "y"): para("x", "y", 1.0)}
    w = P.porownaj(przed, po)
    assert w["a_wspolne"]["spadki_wg_przyczyny"] == {"nowa_nowela": 1, "scalone": 1, "normalizacja": 1}
    assert w["b_nowe"] == {"pary": 1, "srednia": 1.0, "pary_100": 1}
    assert w["a_wspolne"]["przed"]["pary_100"] == 1 and w["a_wspolne"]["po"]["pary_100"] == 0
    assert w["c_wszystkie"]["po"]["pary"] == 5
    assert w["a_wspolne"]["top_spadki"][0]["przyczyna"] == "normalizacja"


def test_klasy():
    assert P.klasy({"x": 2}, {"x": 1, "y": 5}) == {"y": [0, 5], "x": [2, 1]}
