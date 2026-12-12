"""Graf (graph_all) i licznik (prawo_dane) czerpia odeslania z tych samych danych: refs w plikach Lean."""
import json
import os
import pathlib
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import gen_cycles_lean  # noqa: E402
import gen_lean  # noqa: E402
import graph_all  # noqa: E402
import prawo_dane  # noqa: E402

HTML = (
    '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Zgodnie z art. 2, art. 3 oraz art. 1 ust. 2.'
    '</div><div class="unit unit_ust pro-text" id="arti_1-ust_2"><div>2. Tekst.</div></div></div>'
    '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Zob. art. 1.</div>'
    '<div class="unit unit_ust pro-text" id="arti_2-ust_1"><div>1. Zob. art. 3 ust. 1 i art. 9.</div></div></div>'
    '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. Zob. art. 1 oraz art. 2.</div>'
    '<div class="unit unit_ust pro-text" id="arti_3-ust_1"><div>1. Zob. art. 3.</div></div></div>'
)


def lean_z_html(eli):
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "a.html")
        open(p, "w", encoding="utf-8").write(HTML)
        kod, _, _, _, _ = gen_lean.generuj_pelny(p, eli, "T")
        return kod, graph_all.parsuj(p)


class TestJednoZrodlo(unittest.TestCase):
    def test_parser_lean_zgodny_z_licznikiem(self):
        kod, _ = lean_z_html("DU/2000/1")
        akt = prawo_dane.czytaj_lean_akt(kod)
        self.assertEqual(akt["eli"], "DU/2000/1")
        self.assertEqual(len(akt["refs"]), prawo_dane.czytaj_lean_tekst(kod)[2])
        self.assertGreater(len(akt["refs"]), 0)

    def test_graf_z_lean_i_z_html_te_same_krawedzie(self):
        kod, tekst = lean_z_html("DU/2000/1")
        akt = prawo_dane.czytaj_lean_akt(kod)
        akty = {"DU/2000/1": {"tytul": "T", "references": {}}}
        g_lean = graph_all.graf(akty, {"DU/2000/1": {**tekst, "linki": []}}, {"DU/2000/1": akt})
        g_html = graph_all.graf(akty, {"DU/2000/1": {**tekst, "linki": []}})
        kr = lambda g: {(e["src"], e["dst"], e["typ"], e["waga"]) for e in g["edges"]}  # noqa: E731
        self.assertEqual(kr(g_lean), kr(g_html))
        self.assertEqual(g_lean["stats"]["odeslania"]["zrodlo"], "lean")

    def test_suma_wag_zgodna_z_licznikiem_prawo_dane(self):
        """razem (licznik) = suma wag krawedzi + odeslania w obrebie artykulu; roznica poza baza raportowana jawnie."""
        kod, tekst = lean_z_html("DU/2000/1")
        akt = prawo_dane.czytaj_lean_akt(kod)
        g = graph_all.graf({"DU/2000/1": {"tytul": "T"}}, {"DU/2000/1": {**tekst, "linki": []}}, {"DU/2000/1": akt})
        o = g["stats"]["odeslania"]
        z_krawedzi = sum(e["waga"] for e in g["edges"] if e["typ"] == "odeslanie")
        self.assertEqual(z_krawedzi, o["krawedzie_waga"])
        self.assertEqual(o["razem"], prawo_dane.czytaj_lean_tekst(kod)[2])
        self.assertEqual(o["razem"], z_krawedzi + o["wewnatrz_artykulu"] + o["poza_baza"])
        self.assertEqual(o["poza_baza"], 0)  # Lean zawiera tylko odeslania do istniejacych jednostek
        self.assertGreater(o["wewnatrz_artykulu"], 0)  # art. 3 ust. 1 -> art. 3


