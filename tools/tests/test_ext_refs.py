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

    def test_lexlink_bez_pozycji_cytat_do_granicy_slowa(self):
        tekst = "Art. 2. " + " ".join(f"słowo{i}" for i in range(60)) + " koniec."
        w = {"jednostki": [{"id": "arti_1", "rodzaj": "art", "tekst": tekst}],
             "linki": [{"z": "arti_1", "do": "DU/1964/93"}], "odeslania": []}
        r = ext_refs.z_wyniku(w, dane({"DU/1964/93": KC}))
        self.assertEqual(len(r), 1)
        self.assertEqual(r[0]["tekst_pelny"], tekst)
        cyt = r[0]["cytat"]
        self.assertLessEqual(len(cyt), 165)  # 160 znakow + wielokropek
        self.assertTrue(cyt.endswith(" …"))
        self.assertRegex(cyt[:-2], r"słowo\d+$")  # ucieta na granicy slowa, bez polowy wyrazu
        self.assertTrue(tekst.startswith(cyt[:-2]))


def jedn(tekst: str) -> dict:
    return {"jednostki": [{"id": "arti_1", "rodzaj": "art", "tekst": tekst}], "linki": [], "odeslania": []}


KK = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "1997-06-06",
      "title": "Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny",
      "references": {"Inf. o tekście jednolitym": [{"id": "DU/2025/383"}]}}
KKW = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "1997-06-06",
       "title": "Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny wykonawczy"}
KPC = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "1964-11-17",
       "title": "Ustawa z dnia 17 listopada 1964 r. - Kodeks postępowania cywilnego"}


class TestPrecyzja(unittest.TestCase):
    def test_dzu_ma_pierwszenstwo_przed_data(self):
        # dwa akty z ta sama data i podobnym poczatkiem tytulu: data+tytul niejednoznaczne, Dz. U. rozstrzyga
        a = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "2001-03-02",
             "title": "Ustawa z dnia 2 marca 2001 r. o zmianie ustawy A"}
        b = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "2001-03-02",
             "title": "Ustawa z dnia 2 marca 2001 r. o zmianie ustawy B"}
        m = dane({"DU/2001/10": a, "DU/2001/11": b})
        self.assertIsNone(m.dopasuj("2001-03-02", " o zmianie"))
        r = ext_refs.z_wyniku(jedn("W ustawie z dnia 2 marca 2001 r. o zmianie (Dz. U. z 2001 r. Nr 5, poz. 11) x."), m)
        self.assertEqual([(x["dst"], x["metoda"]) for x in r], [("DU/2001/11", "dzu")])

    def test_dzu_niezgodne_z_data_odpada(self):
        m = dane({"DU/1964/93": KC, "DU/2001/10": {**KC, "announcementDate": "2001-01-01",
                                                  "title": "Ustawa z dnia 1 stycznia 2001 r. o x"}})
        r = ext_refs.z_wyniku(jedn("ustawy z dnia 23 kwietnia 1964 r. - Kodeks cywilny (Dz. U. z 2001 r. poz. 10)"), m)
        self.assertEqual([(x["dst"], x["metoda"]) for x in r], [("DU/1964/93", "data")])

    def test_dzu_poza_metadanymi_rok_daty(self):
        m = dane({}, {2010: [{"pos": 1, "status": "obowiązujący"}]})
        r = ext_refs.z_wyniku(jedn("ustawy z dnia 5 maja 1933 r. o czyms (Dz. U. z 1933 r. poz. 77)"), m)
        self.assertEqual([(x["dst"], x["status"]) for x in r], [("DU/1933/77", "brak_w_danych")])
        # rok nie pasuje do daty (to zapewne tekst jednolity) i brak relacji: nie zgadujemy
        r = ext_refs.z_wyniku(jedn("ustawy z dnia 5 maja 1933 r. o czyms (Dz. U. z 2005 r. poz. 77)"), m)
        self.assertEqual([x["dst"] for x in r], [None])

    def test_tekst_jednolity_do_aktu_pierwotnego(self):
        m = dane({"DU/1997/553": KK})
        for nawias in ("(Dz. U. z 2025 r. poz. 383)", "(t.j. Dz. U. z 2025 r. poz. 383, z późn. zm.)"):
            r = ext_refs.z_wyniku(jedn(f"ustawy z dnia 6 czerwca 1997 r. - Kodeks karny {nawias} stosuje się"), m)
            self.assertEqual([(x["dst"], x["metoda"]) for x in r], [("DU/1997/553", "tj")], nawias)

    def test_stary_format_bez_roku(self):
        m = dane({"DU/1964/93": KC})
        r = ext_refs.z_wyniku(jedn("ustawy z dnia 23 kwietnia 1964 r. - Kodeks cywilny (Dz. U. Nr 16, poz. 93)"), m)
        self.assertEqual([(x["dst"], x["metoda"]) for x in r], [("DU/1964/93", "dzu")])

    def test_odmiany_ustawy(self):
        m = dane({"DU/1964/93": KC})
        for rodz in ("ustawy", "ustawie", "ustawą", "ustawa", "ustawę"):
            r = ext_refs.z_wyniku(jedn(f"zgodnie z {rodz} z dnia 23 kwietnia 1964 r. - Kodeks cywilny."), m)
            self.assertEqual([x["dst"] for x in r], ["DU/1964/93"], rodz)

    def test_rozporzadzenie_to_nie_ustawa(self):
        m = dane({"DU/1964/93": KC})
        r = ext_refs.z_wyniku(jedn("rozporządzenia z dnia 23 kwietnia 1964 r. - o cywilnym"), m)
        self.assertEqual(r, [])

    def test_kodeks_po_nazwie(self):
        m = dane({"DU/1964/93": KC, "DU/1997/553": KK, "DU/1997/557": KKW, "DU/1964/296": KPC})
        for tekst, cel in [("na podstawie Kodeksu cywilnego", "DU/1964/93"),
                           ("przepisy Kodeksu karnego", "DU/1997/553"),
                           ("przepisy Kodeksu karnego wykonawczego", "DU/1997/557"),
                           ("w Kodeksie postępowania cywilnego", "DU/1964/296")]:
            r = ext_refs.z_wyniku(jedn(tekst), m, "DU/2008/1")
            self.assertEqual([(x["dst"], x["metoda"]) for x in r], [(cel, "kodeks")], tekst)
        self.assertEqual(ext_refs.z_wyniku(jedn("Kodeksu etyki lekarskiej"), m, "DU/2008/1"), [])

    def test_kodeks_tylko_dla_aktu_nie_starszego(self):
        m = dane({"DU/1997/553": KK})
        t = jedn("przepisy Kodeksu karnego")
        self.assertEqual(ext_refs.z_wyniku(t, m, "DU/1984/192"), [])  # wtedy obowiazywal kodeks z 1969 r.
        self.assertEqual(ext_refs.z_wyniku(t, m), [])  # bez aktu zrodlowego nie zgadujemy
        self.assertEqual(len(ext_refs.z_wyniku(t, m, "DU/1998/1")), 1)

    def test_kodeks_nie_dubluje_odeslania_z_data(self):
        m = dane({"DU/1964/93": KC})
        r = ext_refs.z_wyniku(jedn("ustawy z dnia 23 kwietnia 1964 r. - Kodeks cywilny oraz Kodeksu cywilnego"), m, "DU/2008/1")
        self.assertEqual(len(r), 1)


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
