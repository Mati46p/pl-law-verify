import gzip
import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import orzeczenia_indeks as oi  # noqa: E402


class TestNormalizacja(unittest.TestCase):
    def test_sygnatura(self):
        self.assertEqual(oi.norm_sygnatura(" ii k  336 / 2017. "), "II K 336/17")
        self.assertEqual(oi.norm_sygnatura("I SA/Kr 2060/13"), oi.norm_sygnatura("i sa/kr  2060/2013"))
        self.assertEqual(oi.norm_sygnatura(None), "")

    def test_sad_i_data(self):
        self.assertEqual(oi.norm_sad("Sąd Okręgowy w Łodzi"), oi.norm_sad("SAD OKREGOWY w Lodzi"))
        self.assertEqual(oi.norm_data("1994-07-20 02:00:00.0 CEST"), "1994-07-20")
        self.assertEqual(oi.norm_data("brak"), "")

    def test_sygnatura_z_tekstu(self):
        self.assertEqual(oi.sygnatura_z_tekstu("<p>Sygn. akt I Ca 259/14</p>"), "I Ca 259/14")
        self.assertEqual(oi.sygnatura_z_tekstu("SENTENCJA\n\nNic tu nie ma"), "")


class TestOdeslania(unittest.TestCase):
    def test_regex(self):
        t = "na podstawie art. 415 k.c. oraz art. 233 § 1 k.p.c. (Dz.U. z 2020 r. poz. 1740) i Dz. U. z 1997 r. Nr 88, poz. 553"
        self.assertEqual(oi.odeslania_z_tekstu(t),
                         ["Dz.U. 1997 poz. 553", "Dz.U. 2020 poz. 1740", "art. 233 KPC", "art. 415 KC"])

    def test_regex_nie_lapie_obcych_skrotow(self):
        self.assertEqual(oi.odeslania_z_tekstu("art. 5 ustawy o czyms"), [])

    def test_saos_pole(self):
        d = {"referencedRegulations": [{"journalYear": 1997, "journalEntry": 553}], "legalBases": ["art. 11 kk"]}
        self.assertEqual(oi.odeslania_saos(d), ["Dz.U. 1997 poz. 553", "art. 11 kk"])

    def test_isap(self):
        self.assertEqual(oi.odeslanie_isap("WDU20071811287"), "Dz.U. 2007 poz. 1287")
        self.assertIsNone(oi.odeslanie_isap("xx"))


class TestDedup(unittest.TestCase):
    def test_klucz_sygnatura_data_sad(self):
        d = oi.Dedup()
        self.assertEqual(d.dodaj("II K 1/17", "2017-01-01", "sad a", "", 1), (0, True))
        self.assertEqual(d.dodaj("II K 1/17", "2017-01-01", "sad a", "", 2), (0, False))
        self.assertEqual(d.dodaj("II K 1/17", "2017-01-01", "", "", 4), (0, False))  # jeden znany sad = zgodny
        self.assertEqual(d.dodaj("II K 1/17", "2017-01-01", "sad b", "", 1), (1, True))  # inny sad
        self.assertEqual(d.dodaj("II K 1/17", "2017-01-02", "sad a", "", 1), (2, True))  # inna data
        self.assertEqual(d.maska[0], 7)

    def test_nieznany_sad_przy_dwoch_znanych_zostaje_osobno(self):
        d = oi.Dedup()
        d.dodaj("I C 1/10", "2010-01-01", "sad a", "", 1)
        d.dodaj("I C 1/10", "2010-01-01", "sad b", "", 1)
        self.assertEqual(d.dodaj("I C 1/10", "2010-01-01", "", "", 4), (2, True))

    def test_pusta_data_nigdy_nie_scala(self):
        d = oi.Dedup()
        self.assertEqual(d.dodaj("I C 1/10", "", "sad a", "", 1), (0, True))
        self.assertEqual(d.dodaj("I C 1/10", "", "sad a", "", 1), (1, True))
        self.assertEqual(d.dodaj("", "", "sad a", "abc", 1), (2, True))
        self.assertEqual(d.dodaj("", "", "sad a", "abc", 1), (3, True))

    def test_bez_sygnatury_po_tresci_takze_miedzy_zrodlami(self):
        d = oi.Dedup()
        h = oi.hash_tresci("<p>Tresc  A</p>")
        self.assertEqual(h, oi.hash_tresci("tresc a"))  # ta sama normalizacja: HTML, wielkosc liter, spacje
        self.assertEqual(d.dodaj("", "2010-01-01", "wsa", h, 1), (0, True))
        self.assertEqual(d.dodaj("", "2010-01-01", "", h, 4), (0, False))  # inne zrodlo, sad nieznany
        self.assertEqual(d.dodaj("", "2010-01-01", "wsa", oi.hash_tresci("tresc B"), 4), (1, True))

    def test_bez_sygnatury_i_bez_tresci_jest_unikalny(self):
        d = oi.Dedup()
        self.assertEqual(oi.hash_tresci(None), "")
        self.assertEqual(d.dodaj("", "2010-01-01", "sad", "", 1), (0, True))
        self.assertEqual(d.dodaj("", "2010-01-01", "sad", "", 2), (1, True))


def zapisz_saos(kat, rekordy):
    (kat / "saos" / "judgments").mkdir(parents=True)
    with gzip.open(kat / "saos" / "judgments" / "page_000000.jsonl.gz", "wt", encoding="utf-8") as g:
        for r in rekordy:
            g.write(json.dumps(r) + "\n")
    (kat / "saos" / "commonCourts.json").write_text(
        json.dumps([{"id": 1, "name": "Sąd Okręgowy w Łodzi", "divisions": [{"id": 7}]}]), encoding="utf-8")