class TestCykleOsobno(unittest.TestCase):
    def test_odeslania_i_zmiany_osobno(self):
        akty = {"DU/2000/1": {"tytul": "A", "references": {"Akty zmieniające": [{"id": "DU/2001/2"}]}},
                "DU/2001/2": {"tytul": "B", "references": {"Akty zmienione": [{"id": "DU/2000/1"}]}}}
        j = lambda i: {"id": i, "rodzaj": "art", "tekst": ""}  # noqa: E731
        teksty = {"DU/2000/1": {"jednostki": [j("arti_1"), j("arti_2")], "linki": [],
                                "odeslania": [{"z": "arti_1", "art": "2"}, {"z": "arti_2", "art": "1"}]}}
        g = graph_all.graf(akty, teksty)
        self.assertEqual(g["cycles_odeslania"], [["DU/2000/1#art_1", "DU/2000/1#art_2"]])
        self.assertEqual(g["cycles_zmiany"], [])  # zmiana A<-B jest jednokierunkowa
        self.assertEqual(g["stats"]["cykle"], 1)

        akty["DU/2000/1"]["references"] = {"Akty zmienione": [{"id": "DU/2001/2"}]}
        g2 = graph_all.graf(akty, teksty)
        self.assertEqual(g2["cycles_zmiany"], [["DU/2000/1", "DU/2001/2"]])
        src = gen_cycles_lean.lean(g2)
        # refleksja: jedno twierdzenie na rodzaj petli (nie na petle); cykl zmian nie wciaga krawedzi odeslan i odwrotnie
        self.assertIn("theorem cykle_zmiany : PlLaw.allHaveCycle zmiany = true", src)
        self.assertIn("theorem cykle_odeslania : PlLaw.allHaveCycle odeslania = true", src)  # g2 ma tez cykl odeslan
        self.assertEqual(src.count("by decide +kernel"), 2)
        self.assertIn("noncomputable def zmiany_1 : List (Nat × Nat) := [(0, 1), (1, 0)]", src)

    def test_cykl_tylko_przez_mieszane_typy_nie_jest_cyklem(self):
        """A -odeslanie_zewn-> B -zmienia-> A: zadna klasa osobno nie ma cyklu."""
        akty = {"DU/2000/1": {"tytul": "A", "references": {"Akty zmieniające": [{"id": "DU/2001/2"}]}},
                "DU/2001/2": {"tytul": "B"}}
        j = lambda i: {"id": i, "rodzaj": "art", "tekst": ""}  # noqa: E731
        # B zmienia A (B -> A), a A odsyla do B (A -> B): cykl istnieje tylko po zmieszaniu typow
        teksty = {"DU/2000/1": {"jednostki": [j("arti_1")], "odeslania": [],
                                "linki": [{"z": "arti_1", "do": "DU/2001/2"}]}}
        g = graph_all.graf(akty, teksty)
        typy = {e["typ"] for e in g["edges"]}
        self.assertTrue({"zmienia", "odeslanie_zewn"} <= typy, typy)
        self.assertEqual(g["cycles"], [])


@unittest.skipUnless((graph_all.GLOWNE_REPO / "PlLaw" / "Acts").is_dir() or (graph_all.ROOT / "PlLaw" / "Acts").is_dir(),
                     "brak PlLaw/Acts")
class TestPelneDane(unittest.TestCase):
    def test_graph_json_zgodny_z_prawo_dane(self):
        """Na pelnych plikach Lean: suma wag odeslan w grafie = suma `odeslania` z prawo_dane (bez odeslan poza baza)."""
        kat = prawo_dane.katalog_lean() or graph_all.GLOWNE_REPO / "PlLaw" / "Acts"
        lean = graph_all.wczytaj_lean(kat)
        wezly = {p.stem: prawo_dane.czytaj_lean_tekst(p.read_text(encoding="utf-8"))
                 for p in sorted(pathlib.Path(kat).glob("DU_*.lean"))}
        suma = sum(w[2] for w in wezly.values())
        wezly_g, kraw, wagi, licz = graph_all.zbuduj({}, {}, lean)
        self.assertEqual(licz["razem"], suma)
        self.assertEqual(sum(wagi.values()) + licz["wewnatrz_artykulu"] + licz["poza_baza"], suma)
        self.assertEqual(licz["poza_baza"], 0, f"odeslania poza baza: {licz['poza_baza']}")


if __name__ == "__main__":
    unittest.main()
