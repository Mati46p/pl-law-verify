import json
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(KATALOG)
KORZEN = os.path.dirname(TOOLS)
sys.path.insert(0, TOOLS)
import extract_norms  # noqa: E402
import gen_norms_lean  # noqa: E402
import probka_norm  # noqa: E402
import z3_check  # noqa: E402

HTML = os.path.join(KORZEN, "samples", "2024_1061.html")
MODALNOSCI = {"obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"}
PEWNOSC = {"wysoka", "srednia", "niska"}


def n(id_, pod, mod, czyn, war=(), wyj=()):
    return {"id": id_, "przepis": id_, "cytat": id_, "podmiot": pod, "modalnosc": mod, "czynnosc": czyn,
            "warunki": list(war), "wyjatki_od": list(wyj), "pewnosc": "wysoka", "uwagi": ""}


def wczytaj(*segmenty):
    with open(os.path.join(KORZEN, *segmenty), encoding="utf-8") as f:
        return json.load(f)


class TestNormyKC(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        cls.jed = extract_norms.jednostki_zakresu(HTML)
        cls.normy, cls.slownik = extract_norms.zloz(cls.jed)

    def test_schemat(self):
        for x in self.normy:
            self.assertEqual(set(x), {"id", "przepis", "cytat", "podmiot", "modalnosc", "czynnosc", "warunki",
                                      "wyjatki_od", "pewnosc", "uwagi"})
            self.assertIn(x["modalnosc"], MODALNOSCI)
            self.assertIn(x["pewnosc"], PEWNOSC)
            self.assertRegex(x["czynnosc"], r"^[a-z0-9_]+$")
            for w in x["warunki"]:
                self.assertRegex(w, r"^[a-z0-9_]+$")

    def test_cytat_to_fragment_jednostki(self):
        for x in self.normy:
            self.assertIn(" ".join(x["cytat"].split()), " ".join(self.jed[x["przepis"]].split()), x["id"])

    def test_indeksy_gorne_w_zakresie(self):
        przepisy = {x["przepis"].split(" §")[0].split(" pkt")[0] for x in self.normy}
        for art in ("art. 543^1", "art. 556^1", "art. 577^3"):
            self.assertIn(art, przepisy)

    def test_wyjatki_wskazuja_istniejace_normy(self):
        ids = {x["id"] for x in self.normy}
        for x in self.normy:
            self.assertTrue(set(x["wyjatki_od"]) <= ids, x["id"])

    def test_slownik_pokrywa_identyfikatory(self):
        for x in self.normy:
            self.assertIn(x["czynnosc"], self.slownik["czynnosci"])
            for w in x["warunki"]:
                self.assertIn(w[5:] if w.startswith("brak_") else w, self.slownik["warunki"])

    def test_pokrycie_szkicu(self):
        pokryte = {x["przepis"] for x in self.normy}
        brak = [s["przepis"] for s in extract_norms.szkic(self.jed) if s["przepis"] not in pokryte]
        self.assertEqual(sorted(brak), ["art. 549", "art. 577^1 § 2"])  # same wprowadzenia do punktow

    def test_pliki_zgodne_z_zrodlem(self):
        self.assertEqual(wczytaj("data", "norms", "kc_535_602.json"), self.normy)

    def test_probka_deterministyczna(self):
        t = probka_norm.tabela(self.normy)
        self.assertEqual(t, probka_norm.tabela(self.normy))
        self.assertEqual(sum(1 for l in t.splitlines() if l.startswith("| kc-")), 50)


class TestZ3(unittest.TestCase):
    def test_para_obowiazek_zakaz(self):
        w = z3_check.kandydaci([n("a", "s", "obowiazek", "c", ["x"]), n("b", "s", "zakaz", "c", ["y"])])
        self.assertEqual(len(w), 1)
        self.assertTrue(w[0]["model"]["x"] and w[0]["model"]["y"])

    def test_negacja_wyklucza(self):
        w = z3_check.kandydaci([n("a", "s", "uprawnienie", "c", ["x"]), n("b", "s", "zakaz", "c", ["brak_x"])])
        self.assertEqual(w, [])

    def test_wyjatek_wyklucza(self):
        a = n("a", "s", "obowiazek", "c", ["x"])
        b = n("b", "s", "zakaz", "c", ["x"], wyj=["a"])
        self.assertEqual(z3_check.kandydaci([a, b]), [])

    def test_rozne_podmioty_i_modalnosci_pomijane(self):
        self.assertEqual(z3_check.kandydaci([n("a", "s", "obowiazek", "c"), n("b", "k", "zakaz", "c")]), [])
        self.assertEqual(z3_check.kandydaci([n("a", "s", "obowiazek", "c"), n("b", "s", "uprawnienie", "c")]), [])

    def test_wynik_na_kc(self):
        wynik = wczytaj("results", "norm_candidates.json")
        self.assertEqual(wynik, z3_check.kandydaci(wczytaj("data", "norms", "kc_535_602.json")))
        for k in wynik:
            self.assertTrue(set(k) >= {"a", "b", "model", "cytaty"})


class TestLean(unittest.TestCase):
    def test_bez_sorry_i_zgodnosc(self):
        kod = gen_norms_lean.generuj(wczytaj("data", "norms", "kc_535_602.json"), wczytaj("results", "norm_candidates.json"))
        self.assertNotIn("sorry", kod)
        with open(os.path.join(KORZEN, "PlLaw", "NormsKC.lean"), encoding="utf-8") as f:
            self.assertEqual(kod, f.read())
        self.assertEqual(kod.count("theorem konflikt_"), len(wczytaj("results", "norm_candidates.json")))


if __name__ == "__main__":
    unittest.main()
