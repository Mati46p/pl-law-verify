import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import fetch_pdf  # noqa: E402
import fetch_texts  # noqa: E402
import pokrycie_6129 as pk  # noqa: E402


def akt(r, p, html=True, status="obowiązujący"):
    return {"ELI": f"DU/{r}/{p}", "year": r, "pos": p, "type": "Ustawa", "status": status, "textHTML": html}


def zapisz(sciezka: pathlib.Path, tresc="x"):
    sciezka.parent.mkdir(parents=True, exist_ok=True)
    sciezka.write_text(tresc, encoding="utf-8")


class PokrycieTest(unittest.TestCase):
    def setUp(self):
        self.tmp = tempfile.TemporaryDirectory()
        self.d = pathlib.Path(self.tmp.name)
        zapisz(self.d / "html" / "2020_1.html", "<p>x</p>")
        zapisz(self.d / "html" / "2020_2.html", "")  # pusty = brak
        zapisz(self.d / "html_tj" / "2020_3.html")
        zapisz(self.d / "ocr_uklad" / "2020_4" / "p-1.txt")
        zapisz(self.d / "ocr_uklad" / "2020_5" / "p-1.json")  # sam json to nie tekst
        zapisz(self.d / "pdf_tekst" / "2020_6.txt")
        zapisz(self.d / "lawcodex" / "ustawy" / "2020" / "du-2020-7-ustawa.md")
        zapisz(self.d / "pdf" / "2020_8.pdf")
        self.lista = [akt(2020, i, html=i not in (4, 8)) for i in range(1, 10)]
        self.idx = pk.indeks_zrodel(self.d)

    def tearDown(self):
        self.tmp.cleanup()

    def test_zrodla(self):
        w = pk.zbuduj(self.lista, self.idx, pk.pdfy(self.d), {"2020_1"})
        z = {a["akt"]: a for a in w["akty"]}
        self.assertEqual(z["DU/2020/1"]["zrodlo"], "html")
        self.assertEqual(z["DU/2020/2"]["zrodlo"], "brak")
        self.assertEqual(z["DU/2020/3"]["zrodlo"], "html_tj")
        self.assertEqual(z["DU/2020/4"]["zrodlo"], "ocr")
        self.assertEqual(z["DU/2020/5"]["zrodlo"], "brak")
        self.assertEqual(z["DU/2020/6"]["zrodlo"], "pdf_tekst")
        self.assertEqual(z["DU/2020/7"]["zrodlo"], "lawcodex")
        self.assertTrue(z["DU/2020/1"]["sparsowany"])
        self.assertFalse(z["DU/2020/3"]["sparsowany"])

    def test_powod_braku_i_podsumowanie(self):
        w = pk.zbuduj(self.lista, self.idx, pk.pdfy(self.d), set())
        z = {a["akt"]: a for a in w["akty"]}
        self.assertEqual(z["DU/2020/8"]["brak"], "PDF pobrany, czeka na OCR")
        self.assertEqual(z["DU/2020/2"]["brak"], "HTML w ELI, niepobrany")
        self.assertTrue(z["DU/2020/8"]["tylko_pdf"])
        p = w["podsumowanie"]
        self.assertEqual((p["ustaw"], p["bez_tekstu"], p["czeka_na_ocr"]), (9, 4, 1))

    def test_wykaz_filtruje_typ_i_duplikaty(self):
        plik = self.d / "l.json"
        plik.write_text(json.dumps({"DU": [akt(2020, 2), akt(2020, 1), akt(2020, 1),
                                           {**akt(2020, 3), "type": "Rozporządzenie"}]}), encoding="utf-8")
        self.assertEqual([x["ELI"] for x in pk.wczytaj_lista(plik)], ["DU/2020/1", "DU/2020/2"])

    def test_do_pobrania_html(self):
        lista = [akt(2020, 1), akt(2020, 2), akt(2020, 3, status=fetch_texts.STATUS_TJ),
                 akt(2020, 4, html=False), akt(2020, 9, status="akt jednorazowy")]
        w = fetch_texts.do_pobrania(lista, self.idx["html"], self.idx["html_tj"])
        self.assertEqual([x["ELI"] for x in w], ["DU/2020/2", "DU/2020/9"])

    def test_objete_tj_pierwsze(self):
        lista = [akt(2020, 2), akt(2020, 9, status=fetch_texts.STATUS_OBJETY), akt(2020, 10, status="akt jednorazowy")]
        w = fetch_texts.do_pobrania(lista, set(), set())
        self.assertEqual([x["ELI"] for x in w], ["DU/2020/9", "DU/2020/2", "DU/2020/10"])

    def test_pdf_tylko_dla_bez_tekstu(self):
        self.assertEqual(fetch_pdf.bez_tekstu(self.lista, self.idx), ["2020_2", "2020_5", "2020_8", "2020_9"])


if __name__ == "__main__":
    unittest.main()


def test_zaslepka_isap_nie_jest_zrodlem_html(tmp_path):
    (tmp_path / "html").mkdir()
    (tmp_path / "html" / "1945_115.html").write_text('<a>patrz oryginał</a><script>var tree=[]</script>', encoding="utf-8")
    (tmp_path / "html" / "2020_1.html").write_text('<div id="arti_1">Art. 1.</div>', encoding="utf-8")
    assert pk.indeks_zrodel(tmp_path)["html"] == {"2020_1"}


def test_dopelnij_z_eli_w_mocy(tmp_path):
    z = tmp_path / "eli_w_mocy.json"
    z.write_text(json.dumps({"items": [{"ELI": "DU/2020/1", "status": "x"}, {"ELI": "DU/2026/1686", "status": "obowiązujący"}]}),
                 encoding="utf-8")
    w = pk.dopelnij_z_eli_w_mocy([akt(2020, 1)], z)
    assert [x["ELI"] for x in w] == ["DU/2020/1", "DU/2026/1686"]
    assert w[1]["textHTML"] is True
    assert pk.dopelnij_z_eli_w_mocy([akt(2020, 1)], tmp_path / "brak.json") == [akt(2020, 1)]
