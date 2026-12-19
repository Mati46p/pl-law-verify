import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import benchmark_jednostki as b  # noqa: E402

K, Z = "⟨", "⟩"
AKT = (
    "def act : Act where\n"
    f"  units := [{K}0, .art{Z}, {K}1, .ust{Z}, {K}2, .art{Z}, {K}3, .lit{Z}]\n"
    "theorem a : x := by decide\n"
    "lemma b : y := by decide\n"
    "/-- bez sorry w nazwie sorryx -/\n"
)


class TestBenchmark(unittest.TestCase):
    def test_licz_plik(self):
        self.assertEqual(b.licz_plik(AKT), (2, 2, 1))

    def test_policz(self):
        with tempfile.TemporaryDirectory() as t:
            acts = pathlib.Path(t) / "PlLaw" / "Acts"
            acts.mkdir(parents=True)
            (acts / "DU_2000_1.lean").write_text(AKT, encoding="utf-8")
            (pathlib.Path(t) / "PlLaw" / "Basic.lean").write_text("theorem z : 1 = 1 := rfl\n", encoding="utf-8")
            w = b.policz(t)
        self.assertEqual(w, {"pliki_lean": 2, "pliki_aktow": 1, "artykuly": 2, "twierdzenia": 3, "sorry": 1})

    def test_blok(self):
        blok = b.blok_pl({"pliki_lean": 2, "pliki_aktow": 1, "artykuly": 2, "twierdzenia": 3, "sorry": 0})
        self.assertEqual(blok["jednostki"]["wartosc"], 2)
        self.assertIn("zrodlo", blok["twierdzenia"])


if __name__ == "__main__":
    unittest.main()
