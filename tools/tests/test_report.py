import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import report  # noqa: E402

FIX = pathlib.Path(__file__).resolve().parent / "fixtures"
EM = chr(8212)


class TestReport(unittest.TestCase):
    def test_sekcje_i_escapowanie(self):
        h = report.zbuduj(FIX)
        for s in ("Liczby", "Usterki prawa", "Usterki źródła", "Odesłania między ustawami",
                  "Graf odesłań", "Metadane przebiegu", "abc1234", "art5_ust2_sprzeczny", "764^9"):
            self.assertIn(s, h)
        self.assertNotIn("<script>alert", h)
        self.assertIn("&lt;script&gt;alert(1)&lt;/script&gt;", h)
        self.assertNotIn('href="javascript:', h)
        self.assertNotIn(EM, h)
        self.assertNotIn("http://cdn", h)

    def test_brak_danych(self):
        with tempfile.TemporaryDirectory() as d:
            h = report.zbuduj(pathlib.Path(d))
        self.assertIn("brak danych", h)
        self.assertIn("Metadane przebiegu", h)

    def test_zapis_pliku(self):
        with tempfile.TemporaryDirectory() as d:
            out = pathlib.Path(d) / "r.html"
            out.write_text(report.zbuduj(FIX), encoding="utf-8")
            self.assertTrue(out.stat().st_size > 1000)


if __name__ == "__main__":
    unittest.main()
