"""Reguly dodane po kontroli 100 znalezisk (#123): odeslania do innych aktow, przepisy jednorazowe, luki po uchylonych
rozdzialach, "(utracił moc)". Kazda para: przypadek falszywy z kontroli i podobny przypadek, ktory ma zostac usterka."""
import os
import pathlib
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import check_refs  # noqa: E402
import gen_lean  # noqa: E402
import parse_act  # noqa: E402


def j(rodzaj: str, jid: str, tekst: str) -> str:
    return f'<div class="unit unit_{rodzaj} pro-text" id="{jid}">{tekst}</div>'


class Baza(unittest.TestCase):
    def setUp(self):
        self._stary = parse_act._SLOWNIK
        parse_act._SLOWNIK = []

    def tearDown(self):
        parse_act._SLOWNIK = self._stary

    def plik(self, *czesci: str) -> str:
        with tempfile.NamedTemporaryFile("w", suffix=".html", delete=False, encoding="utf-8") as f:
            f.write("<html><body>" + "\n".join(czesci) + "</body></html>")
        self.addCleanup(os.unlink, f.name)
        return f.name

    def generuj(self, *czesci: str):
        luki: list = []
        kod, _, _, brak, uchylone = gen_lean.generuj_pelny(self.plik(*czesci), "DU/2000/1", "Ustawa", None, luki)
        return kod, brak, uchylone, luki


class TestOdeslaniaObce(Baza):
    def obce(self, tekst: str) -> bool:
        m = parse_act.REF_RE.search(tekst)
        return bool(m["dalej"]) or parse_act._obce_w_tekscie(tekst, m)[0]

    def test_inny_akt(self):
        for t in ("art. 91—95 K.p.a.", "art. 130 § 5 kkw.", "art. 1142^1 i art. 1142^4 k.p.c.;", "art. 185a k.p.k. jest",
                  "art. 153 i 154 Kodek- su pracy.", "art. 22 powyższej konwencji handlowej.",
                  "art. 24a lub art. 184 przepisów emerytalnych, dodatek", "art. 1 ust. 2 decyzji wykonawczej Komisji 2014/880/UE",
                  "art. 6 ust. 2–4 załącznika I do rozporządzenia 651/2014/UE",
                  "art. 39 ust. 1 lit. d ppkt iii tiret drugie rozporządzenia 2018/848",
                  "art. 87 ust. 3 ustaw wymienionych w ust. 4.", "art. 23 ust. 2 akapit drugi lub art. 27 rozporządzenia 2017/1129",
                  "art. 24 ust. 1—3 ustawy."):
            self.assertTrue(self.obce(t), t)

    def test_wlasny_akt(self):
        for t in ("art. 14 pkt 1 i 2.", "art. 65 ust. 8, badania kontrolne", "art. 13 ust. 2 pkt 2 lit. a, w oprogramowaniu",
                  "art. 4 ust. 4 i art. 6 stosuje się", "art. 5 kwotę", "art. 30i ust. 1, lub podał", "art. 7 ust. 1 lit. a, oraz wnioski"):
            self.assertFalse(self.obce(t), t)

    def test_akt_bez_artykulow(self):
        _, brak, _, _ = self.generuj(j("para", "para_1", "§ 1. Wniosek, o którym mowa w art. 93 ust. 2a, składa się na piśmie."))
        self.assertEqual(brak, [])

    def test_cel_w_pominietym_artykule(self):
        _, brak, _, _ = self.generuj(j("arti", "arti_1", "Art. 1. Zwolnienia, o których mowa w art. 2 pkt 2, stanowią pomoc."),
                                     j("arti", "arti_2", "Art. 2. (pominięte)"))
        self.assertEqual(brak, [])

    def test_brak_celu_w_ustawie_zostaje(self):
        _, brak, _, _ = self.generuj(j("arti", "arti_1", "Art. 1. Decyzja, o której mowa w art. 14, jest ostateczna."),
                                     j("arti", "arti_2", "Art. 2. Tekst."))
        self.assertEqual([b["przepis"] for b in brak], ["art. 1"])


