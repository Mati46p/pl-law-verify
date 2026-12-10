import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import build_all  # noqa: E402

LOG = """✔ [1/9] Built PlLaw.Basic (1.6s)
✔ [2/9] Built PlLaw.Acts.DU_2000_1 (65s)
✔ [3/9] Built PlLaw.Acts.DU_2000_2 (1m 5s)
✖ [4/9] Building PlLaw.Acts.DU_2001_627
trace: .> LEAN_PATH=...
error: ./././PlLaw/Acts/DU_2001_627.lean:10:2: (kernel) deep recursion detected
error: Lean exited with code 1
✔ [5/9] Built PlLaw.Acts.DU_2000_3 (800ms)
✖ [6/9] Building PlLaw.Acts.DU_2009_1240
Some required builds logged failures:
- PlLaw.Acts.DU_2001_627
error: build failed
"""


class TestBledyZLogu(unittest.TestCase):
    def test_bledy_z_trescia_i_kodem(self):
        b = build_all.bledy_z_logu(LOG)
        self.assertEqual([x["modul"] for x in b], ["PlLaw.Acts.DU_2001_627", "PlLaw.Acts.DU_2009_1240"])
        self.assertEqual(b[0]["rc"], 1)
        self.assertIn("deep recursion", b[0]["blad"])
        self.assertTrue(b[1]["blad"])  # nigdy puste pole: jawny komunikat o braku wyjscia
        self.assertNotIn("Some required builds", b[0]["blad"])

    def test_limit_dlugosci(self):
        dlugi = "✖ [1/1] Building PlLaw.Acts.DU_1_1\n" + "x" * 5000 + "\nerror: Lean exited with code 1\n"
        b = build_all.bledy_z_logu(dlugi)
        self.assertLessEqual(len(b[0]["blad"]), build_all.LIMIT_BLEDU)
        self.assertIn("exited with code 1", b[0]["blad"])

    def test_czasy_minuty_i_ms(self):
        t = build_all.czasy_z_tekstu(LOG)
        self.assertEqual(t["PlLaw.Acts.DU_2000_2"], 65.0)
        self.assertEqual(t["PlLaw.Acts.DU_2000_3"], 0.8)
        self.assertEqual(t["PlLaw.Basic"], 1.6)


class TestScalanieIDiagnostyka(unittest.TestCase):
    def test_scal_czasy_zachowuje_istniejace_gubi_usuniete(self):
        stare = {"PlLaw.Acts.DU_1_1": 3.0, "PlLaw.Acts.DU_9_9": 7.0, "PlLaw.Basic": 1.0}
        nowe = {"PlLaw.Acts.DU_2_2": 5.0}
        w = build_all.scal_czasy(stare, nowe, {"PlLaw.Acts.DU_1_1", "PlLaw.Acts.DU_2_2"})
        self.assertEqual(set(w), {"PlLaw.Acts.DU_1_1", "PlLaw.Acts.DU_2_2", "PlLaw.Basic"})

    def test_czasy_z_logu_zapisuje_pokrycie_bledy_i_usuwa_faze(self):
        with tempfile.TemporaryDirectory() as t:
            t = pathlib.Path(t)
            (t / "Acts").mkdir()
            for n in ("DU_2000_1", "DU_2000_2", "DU_2001_627", "DU_2009_1240", "DU_2000_3"):
                (t / "Acts" / f"{n}.lean").write_text("", encoding="utf-8")
            (t / "diagnostics.json").write_text(json.dumps({"lean": {"faza": "wykonana przed pauza", "bledy": [1]}}),
                                                encoding="utf-8")
            log = t / "lake.log"
            log.write_text(LOG, encoding="utf-8")
            build_all.czasy_z_logu(str(log), t, t / "Acts")
            d = json.loads((t / "diagnostics.json").read_text(encoding="utf-8"))
            self.assertNotIn("faza", d["lean"])
            self.assertEqual(len(d["lean"]["bledy"]), 2)
            self.assertEqual(d["lean"]["build"]["akty_z_lean"], 5)
            self.assertEqual(d["lean"]["build"]["akty_z_czasem"], 3)
            self.assertEqual(d["lean"]["build"]["bez_pomiaru"], ["DU_2001_627", "DU_2009_1240"])
            bt = json.loads((t / "build_times.json").read_text(encoding="utf-8"))
            self.assertIn("PlLaw.Acts.DU_2000_3", bt)

    def test_bez_tekstu_jedna_liczba(self):
        with tempfile.TemporaryDirectory() as t:
            p = pathlib.Path(t) / "diagnostics.json"
            p.write_text(json.dumps({"akty_bez_tekstu": ["x"] * 11, "lean": {"faza": "stara"}}), encoding="utf-8")
            usterki = [{"kategoria": "zrodlo", "rodzaj": "brak_tekstu"}] * 2 + [{"kategoria": "prawo", "rodzaj": "r"}]
            d = build_all.zapisz_bez_tekstu(p, ["DU/2007/49", "DU/1947/78", "DU/1947/78"], usterki)
            self.assertEqual(d["bez_tekstu"], ["DU/1947/78", "DU/2007/49"])
            self.assertEqual(d["akty_bez_tekstu"], ["1947_78", "2007_49"])
            self.assertEqual(d["usterki_zrodla_wg_rodzaju"], {"brak_tekstu": 2})
            self.assertNotIn("faza", d["lean"])


if __name__ == "__main__":
    unittest.main()
