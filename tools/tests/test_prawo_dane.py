import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import prawo_dane  # noqa: E402

EM = chr(8212)
K = "⟨"
Z = "⟩"
LEAN = (
    "import PlLaw.Basic\n"
    "def act : Act where\n"
    "  eli := \"x\"\n"
    "  title := \"{t}\"\n"
    f"  units := [{K}0, .art{Z}, {K}1, .art{Z}, {K}2, .art{Z}]\n"
    f"  refs := [{K}0, 1{Z}, {K}1, 2{Z}]\n"
    "  repealed := []\n"
    "theorem refs_valid : act.refsValid := by decide\n"
    "theorem own_nodup : x := by decide\n"
)


def pr(stem, rodzaj):
    return {"eli": "DU/" + stem[3:].replace("_", "/"), "twierdzenie": f"PlLaw.Acts.{stem}.{rodzaj}"}


class TestPrawoDane(unittest.TestCase):
    def sample(self):
        lean = {s: prawo_dane.czytaj_lean_tekst(LEAN.format(t=t))
                for s, t in (("DU_2000_1", "Akt A"), ("DU_2000_2", "Akt B"), ("DU_2000_3", "DU/2000/3"))}
        graf = {"nodes": [{"id": "DU/2000/3", "typ": "akt", "etykieta": "DU/2000/3"}],
                "edges": [{"src": "DU/2000/1", "dst": "DU/2000/2", "typ": "zmienia"},
                          {"src": "DU/2000/1#art_1", "dst": "DU/2000/2", "typ": "odeslanie_zewn"},
                          {"src": "DU/2000/1", "dst": "DU/2000/1#art_2", "typ": "odeslanie"},
                          {"src": "DU/2000/1", "dst": "DU/9999/9", "typ": "zmienia"}]}
        usterki = [pr("DU_2000_1", "faults_broken"), pr("DU_2000_1", "dead_faults"), pr("DU_2000_2", "dead_faults")]
        return lean, graf, usterki

    def test_stan(self):
        self.assertEqual(prawo_dane.stan(1, 5), "usterki")
        self.assertEqual(prawo_dane.stan(0, 1), "martwe")
        self.assertEqual(prawo_dane.stan(0, 0), "czysty")

    def test_wezly_i_krawedzie(self):
        wezly, kr = prawo_dane.zbuduj(*self.sample())
        s = {w["id"]: w for w in wezly}
        self.assertEqual([w["id"] for w in wezly], sorted(s))
        a = s["DU_2000_1"]
        self.assertEqual((a["stan"], a["faults"], a["deadFaults"]), ("usterki", 1, 1))
        self.assertEqual(s["DU_2000_2"]["stan"], "martwe")
        self.assertEqual(s["DU_2000_3"]["stan"], "czysty")
        self.assertIsNone(s["DU_2000_3"]["tytul"])
        self.assertEqual((a["tytul"], a["jednostki"], a["odeslania"], a["twierdzenia"]), ("Akt A", 3, 2, 2))
        self.assertEqual(kr, [{"z": "DU_2000_1", "do": "DU_2000_2", "waga": 2}])

    def test_katalog_lean_jawny_i_domyslny(self):
        with tempfile.TemporaryDirectory() as t:
            self.assertEqual(prawo_dane.katalog_lean(t), pathlib.Path(t))
            self.assertIsNone(prawo_dane.katalog_lean(str(pathlib.Path(t) / "brak")))
        self.assertEqual(prawo_dane.katalog_lean(), prawo_dane.ROOT / "PlLaw" / "Acts")

    def test_sumy_licznika(self):
        wezly, _ = prawo_dane.zbuduj(*self.sample())
        with tempfile.TemporaryDirectory() as t:
            (pathlib.Path(t) / "build_times.json").write_text(json.dumps({"a": 1.5, "b": 2.0}))
            l = prawo_dane.licznik(wezly, t, None)
        pl = l["pl"]
        self.assertEqual(pl["akty"], len(wezly))
        for k in ("jednostki", "odeslania", "twierdzenia"):
            self.assertEqual(pl[k], sum(w[k] for w in wezly))
        self.assertEqual(pl["akty_czyste"], 1)
        self.assertEqual(pl["proc_czystych"], 33.3)
        self.assertEqual(pl["czas_buildu_s"], 3.5)
        self.assertIsNone(l["lean_us_law"])
        self.assertNotIn(EM, json.dumps(l, ensure_ascii=False))

    def test_artykuly_i_sorry(self):
        tekst = LEAN.format(t="A").replace(f"{K}1, .art{Z}", f"{K}1, .ust{Z}") + "-- sorry w komentarzu\n  x := sorry -- ok\n"
        self.assertEqual(prawo_dane.licz_artykuly_i_sorry(tekst), (2, 1))

    def test_zlicz_katalog_i_cztery_pary(self):
        with tempfile.TemporaryDirectory() as t:
            acts = pathlib.Path(t) / "PlLaw" / "Acts"
            acts.mkdir(parents=True)
            (acts / "DU_2000_1.lean").write_text(LEAN.format(t="A"), encoding="utf-8")
            (acts / "DU_2000_2.lean").write_text(LEAN.format(t="B") + "theorem t : x := by sorry\n", encoding="utf-8")
            (pathlib.Path(t) / "PlLaw" / "Basic.lean").write_text("x", encoding="utf-8")
            z = prawo_dane.zlicz_katalog(acts)
            self.assertEqual(z, {"artykuly": 6, "sorry": 1, "pliki_lean": 3})
            wezly, _ = prawo_dane.zbuduj(*self.sample())
            l = prawo_dane.licznik(wezly, t, {"jednostki": 100, "twierdzenia": 50, "sorry": 1, "pliki_lean": 9}, z)
        p = {x["miara"]: x for x in l["porownanie"]}
        self.assertEqual(list(p), ["jednostka_redakcyjna", "twierdzenia", "sorry", "pliki_lean"])
        self.assertEqual((p["jednostka_redakcyjna"]["pl"], p["jednostka_redakcyjna"]["lean_us_law"]), (6, 100))
        self.assertEqual((p["sorry"]["pl"], p["sorry"]["lean_us_law"]), (1, 1))
        self.assertEqual((p["pliki_lean"]["pl"], p["pliki_lean"]["lean_us_law"]), (3, 9))
        self.assertNotIn("suma", json.dumps(l))

    def test_porownanie_bez_benchmarku_i_katalogu(self):
        self.assertEqual(prawo_dane.zlicz_katalog(None), {"artykuly": None, "sorry": None, "pliki_lean": None})
        for x in prawo_dane.porownanie({}, None):
            self.assertIsNone(x["lean_us_law"])
            self.assertIsNone(x["pl"])

    def test_sorry_komentarze_blokowe_i_stringi(self):
        f = prawo_dane.licz_artykuly_i_sorry
        self.assertEqual(f("/- sorry -/ x"), (0, 0))
        self.assertEqual(f("/- a /- sorry -/ sorry -/ x := 1"), (0, 0))  # zagniezdzony
        self.assertEqual(f("/- a -/ sorry"), (0, 1))
        self.assertEqual(f('s := "sorry" ; y := sorry'), (0, 1))
        self.assertEqual(f('s := "a -- b" ; y := sorry'), (0, 1))  # -- w stringu nie tnie linii
        self.assertEqual(f('s := "a \\" -- b" ; y := sorry'), (0, 1))
        self.assertEqual(f("x := 1 -- sorry"), (0, 0))
        self.assertEqual(f("sorry_not sorryx"), (0, 0))

    def test_sorry_w_calym_plaw(self):
        with tempfile.TemporaryDirectory() as t:
            acts = pathlib.Path(t) / "PlLaw" / "Acts"
            acts.mkdir(parents=True)
            (acts / "DU_2000_1.lean").write_text(LEAN.format(t="A"), encoding="utf-8")
            (pathlib.Path(t) / "PlLaw" / "Norms.lean").write_text("theorem a : x := by sorry\n", encoding="utf-8")
            (pathlib.Path(t) / "PlLaw" / "Ext.lean").write_text("/- sorry -/\n", encoding="utf-8")
            self.assertEqual(prawo_dane.zlicz_katalog(acts), {"artykuly": 3, "sorry": 1, "pliki_lean": 3})


if __name__ == "__main__":
    unittest.main()
