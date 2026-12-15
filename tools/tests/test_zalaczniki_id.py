"""Id jednostek w zalacznikach (#74): ISAP powtarza lokalne id (pint_1, none_) w kazdej czesci aktu."""
import os
import sys
import tempfile
import unittest

KATALOG = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.dirname(KATALOG))
import check_refs  # noqa: E402
import parse_act  # noqa: E402


def _unit(jid, rodzaj, tekst):
    return f'<div class="unit unit_{rodzaj} pro-text" id="{jid}">{tekst}</div>'


def _czesc(n, naglowek, *jednostki):
    return (f'<div class="part" id="_00{n}"><h2 class="part"><span>{naglowek}</span></h2>'
            + "".join(jednostki) + "</div>")


HTML = ("<html><body>"
        + _czesc(1, "Treść rozporządzenia", _unit("arti_1", "arti", "Art. 1. Zgodnie z pkt 1 załącznika."),
                 _unit("arti_1-pint_1", "pint", "1) tresc"))
        + _czesc(2, "Załącznik nr 1", _unit("pint_1", "pint", "1) a"), _unit("none_-none_", "none", "x"))
        + _czesc(3, "Załącznik nr 2a", _unit("pint_1", "pint", "1) b"), _unit("none_-none_", "none", "y"))
        + "</body></html>")


class TestZalaczniki(unittest.TestCase):
    def setUp(self):
        with tempfile.NamedTemporaryFile("w", suffix=".html", delete=False, encoding="utf-8") as f:
            f.write(HTML)
        self.w = parse_act.parsuj(f.name)
        os.unlink(f.name)

    def test_id_unikalne(self):
        ids = [j["id"] for j in self.w["jednostki"]]
        self.assertEqual(len(ids), len(set(ids)))
        self.assertEqual([u for u in self.w["usterki_zrodla"] if u["rodzaj"] == "id_zdublowany"], [])
        self.assertIn("arti_1-pint_1", ids)
        self.assertIn("zal_1-pint_1", ids)
        self.assertIn("zal_2a-pint_1", ids)
        self.assertIn("zal_1-none_-none_", ids)

    def test_adres_nie_koliduje(self):
        self.assertEqual(parse_act._adres("zal_1-pint_1")[0], ("zal", "1"))
        self.assertNotEqual(parse_act._adres("zal_1-pint_1"), parse_act._adres("arti_1-pint_1"))
        self.assertEqual(parse_act._adres("arti_1-pint_1"), (("art", "1"), ("pkt", "1")))
        self.assertEqual(check_refs.adres("zal_1-pint_1")[0], "zal_1")
        self.assertEqual(check_refs.adres("arti_1-pint_1"), ("1", None, "1", None))

    def test_rodzice(self):
        self.assertEqual(parse_act.rodzice("zal_1-pint_1"), ["zal_1"])


HTML_BLOKI = ("<html><body>"
              + _czesc(1, "Treść rozporządzenia", _unit("arti_1", "arti", "Art. 1. a"), _unit("arti_1", "arti", "Art. 1. b"))
              + _czesc(2, "Załącznik nr 1",
                       '<div class="unit unit_pass pro-text" id="part_III-pass_1">1. Cele',
                       _unit("part_III-pass_1-pint_1", "pint", "1) a"), "</div>",
                       '<div class="unit unit_pass pro-text" id="part_III-pass_1">1. Cele',
                       _unit("part_III-pass_1-pint_1", "pint", "1) b"), "</div>")
              + "</body></html>")


class TestBlokiWZalaczniku(unittest.TestCase):
    """Jeden zalacznik z lokalnie numerowanymi blokami (2012/184: blok na kazdy zawod)."""

    def setUp(self):
        with tempfile.NamedTemporaryFile("w", suffix=".html", delete=False, encoding="utf-8") as f:
            f.write(HTML_BLOKI)
        self.w = parse_act.parsuj(f.name)
        os.unlink(f.name)

    def test_kolejny_blok_z_sufiksem(self):
        ids = [j["id"] for j in self.w["jednostki"]]
        self.assertEqual(ids[2:], ["zal_1-part_III-pass_1", "zal_1-part_III-pass_1-pint_1",
                                   "zal_1-part_III-pass_1~2", "zal_1-part_III-pass_1~2-pint_1"])
        self.assertEqual(parse_act.rodzice("zal_1-part_III-pass_1~2-pint_1")[0], "zal_1-part_III-pass_1~2")

    def test_dubel_w_tresci_aktu_zostaje(self):
        duble = [u["id_html"] for u in self.w["usterki_zrodla"] if u["rodzaj"] == "id_zdublowany"]
        self.assertEqual(duble, ["arti_1"])  # dubel w tresci aktu to usterka prawa, nie przemianowujemy


if __name__ == "__main__":
    unittest.main()
