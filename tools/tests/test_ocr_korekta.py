import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[2]))
from tools.ocr_korekta import bramka, diakrytyki, korekta, normalizuj, sklejenia  # noqa: E402
from tools.ocr_korekta.leksykon import Leksykon  # noqa: E402

LEKS = Leksykon({
    "mogą": 500, "są": 900, "obowiązki": 80, "ustawy": 700, "z": 900,
    "dnia": 800, "w": 900, "sprawie": 400, "ustawa": 300, "art": 100, "ust": 100,
    "rozporządzenie": 200, "określa": 150, "zasady": 120, "polsko": 30, "niemiecki": 30,
    "demokratycznego": 40, "stanowienia": 40, "o": 800, "prawa": 300, "i": 900,
    "mają": 400, "maja": 400, "wolność": 50, "osobista": 20, "warszawa": 50,
}, min_czest=2)


class BramkaTest(unittest.TestCase):
    def test_cyfra_nigdy(self):
        for przed, po in [("art.5", "art.6"), ("1997", "1991"), ("ust.2", "ust.3"), ("5a", "5b"),
                          ("l0", "10"), ("12", "1")]:
            ok, powod = bramka.dopusc(przed, po, "", LEKS)
            self.assertFalse(ok, (przed, po))

    def test_odeslania(self):
        self.assertFalse(bramka.dopusc("art", "ast", "", LEKS)[0])
        self.assertFalse(bramka.dopusc("ust", "usł", "", LEKS)[0])
        self.assertFalse(bramka.dopusc("pkt", "pkl", "", LEKS)[0])
        self.assertFalse(bramka.dopusc("§", "5", "", LEKS)[0])
        # oznaczenie litery po "lit." jest nietykalne
        self.assertFalse(bramka.dopusc("o", "ó", "w art. 5 lit.", LEKS)[0])
        self.assertFalse(bramka.dopusc("a", "ą", "ust. 2 pkt", LEKS)[0])

    def test_data_i_nazwa_wlasna(self):
        self.assertFalse(bramka.dopusc("stycznia", "styczmia", "", LEKS)[0])
        self.assertFalse(bramka.dopusc("lipca", "lipea", "", LEKS)[0])
        ok, powod = bramka.dopusc("Kowalski", "Kowalskl", "", LEKS)
        self.assertFalse(ok)
        self.assertEqual(powod, "nazwa własna")

    def test_edycja(self):
        ok, _ = bramka.dopusc("moga", "mogą", "", LEKS)
        self.assertTrue(ok)
        ok, powod = bramka.dopusc("abcdefghij", "wxyefghij", "", Leksykon({"wxyefghij": 9}, 2))
        self.assertFalse(ok)
        self.assertEqual(powod, "edycja>2")

    def test_wynik_musi_byc_znany(self):
        self.assertFalse(bramka.dopusc("moga", "mogę", "", LEKS)[0])
        self.assertTrue(bramka.dopusc("moga", "mogę", "", LEKS, inne={"mogę"})[0])

    def test_rozdzielenie_tylko_spacje(self):
        self.assertTrue(bramka.dopusc("ustawyz", "ustawy z", "", LEKS)[0])
        self.assertFalse(bramka.dopusc("uartust", "u art ust", "", Leksykon({"u": 9, "art": 9, "ust": 9}, 2))[0])
        self.assertFalse(bramka.dopusc("ustawyz", "ustawy w", "", LEKS)[0])


class NormalizujTest(unittest.TestCase):
    def test_dehyfenacja(self):
        t, z = normalizuj.dehyfenacja("odzyskawszy możliwość demokratycz-\nnego stanowienia")
        self.assertEqual(t, "odzyskawszy możliwość demokratycznego stanowienia")
        self.assertEqual(z[0]["zrodlo"], "regula:dehyfenacja")

    def test_dehyfenacja_nie_dla_cyfr_i_wielkich_liter(self):
        for tekst in ("art. 5-\nust. 2", "Polsko-\nNiemiecki", "pkt 1 -\nnastępnie"):
            self.assertEqual(normalizuj.dehyfenacja(tekst)[0], tekst)

    def test_dehyfenacja_zachowuje_lacznik_zlozen(self):
        t, _ = normalizuj.dehyfenacja("polsko-\nniemiecki", lambda s: LEKS.czest(s))
        self.assertEqual(t, "polsko-niemiecki")

    def test_naglowki_i_paginy(self):
        wej = "Dziennik Ustaw – 5 – Poz. 483\nart. 5 ust. 1\n– 6 –\nDziennik Ustaw Nr 78 Poz. 483\nkoniec"
        t, z = normalizuj.normalizuj(wej)
        self.assertEqual(t, "art. 5 ust. 1\nkoniec")
        self.assertEqual(len(z), 3)

    def test_tresc_zawierajaca_poz_zostaje(self):
        t, _ = normalizuj.normalizuj("w poz. 483 załącznika")
        self.assertEqual(t, "w poz. 483 załącznika")

    def test_nfc(self):
        t, _ = normalizuj.normalizuj("mogą")  # a + ogonek rozlozone
        self.assertEqual(t, "mogą")


