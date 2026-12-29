import glob
import os
import sys
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import parse_act  # noqa: E402

KORZEN = os.environ.get("LEAN_PL_LAW_ROOT", os.path.dirname(os.path.dirname(KATALOG)))


def znajdz(*segmenty: str) -> str | None:
    """Szuka pliku w worktree, potem w katalogu glownym repo (dane sa ignorowane przez git)."""
    for baza in (os.path.dirname(os.path.dirname(KATALOG)), KORZEN):
        p = os.path.join(baza, *segmenty)
        if os.path.exists(p):
            return p
    return None


class TestKC(unittest.TestCase):
    def test_kc_liczby(self):
        p = znajdz("samples", "2024_1061.html")
        if not p:
            self.skipTest("brak samples/2024_1061.html")
        w = parse_act.parsuj(p)
        self.assertEqual(len(w["jednostki"]), 2916)
        # 102 -> 99: trzy odeslania w obwieszczeniu ("art. 16 i art. 26 ustawy z dnia 13 lipca 2023 r.") dotycza
        # obcych ustaw zmieniajacych, nie KC (#10)
        # 99 -> 117: zakresy "art. 444-448" itp. daja teraz odeslania takze do srodkowych artykulow (#44)
        self.assertEqual(len(w["odeslania"]), 117)
        self.assertEqual(sorted(o["z"] for o in w["odeslania_obce"] if o["z"].startswith("pass_")),
                         ["pass_2-pint_1", "pass_2-pint_2", "pass_2-pint_3"])
        self.assertEqual(w["usterki_zrodla"], [])
        # 141 jednostek "(uchylony)" (98 artykulow); zadne z 99 odeslan wewnetrznych nie wskazuje uchylonej (#13)
        # 141 -> 143: art. z adnotacja "(utracił moc)" tez nie obowiazuja (#123)
        self.assertEqual(sum(j["uchylona"] for j in w["jednostki"]), 143)


class TestOdpornosc(unittest.TestCase):
    def test_pliki_html_bez_wyjatku(self):
        d = znajdz("data", "html")
        # pelny zbior (tysiace aktow) sprawdza tools/diagnose.py; tu stala probka 30
        pliki = sorted(glob.glob(os.path.join(d, "*.html")))[:30] if d else []
        if not pliki:
            self.skipTest("brak data/html")
        for f in pliki:
            with self.subTest(plik=os.path.basename(f)):
                w = parse_act.parsuj(f)
                self.assertIn("usterki_zrodla", w)

    def test_pusty_i_uszkodzony_html(self):
        import tempfile
        for tresc in (b"", b"<div><div class='unit unit_arti pro-text' id='a1'>Art. 1.", b"\xff\xfe</div></div>"):
            with tempfile.NamedTemporaryFile(suffix=".html", delete=False) as f:
                f.write(tresc)
            try:
                w = parse_act.parsuj(f.name)
                self.assertIsInstance(w["usterki_zrodla"], list)
            finally:
                os.unlink(f.name)


class TestAktZmieniany(unittest.TestCase):
    """Odeslania w ustawie zmieniajacej dotycza aktu zmienianego, nie wewnetrznego (#9)."""

    def _parsuj(self, html: str) -> dict:
        import tempfile
        with tempfile.NamedTemporaryFile(suffix=".html", delete=False, mode="w", encoding="utf-8") as f:
            f.write(html)
        try:
            return parse_act.parsuj(f.name)
        finally:
            os.unlink(f.name)

    def test_zmiana_cudzego_aktu_nie_jest_wewnetrzna(self):
        w = self._parsuj(
            "<div class='unit unit_arti pro-text' id='arti_1'>Art. 1. W ustawie z dnia 1 stycznia 2000 r. "
            "o x (Dz. U. Nr 1, poz. 2) wprowadza się zmiany:"
            "<div class='unit unit_pint pro-text' id='arti_1-pint_1'>1) w art. 39 ust. 1 skreśla się wyrazy;</div>"
            "<div class='unit unit_pint pro-text' id='arti_1-pint_2'>2) art. 5 otrzymuje brzmienie:</div></div>")
        self.assertEqual(w["odeslania"], [])
        self.assertEqual({o["art"] for o in w["odeslania_obce"]}, {"39", "5"})

    def test_wewnetrzne_zostaje(self):
        w = self._parsuj("<div class='unit unit_arti pro-text' id='arti_1'>Art. 1. Przepis art. 2 stosuje się.</div>")
        self.assertEqual([o["art"] for o in w["odeslania"]], ["2"])


