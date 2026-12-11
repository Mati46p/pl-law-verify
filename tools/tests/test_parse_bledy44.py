"""Testy regresyjne dziewieciu bledow parsera z #44 (kazdy: najpierw czerwony, potem poprawka)."""
import os
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import parse_act  # noqa: E402

LINK = '<a class="pro-lexlink" href="https://api.sejm.gov.pl/eli/acts/{}/text.html">{}</a>'


def jedn(rodzaj: str, jid: str, naglowek: str, tekst: str, dzieci: str = "", po: str = "") -> str:
    return (f'<div class="unit unit_{rodzaj} pro-text" id="{jid}"><h3>{naglowek}</h3><div class="unit-inner">'
            f'<div class="pro-text">{tekst}</div>{dzieci}{po}</div></div>')


def parsuj_html(*czesci: str) -> dict:
    with tempfile.NamedTemporaryFile("w", suffix=".html", delete=False, encoding="utf-8") as f:
        f.write("<html><body>" + "".join(czesci) + "</body></html>")
    try:
        return parse_act.parsuj(f.name)
    finally:
        os.unlink(f.name)


class TestBledy44(unittest.TestCase):
    def setUp(self):
        self._stary = parse_act._SLOWNIK
        parse_act._SLOWNIK = [(("kode", "post", "cywi"), "DU/1964/296")]

    def tearDown(self):
        parse_act._SLOWNIK = self._stary

    def test_ustep_z_numerem_uchylony(self):
        w = parsuj_html(jedn("arti", "arti_2", "Art. 2.", "", jedn("para", "arti_2-para_1", "1.", "1. (uchylony)")
                             + jedn("para", "arti_2-para_1a", "1a.", "1a. (uchylony)")
                             + jedn("para", "arti_2-para_2", "2.", "2. Treść.")))
        u = {j["id"]: j["uchylona"] for j in w["jednostki"]}
        self.assertTrue(u["arti_2-para_1"])
        self.assertTrue(u["arti_2-para_1a"])
        self.assertFalse(u["arti_2-para_2"])

    def test_zakres_art_ma_srodek(self):
        w = parsuj_html(*(jedn("arti", f"arti_{n}", f"Art. {n}.", "Treść.") for n in (6, 7, 8)),
                        jedn("arti", "arti_9", "Art. 9.", "Zastrzeżenie art. 6-8."))
        self.assertEqual(sorted(o["art"] for o in w["odeslania"]), ["6", "7", "8"])

    def test_zakres_z_indeksem_gornym_ma_cel_przy_kazdym(self):
        w = parsuj_html(jedn("arti", "arti_4", "Art. 4.", "Stosuje się przepisy art. 598<sup>6</sup>-598<sup>9</sup> Kodeksu postępowania cywilnego."))
        arty = {o["art"]: o["cel"] for o in w["odeslania_obce"]}
        self.assertEqual(set(arty), {"598^6", "598^7", "598^8", "598^9"})
        self.assertEqual(set(arty.values()), {"DU/1964/296"})

    def test_alias_ustawy_ma_cel_z_lexlinku_definicji(self):
        a15 = jedn("arti", "arti_15", "Art. 15.",
                   "Stosuje się art. 3-20 ustawy z dnia 30 sierpnia 1996 r. o komercjalizacji i prywatyzacji (" +
                   LINK.format("DU/1996/561", "Dz. U. Nr 118, poz. 561") + "), zwanej dalej „ustawą o komercjalizacji”.")
        a16 = jedn("arti", "arti_16", "Art. 16.", "Cel z art. 55 ust. 1 pkt 1 ustawy o komercjalizacji.")
        w = parsuj_html(a15, a16)
        o = [x for x in w["odeslania_obce"] if x["z"] == "arti_16"]
        self.assertEqual([(x["art"], x["cel"]) for x in o], [("55", "DU/1996/561")])

    def test_tytul_zalacznika_nie_dostaje_celu_aktu_zmienianego(self):
        pkt = jedn("pint", "arti_1-pint_11", "11)",
                   "w załączniku nr 14 do ustawy „Plany, o których mowa w art. 9 pkt 14 ustawy z dnia 27 sierpnia 2009 r. "
                   "o finansach publicznych” plan otrzymuje brzmienie.")
        art = jedn("arti", "arti_1", "Art. 1.", "W ustawie budżetowej (" + LINK.format("DU/2024/122", "Dz. U. poz. 122") +
                   ") wprowadza się następujące zmiany:", pkt)
        w = parsuj_html(art)
        o = [x for x in w["odeslania_obce"] if x["z"] == "arti_1-pint_11" and x["art"] == "9"]
        self.assertEqual(len(o), 1)
        self.assertIsNone(o[0]["cel"])

    def test_ogon_przypisu_nie_jest_doklejony_do_litery(self):
        cyt = ('<div class="cite-box pro-rplc-text"><div class="cite-body">'
               '<div class="unit unit_para pro-rplc-text" id="arti_1-pint_3-lett_b-para_4"><h3>§ 4.</h3>'
               '<div class="unit-inner"><div class="pro-rplc-text">Treść cytatu.</div></div></div></div></div>')
        lit = jedn("lett", "arti_1-pint_3-lett_b", "b)", "§ 4 otrzymuje brzmienie:", po=cyt + '<div class="pro-text">1296, 1585, 1626, 1741 i 1924.</div>')
        w = parsuj_html(jedn("arti", "arti_1", "Art. 1.", "", jedn("pint", "arti_1-pint_3", "3)", "w art. 505:", lit)))
        t = {j["id"]: j["tekst"] for j in w["jednostki"]}
        self.assertNotIn("1296", t["arti_1-pint_3-lett_b"])
        self.assertIn("otrzymuje brzmienie", t["arti_1-pint_3-lett_b"])

    def test_tekst_po_cytacie_inny_niz_lista_numerow_zostaje(self):
        cyt = '<div class="cite-box pro-rplc-text"><div class="cite-body"></div></div>'
        lit = jedn("lett", "arti_1-lett_a", "a)", "po wyrazach:", po=cyt + '<div class="pro-text">dodaje się wyrazy.</div>')
        w = parsuj_html(jedn("arti", "arti_1", "Art. 1.", "", lit))
        t = {j["id"]: j["tekst"] for j in w["jednostki"]}
        self.assertIn("dodaje się wyrazy", t["arti_1-lett_a"])

    def test_artykul_slowem_nie_jest_art_bez_numeru(self):
        w = parsuj_html(jedn("arti", "arti_1", "Artykuł 1.", "Artykuł 1. Zakres"), jedn("arti", "arti_2", "Artykuł 2", "Artykuł 2 Podatki"),
                        jedn("arti", "arti_3", "x", "Zakres bez numeru"))
        bez = [u["id_html"] for u in w["usterki_zrodla"] if u["rodzaj"] == "art_bez_numeru"]
        self.assertEqual(bez, ["arti_3"])

    def test_kwota_po_myslniku_nie_jest_zakresem_artykulow(self):
        w = parsuj_html(jedn("arti", "arti_18", "Art. 18.", "Treść."),
                        jedn("arti", "arti_19", "Art. 19.", "Refundacja, o której mowa w art. 18 – 306 000 000,00 zł."))
        self.assertLess(len(w["odeslania"]) + len(w["odeslania_obce"]), 5)

    def test_ustep_z_indeksem_i_spojnikiem_bez_spacji(self):
        w = parsuj_html(jedn("arti", "arti_5", "Art. 5.", "Treść."), jedn("arti", "arti_6", "Art. 6.", "Zgodnie z art. 5 ust. 2^1i2^2 stosuje się."))
        o = w["odeslania"][0]
        self.assertEqual((o["art"], o["ust"]), ("5", "2^1"))


if __name__ == "__main__":
    unittest.main()
