import json
import os
import sys
import unittest

import jsonschema

KATALOG = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(KATALOG)
KORZEN = os.path.dirname(TOOLS)
sys.path.insert(0, TOOLS)
import roundtrip  # noqa: E402


def norma(**kw):
    n = {"id": "x-1", "przepis": "art. 1", "cytat": "sprzedawca jest obowiązany wydać rzecz",
         "podmiot": "sprzedawca", "modalnosc": "obowiazek", "czynnosc": "wydanie_rzeczy",
         "warunki": [], "wyjatki_od": [], "szczegolna_wobec": [], "pewnosc": "wysoka", "uwagi": ""}
    n.update(kw)
    return n


class TestRoundtrip(unittest.TestCase):
    def test_zgodna_norma_ok(self):
        self.assertEqual(roundtrip.sprawdz(norma())["wynik"], "ok")

    def test_renderer_deterministyczny_i_zawiera_elementy(self):
        n = norma(warunki=["umowa_sprzedazy"])
        z = roundtrip.renderuj(n)
        self.assertEqual(z, roundtrip.renderuj(n))
        for s in ("sprzedawca", "obowiązany", "wydanie rzeczy", "umowa sprzedazy"):
            self.assertIn(s, z)

    def test_modalnosc_uprawnienie_vs_zakaz(self):
        n = norma(cytat="kupujący może odstąpić od umowy", modalnosc="zakaz", czynnosc="odstapienie_od_umowy")
        self.assertTrue(any(p.startswith("modalnosc") for p in roundtrip.sprawdz(n)["powody"]))

    def test_nie_moze_to_zakaz(self):
        n = norma(cytat="sprzedawca nie może wydać rzeczy", modalnosc="zakaz")
        self.assertEqual(roundtrip.sprawdz(n)["wynik"], "ok")

    def test_niewaznosc_to_nie_zakaz(self):
        n = norma(cytat="Postanowienia umowne są nieważne", modalnosc="zakaz", czynnosc="postanowienia_umowne")
        self.assertTrue(any("niewaznosc" in p for p in roundtrip.sprawdz(n)["powody"]))

    def test_ograniczenie_niezaodbite(self):
        n = norma(cytat="wyłącznie sprzedawca jest obowiązany wydać rzecz")
        self.assertTrue(any(p.startswith("ograniczenie") for p in roundtrip.sprawdz(n)["powody"]))
        n["uwagi"] = "Wyłącznie zawęża krąg."
        self.assertEqual(roundtrip.sprawdz(n)["wynik"], "ok")

    def test_czynnosc_bez_pokrycia(self):
        n = norma(czynnosc="zaplata_ceny")
        self.assertTrue(any(p.startswith("czynnosc") for p in roundtrip.sprawdz(n)["powody"]))

    def test_raport_na_realnych_normach(self):
        r = roundtrip.raport(roundtrip.pliki_norm())
        self.assertGreater(r["norm"], 1000)
        self.assertEqual(r["ok"] + r["rozjazdow"], r["norm"])


class TestSchemat(unittest.TestCase):
    def test_wszystkie_normy_zgodne_ze_schematem(self):
        with open(os.path.join(KORZEN, "schema", "norma.schema.json"), encoding="utf-8") as f:
            schemat = json.load(f)
        jsonschema.Draft202012Validator.check_schema(schemat)
        v = jsonschema.Draft202012Validator(schemat)
        bledy = []
        for s in roundtrip.pliki_norm():
            for n in roundtrip.wczytaj(s):
                bledy += [f"{n.get('id')}: {e.message}" for e in v.iter_errors(n)]
        self.assertEqual(bledy[:5], [])

    def test_schemat_odrzuca_zla_modalnosc(self):
        with open(os.path.join(KORZEN, "schema", "norma.schema.json"), encoding="utf-8") as f:
            v = jsonschema.Draft202012Validator(json.load(f))
        self.assertTrue(list(v.iter_errors(norma(modalnosc="nakaz"))))


if __name__ == "__main__":
    unittest.main()