class TestUstepPass(unittest.TestCase):
    """Ustep w artykule zapisany jako unit_pass ("arti_5-pass_1") jest ustepem (#10)."""

    def test_pass_w_artykule_to_ustep(self):
        w = TestAktZmieniany._parsuj(None, (
            "<div class='unit unit_arti pro-text' id='arti_5'>Art. 5."
            "<div class='unit unit_pass pro-text' id='arti_5-pass_1'>1. Tekst."
            "<div class='unit unit_pint pro-text' id='arti_5-pass_1-pint_1'>1) punkt.</div></div>"
            "<div class='unit unit_pass pro-text' id='arti_5-pass_2'>2. Zob. art. 5 ust. 1 pkt 1.</div></div>"
            "<div class='unit unit_pass pro-text' id='pass_9'>fragment obwieszczenia</div>"))
        self.assertEqual([(j["id"], j["rodzaj"]) for j in w["jednostki"]],
                         [("arti_5", "art"), ("arti_5-para_1", "ust"), ("arti_5-para_1-pint_1", "pkt"),
                          ("arti_5-para_2", "ust"), ("pass_9", "fragment")])


class TestDubelBrzmieniaPrzyszlego(unittest.TestCase):
    """#105: t.j. z ISAP ma jednostke w dwoch brzmieniach (do wejscia w zycie zmiany i przyszlym) pod tym samym id."""

    HTML = """<html><body><div class="parts"><section id="part_1"><div class="part" id="_001">
    <div class="unit unit_arti pro-text false" id="arti_1"><h3><B>Art. 1<A class="gloss-link tooltip" href="#gloss-0:1:"><sup>1)</sup><span class="tooltip-text">x</span></A></B></h3>
    <div class="unit-inner"><div class="unit unit_pass pro-text false" id="arti_1-pass_1"><h3>1.</h3><div class="unit-inner"><div class="pro-text">Stare brzmienie.</div></div></div></div></div>
    <div class="unit unit_arti pro-text false" id="arti_1"><h3><B>Art. 1<A class="gloss-link tooltip" href="#gloss-0:2:"><sup>2)</sup><span class="tooltip-text">y</span></A></B></h3>
    <div class="unit-inner"><div class="unit unit_pass pro-text false" id="arti_1-pass_1"><h3>1.</h3><div class="unit-inner"><div class="pro-text">Nowe brzmienie.</div></div></div></div></div>
    <div class="unit unit_arti pro-text false" id="arti_2"><h3>Art. 2.</h3><div class="unit-inner"><div class="pro-text">Tresc.</div></div></div>
    <div class="unit unit_arti pro-text false" id="arti_2"><h3>Art. 2.</h3><div class="unit-inner"><div class="pro-text">Prawdziwy dubel.</div></div></div>
    </div></section>
    <div class="gloss-section"><DIV CLASS="gloss" ID="gloss-0:1:"><div>1)</div><div><span class="pro-gloss-inner">W tym brzmieniu obowiązuje do wejścia w życie zmiany, o której mowa w odnośniku 2.</span></div></DIV>
    <DIV CLASS="gloss" ID="gloss-0:2:"><div>2)</div><div><span class="pro-gloss-inner">W brzmieniu ustalonym przez art. 3, która wejdzie w życie.</span></div></DIV></div></div></body></html>"""

    def test_wariant_przyszly_nie_jest_usterka_a_zwykly_dubel_tak(self):
        import tempfile
        with tempfile.NamedTemporaryFile(suffix=".html", delete=False, mode="w", encoding="utf-8") as f:
            f.write(self.HTML)
        try:
            w = parse_act.parsuj(f.name)
        finally:
            os.unlink(f.name)
        ids = [j["id"] for j in w["jednostki"]]
        self.assertEqual(len(ids), len(set(ids)))           # id unikalne, nic nie zniknelo
        self.assertEqual(len(ids), 6)                       # 2x art_1, 2x pass_1, 2x art_2
        dubel = [u["id_html"] for u in w["usterki_zrodla"] if u["rodzaj"] == "id_zdublowany"]
        self.assertEqual(dubel, ["arti_2"])                 # tylko prawdziwy dubel bez przypisu o brzmieniu


