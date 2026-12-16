import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import fetch_tj as F  # noqa: E402

LISTA = [
    {"type": "Ustawa", "year": 2000, "pos": 5, "references": {"Inf. o tekście jednolitym": [{"id": "DU/2010/9"}, {"id": "DU/2005/3"}]}},
    {"type": "Ustawa", "year": 2001, "pos": 1, "references": {}},
    {"type": "Rozporządzenie", "year": 2002, "pos": 2, "references": {"Inf. o tekście jednolitym": [{"id": "DU/2003/1"}]}},
]


def test_zadania_z_listy():
    assert F.zadania_z_listy(LISTA) == {"DU/2000/5": ["DU/2005/3", "DU/2010/9"]}


def test_sciezka_hist(tmp_path):
    assert F.sciezka_hist(tmp_path, "DU/2000/5", "DU/2005/3", "html") == tmp_path / "2000_5" / "2005_3.html"


def test_pobierz_tj_html_pdf_brak(tmp_path):
    def pob(url):
        return {"/DU/2005/3/text.html": b"<p>tekst</p>", "/DU/2010/9/text.html": b"", "/DU/2010/9/text.pdf": b"%PDF"}.get(url[len(F.API):])
    daty = {"DU/2005/3": "2005-02-01"}
    w = F.pobierz_tj(tmp_path, "DU/2000/5", "DU/2005/3", daty, None, pob)
    assert w == {"tj": "DU/2005/3", "data": "2005-02-01", "plik": "2005_3.html", "format": "html"}
    w = F.pobierz_tj(tmp_path, "DU/2000/5", "DU/2010/9", daty, None, pob)
    assert w["format"] == "pdf" and (tmp_path / "2000_5" / "2010_9.pdf").is_file()
    assert F.pobierz_tj(tmp_path, "DU/2000/5", "DU/2011/1", daty, None, pob)["format"] == "brak"


def test_historia_wznawia_i_kolejka_ocr(tmp_path):
    (tmp_path / "lists").mkdir()
    lp = tmp_path / "lista.json"
    lp.write_text(json.dumps({"DU": LISTA}), encoding="utf-8")
    wywolania = []

    def pob(url):
        wywolania.append(url)
        return b"" if url.endswith("2010/9/text.html") else (b"%PDF" if url.endswith(".pdf") else b"<p>x</p>")
    F.historia(tmp_path, lp, pob)
    n = len(wywolania)
    F.historia(tmp_path, lp, pob)
    assert len(wywolania) == n  # wznowienie nie pobiera ponownie
    idx = json.loads((tmp_path / "html_tj_hist" / "index.json").read_text(encoding="utf-8"))
    assert [w["format"] for w in idx["DU/2000/5"]] == ["html", "pdf"]
    assert json.loads((tmp_path / "html_tj_hist" / "kolejka_ocr.json").read_text(encoding="utf-8")) == ["DU/2000/5:DU/2010/9"]