class TestPrzejsciowe(unittest.TestCase):
    def test_wyciszane(self):
        for t in ("Art. 86a. Przepisu art. 86 ust. 1 pkt 1 nie stosuje się w roku 2013.",
                  "określoną w art. 34, w brzmieniu obowiązującym w dniu 31 grudnia 2006 r.",
                  "informację, o której mowa w art. 4, przekazuje w terminie 2 miesięcy od dnia wejścia w życie ustawy.",
                  "raport, o którym mowa w art. 88 ust. 1, za 2019 r. sporządza się do dnia 30 listopada 2020 r."):
            self.assertTrue(check_refs.przejsciowy({"arti_9": t}, "arti_9"), t)

    def test_zostaja(self):
        for t in ("w trybie określonym w art. 92 ust. 3 i 4.",
                  "ustawy z dnia 6 czerwca 1997 r. – Kodeks karny (Dz. U. z 2001 r. poz. 5), o której mowa w art. 65",
                  "sprawozdanie, o którym mowa w art. 30i, przekazuje się do dnia 31 marca każdego roku",
                  "o którym mowa w art. 7 rozporządzenia 2017/1129"):
            self.assertFalse(check_refs.przejsciowy({"arti_9": t}, "arti_9"), t)

    def test_ustep_do_ktorego_odsyla(self):
        teksty = {"arti_84": "Art. 84.", "arti_84-para_1": "1. Prawo złożenia wniosku w okresie 2 miesięcy od dnia wejścia w życie ustawy.",
                  "arti_84-para_2": "2. Opłata wynosi 5 zł, zgodnie z art. 7.",
                  "arti_84-para_3": "3. Wniosek, o którym mowa w ust. 1, zawiera dane określone w art. 7 ust. 3."}
        self.assertTrue(check_refs.przejsciowy(teksty, "arti_84-para_3"))
        self.assertFalse(check_refs.przejsciowy(teksty, "arti_84-para_2"))


class TestLuki(Baza):
    def luki(self, miedzy: str) -> list:
        kod, _, _, luki = self.generuj(j("arti", "arti_1", "Art. 1. Tekst."), miedzy, j("arti", "arti_5", "Art. 5. Tekst."))
        self.kod = kod
        return luki

    def test_uchylony_rozdzial(self):
        for t in ("<p>Rozdział 2 (uchylony)</p>", "<p>DZIAŁ JEDENASTY (uchylony)</p>", "<p>(Rozdział 3 – uchylony)</p>",
                  "<p>Rozdział 2 Przepisy karne (uchylony)</p>", "<p>art. 2–4 skreślone (Dz.U. z 2001 r.)</p>"):
            self.assertEqual(self.luki(t), [], t)
        self.assertIn("artNums := [1, 2, 3, 4, 5]", self.kod)

    def test_prawdziwa_luka(self):
        for t in ("<p>Rozdział 2 Przepisy karne</p>", "", j("para", "arti_1-para_2", "2. (uchylony)"),
                  "<p>Rozdział 2</p>" + j("arti", "arti_1a", "Art. 1a. (uchylony)")):
            self.assertEqual(len(self.luki(t)), 1, t)


class TestUtracilMoc(unittest.TestCase):
    def test_jak_uchylony(self):
        for t in ("Art. 5. (utracił moc).", "§ 4. (utracił moc)", "4) (utraciło moc)", "2. (uchylony)"):
            self.assertTrue(parse_act.UCHYLONA_RE.match(t), t)
        self.assertFalse(parse_act.UCHYLONA_RE.match("4. Decyzja, która utraciła moc, podlega zwrotowi."))


if __name__ == "__main__":
    unittest.main()


def test_zgubiony_numer():
    from gen_lean import zgubiony_numer
    a47k, u2 = (("art", "47k"),), (("art", "5"), ("ust", "2"))
    ist = {a47k, a47k + (("pkt", "8"),), a47k + (("pkt", "9"),), (("art", "5"),), u2, u2 + (("lit", "c"),)}
    assert zgubiony_numer(a47k + (("pkt", "1"),), ist)  # art. 47k zaczyna sie od pkt 8: pkt 1 zgubil odczyt
    assert not zgubiony_numer(a47k + (("pkt", "12"),), ist)  # za ostatnim: blad odeslania zostaje znaleziskiem
    assert not zgubiony_numer(a47k + (("pkt", "8a"),), ist)  # numer z litera mogl nigdy nie istniec
    assert zgubiony_numer(u2 + (("lit", "b"),), ist) and not zgubiony_numer(u2 + (("lit", "d"),), ist)
    assert not zgubiony_numer(u2, ist) and not zgubiony_numer((("art", "7"), ("ust", "1")), {(("art", "5"),)})


def test_termin_calego_aktu():
    from build_all import CALY_AKT_DO_RE
    assert CALY_AKT_DO_RE.search("§ 20. Rozporządzenie obowiązuje do dnia 30 czerwca 2021 r.")
    assert not CALY_AKT_DO_RE.search("Przepis ust. 1 obowiązuje do dnia 30 czerwca 2021 r.")


def test_rok_to_data_nie_kwota():
    from check_refs import _jednorazowy
    for t in ("Grzywna od 2000 zł do 5000 zł", "pojazd o masie do 2000 kg", "osobom urodzonym przed 1 stycznia 1949 r.",
              "świadczenie przysługuje od 1999 r.", "od dnia 1 stycznia 2004 r. opłatę pobiera gmina"):
        assert not _jednorazowy(t, 2026), t
    for t in ("w 2007 r. dotację ustala się", "w latach 2004–2006", "za rok 2008", "do dnia 31 grudnia 2010 r."):
        assert _jednorazowy(t, 2026), t


