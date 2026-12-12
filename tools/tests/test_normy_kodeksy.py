"""Piloty norm poza KC (KP, KPA, KK): druga lektura, sporne normy poza Z3 i Lean, migawki TJ (Refs #41)."""
import json
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
TOOLS = os.path.dirname(KATALOG)
KORZEN = os.path.dirname(TOOLS)
sys.path.insert(0, TOOLS)
import extract_norms  # noqa: E402
import gen_norms_lean  # noqa: E402
import normy_kodeksy  # noqa: E402
import waliduj_normy  # noqa: E402
import kandydaci as z3_check  # noqa: E402


def norma(i, przepis, mod, pod, czyn, warunki=(), pewnosc="wysoka"):
    return {"id": i, "przepis": przepis, "cytat": "x", "podmiot": pod, "modalnosc": mod, "czynnosc": czyn,
            "warunki": list(warunki), "wyjatki_od": [], "szczegolna_wobec": [], "pewnosc": pewnosc, "uwagi": ""}


class TestPorownanie(unittest.TestCase):
    def test_status_norm(self):
        p1 = [norma("a", "art. 1 § 1", "obowiazek", "pracodawca", "x"),
              norma("b", "art. 1 § 2", "zakaz", "pracodawca", "y"),
              norma("c", "art. 1 § 3", "uprawnienie", "pracownik", "z"),
              norma("d", "art. 1 § 4", "obowiazek", "pracownik", "w")]
        p2 = [norma("a2", "art. 1 § 1", "obowiazek", "pracodawca", "inne_imie"),
              norma("b2", "art. 1 § 2", "obowiazek", "pracodawca", "y"),
              norma("c2", "art. 1 § 3", "uprawnienie", "pracodawca", "z"),
              norma("e2", "art. 1 § 5", "zakaz", "pracodawca", "q")]
        w = waliduj_normy.porownaj(p1, p2, ["art. 1 § 1", "art. 1 § 2", "art. 1 § 3", "art. 1 § 4", "art. 1 § 5"])
        st = {x["id"]: x["status"] for x in w["niezgodnosci"]}
        self.assertEqual(st, {"b": "rozna_modalnosc", "c": "rozny_podmiot", "d": "brak_w_drugiej"})
        self.assertEqual(w["zgodne"], 1)
        self.assertEqual(w["odsetek_zgodnych"], 25.0)
        self.assertEqual([b["przepis"] for b in w["pominiete_w_pierwszej"]], ["art. 1 § 5"])
        self.assertEqual(w["przepisy_w_pelni_zgodne"], 1)

    def test_losowanie_powtarzalne_i_w_kolejnosci(self):
        jed = [(f"art. {i}", "t") for i in range(100)]
        a = waliduj_normy.losuj_probke(jed, 30, 7)
        self.assertEqual(a, waliduj_normy.losuj_probke(jed, 30, 7))
        self.assertEqual(len(a), 30)
        self.assertEqual(a, sorted(a, key=lambda x: int(x[0].split()[1])))


class TestSporneWylaczone(unittest.TestCase):
    def test_z3_pomija_sporne(self):
        a = norma("a", "art. 1", "obowiazek", "pracodawca", "x")
        b = norma("b", "art. 2", "zakaz", "pracodawca", "x")
        self.assertEqual(len(z3_check.kandydaci([a, b])), 1)
        b["pewnosc"] = "sporna"
        self.assertEqual(z3_check.kandydaci([a, b]), [])

    def test_lean_pomija_sporne(self):
        a = norma("a", "art. 1", "obowiazek", "pracodawca", "x")
        b = norma("b", "art. 2", "zakaz", "pracodawca", "x", pewnosc="sporna")
        kod = gen_norms_lean.generuj([a, b], [], "PlLaw.KP", "kp_x.json")
        self.assertIn("def n_a ", kod)
        self.assertNotIn("def n_b ", kod)


