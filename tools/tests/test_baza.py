import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
from baza import Baza, normalizuj_eli  # noqa: E402

FIX = pathlib.Path(__file__).resolve().parent / "fixtures" / "baza"


class TestBaza(unittest.TestCase):
    def setUp(self):
        self.b = Baza(FIX)

    def test_normalizacja_eli(self):
        for w in ("DU/1956/57", "DU_1956_57", "1956_57"):
            self.assertEqual(normalizuj_eli(w), "DU/1956/57")

    def test_normalizacja_odrzuca_smieci(self):
        self.assertEqual(normalizuj_eli("DU/1956/57/"), "DU/1956/57")
        self.assertEqual(normalizuj_eli("  /DU/1956/57  "), "DU/1956/57")
        self.assertEqual(normalizuj_eli("x/../../README"), "")
        self.assertEqual(normalizuj_eli(""), "")
        self.assertIsNone(self.b.akt("x/../../README"))
        self.assertIsNone(self.b.przepis("", "art. 3"))
        self.assertEqual(self.b.odeslania("x/../../README"), [])

    def test_akt(self):
        a = self.b.akt("1956_57")
        self.assertEqual(a["tytul"], "Ustawa testowa")
        self.assertEqual(a["liczba_usterek"], 1)
        self.assertTrue(a["dowod"]["link"].endswith("WDU19560110057"))
        self.assertEqual(a["dowod"]["plik_lean"], "PlLaw/Acts/DU_1956_57.lean")
        self.assertIsNone(self.b.akt("DU/2000/1"))

    def test_przepis(self):
        p = self.b.przepis("DU/1956/57", "3")
        self.assertTrue(p["w_grafie"])
        self.assertEqual(len(p["usterki"]), 1)
        self.assertEqual(len(p["odeslania"]), 1)
        self.assertIsNone(self.b.przepis("DU/2000/1", "1"))

    def test_usterki_filtry_i_werdykt(self):
        self.assertEqual(len(self.b.usterki()), 2)
        self.assertEqual(len(self.b.usterki(rodzaj="brak_tekstu")), 1)
        self.assertEqual(len(self.b.usterki(kategoria="zrodlo", eli="DU_1956_57")), 1)
        u = self.b.usterki(eli="DU/1956/57")[0]
        self.assertEqual(u["werdykt"], "błąd parsera")
        self.assertEqual(len(self.b.usterki(limit=1, offset=1)), 1)
        self.assertIsNone(self.b.usterki(eli="DU/1957/1")[0]["dowod"]["plik_lean"])

    def test_sprzecznosci(self):
        self.assertEqual(len(self.b.sprzecznosci(klasa="pozorna")), 1)
        self.assertEqual(len(self.b.sprzecznosci(przepis="558")), 1)
        self.assertEqual(self.b.sprzecznosci(klasa="inna"), [])
        self.assertIn("Strony", self.b.sprzecznosci()[0]["dowod"]["cytat"])

    def test_sprzecznosci_dowod_z_kc(self):
        d = Baza(pathlib.Path(__file__).resolve().parents[2]).sprzecznosci()[0]["dowod"]
        self.assertTrue(d["link"].startswith("https://isap.sejm.gov.pl/"))
        self.assertEqual(d["plik_lean"], "PlLaw/NormsKC.lean")

    def test_odeslania(self):
        o = self.b.odeslania("1956_57")
        self.assertEqual({x["kierunek"] for x in o}, {"wychodzace"})

    def test_szukaj(self):
        self.assertEqual(len(self.b.szukaj("ODSYŁA")), 1)
        self.assertEqual(len(self.b.szukaj("strony")), 1)
        self.assertEqual(self.b.szukaj(""), [])

    def test_brak_plikow(self):
        with tempfile.TemporaryDirectory() as t:
            b = Baza(t)
            self.assertEqual(b.usterki(), [])
            self.assertEqual(b.sprzecznosci(), [])
            self.assertEqual(b.odeslania("1_1"), [])
            self.assertIsNone(b.akt("1_1"))


if __name__ == "__main__":
    unittest.main()
