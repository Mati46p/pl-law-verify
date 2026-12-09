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
        self.assertEqual(len(w["odeslania"]), 102)
        self.assertEqual(w["usterki_zrodla"], [])


class TestOdpornosc(unittest.TestCase):
    def test_pliki_html_bez_wyjatku(self):
        d = znajdz("data", "html")
        pliki = sorted(glob.glob(os.path.join(d, "*.html"))) if d else []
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


if __name__ == "__main__":
    unittest.main()
