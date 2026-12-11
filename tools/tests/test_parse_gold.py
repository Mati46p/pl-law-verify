"""Zlote probki parsera: 10 aktow roznego typu, porownanie CALEGO wyjscia parsuj() ze snapshotem JSON.

Wejscia i snapshoty: tools/tests/fixtures/parser/<nazwa>.html|.json (odswiezanie: zapisz_gold_parser.py).
Snapshot utrwala obecne zachowanie, takze znane bledy parsera (zgloszone w #41, nieposprawiane tutaj):
  - uchylona=False dla ustepu "1. (uchylony)" (UCHYLONA_RE nie zna przedrostka "N.")  [uchylenia_tj: arti_2-para_1/2]
  - zakres "art. 6-8" daje odeslania tylko do konca zakresu (art. 6 i 8, bez 7)         [rozdzialy]
  - "art. 598^6-598^12 Kodeksu": cel tylko przy pierwszym artykule, ogon bez celu       [oddzialy]
  - "art. 55 ... ustawy o komercjalizacji" (alias z "zwanej dalej") bez celu             [rozdzialy]
  - "art. 9 pkt 14 ustawy z dnia ... o finansach publicznych" w tytule zalacznika dostaje cel aktu zmienianego [zalaczniki]
  - ogon przypisu ("1296, 1585, ...") doklejony do tekstu jednostki lit. b              [ksiega_dzialy]
Po poprawce parsera swiadomie odswiez snapshot i przejrzyj diff.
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

    def test_znane_bledy_utrwalone(self):
        """Pilnuje, ze snapshot rzeczywiscie zawiera opisane bledy (zmiana = ktos poprawil parser: odswiez snapshot)."""
        with open(os.path.join(FIX, "uchylenia_tj.json"), encoding="utf-8") as f:
            j = {x["id"]: x for x in json.load(f)["jednostki"]}
        self.assertTrue(j["arti_1"]["uchylona"])
        self.assertFalse(j["arti_2-para_1"]["uchylona"])  # BLAD: "1. (uchylony)"


if __name__ == "__main__":
    unittest.main()
