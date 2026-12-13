import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
from tekst_do_html import konwertuj  # noqa: E402


def test_paragraf_kodeksu_jest_ustepem():
    h = konwertuj("Art. 166.\n\n§ 1. Kto coś robi.\n\n§ 2. Kto robi więcej.\n")
    assert 'id="arti_166-para_1"' in h and 'id="arti_166-para_2"' in h
    assert "§ 2. Kto robi więcej." in h


def test_paragraf_w_wierszu_artykulu():
    h = konwertuj("**Art. 64.** § 1. Pierwszy.\n\n§ 2. Drugi.\n")
    assert 'id="arti_64-para_1"' in h and 'id="arti_64-para_2"' in h
