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
        self.assertEqual(len(w["odeslania"]), 99)
        self.assertEqual(sorted(o["z"] for o in w["odeslania_obce"] if o["z"].startswith("pass_")),
                         ["pass_2-pint_1", "pass_2-pint_2", "pass_2-pint_3"])
        self.assertEqual(w["usterki_zrodla"], [])
        # 141 jednostek "(uchylony)" (98 artykulow); zadne z 99 odeslan wewnetrznych nie wskazuje uchylonej (#13)
        self.assertEqual(sum(j["uchylona"] for j in w["jednostki"]), 141)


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