if __name__ == "__main__":
    unittest.main()


class TestWydajnosc20(unittest.TestCase):
    """Regresja #20: katastrofalny backtracking w OGON_AKTU_RE (1997_555 wisial minutami)."""

    def test_czas_i_wynik(self):
        import time
        pliki = [znajdz("samples", "2024_1061.html")] + [
            znajdz("data", "html", f"{n}.html") for n in ("1997_555", "1998_668", "2008_1505", "2001_627", "2011_112")]
        pliki = [p for p in pliki if p]
        if not pliki:
            self.skipTest("brak plikow")
        for p in pliki:
            t = time.time()
            w = parse_act.parsuj(p)
            self.assertLess(time.time() - t, 20, p)
            self.assertTrue(w["jednostki"], p)


class TestPrecyzja21(unittest.TestCase):
    """Regresja #21: akty obce wskazane nazwa, indeksy, ustepy i identyfikatory bez numeru."""

    def _p(self, html: str) -> dict:
        return TestAktZmieniany._parsuj(None, html)

    def _art(self, tekst: str, reszta: str = "") -> dict:
        return self._p(f"<div class='unit unit_arti pro-text' id='arti_1'>Art. 1. {tekst}</div>"
                       f"<div class='unit unit_arti pro-text' id='arti_2'>Art. 2. Tekst.</div>{reszta}")

    def test_nazwa_aktu_po_odeslaniu(self):
        for tekst in ("Stosuje się art. 509 Kodeksu postępowania karnego.",
                      "Zgodnie z art. 118 ust. 2 Konstytucji.",
                      "Przepisy art. 60, 62 i 63 Kodeksu karnego stosuje się.",
                      "Zgodnie z art. 92 i 93 Traktatu ustanawiającego Wspólnotę.",
                      "Jak w art. 77^4Kodeksu pracy.",
                      "Okoliczności z art. 76 pkt 1 lit. c) i e) oraz § 2 i 3 Ordynacji podatkowej."):
            with self.subTest(tekst=tekst):
                w = self._art(tekst)
                self.assertEqual(w["odeslania"], [], tekst)
                self.assertTrue(w["odeslania_obce"], tekst)

    def test_nazwa_przed_odeslaniem(self):
        w = self._art("Do postępowania stosuje się przepisy Kodeksu cywilnego, z wyjątkiem art. 737 i 738.")
        self.assertEqual(w["odeslania"], [])
        self.assertEqual({o["art"] for o in w["odeslania_obce"]}, {"737", "738"})

    def test_cel_z_nazwy(self):
        self.assertEqual(parse_act.cel_z_nazwy("Konstytucji"), "Konstytucja")
        self.assertIsNone(parse_act.cel_z_nazwy("Czegoś zupełnie innego"))

    def test_akt_posredni(self):
        w = self._art("Przepisy art. 62 ust. 1 ustawy, o której mowa w art. 2, kto przed dniem określonym w art. 62 ust. 3.")
        self.assertEqual([o["art"] for o in w["odeslania"]], ["2"])
        self.assertEqual({o["art"] for o in w["odeslania_obce"]}, {"62"})

    def test_wlasne_odeslanie_zostaje(self):
        w = self._art("Zob. art. 2 oraz art. 99.")
        self.assertEqual({o["art"] for o in w["odeslania"]}, {"2", "99"})  # art. 99 nie istnieje: usterka prawa

    def test_indeks_gorny_z_litera(self):
        w = self._art("Zob. art. 241^25a § 1.")
        self.assertEqual([o["art"] for o in w["odeslania"]], ["241^25a"])

    def test_zakres_procentowy_nie_jest_artykulem(self):
        w = self._art("Stawka wynosi art. 60 - 0,3% ceny.")
        self.assertEqual([o["art"] for o in w["odeslania"]], ["60"])

    def test_segment_none_w_id(self):
        w = self._p("<div class='unit unit_chpt pro-text' id='none_-chpt_I'>Rozdział I"
                    "<div class='unit unit_arti pro-text' id='none_-chpt_I-arti_1'>Art. 1."
                    "<div class='unit unit_para pro-text' id='none_-chpt_I-arti_1-para_1'>§ 1. Tekst.</div></div></div>")
        self.assertEqual([j["id"] for j in w["jednostki"]], ["chpt_I", "chpt_I-arti_1", "chpt_I-arti_1-para_1"])

    def test_ustep_w_nawiasie(self):
        w = self._p("<div class='unit unit_arti pro-text' id='arti_4'>Art. 4."
                    "<div class='unit unit_pint pro-text' id='arti_4-pint_(1'>(1) Tekst.</div></div>")
        self.assertEqual([(j["id"], j["rodzaj"]) for j in w["jednostki"]], [("arti_4", "art"), ("arti_4-para_1", "ust")])

    def test_ust_1_w_artykule_bez_ustepow(self):
        w = self._art("Zob. art. 2 ust. 1.")
        self.assertEqual([(o["art"], o["ust"]) for o in w["odeslania"]], [("2", None)])

    def test_brakujacy_cel_w_przepisach_koncowych_to_akt_zmieniany(self):
        w = self._art("Przepisy wydane na podstawie art. 15 ust. 2 zachowują moc.")
        self.assertEqual(w["odeslania"], [])
        self.assertEqual(w["odeslania_obce"][0]["powod"], "brak_celu:koncowe")


