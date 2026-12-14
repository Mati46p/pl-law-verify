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
            kod, ok, zle, szcz, _ = gen_lean.generuj_pelny(p, "DU/1964/60", 'Tytul "z" cudzyslowem \ i -/')
        self.assertIn('"art. i"', kod)
        self.assertIn('"art. xiv"', kod)
        self.assertIn(r'\"z\"', kod)
        naglowek = [x for x in kod.splitlines() if x.startswith("/-!")][0]
        self.assertEqual(naglowek.count("-/"), 1)  # tytul nie zamyka komentarza
        self.assertEqual(zle, 1)  # art. 2 nie istnieje
        self.assertIn("art. 2", szcz[0]["odeslanie"])

    def test_odeslanie_do_uchylonego(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Zgodnie z art. 2 i art. 3 oraz art. 4.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. (uchylony)</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. Tekst.</div>'
            '<div class="unit unit_para pro-text" id="arti_3-para_1"><div>§ 1. (uchylony)</div></div>'
            '<div class="unit unit_para pro-text" id="arti_3-para_2"><div>§ 2. Zob. art. 3 § 1.'
            ' Uchylenie się od skutków jest możliwe.</div></div></div>'
            '<div class="unit unit_arti pro-text" id="arti_6"><div>Art. 6. (uchylony)</div></div>'
        )
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            kod, ok, zle, szcz, uch = gen_lean.generuj_pelny(p, "DU/2000/1", "T")
        self.assertEqual(sorted(u["odeslanie"] for u in uch), ["art. 2", "art. 3 § 1"])
        self.assertEqual(zle, 1)  # art. 4 nie istnieje
        self.assertIn("theorem dead_faults", kod)
        self.assertIn("theorem refs_live_except_faults", kod)
        self.assertEqual(ok, 1)  # art. 3 (zywy)

    def test_przepis_koncowy_do_uchylonego_to_historia(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Zgodnie z art. 2.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. (uchylony)</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. Ustawa wchodzi w życie z dniem'
            ' ogłoszenia, z wyjątkiem art. 2.</div></div>'
        )
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            kod, ok, zle, szcz, uch = gen_lean.generuj_pelny(p, "DU/2000/1", "T")
        self.assertEqual([u["przepis"] for u in uch], ["art. 1"])  # art. 3 (koncowy) nie jest usterka

    def test_komentarz(self):
        self.assertNotIn("-/", gen_lean.bezpieczny_komentarz("a -/ b\n"))


if __name__ == "__main__":
    unittest.main()


class TestZakresWewnetrzny(unittest.TestCase):
    """Odeslanie zbiorcze "art. 2-5": uchylony albo nieistniejacy czlon srodkowy nie jest usterka prawa (#44)."""

    def _gen(self, html):
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            return gen_lean.generuj_pelny(p, "DU/2000/1", "T")

    def test_uchylony_srodek_zakresu_nie_jest_usterka(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Stosuje się art. 2-5.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Tekst.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. (uchylony)</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_4"><div>Art. 4. Tekst.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_5"><div>Art. 5. Tekst.</div></div>'
        )
        kod, ok, zle, szcz, uch = self._gen(html)
        self.assertEqual(uch, [])
        self.assertEqual(zle, 0)
        self.assertEqual(ok, 3)  # art. 2, 4, 5

    def test_uchylony_koniec_zakresu_jest_usterka(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Stosuje się art. 2-4.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Tekst.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. Tekst.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_4"><div>Art. 4. (uchylony)</div></div>'
        )
        kod, ok, zle, szcz, uch = self._gen(html)
        self.assertEqual([u["odeslanie"] for u in uch], ["art. 4 (z: art. 2-4)"])

    def test_nieistniejacy_srodek_zakresu_nie_jest_usterka(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Stosuje się art. 2-4.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Tekst.</div></div>'
            '<div class="unit unit_arti pro-text" id="arti_4"><div>Art. 4. Tekst.</div></div>'
        )
        kod, ok, zle, szcz, uch = self._gen(html)
        self.assertEqual(zle, 0)
        self.assertEqual(ok, 2)


class TestZalaczniki(unittest.TestCase):
    def test_pkt_zalacznika_nie_zlewa_sie_z_trescia(self):
        html = (
            '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Zob. art. 2 pkt 1.</div>'
            '<div class="unit unit_pint pro-text" id="arti_1-pint_1"><div>1) tekst.</div></div></div>'
            '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Tekst.</div></div>'
            '<div class="unit unit_pint pro-text" id="zal_1-pint_1"><div>1) pkt zalacznika.</div></div>'
            '<div class="unit unit_pint pro-text" id="zal_2a-none_1-pint_1"><div>1) inny.</div></div>'
            '<div class="unit unit_arti pro-text" id="zal_1-arti_1"><div>Art. 1. w zalaczniku.</div></div>'
        )
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            kod, ok, zle, szcz, _ = gen_lean.generuj_pelny(p, "DU/2000/1", "Akt")
        self.assertNotIn("zal_", kod)
        self.assertEqual(kod.count('"art. 1"'), 1)  # art. 1 zalacznika nie dubluje art. 1 tresci
        self.assertEqual(zle, 1)  # art. 2 pkt 1 nie istnieje, pkt 1 zalacznika go nie udaje
        self.assertNotIn("dup_0", kod)
