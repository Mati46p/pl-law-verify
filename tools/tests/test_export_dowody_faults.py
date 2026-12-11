import csv
import json
import pathlib
import sqlite3
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import export_dowody  # noqa: E402

REKORDY = [
    {"eli": "DU/1932/236", "cytat": "zażółć gęślą jaźń – „test”", "do_weryfikacji": True, "tekst": "drzewo_hf"},
    {"eli": "DU/2001/1", "cytat": "zwykły, tekst\nz nową linią", "do_weryfikacji": False},
    {"eli": "DU/2005/7", "cytat": "trzeci"},
]


class TestFaultsExport(unittest.TestCase):
    def setUp(self):
        self.katalog = pathlib.Path(tempfile.mkdtemp())

    def test_csv_wiersze_i_bom(self):
        csv_path, _, _, _ = export_dowody.zapisz_faults(REKORDY, str(self.katalog))
        raw = pathlib.Path(csv_path).read_bytes()
        self.assertTrue(raw.startswith(b"\xef\xbb\xbf"))  # BOM dla Excela
        with open(csv_path, encoding="utf-8-sig", newline="") as f:
            wiersze = list(csv.DictReader(f))
        self.assertEqual(len(wiersze), len(REKORDY))
        self.assertEqual(wiersze[0]["cytat"], REKORDY[0]["cytat"])
        self.assertEqual(wiersze[1]["cytat"], REKORDY[1]["cytat"])  # nowa linia w polu w cudzyslowach
        self.assertEqual(wiersze[2]["tekst"], "")  # brakujacy klucz = pusta komorka
        self.assertEqual(list(wiersze[0]), export_dowody.kolumny(REKORDY))

    def test_sqlite_te_same_kolumny_i_wiersze(self):
        _, db_path, _, _ = export_dowody.zapisz_faults(REKORDY, str(self.katalog))
        con = sqlite3.connect(db_path)
        try:
            n = con.execute("SELECT COUNT(*) FROM faults").fetchone()[0]
            kol = [r[1] for r in con.execute("PRAGMA table_info(faults)")]
            cyt = con.execute("SELECT cytat FROM faults WHERE eli = 'DU/1932/236'").fetchone()[0]
        finally:
            con.close()
        self.assertEqual(n, len(REKORDY))
        self.assertEqual(kol, export_dowody.kolumny(REKORDY))
        self.assertEqual(cyt, REKORDY[0]["cytat"])

    def test_ponowny_zapis_nadpisuje(self):
        export_dowody.zapisz_faults(REKORDY, str(self.katalog))
        _, db_path, _, _ = export_dowody.zapisz_faults(REKORDY[:1], str(self.katalog))
        con = sqlite3.connect(db_path)
        try:
            n = con.execute("SELECT COUNT(*) FROM faults").fetchone()[0]
        finally:
            con.close()
        self.assertEqual(n, 1)

    def test_liczba_wierszy_jak_w_faults_json(self):
        # wejscie z pliku w formie faults.json (lista rekordow), odczytane jak w main()
        plik = self.katalog / "faults.json"
        plik.write_text(json.dumps(REKORDY, ensure_ascii=False), encoding="utf-8")
        rekordy = json.loads(plik.read_text(encoding="utf-8"))
        csv_path, db_path, _, _ = export_dowody.zapisz_faults(rekordy, str(self.katalog))
        with open(csv_path, encoding="utf-8-sig", newline="") as f:
            self.assertEqual(sum(1 for _ in csv.DictReader(f)), len(rekordy))
        con = sqlite3.connect(db_path)
        try:
            self.assertEqual(con.execute("SELECT COUNT(*) FROM faults").fetchone()[0], len(rekordy))
        finally:
            con.close()


if __name__ == "__main__":
    unittest.main()
