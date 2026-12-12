import json
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(KATALOG)
KORZEN = os.path.dirname(TOOLS)
sys.path.insert(0, TOOLS)
import extract_norms  # noqa: E402
import waliduj_normy  # noqa: E402
import kandydaci as z3_check  # noqa: E402

NORMY = os.path.join(KORZEN, "data", "norms")
HTML = os.path.join(KORZEN, "samples", "2024_1061.html")


def wczytaj(*s):
    with open(os.path.join(*s), encoding="utf-8") as f:
        return json.load(f)


class TestZ3Katalog(unittest.TestCase):
    def test_regresja_kc_535_602(self):
        baza = wczytaj(KATALOG, "fixtures", "z3_kc_535_602_baza.json")
        self.assertEqual(z3_check.kandydaci(wczytaj(NORMY, "kc_535_602.json")), baza)

    def test_wynik_identyczny_z_z3_lacznie(self):
        """Silnik w czystym Pythonie daje to samo co dawny przebieg Z3 (results/z3/lacznie.json), wraz z modelami."""
        wszystkie = [n for p in z3_check.pliki_norm(NORMY) for n in wczytaj(p)]
        nowy = z3_check.kandydaci(wszystkie)
        stary = wczytaj(KORZEN, "results", "z3", "lacznie.json")
        self.assertEqual(nowy, stary)
        klasy = [k["klasa"] for k in nowy]
        self.assertEqual(klasy.count("pozorna_wyjatek"), 59)
        self.assertEqual(klasy.count("pozorna_lex_specialis"), 6)
        self.assertNotIn("sprzecznosc", klasy)

    def test_katalog_pomija_slowniki_i_szkice(self):
        nazwy = [os.path.basename(p) for p in z3_check.pliki_norm(NORMY)]
        self.assertIn("kc_535_602.json", nazwy)
        self.assertIn("kc_ksiega3_umowy.json", nazwy)
        self.assertFalse([n for n in nazwy if "slownik" in n or n.startswith("szkic_")])

    def test_plik_to_jedna_pozycja(self):
        p = os.path.join(NORMY, "kc_535_602.json")
        self.assertEqual(z3_check.pliki_norm(p), [p])

    def test_id_unikalne_miedzy_plikami(self):
        ids = [n["id"] for p in z3_check.pliki_norm(NORMY) for n in wczytaj(p)]
        self.assertEqual(len(ids), len(set(ids)))

    def test_walidacja_cytatow_0_odrzucen(self):
        for p in z3_check.pliki_norm(NORMY):
            teksty = extract_norms.teksty_artykulow(waliduj_normy.html_dla_pliku(os.path.basename(p), HTML))
            self.assertEqual(waliduj_normy.waliduj(wczytaj(p), teksty), [], p)

    def test_walidacja_odrzuca_zmyslony_cytat(self):
        teksty = {"art. 1": "Ala ma kota."}
        n = {"id": "x", "przepis": "art. 1 § 1", "cytat": "Ala  ma   psa"}
        self.assertEqual(len(waliduj_normy.waliduj([n], teksty)), 1)
        n["cytat"] = "Ala  ma\n kota"
        self.assertEqual(waliduj_normy.waliduj([n], teksty), [])

    def test_ksiega3_ma_cytaty_i_nowe_kandydaty(self):
        normy = wczytaj(NORMY, "kc_ksiega3_umowy.json")
        self.assertTrue(all(n["cytat"].strip() for n in normy))
        self.assertGreater(len(z3_check.kandydaci(normy)), 0)


if __name__ == "__main__":
    unittest.main()
