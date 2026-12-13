import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import gen_cycles_lean  # noqa: E402
import graph_all  # noqa: E402


class TestGrafAll(unittest.TestCase):
    def setUp(self):
        self.g = graph_all.graf(*maly_dane())

    def test_wezly_i_krawedzie(self):
        ids = {n["id"] for n in self.g["nodes"]}
        self.assertIn("DU/2000/1#art_4", ids)
        kr = {(e["src"], e["dst"], e["typ"]) for e in self.g["edges"]}
        self.assertIn(("DU/2000/1#art_1", "DU/2000/1#art_2", "odeslanie"), kr)
        self.assertIn(("DU/2000/1#art_3", "DU/2002/3", "odeslanie_zewn"), kr)
        self.assertIn(("DU/2001/2", "DU/2000/1", "zmienia"), kr)
        self.assertNotIn("DU/2000/1#art_99", ids)
        self.assertEqual(sum(1 for e in self.g["edges"] if e["typ"] == "zmienia"), 1)  # dedup + TK pominiete

    def test_petle_huby_sieroty(self):
        self.assertEqual(self.g["cycles"], [["DU/2000/1#art_1", "DU/2000/1#art_2"]])
        self.assertEqual(self.g["orphans"], {"liczba": 1, "przyklady": ["DU/2000/1#art_4"]})
        self.assertEqual(self.g["hubs"][0], {"id": "DU/2000/1", "in_degree": 1})

    def test_deterministyczny(self):
        self.assertEqual(self.g, graph_all.graf(*maly_dane()))

    def test_lean_generator(self):
        src = gen_cycles_lean.lean(self.g)
        self.assertIn("theorem cykle_odeslania : PlLaw.allHaveCycle odeslania = true := by decide +kernel", src)
        self.assertIn("noncomputable def odeslania_1 : List (Nat × Nat) := [(0, 1), (1, 0)]", src)
        self.assertNotIn("theorem cycle_", src)
        self.assertNotIn("sorry", src)


def maly_dane():
    akty = {
        "DU/2000/1": {"tytul": "A", "references": {"Akty zmieniaj�ce": [{"id": "DU/2001/2"}]}},
        "DU/2001/2": {"tytul": "B", "references": {"Akty zmienione": [{"id": "DU/2000/1"}]}},
        "DU/2002/3": {"tytul": "C", "references": {"Orzeczenie TK": [{"id": "DU/2000/1"}]}},
    }
    j = lambda i: {"id": i, "rodzaj": "art", "tekst": ""}  # noqa: E731
    teksty = {"DU/2000/1": {
        "jednostki": [j("arti_1"), j("arti_2"), j("arti_3"), j("arti_4")],
        "odeslania": [{"z": "arti_1", "art": "2"}, {"z": "arti_2", "art": "1"},
                      {"z": "arti_2-para_1", "art": "3"}, {"z": "arti_1", "art": "99"}],
        "linki": [{"z": "arti_3", "do": "DU/2002/3"}],
    }}
    return akty, teksty


if __name__ == "__main__":
    unittest.main()
