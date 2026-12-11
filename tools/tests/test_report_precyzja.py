import json
import pathlib
import sys
import tempfile
import unittest

KATALOG = pathlib.Path(__file__).resolve().parent
sys.path.insert(0, str(KATALOG.parent))
import report  # noqa: E402

EM = chr(8212)
WERDYKTY = [
    {"rodzaj": "a", "werdykt": "usterka", "stan": "biezacy"},
    {"rodzaj": "a", "werdykt": "usterka pozorna", "stan": "biezacy"},
    {"rodzaj": "a", "werdykt": "błąd parsera", "stan": "biezacy"},
    {"rodzaj": "a", "werdykt": "błąd parsera", "stan": "historyczny"},  # pomijany
    {"rodzaj": "b", "werdykt": "usterka", "stan": "biezacy"},
    {"stem": "x", "werdykt": "błąd parsera"},  # bez rodzaju: pomijany
]
USTERKI = [{"rodzaj": "a"}] * 10 + [{"rodzaj": "b"}] * 4


class TestPrecyzja(unittest.TestCase):
    def test_liczby_per_rodzaj(self):
        w = {r["rodzaj"]: r for r in report.precyzja_per_rodzaj(WERDYKTY, USTERKI)}
        self.assertEqual((w["a"]["populacja"], w["a"]["proba"]), (10, 3))
        self.assertEqual((w["a"]["usterka"], w["a"]["pozorna"], w["a"]["blad_parsera"]), (1, 1, 1))
        self.assertAlmostEqual(w["a"]["precyzja"], 1 / 3)
        self.assertAlmostEqual(w["a"]["precyzja_luzna"], 2 / 3)
        self.assertEqual(w["b"]["precyzja"], 1.0)

    def test_wilson(self):
        self.assertIsNone(report.wilson(0, 0))
        lo, hi = report.wilson(5, 10)
        self.assertTrue(0.23 < lo < 0.24 and 0.76 < hi < 0.77)
        lo, hi = report.wilson(10, 10)
        self.assertEqual(hi, 1.0)

    def test_sekcja_w_raporcie(self):
        with tempfile.TemporaryDirectory() as d:
            k = pathlib.Path(d)
            (k / "werdykty_usterek.json").write_text(json.dumps(WERDYKTY), encoding="utf-8")
            (k / "faults.json").write_text(json.dumps(USTERKI), encoding="utf-8")
            h = report.zbuduj(k)
        for s in ("Precyzja usterek", "Precyzja ścisła", "33% (6-79%)", "67% (21-94%)"):
            self.assertIn(s, h)
        self.assertNotIn(EM, h)

    def test_brak_werdyktow(self):
        with tempfile.TemporaryDirectory() as d:
            h = report.zbuduj(pathlib.Path(d))
        self.assertIn("brak danych (werdykty_usterek.json)", h)


if __name__ == "__main__":
    unittest.main()