def test_luka_nie_z_cudzej_ustawy(tmp_path):
    from gen_lean import luki_wyjasnione
    wzor = '<div id="arti_4"><p>Art. 4. {}</p></div><div id="arti_6"><p>Art. 6. Tekst.</p></div>'
    p = tmp_path / "a.html"
    p.write_text(wzor.format("W ustawie z dnia 1 maja 1990 r. o cłach art. 5 skreśla się."), encoding="utf-8")
    assert luki_wyjasnione(str(p), [(4, 6)]) == []
    p.write_text(wzor.format("Zadania wykonuje gmina. Art. 5 skreślony"), encoding="utf-8")
    assert luki_wyjasnione(str(p), [(4, 6)]) == [(4, 6)]


def _obce(tmp_path, tresc):
    from parse_act import parsuj
    from tekst_do_html import konwertuj
    p = tmp_path / "x.html"
    p.write_text(konwertuj(tresc), encoding="utf-8")
    w = parsuj(str(p))
    return [o["tekst"] for o in w["odeslania"]], [o["tekst"] for o in w["odeslania_obce"]]


def test_akt_w_czesci_wspolnej_wyliczenia(tmp_path):
    wew, obce = _obce(tmp_path, "### Art. 1. Zakres ustawy.\n### Art. 2. Zalicza się zatrudnienie:\n1) w komórkach, o których mowa w art. 36,\n"
                      "2) jako inspektorzy, o których mowa w art. 38 – ustawy z dnia 28 września 1991 r. o kontroli skarbowej.\n")
    assert not wew and len(obce) == 2
    wew, _ = _obce(tmp_path, "### Art. 1. Zakres ustawy.\n### Art. 2. Zalicza się zatrudnienie:\n1) w komórkach, o których mowa w art. 36,\n2) inne.\n")
    assert wew == ["art. 36"]  # bez nazwy innego aktu blad zostaje znaleziskiem


def test_punkty_w_jednym_wierszu():
    from tekst_do_html import rozetnij_punkty
    assert rozetnij_punkty("1)rekrutuje asystentów; 2)wyznacza osobę; 3)wspiera.").split("\n") == ["1)rekrutuje asystentów;", "2)wyznacza osobę;", "3)wspiera."]
    assert "\n" not in rozetnij_punkty("1) kwoty; 3) inne")


def test_zgubione_polpauzy():
    from cel_w_zrodle import bez_kresek, rozbij_zakres
    assert rozbij_zakres("26", {"1", "2", "3", "4", "5", "6"}, 2) == ("2", "6") and rozbij_zakres("26", {"2", "6"}) is None
    assert bez_kresek("art. 5 ust. 2 " * 60) and not bez_kresek("art. 5 ust. 2 i art. 7–9 " * 60)


def test_termin_innego_przepisu():
    from przeterminowanie import trafienia
    for t in ("Przepisy wykonawcze wydane na podstawie art. 18 zachowują moc do dnia 31 grudnia 2016 r.",
              "Przepis art. 77a ustawy zmienianej w art. 1 traci moc z dniem 1 lipca 2017 r.",
              "Do dnia 31 grudnia 1998 r. zachowują moc przepisy wydane na podstawie art. 18.",
              "Umowa, o której mowa w art. 7 ust. 1, obowiązuje do dnia 31 grudnia 2023 r.",
              "Do podatników, którzy w latach 1994-1996 nabyli prawo, stosuje się ust. 4.",
              "Stosuje się przepisy ustawy z dnia 29 kwietnia 2004 r. o wsparciu tworzenia w latach 2004–2006 lokali socjalnych."):
        assert trafienia(t) == [], t
    for t in ("Przepis ust. 5 obowiązuje do dnia 31 sierpnia 2006 r.", "Ustawa traci moc z dniem 31 grudnia 2019 r.",
              "Do dnia 31 grudnia 2019 r. do ewidencji odpadów stosuje się przepisy dotychczasowe.",
              "Stawki te stosuje się do dnia 31 grudnia 2022 r.", "W latach 2018–2020 przepisy art. 14 stosuje się odpowiednio."):
        assert trafienia(t), t


def test_uwagi_z_drugiego_przegladu(tmp_path):
    from przeterminowanie import trafienia
    for t in ("Niniejsza ustawa, z wyjątkiem art. 5, traci moc z dniem 31 grudnia 2019 r.", "Art. 7. Traci moc z dniem 31 grudnia 2019 r."):
        assert trafienia(t), t
    # "- rozporzadzeniem moze okreslic" to forma dzialania ministra, nie nazwa aktu, do ktorego nalezy art. 99
    wew, _ = _obce(tmp_path, "### Art. 1. Zakres ustawy.\n### Art. 2. Zadania wykonuje:\n1) podmiot, o którym mowa w art. 99,\n"
                   "2) minister – rozporządzeniem może określić tryb.\n")
    assert wew == ["art. 99"]
    assert not check_refs.PRZEJSCIOWY_SCISLE_RE.search("Zadania z art. 99 wykonuje się do czasu wydania decyzji.")
