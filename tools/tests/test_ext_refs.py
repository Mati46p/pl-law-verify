import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import ext_refs  # noqa: E402
import gen_ext_lean  # noqa: E402


def dane(akty: dict, listy: dict | None = None) -> ext_refs.Metadane:
    d = pathlib.Path(tempfile.mkdtemp())
    for eli, rek in akty.items():
        _, rok, poz = eli.split("/")
        (d / "acts" / rok).mkdir(parents=True, exist_ok=True)
        (d / "acts" / rok / f"{poz}.json").write_text(json.dumps({"ELI": eli, **rek}), encoding="utf-8")
    for rok, items in (listy or {}).items():
        (d / "lists").mkdir(exist_ok=True)
        (d / "lists" / f"DU_{rok}.json").write_text(json.dumps({"items": items}), encoding="utf-8")
    return ext_refs.Metadane(str(d))


KC = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "1964-04-23",
      "title": "Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny"}
JEDN = {"jednostki": [{"id": "arti_1", "rodzaj": "art", "tekst":
        "Art. 1. W ustawie z dnia 23 kwietnia 1964 r. - Kodeks cywilny (Dz. U. Nr 16, poz. 93) zmiana."}],
        "linki": [], "odeslania": []}


class TestDaty(unittest.TestCase):
    def test_miesiace_odmiana(self):
        for tekst, iso in [("ustawy z dnia 5 stycznia 2001 r.", "2001-01-05"),
                           ("ustawie z dnia 12 września 1999 r.", "1999-09-12"),
                           ("ustawa z dnia 3 października 2010 r.", "2010-10-03"),
                           ("ustawy z dnia 31 maja 1990 r.", "1990-05-31")]:
            m = ext_refs.DATA_RE.search(tekst)
            self.assertEqual(ext_refs.iso(m["d"], m["m"], m["y"]), iso)

    def test_brak_daty(self):
        self.assertIsNone(ext_refs.DATA_RE.search("art. 5 ustawy o czymś"))


class TestDopasowanie(unittest.TestCase):
    def test_data_i_tytul(self):
        m = dane({"DU/1964/93": KC})
        self.assertEqual(m.dopasuj("1964-04-23", " - Kodeks cywilny "), "DU/1964/93")
        self.assertIsNone(m.dopasuj("1964-04-23", " o czym innym"))
        self.assertIsNone(m.dopasuj("1964-04-24", " - Kodeks cywilny"))

    def test_z_tekstu(self):
        m = dane({"DU/1964/93": KC})
        r = ext_refs.z_wyniku(JEDN, m)
        self.assertEqual([(x["sposob"], x["dst"], x["status"]) for x in r],
                         [("tekst", "DU/1964/93", "obowiazujacy")])

    def test_lexlink_zdejmuje_duplikat(self):
        w = {**JEDN, "linki": [{"z": "arti_1", "do": "DU/1964/93"}]}
        r = ext_refs.z_wyniku(w, dane({"DU/1964/93": KC}))
        self.assertEqual([x["sposob"] for x in r], ["lexlink"])
        self.assertIn("poz. 93", r[0]["cytat"])


class TestStatus(unittest.TestCase):
    def test_mapowanie(self):
        f = ext_refs.status_z_pola
        self.assertEqual(f("obowiązujący", None), "obowiazujacy")
        self.assertEqual(f("akt posiada tekst jednolity", None), "obowiazujacy")
        self.assertEqual(f("uchylony", "REPEALED"), "uchylony")
        self.assertEqual(f("nieobowiązujący", None), "uchylony")
        self.assertEqual(f(None, None), "brak_w_danych")

    def test_brak_vs_nie_istnieje(self):
        m = dane({"DU/1964/93": KC},
                 {2001: [{"pos": 5, "status": "uchylony"}, {"pos": 6, "status": "obowiązujący"}]})
        self.assertEqual(m.status("DU/1964/94"), "brak_w_danych")  # rocznik bez pelnej listy
        self.assertEqual(m.status("DU/2001/5"), "uchylony")
        self.assertEqual(m.status("DU/2001/6"), "obowiazujacy")
        self.assertEqual(m.status("DU/2001/7"), "nie_istnieje")  # rocznik z pelna lista
        self.assertEqual(m.status("MP/2001/7"), "brak_w_danych")


class TestLean(unittest.TestCase):
    def test_usterki_w_generatorze(self):
        odesl = [{"src_nr": 0, "dst": "DU/1/1", "status": "obowiazujacy"},
                 {"src_nr": 1, "dst": "DU/1/2", "status": "uchylony"},
                 {"src_nr": 2, "dst": None, "status": "brak_w_danych"}]
        tekst, zle = gen_ext_lean.generuj("DU/2000/9", odesl)
        self.assertEqual([z["dst"] for z in zle], ["DU/1/2"])
        self.assertIn('⟨1, "DU/1/2"⟩', tekst)
        self.assertIn("decide +kernel", tekst)


if __name__ == "__main__":
    unittest.main()
