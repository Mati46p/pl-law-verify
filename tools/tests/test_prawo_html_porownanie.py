import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import prawo_html  # noqa: E402


class TestLicznikHtml(unittest.TestCase):
    def test_cztery_pary(self):
        lic = {"pl": {"akty": 1}, "lean_us_law": {"zrodlo": "z"},
               "porownanie": [{"miara": "jednostka_redakcyjna", "opis": "artykuly PL vs sekcje USC+CFR", "pl": 7, "lean_us_law": 302369},
                              {"miara": "twierdzenia", "opis": "twierdzenia", "pl": 3, "lean_us_law": 4},
                              {"miara": "sorry", "opis": "sorry", "pl": 0, "lean_us_law": 1},
                              {"miara": "pliki_lean", "opis": "pliki .lean", "pl": 5, "lean_us_law": 84152}]}
        h = prawo_html.licznik_html(lic)
        for fraza in ("artykuly PL vs sekcje USC+CFR", "302369", "84152", "pliki .lean"):
            self.assertIn(fraza, h)

    def test_brak_benchmarku_i_stary_format(self):
        h = prawo_html.licznik_html({"pl": {"jednostki": 2, "twierdzenia": 1}})
        self.assertIn("brak danych", h)
        self.assertIn("stary format", h)


if __name__ == "__main__":
    unittest.main()
