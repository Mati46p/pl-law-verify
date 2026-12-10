import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import pomiar_brak_celu as p  # noqa: E402


class TestPomiarBrakCelu(unittest.TestCase):
    def test_probka_warstwowana(self):
        lista = [{"akt": f"2000_{i}", "jednostka": "a", "powod": pw} for pw, n in
                 (("brak_celu:inny_akt", 50), ("brak_celu:nowela", 4)) for i in range(n)]
        w = p.probka(lista, 10, 1)
        self.assertEqual(p.licz(w)["brak_celu:nowela"], 3)  # min 3 na powod
        self.assertEqual(w, p.probka(lista, 10, 1))  # deterministyczna

    def test_zbierz_sample(self):
        r = p.zbierz(str(p.ROOT / "samples" / "2024_1061.html"))
        self.assertTrue(all(x["powod"].startswith("brak_celu:") and len(x["tekst"]) <= 400 for x in r))
