"""Zlote probki parsera: 10 aktow roznego typu, porownanie CALEGO wyjscia parsuj() ze snapshotem JSON.

Wejscia i snapshoty: tools/tests/fixtures/parser/<nazwa>.html|.json (odswiezanie: zapisz_gold_parser.py).
Snapshot utrwala wyjscie parsera po poprawkach z #44 (uchylony ust. "N.", zakresy art. z srodkiem i celem, alias
"ustawy o ...", tytul zalacznika bez celu aktu zmienianego, ogon przypisu poza jednostka, "Artykul N", "2^1i2^2").
Po zmianie parsera swiadomie odswiez snapshot (zapisz_gold_parser.py) i przejrzyj diff.
"""
import json
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import parse_act  # noqa: E402

FIX = os.path.join(KATALOG, "fixtures", "parser")
NAZWY = sorted(f[:-5] for f in os.listdir(FIX) if f.endswith(".html"))


class TestGoldParser(unittest.TestCase):
    def test_jest_dziesiec_probek(self):
        self.assertEqual(len(NAZWY), 10)

    def test_calosc_wyjscia_zgodna_ze_snapshotem(self):
        for nazwa in NAZWY:
            with self.subTest(akt=nazwa):
                wynik = json.loads(json.dumps(parse_act.parsuj(os.path.join(FIX, nazwa + ".html")), ensure_ascii=False))
                with open(os.path.join(FIX, nazwa + ".json"), encoding="utf-8") as f:
                    self.assertEqual(wynik, json.load(f))

    def test_poprawione_bledy_utrwalone(self):
        """Pilnuje, ze snapshot zawiera poprawki z #44 (regresja = ktos cofnal poprawke)."""
        def wczytaj(n):
            with open(os.path.join(FIX, n + ".json"), encoding="utf-8") as f:
                return json.load(f)
        j = {x["id"]: x for x in wczytaj("uchylenia_tj")["jednostki"]}
        self.assertTrue(j["arti_1"]["uchylona"])
        self.assertTrue(j["arti_2-para_1"]["uchylona"])
        self.assertTrue(j["arti_2-para_2"]["uchylona"])
        self.assertFalse(j["arti_2-para_3"]["uchylona"])
        r = wczytaj("rozdzialy")
        self.assertIn("7", [o["art"] for o in r["odeslania"] if o["tekst"] == "art. 7 (z: art. 6-8)"])
        self.assertEqual([o["cel"] for o in r["odeslania_obce"] if o["tekst"] == "art. 55 ust. 1 pkt 1 ustawy"], ["DU/1996/561"])
        od = [o for o in wczytaj("oddzialy")["odeslania_obce"] if o["z"] == "arti_4-para_2"]
        self.assertEqual({o["cel"] for o in od}, {"DU/1964/296"})
        self.assertEqual(len(od), 7)
        z = [o for o in wczytaj("zalaczniki")["odeslania_obce"] if o["z"] == "arti_1-pint_11"]
        self.assertEqual([o["cel"] for o in z], [None])
        k = {x["id"]: x["tekst"] for x in wczytaj("ksiega_dzialy")["jednostki"]}
        self.assertNotIn("1296", k["arti_1-pint_3-lett_b"])


if __name__ == "__main__":
    unittest.main()
