"""Przyczyny odeslan, ktore nie trafiaja w zywa jednostke (#70): check_refs.klasyfikuj + graf_all."""
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import check_refs  # noqa: E402
import graph_all  # noqa: E402


def j(jid, tekst="x", uchylona=False):
    return {"id": jid, "rodzaj": "x", "tekst": tekst, "uchylona": uchylona}


def o(z, art, ust=None, tekst=None, **kw):
    return {"z": z, "art": art, "ust": ust, "pkt": None, "lit": None, "tekst": tekst or f"art. {art}", **kw}


def przyczyny(jednostki, odeslania):
    w = {"jednostki": jednostki, "odeslania": odeslania}
    return [(r["przyczyna"], r["status"]) for r in check_refs.klasyfikuj(w)]


USTAWA = [j("arti_1"), j("arti_1-para_1"), j("arti_2"), j("arti_5"), j("arti_9", "Art. 9. (uchylony)", True)]


class TestKlasyfikuj(unittest.TestCase):
    def test_istniejacy_cel_nie_jest_usterka(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "1")]), [])

    def test_akt_bez_artykulow_to_wada_zrodla(self):
        rozp = [j("para_1"), j("para_1-ust_1"), j("para_2")]
        self.assertEqual(przyczyny(rozp, [o("para_2", "98b")]), [("akt_bez_artykulow", "ambiguous")])

    def test_paragraf_w_akcie_bez_paragrafow(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "328", tekst="art. 328 § 1")]),
                         [("paragraf_w_akcie_bez_paragrafow", "ambiguous")])

    def test_paragraf_w_akcie_z_paragrafami_to_nie_ta_przyczyna(self):
        kodeks = [j("arti_1"), j("arti_1-para_1", "§ 1. tresc"), j("arti_2")]
        self.assertEqual(przyczyny(kodeks, [o("arti_2", "77", tekst="art. 77 § 1")]), [("brak_artykulu", "usterka")])

    def test_indeks_gorny_sklejony_z_nastepnym_slowem(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "31^1stosuje", tekst="art. 31^1stosuje")]),
                         [("indeks_gorny_sklejony", "ambiguous")])

    def test_brak_artykulu_to_realna_usterka(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "7")]), [("brak_artykulu", "usterka")])

    def test_brak_podjednostki(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "5", "3")]), [("brak_podjednostki", "usterka")])

    def test_zalacznik_nie_jest_rozstrzygany_po_adresie_aktu(self):
        jed = USTAWA + [j("zal_1-pint_1")]
        self.assertEqual(przyczyny(jed, [o("zal_1-pint_1", "77")]), [("zalacznik", "ambiguous")])

    def test_uchylony_w_tekscie_obowiazujacym_to_usterka(self):
        jed = USTAWA + [j("arti_2-para_1", "1. Zgodnie z art. 9.")]
        self.assertEqual(przyczyny(jed, [o("arti_2-para_1", "9")]), [("uchylony_w_tekscie_obowiazujacym", "usterka")])

    def test_uchylony_z_przepisu_przejsciowego_to_historia(self):
        jed = USTAWA + [j("arti_2-para_1", "1. Do dnia 31 grudnia 2010 r. stosuje sie art. 9.")]
        self.assertEqual(przyczyny(jed, [o("arti_2-para_1", "9")]), [("przepis_przejsciowy", "historia")])

    def test_srodek_zakresu_pomijany(self):
        self.assertEqual(przyczyny(USTAWA, [o("arti_2", "7", zakres_wewn=True)]), [])


class TestGrafPrzyczyny(unittest.TestCase):
    def test_poza_baza_rozbite_na_przyczyny(self):
        w = {"jednostki": [j("para_1"), j("para_2")], "odeslania": [o("para_2", "98b")], "linki": []}
        _, _, _, licz = graph_all.zbuduj({}, {"DU/2000/1": w})
        self.assertEqual((licz["poza_baza"], licz["poza_baza:akt_bez_artykulow"]), (1, 1))


if __name__ == "__main__":
    unittest.main()
