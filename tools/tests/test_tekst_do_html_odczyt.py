import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
from tekst_do_html import konwertuj  # noqa: E402


def _ids(t):
    return set(re.findall(r'id="([^"]+)"', konwertuj(t)))


def test_sklejone_ustepy_w_wierszu_naglowka():
    ids = _ids("### Art. 25. 1.Informację przekazuje się, o której mowa w ust. 2. Dalej. 2. W przypadkach. 3. W terminie.\n")
    assert {"arti_25-para_1", "arti_25-para_2", "arti_25-para_3"} <= ids


def test_ustep_bez_spacji_tylko_kolejny():
    ids = _ids("Art. 1.\n\n1. A.\n\n2.Pozwolenia.\n\n7.Tekst.\n")
    assert "arti_1-para_2" in ids and "arti_1-para_7" not in ids


def test_numer_artykulu_ze_spacja_i_ocr():
    ids = _ids("### Art. 34.\n\nA.\n\nArt. 3 5. Kary.\n\n### Art. 36.\n")
    assert "arti_35" in ids
    ids = _ids("## Art. 10.\n\nA.\n\n## Art. 1t.\n\nB. Art. i2. 1. Na postanowienia.\n\n## Art. 13.\n")
    assert {"arti_11", "arti_12"} <= ids and "arti_1t" not in ids


def test_numer_obecny_gdzie_indziej_bez_zmian():
    assert "arti_1t" in _ids("## Art. 10.\n\n## Art. 1t.\n\n## Art. 11.\n")
