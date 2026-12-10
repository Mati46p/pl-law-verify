import os
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import parse_act  # noqa: E402
import tree_to_html  # noqa: E402

DRZEWO = {"body": [
    {"type": "text", "text": "USTAWA"},
    {"type": "heading", "label": "DZIAL I", "text": "Przepisy ogolne"},
    {"type": "art", "num": "5", "text": "", "children": [
        {"type": "par", "num": "1", "text": "Pierwszy paragraf, patrz art. 6 § 2.", "children": []},
        {"type": "par", "num": "2", "text": "Drugi:", "children": [
            {"type": "pkt", "num": "3", "text": "punkt trzeci:", "children": [
                {"type": "lit", "num": "a", "text": "litera a,", "children": []},
                {"type": "lit", "num": "b", "text": "litera b", "children": []}]}]}]},
    {"type": "art", "num": "6", "text": "", "children": [
        {"type": "par", "num": "2", "text": "(uchylony)", "children": []}]},
    {"type": "art", "num": "6a¹", "text": "Przepis z indeksem, art. 5 § 1.", "children": []},
]}


class TestTreeDoHtml(unittest.TestCase):
    def _parsuj(self, drzewo):
        with tempfile.TemporaryDirectory() as t:
            p = os.path.join(t, "a.html")
            with open(p, "w", encoding="utf-8") as f:
                f.write(tree_to_html.tree_do_html(drzewo))
            return parse_act.parsuj(p)

    def test_id_i_teksty(self):
        w = self._parsuj(DRZEWO)
        ids = [j["id"] for j in w["jednostki"]]
        self.assertEqual(ids, ["arti_5", "arti_5-para_1", "arti_5-para_2", "arti_5-para_2-pint_3",
                               "arti_5-para_2-pint_3-lett_a", "arti_5-para_2-pint_3-lett_b",
                               "arti_6", "arti_6-para_2", "arti_6a_1"])
        t = {j["id"]: parse_act.normalizuj(j["tekst"]) for j in w["jednostki"]}
        self.assertEqual(t["arti_5"], "Art. 5.")
        self.assertEqual(t["arti_5-para_1"], "§ 1. Pierwszy paragraf, patrz art. 6 § 2.")
        self.assertEqual(t["arti_5-para_2-pint_3-lett_a"], "a) litera a,")
        self.assertEqual(t["arti_6a_1"], "Art. 6a^1. Przepis z indeksem, art. 5 § 1.")
        self.assertEqual(w["usterki_zrodla"], [])

    def test_adresy_i_odeslania(self):
        w = self._parsuj(DRZEWO)
        self.assertEqual(parse_act._adres("arti_5-para_2-pint_3-lett_b"),
                         (("art", "5"), ("ust", "2"), ("pkt", "3"), ("lit", "b")))
        self.assertEqual(parse_act._adres("arti_6a_1"), (("art", "6a^1"),))
        self.assertEqual(len(w["odeslania"]), 2)

    def test_tj_bierze_zalacznik(self):
        tj = {"body": [{"type": "ust", "num": "1", "text": "obwieszczenie", "children": []}],
              "annexes": [{"heading": "Zal.", "body": DRZEWO["body"]}]}
        ids = [j["id"] for j in self._parsuj(tj)["jednostki"]]
        self.assertEqual(ids[0], "arti_5")
        self.assertNotIn("para_1", ids)


class TestDrzewaBezDrzewa(unittest.TestCase):
    def test_wiersz_bez_drzewa_nie_jest_w_indeksie(self):
        import json
        import pathlib
        import pyarrow as pa
        import pyarrow.parquet as pq
        import build_all
        with tempfile.TemporaryDirectory() as t:
            d = pathlib.Path(t)
            (d / "hf").mkdir()
            tab = pa.table({"eli": ["DU/2000/1", "DU/2000/2"],
                            "tree": [json.dumps({"body": []}), None]})
            pq.write_table(tab, d / "hf" / "dziennik-ustaw-md.parquet")
            dr = tree_to_html.wczytaj_drzewa(d)
            self.assertIn("DU/2000/1", dr)
            self.assertNotIn("DU/2000/2", dr)
            self.assertIsNone(build_all.zrodlo_z_drzewa("2000_2", {}, dr, d))




class TestWejscia(unittest.TestCase):
    def test_tj_bez_pierwotnego_wchodzi(self):
        import json
        import pathlib
        import build_all
        stare = build_all.DATA
        with tempfile.TemporaryDirectory() as t:
            d = pathlib.Path(t)
            (d / "acts" / "2000").mkdir(parents=True)
            ref = {"Inf. o tekćcie jednolitym": [{"id": "DU/2020/5"}]}
            m = {"ELI": "DU/2000/1", "references": ref, "textHTML": True}
            (d / "acts" / "2000" / "1.json").write_text(json.dumps(m), encoding="utf-8")
            (d / "html_tj").mkdir()
            (d / "html_tj" / "2000_1.html").write_text("<div>x</div>", encoding="utf-8")
            build_all.DATA = d
            try:
                wyn = build_all.dodatkowe_z_drzew({}, build_all.znajdz_tj(), {})
            finally:
                build_all.DATA = stare
        self.assertEqual(wyn, ["2000_1"])


if __name__ == "__main__":
    unittest.main()
