import os
import sys
import tempfile
import unittest

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import gen_lean  # noqa: E402

HTML = (
    '<div class="unit unit_arti pro-text" id="arti_I"><div>Art. I. Zmiana "x" \ -/ i art. 2.</div></div>'
    '<div class="unit unit_arti pro-text" id="arti_XIV"><div>Art. XIV. Tekst.</div></div>'
)


class TestNietypoweAdresy(unittest.TestCase):
    def test_rzymskie_i_znaki_specjalne(self):
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(HTML)
            kod, ok, zle, szcz = gen_lean.generuj_pelny(p, "DU/1964/60", 'Tytul "z" cudzyslowem \ i -/')
        self.assertIn('"art. i"', kod)
        self.assertIn('"art. xiv"', kod)
        self.assertIn(r'\"z\"', kod)
        naglowek = [x for x in kod.splitlines() if x.startswith("/-!")][0]
        self.assertEqual(naglowek.count("-/"), 1)  # tytul nie zamyka komentarza
        self.assertEqual(zle, 1)  # art. 2 nie istnieje
        self.assertIn("art. 2", szcz[0]["odeslanie"])

    def test_komentarz(self):
        self.assertNotIn("-/", gen_lean.bezpieczny_komentarz("a -/ b\n"))


if __name__ == "__main__":
    unittest.main()