class TestPrzymiotnikAktu(unittest.TestCase):
    def test_unijny_kodeks_celny_to_obce(self):
        import tempfile
        html = ('<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Tekst.</div></div>'
                '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Zgodnie z art. 9 unijnego kodeksu celnego'
                ' stosuje się art. 1.</div></div>')
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            w = parse_act.parsuj(p)
        self.assertEqual([o["art"] for o in w["odeslania"]], ["1"])
        self.assertEqual([o["art"] for o in w["odeslania_obce"]], ["9"])

    def _parsuj(self, html):
        import tempfile
        with tempfile.TemporaryDirectory() as d:
            p = os.path.join(d, "a.html")
            open(p, "w", encoding="utf-8").write(html)
            return parse_act.parsuj(p)

    def test_tfue_i_akapit_to_obce(self):
        u = '<div class="unit unit_arti pro-text" id="arti_%s"><div>Art. %s. %s</div></div>'
        w = self._parsuj(u % ("1", "1", "Tekst.") + u % ("2", "2", "Zakaz z art. 101 lub art. 102 TFUE oraz art. 23 akapit pierwszy rozporządzenia 2019/203."))
        self.assertEqual(w["odeslania"], [])

    def test_indeks_gorny_zlepiony_ze_slowem(self):
        u = '<div class="unit unit_arti pro-text" id="arti_%s"><div>Art. %s. %s</div></div>'
        w = self._parsuj(u % ("129^1", "129^1", "X.") + u % ("152^6^a", "152^6^a", "Y.")
                         + u % ("2", "2", "Zgodnie z art. 129^1ust. 4 oraz art. 152^6a ust. 1."))
        self.assertEqual(sorted(o["art"] for o in w["odeslania"]), ["129^1", "152^6a"])
        self.assertEqual(w["odeslania_obce"], [])

    def test_dzialy_i_rozdzialy_w_ogonie_odeslania(self):
        u = '<div class="unit unit_arti pro-text" id="arti_%s"><div>Art. %s. %s</div></div>'
        w = self._parsuj(u % ("1", "1", "Tekst.") + u % ("2", "2", "Stosuje się odpowiednio przepisy art. 29 oraz działu III rozdziałów 14 i 15 oraz działów IV i VIIIa ustawy z dnia 29 sierpnia 1997 r. – Ordynacja podatkowa."))
        self.assertEqual(w["odeslania"], [])