def zapisz_juddges(kat, nodes, links):
    f = kat / "hf_orzeczenia" / "JuDDGES__pl-court-graph" / "data"
    f.mkdir(parents=True)
    (f / "judgment_graph.json").write_text(json.dumps({"nodes": nodes, "links": links}), encoding="utf-8")


class TestZbuduj(unittest.TestCase):
    def test_przeplyw_saos_juddges(self):
        with tempfile.TemporaryDirectory() as tmp:
            kat = pathlib.Path(tmp)
            zapisz_saos(kat, [
                {"id": 1, "courtType": "COMMON", "courtCases": [{"caseNumber": "II K 336/17"}],
                 "division": {"id": 7}, "judgmentDate": "2018-03-22", "textContent": "x",
                 "referencedRegulations": [{"journalYear": 1997, "journalEntry": 553}]},
                {"id": 2, "courtType": "SUPREME", "courtCases": [{"caseNumber": "I CSK 5/10"}],
                 "judgmentDate": "2010-05-05", "textContent": "art. 415 k.c.", "referencedRegulations": []},
            ])
            zapisz_juddges(kat, [
                {"id": 0, "node_type": "judgment", "_id": "a", "signature": "ii k 336/2017",
                 "date": "2018-03-22 01:00:00.0 CET", "court_name": "Sąd Okręgowy w Łodzi"},
                {"id": 1, "node_type": "judgment", "_id": "b", "signature": "III K 9/99",
                 "date": "1999-01-01 01:00:00.0 CET", "court_name": "Sąd Rejonowy"},
                {"id": 2, "node_type": "legal_base", "isap_id": "WDU20071811287"},
            ], [{"source": 1, "target": 2}])
            try:
                import pyarrow.parquet as pq
                out = kat / "o" / "indeks.parquet"
            except ImportError:
                pq = None
                out = kat / "o" / "indeks.jsonl.gz"
            st, n = oi.zbuduj(kat, out, ["saos", "juddges"], 0, log=lambda s: None)
            self.assertEqual(n, 3)
            self.assertEqual(st["saos"]["z_odeslaniami"], 2)
            if pq:
                w = {r["id"]: r for r in pq.read_table(out).to_pylist()}
            else:
                with gzip.open(out, "rt", encoding="utf-8") as f:
                    w = {r["id"]: r for r in map(json.loads, f)}
            self.assertEqual(w["saos:1"]["zrodla"], ["saos", "juddges"])
            self.assertEqual(w["saos:1"]["sygnatura_norm"], "II K 336/17")
            self.assertEqual(w["saos:1"]["odeslania_zrodlo"], "pole")
            self.assertEqual(w["saos:2"]["zrodla"], ["saos"])
            self.assertEqual(w["saos:2"]["odeslania"], ["art. 415 KC"])
            self.assertEqual(w["saos:2"]["odeslania_zrodlo"], "regex")
            self.assertEqual(w["juddges:b"]["odeslania"], ["Dz.U. 2007 poz. 1287"])


class TestScalOdeslan(unittest.TestCase):
    def test_unia_i_zrodlo(self):
        r = {"odeslania": ["art. 1 KC"], "odeslania_zrodlo": "regex"}
        oi.scal_odeslania(r, {"art. 1 KC", "Dz.U. 2000 poz. 1"}, 1)
        self.assertEqual(r["odeslania"], ["Dz.U. 2000 poz. 1", "art. 1 KC"])
        self.assertEqual(r["odeslania_zrodlo"], "pole")
        oi.scal_odeslania(r, None, 3)
        self.assertEqual(r["odeslania_zrodlo"], "pole+regex")
        r = {"odeslania": [], "odeslania_zrodlo": "brak"}
        oi.scal_odeslania(r, None, 0)
        self.assertEqual(r["odeslania_zrodlo"], "brak")

    def test_zbuduj_scala_odeslania_duplikatu(self):
        with tempfile.TemporaryDirectory() as tmp:
            kat = pathlib.Path(tmp)
            zapisz_saos(kat, [{"id": 1, "courtType": "SUPREME", "courtCases": [{"caseNumber": "I CSK 5/10"}],
                               "judgmentDate": "2010-05-05", "textContent": "art. 415 k.c.", "referencedRegulations": []}])
            zapisz_juddges(kat, [
                {"id": 0, "node_type": "judgment", "_id": "a", "signature": "I CSK 5/10",
                 "date": "2010-05-05 01:00:00.0 CEST", "court_name": "Sąd Najwyższy"},
                {"id": 1, "node_type": "legal_base", "isap_id": "WDU20071811287"}], [{"source": 0, "target": 1}])
            out = kat / "o" / "indeks.parquet"
            try:
                import pyarrow.parquet as pq
            except ImportError:  # fallback jsonl.gz bez pyarrow
                pq = None
                out = kat / "o" / "indeks.jsonl.gz"
            oi.zbuduj(kat, out, ["saos", "juddges"], 0, log=lambda s: None)
            if pq:
                (w,) = pq.read_table(out).to_pylist()
            else:
                with gzip.open(out, "rt", encoding="utf-8") as f:
                    (w,) = map(json.loads, f)
            self.assertEqual(w["odeslania"], ["Dz.U. 2007 poz. 1287", "art. 415 KC"])
            self.assertEqual(w["odeslania_zrodlo"], "pole+regex")  # SAOS: regex z tekstu, JuDDGES: pole


if __name__ == "__main__":
    unittest.main()
