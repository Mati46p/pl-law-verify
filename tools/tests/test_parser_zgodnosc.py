import json
import os
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import parse_act  # noqa: E402
import parser_zgodnosc as pz  # noqa: E402
from tree_to_html import tree_do_html  # noqa: E402

FIX = os.path.join(KATALOG, "fixtures", "parser_zgodnosc")


class TestPorownaj(unittest.TestCase):
    def test_biale_znaki_nie_licza_sie(self):
        n = [{"id": "arti_1", "tekst": "Art. 1.  Ustawa wchodzi\nw zycie."}]
        h = [{"id": "arti_1", "tekst": "Art. 1. Ustawa wchodzi w zycie."}]
        w = pz.porownaj(n, h)
        self.assertEqual((w["wspolne_id"], w["zgodne"], w["zgodnosc"]), (1, 1, 1.0))

    def test_roznice_i_pokrycie(self):
        n = [{"id": "arti_1", "tekst": "Art. 1. A"}, {"id": "arti_2", "tekst": "Art. 2. Ala ma kota"},
             {"id": "arti_3", "tekst": "Art. 3. X"}]
        h = [{"id": "arti_1", "tekst": "Art. 1. A"}, {"id": "arti_2", "tekst": "Art. 2. Ala ma psa"}]
        w = pz.porownaj(n, h)
        self.assertEqual(w["wspolne_id"], 2)
        self.assertEqual(w["zgodnosc"], 0.5)
        self.assertAlmostEqual(w["pokrycie_id"], 0.6667, places=3)
        self.assertEqual([x["id"] for x in w["najgorsze"]], ["arti_2"])

    def test_naglowki_poza_adresem_i_zgodnosc_luzna(self):
        n = [{"id": "chpt_1-arti_1", "tekst": "Art. 1. A - B"}]
        h = [{"id": "arti_1", "tekst": "Art. 1. A – B"}]
        w = pz.porownaj(n, h)
        self.assertEqual((w["wspolne_id"], w["zgodnosc"], w["zgodnosc_luzna"]), (1, 0.0, 1.0))
        self.assertEqual(w["najgorsze"], [])

    def test_pusty_wspolny_zbior(self):
        w = pz.porownaj([{"id": "a", "tekst": "x"}], [{"id": "b", "tekst": "x"}])
        self.assertIsNone(w["zgodnosc"])


class TestFixture(unittest.TestCase):
    def test_html_vs_drzewo(self):
        with open(os.path.join(FIX, "drzewo.json"), encoding="utf-8") as f:
            drzewo = json.load(f)
        with tempfile.TemporaryDirectory() as tmp:
            p = os.path.join(tmp, "hf.html")
            with open(p, "w", encoding="utf-8") as f:
                f.write(tree_do_html(drzewo))
            hf = parse_act.parsuj(p)["jednostki"]
        nasze = parse_act.parsuj(os.path.join(FIX, "akt.html"))["jednostki"]
        w = pz.porownaj(nasze, hf)
        self.assertEqual(w["wspolne_id"], 3)
        self.assertEqual(w["zgodne"], 2)
        self.assertEqual(w["zgodne_luzno"], 2)
        self.assertEqual(w["najgorsze"][0]["id"], "arti_2")


if __name__ == "__main__":
    unittest.main()
