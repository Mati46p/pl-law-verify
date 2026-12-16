"""fetch_brak_tekstu: 'pobrano' to plik na dysku, 'wynik' mowi, czy akt ma tekst."""
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import fetch_brak_tekstu as f  # noqa: E402


def ocr(dane, st, strony):
    k = dane / "ocr_uklad" / st
    k.mkdir(parents=True)
    for n, t in strony.items():
        (k / f"p-{n}.txt").write_text(t, encoding="utf-8")


class TestOcena(unittest.TestCase):
    def setUp(self):
        self.t = tempfile.TemporaryDirectory()
        self.d = pathlib.Path(self.t.name)

    def tearDown(self):
        self.t.cleanup()

    def test_stan_ocr_ucina_na_przerwie_i_pustej(self):
        ocr(self.d, "2026_1", {1: "a", 2: "bb", 4: "dd"})
        self.assertEqual(f.stan_ocr(self.d, "2026_1"), (2, 3))
        ocr(self.d, "2026_2", {1: "a", 2: "  "})
        self.assertEqual(f.stan_ocr(self.d, "2026_2"), (1, 1))
        self.assertEqual(f.stan_ocr(self.d, "brak"), (0, 0))

    def test_pdf_z_ocr_ma_tekst(self):
        ocr(self.d, "2026_1", {1: "tekst"})
        r = {"akt": "DU/2026/1", "pobrano": "pdf", "przyczyna": "plik juz na dysku"}
        f.ocena_wyniku(r, "2026_1", "DU/2026/1", self.d, {"DU/2026/1": "brak"})
        self.assertEqual((r["wynik"], r["zrodlo_tekstu"], r["ocr_stron"]), ("ma_tekst", "ocr_uklad", 1))

    def test_pdf_bez_ocr_to_brak_tekstu(self):
        r = {"akt": "DU/2026/2", "pobrano": "pdf", "przyczyna": "x"}
        f.ocena_wyniku(r, "2026_2", "DU/2026/2", self.d, {})
        self.assertEqual(r["wynik"], "brak_tekstu")
        self.assertIn("OCR", r["powod"])

    def test_inne_zrodlo_z_tekst_aktualny(self):
        r = {"akt": "DU/1950/1", "pobrano": "pdf", "przyczyna": "x"}
        f.ocena_wyniku(r, "1950_1", "DU/1950/1", self.d, {"DU/1950/1": "lawcodex"})
        self.assertEqual((r["wynik"], r["zrodlo_tekstu"]), ("ma_tekst", "lawcodex"))

    def test_nic_pobrane(self):
        r = {"akt": "DU/1/1", "pobrano": "nic", "przyczyna": "HTTP 404"}
        f.ocena_wyniku(r, "1_1", "DU/1/1", self.d, {})
        self.assertEqual((r["wynik"], r["powod"]), ("brak_tekstu", "HTTP 404"))


if __name__ == "__main__":
    unittest.main()