class TestWerdyktyZ3(unittest.TestCase):
    def test_pozorna_wedlug_odczytu_nie_jest_sprzecznoscia(self):
        werdykty = json.load(open(os.path.join(KORZEN, "results", "werdykty_z3.json"), encoding="utf-8"))
        self.assertTrue(werdykty)
        for w in werdykty:
            self.assertEqual(w["zrodlo"], "odczyt")
            kand = json.load(open(os.path.join(KORZEN, "results", "z3", w["plik"]), encoding="utf-8"))
            c = next(k for k in kand if (k["a"], k["b"]) == (w["a"], w["b"]))
            if w["werdykt"] == "pozorna":
                self.assertNotEqual(c["klasa"], "sprzecznosc", (w["a"], w["b"]))
                self.assertEqual(c["klasa"], w["klasa_z3"])


class TestRejestr(unittest.TestCase):
    def test_migawki_i_pliki_norm(self):
        for k in normy_kodeksy.KODEKSY:
            m = normy_kodeksy.modul(k["modul"])
            self.assertTrue(os.path.isfile(os.path.join(KORZEN, *m.HTML.split("/"))), m.HTML)
            self.assertTrue(os.path.isfile(os.path.join(KORZEN, "data", "norms", m.PLIK)), m.PLIK)
            d = normy_kodeksy.modul_druga(k)
            if d is None:  # nowy kodeks przed drugim czytaniem
                continue
            self.assertEqual(d.HTML, m.HTML)
            self.assertEqual(d.PREFIKS, m.PREFIKS)

    def test_probka_w_populacji(self):
        for i, k in enumerate(normy_kodeksy.KODEKSY):
            m = normy_kodeksy.modul(k["modul"])
            jed = waliduj_normy.jednostki_do_typowania(os.path.join(KORZEN, *m.HTML.split("/")))
            probka = json.load(open(waliduj_normy.sciezka_probki(k["kod"]), encoding="utf-8"))
            self.assertGreaterEqual(len(probka), 30)
            self.assertEqual([(x["przepis"], x["tekst"]) for x in probka],
                             waliduj_normy.losuj_probke(jed, normy_kodeksy.N_PROBKA, normy_kodeksy.SEED + i))

    def test_id_normy_z_literami_i_lit(self):
        self.assertEqual(extract_norms.id_normy("art. 41a § 1a pkt 2", 1, "kpa"), "kpa-41a-1ap2")
        self.assertEqual(extract_norms.id_normy("art. 151^1 § 1 pkt 1 lit. a", 2, "kp"), "kp-151_1-1p1lab")
        self.assertEqual(extract_norms.id_normy("art. 535 § 1", 1), "kc-535-1")

    def test_id_drugiej_normy_nie_koliduje_z_punktem_b(self):
        # nowe kody: „~N"; pkt 8 (druga norma) != pkt 8b (pierwsza); pierwsza norma bez sufiksu
        self.assertEqual(extract_norms.id_normy("art. 16 § 1 pkt 8", 1, "cit"), "cit-16-1p8")
        self.assertEqual(extract_norms.id_normy("art. 16 § 1 pkt 8", 2, "cit"), "cit-16-1p8~2")
        self.assertEqual(extract_norms.id_normy("art. 16 § 1 pkt 8b", 1, "cit"), "cit-16-1p8b")
        self.assertNotEqual(extract_norms.id_normy("art. 16 § 1 pkt 8", 2, "cit"), extract_norms.id_normy("art. 16 § 1 pkt 8b", 1, "cit"))
        for k in ("pit", "cit", "kpc"):
            self.assertNotIn(k, extract_norms.PREFIKSY_SUFIKS_LITEROWY)

    def test_id_istniejacych_norm_bez_zmian(self):
        # ostatnie id sprzed poprawki: sufiks literowy kodeksow starszych zostaje (id sa w Lean i wynikach)
        for kod in extract_norms.PREFIKSY_SUFIKS_LITEROWY:
            self.assertEqual(extract_norms.id_normy("art. 8 § 1 pkt 3", 2, kod), f"{kod}-8-1p3b")

    def test_numer_art_litery_i_indeks(self):
        self.assertEqual(extract_norms.numer_art("arti_151_9a-para_1"), "151^9a")
        self.assertEqual(extract_norms.numer_art("arti_43ba"), "43ba")
        self.assertEqual(extract_norms.przepis_jednostki("arti_41-para_1a-pint_2a"), "art. 41 § 1a pkt 2a")
        self.assertEqual(extract_norms.przepis_jednostki("arti_130-para_2_1"), "art. 130 § 2^1")


if __name__ == "__main__":
    unittest.main()
