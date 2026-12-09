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

    def test_nowe_sekcje(self):
        h = report.zbuduj(FIX)
        for s in ("Normy (pilot Z3)", "Sprzeczności (1)", "<details>", "lex specialis", "Jakość danych",
                  "3688", "odeslanie_do_uchylonego", 'id="f-art7_odesl_uchylony"',
                  'href="#f-art7_odesl_uchylony"', "Uczciwość raportu", "błędy HTML w ISAP",
                  "usterek prawa: 2, usterek źródła: 1", "Norma &lt;i&gt;A&lt;/i&gt;",
                  "cel: art. 3 uchylony", "Odsyla do &lt;b&gt;art. 3&lt;/b&gt;"):
            self.assertIn(s, h)
        self.assertNotIn("<i>A</i>", h)
        self.assertNotIn(EM, h)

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
