"""pdf_tekst: szukanie PDF w kilku katalogach i lista nowel bez zrodla (Refs #103)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import pdf_tekst as pt  # noqa: E402


def test_znajdz_pdf_w_pdf_u(tmp_path, monkeypatch):
    (tmp_path / "pdf_u").mkdir()
    (tmp_path / "pdf_u" / "2001_5.pdf").write_bytes(b"x")
    monkeypatch.setattr(pt, "DANE", tmp_path)
    assert pt.znajdz_pdf("2001_5") == tmp_path / "pdf_u" / "2001_5.pdf"
    assert pt.znajdz_pdf("2001_6") is None


def test_akty_z_wad_format():
    k = pt.akty_z_wad()
    assert k and all("_" in x and "/" not in x for x in k)
