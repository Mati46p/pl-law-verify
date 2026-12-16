"""pobierz_api: HTML przed PDF, 404 = brak_w_eli (Refs #103)."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import pobierz  # noqa: E402


def test_html_potem_pdf_i_brak(tmp_path, monkeypatch):
    monkeypatch.setattr(pobierz, "DANE", tmp_path)
    monkeypatch.setattr(pobierz, "KATALOGI", [tmp_path / "html", tmp_path / "nowele_html"])
    monkeypatch.setattr(pobierz, "CACHE", tmp_path / "nowele_html")
    monkeypatch.setattr(pobierz, "PDF_U", tmp_path / "pdf_u")

    def get(url):
        if url.endswith("/1/1"):
            return 200, json.dumps({"textHTML": True, "textPDF": True}).encode()
        if url.endswith("/1/2"):
            return 200, json.dumps({"textHTML": False, "textPDF": True}).encode()
        if url.endswith("/1/3"):
            return 404, b""
        return 200, b"tresc"

    monkeypatch.setattr(pobierz, "_get", get)
    assert pobierz.pobierz_api("1_1") == "html"
    assert (tmp_path / "nowele_html" / "1_1.html").read_bytes() == b"tresc"
    assert pobierz.pobierz_api("1_2") == "pdf"
    assert (tmp_path / "pdf_u" / "1_2.pdf").is_file()
    assert pobierz.pobierz_api("1_3") == "brak_w_eli"
