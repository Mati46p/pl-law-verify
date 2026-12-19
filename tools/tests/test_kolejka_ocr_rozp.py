import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import kolejka_ocr_rozp as k  # noqa: E402
import ocr_noc_rozp as o  # noqa: E402


class TestKolejka(unittest.TestCase):
    def test_kolejka(self):
        with tempfile.TemporaryDirectory() as t:
            d = pathlib.Path(t)
            lista = [{"year": 2020, "pos": i, "type": "Rozporządzenie"} for i in (1, 2, 3, 4)]
            (d / "eli_wszystko_inforce.json").write_text(json.dumps({"DU": lista}), encoding="utf-8")
            for s in ("html_rozp", "pdf_rozp", "ocr_uklad/2020_3"):
                (d / s).mkdir(parents=True)
            (d / "html_rozp" / "2020_1.html").write_text("x")
            for i in (2, 3):
                (d / "pdf_rozp" / f"2020_{i}.pdf").write_bytes(b"%PDF")
            (d / "ocr_uklad" / "2020_3" / "p-1.json").write_text("{}")
            cache = {"2020_2": {"str": 2, "tekst": False}, "2020_3": {"str": 1, "tekst": False}}
            r = k.kolejka(d, cache)
            self.assertEqual(r["skany_do_ocr"], [{"akt": "2020_2", "strony": 2}])
            self.assertEqual(r["brak_tekstu"], ["2020_4"])
            self.assertEqual(r["ocr_wykonany"], 1)

    def test_warianty_linii(self):
        tak = [r'C:\Users\x\.elan\bin\lake.exe build PlLaw', 'lake env lean X.lean', r'"C:\a b\lake.exe" exe foo',
               'lean --run x.lean', 'python tools/build_all.py', 'python build_all.py --x', 'python -m tools.pokrycie_6129',
               r'C:\py\python.exe C:\wt\r\tools\bramka_danych.py --docs', r'pwsh -File tools\noc_przeliczenie.ps1']
        nie = [r'python C:\lean-us-law\skrypt.py', 'python tools/fetch_rozp_eli.py raport', 'lake --version',
               r'notepad C:\x\lean\a.txt', 'python tools/kolejka_ocr_rozp.py']
        for c in tak:
            self.assertTrue(o.koliduje(c), c)
        for c in nie:
            self.assertFalse(o.koliduje(c), c)

    def test_blokada(self):
        self.assertEqual(o.kolidujace([(5, "lake build PlLaw"), (6, "python x.py"), (7, "pwsh noc_przeliczenie.ps1")]), [5, 7])
        self.assertEqual(o.kolidujace([(6, "python tools/fetch_rozp_eli.py")]), [])


if __name__ == "__main__":
    unittest.main()