class SklejeniaTest(unittest.TestCase):
    def test_podzial(self):
        self.assertEqual(sklejenia.podziel("wsprawieustawy", LEKS), ["w", "sprawie", "ustawy"])
        self.assertEqual(sklejenia.podziel("WolnośćOsobista", LEKS), ["Wolność", "Osobista"])
        self.assertEqual(sklejenia.podziel("Ustawadnia", LEKS), ["Ustawa", "dnia"])
        self.assertEqual(sklejenia.podziel("sprawieustawy", LEKS), ["sprawie", "ustawy"])

    def test_trzy_slowa(self):
        self.assertEqual(sklejenia.podziel("ustawazasadyprawa", LEKS), ["ustawa", "zasady", "prawa"])

    def test_znane_slowo_bez_podzialu(self):
        self.assertIsNone(sklejenia.podziel("ustawy", LEKS))
        self.assertIsNone(sklejenia.podziel("xqzvbnm", LEKS))
        self.assertIsNone(sklejenia.podziel("ustawyz", LEKS))  # slowo funkcyjne nie na koncu
        self.assertIsNone(sklejenia.podziel("niewykonane", LEKS))  # "nie" nie jest czescia podzialu


class DiakrytykiTest(unittest.TestCase):
    def test_moga(self):
        self.assertEqual(diakrytyki.popraw("moga", LEKS), "mogą")
        self.assertEqual(diakrytyki.popraw("obowiazki", LEKS), "obowiązki")
        self.assertEqual(diakrytyki.popraw("wolnosc", LEKS), "wolność")
        self.assertEqual(diakrytyki.popraw("Rozporzadzenie", LEKS), "Rozporządzenie")

    def test_wiele_wariantow_remis(self):
        # "maja": zarowno "maja" jak "mają" sa znane -> slowo znane, bez zmiany
        self.assertIsNone(diakrytyki.popraw("maja", LEKS))

    def test_strona_z_ogonkami_tylko_bardzo_czeste(self):
        tekst_normalny = "zażółć gęślą jaźń " * 40
        self.assertEqual(diakrytyki.min_kand_dla(tekst_normalny), diakrytyki.MIN_KAND_NORMALNA)
        self.assertEqual(diakrytyki.min_kand_dla("zwykly tekst bez ogonkow " * 20),
                         diakrytyki.MIN_KAND_BEZ_OGONKOW)
        self.assertIsNone(diakrytyki.popraw("obowiazki", LEKS, min_kand=diakrytyki.MIN_KAND_NORMALNA))
        self.assertEqual(diakrytyki.popraw("moga", LEKS, min_kand=diakrytyki.MIN_KAND_NORMALNA), "mogą")

    def test_znane_slowo_nietkniete(self):
        self.assertIsNone(diakrytyki.popraw("mogą", LEKS))
        self.assertIsNone(diakrytyki.popraw("zzzzz", LEKS))


class PotokTest(unittest.TestCase):
    def test_potok_poprawia_i_nie_rusza_cyfr(self):
        strony = {1: "Dziennik Ustaw – 2 – Poz. 5\nUstawa z dnia 5 maja 1997 r. w art. 5 ust. 2 moga\n"
                     "demokratycz-\nnego stanowienia ustawadnia sa"}
        wyj, zm, stat = korekta.popraw_akt("t_1", strony, korekta.parsuj_warstwy("2,3"), LEKS)
        self.assertIn("w art. 5 ust. 2 mogą", wyj[1])
        self.assertIn("demokratycznego stanowienia ustawa dnia są", wyj[1])
        self.assertNotIn("Dziennik", wyj[1])
        cyfry = sorted(w for w in wyj[1].split() if any(c.isdigit() for c in w))
        self.assertEqual(cyfry, ["1997", "2", "5", "5"])


if __name__ == "__main__":
    unittest.main()
