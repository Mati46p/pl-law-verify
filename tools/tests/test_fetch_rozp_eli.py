import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import fetch_rozp_eli as f  # noqa: E402


def akt(y, p, status="obowiązujący", html=True, pdf=True):
    return {"year": y, "pos": p, "type": f.TYP, "status": status, "textHTML": html, "textPDF": pdf}


class TestRozpEli(unittest.TestCase):
    def test_kolejnosc_grup(self):
        l = [akt(2020, 1, "akt jednorazowy"), akt(2020, 2, "akt objęty tekstem jednolitym"),
             akt(2021, 3, "akt posiada tekst jednolity"), akt(2019, 4)]
        self.assertEqual([a["pos"] for a in f.kolejnosc(l)], [4, 3, 2, 1])

    def test_meta_i_zrodlo_i_raport(self):
        with tempfile.TemporaryDirectory() as t:
            d = pathlib.Path(t)
            a, b, c, e = akt(2020, 1), akt(2020, 2, html=False), akt(2020, 3), akt(2020, 4, html=False, pdf=False)
            lista = [a, b, c, e]
            self.assertEqual(f.zapisz_meta(lista, d), 4)
            self.assertEqual(f.zapisz_meta(lista, d), 0)  # nie nadpisuje
            (d / "html_rozp").mkdir()
            (d / "pdf_rozp").mkdir()
            (d / "html_rozp" / "2020_1.html").write_text("x")
            (d / "pdf_rozp" / "2020_2.pdf").write_bytes(b"%PDF")
            self.assertEqual(f.zrodlo(a, d), ("ok", "html", []))
            self.assertEqual(f.zrodlo(b, d), ("ok", "pdf", []))
            self.assertEqual(f.zrodlo(c, d), ("brak", None, ["html"]))
            self.assertEqual(f.zrodlo(e, d)[0], "bez_tekstu")
            r = f.raport(lista, d)
            self.assertEqual(r["podsumowanie"]["ok_html"], 1)
            self.assertEqual(r["podsumowanie"]["brak"], 1)
            self.assertEqual(r["akty"]["2020_3"]["brak"], ["html"])
            json.dumps(r)


if __name__ == "__main__":
    unittest.main()
