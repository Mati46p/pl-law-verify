import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import pokrycie_tekstu as pt  # noqa: E402

ZM = "Akty zmieniające"
TJK = "Inf. o tekście jednolitym"


def ref(eli: str) -> dict:
    """Ksztalt odpowiedzi /references."""
    return {"act": {"ELI": eli, "announcementDate": "2026-01-01"}}


class MapowanieTest(unittest.TestCase):
    def test_identyfikator(self):
        self.assertEqual(pt.eli_z_tekstu("DU/1964/93"), "DU/1964/93")

    def test_adres_gdy_brak_identyfikatora(self):
        self.assertEqual(pt.eli_z_tekstu(None, "Dz.U. 2024 poz. 1081"), "DU/2024/1081")
        self.assertEqual(pt.eli_z_tekstu("", "Dz.U. 1964 nr 16 poz. 93"), "DU/1964/93")

    def test_nazwa_pliku_jako_ostatnia_deska(self):
        self.assertEqual(pt.eli_z_tekstu("MP/2020/1", None, "du-1964-93-kodeks-cywilny.md"), "DU/1964/93")

    def test_niezmapowany(self):
        self.assertIsNone(pt.eli_z_tekstu("MP/2020/1", "M.P. 2020 poz. 1", "mp-2020-1.md"))

    def test_cytat_tj(self):
        self.assertEqual(pt.eli_z_cytatu_tj("Dz.U. 2026 poz. 795"), "DU/2026/795")
        self.assertIsNone(pt.eli_z_cytatu_tj(None))

    def test_naglowek(self):
        h = pt.naglowek('---\nidentifier: "DU/1/2"\ntext_version: "tekst jednolity"\n---\n\n# x\nidentifier: "X"\n')
        self.assertEqual(h, {"identifier": "DU/1/2", "text_version": "tekst jednolity"})
        self.assertEqual(pt.naglowek("brak"), {})


class NoweleTest(unittest.TestCase):
    def test_ksztalt_references_i_acts(self):
        a = {ZM: [ref("DU/2020/5"), ref("DU/2026/10")]}
        b = {ZM: [{"id": "DU/2020/5"}, {"id": "DU/2026/10", "date": "2027-01-01"}]}
        self.assertEqual(pt.zmieniajace(a), pt.zmieniajace(b))
        self.assertEqual(pt.zmieniajace(a), ["DU/2020/5", "DU/2026/10"])

    def test_po_tj_porzadek_rok_pozycja(self):
        refs = {ZM: [ref("DU/2019/900"), ref("DU/2020/5"), ref("DU/2020/6")], TJK: [ref("DU/2020/5"), ref("DU/2018/1")]}
        tj = max(pt.tj_z_refs(refs), key=pt.aktualnosc.pozycja)
        self.assertEqual(tj, "DU/2020/5")
        self.assertEqual(pt.nowele_po(refs, tj), ["DU/2020/6"])

    def test_bez_tj_wszystkie_zmiany(self):
        self.assertEqual(pt.nowele_po({ZM: [ref("DU/2020/5")]}, None), ["DU/2020/5"])
        self.assertEqual(pt.nowele_po({}, None), [])


class WpisIPodsumowanieTest(unittest.TestCase):
    ZR = {"html_tj": {"DU/2000/1"}, "kondej": {}, "lexifina_meta": {"DU/2000/1": {"tj": "DU/2020/5"}},
          "lawcodex_meta": {"DU/2000/1": {"tj": "DU/2020/5", "text_version": "tekst jednolity"},
                            "DU/2001/2": {"tj": None, "text_version": "tekst ogłoszony (original)"},
                            "DU/2002/3": {"tj": "DU/2015/9", "text_version": "tekst jednolity"}}}

    def wpis(self, eli, refs):
        return pt.wpis_aktu(eli, "t", "obowiązujący", refs, "cache", self.ZR, {"DU/2020/5": "2020-03-01"})

    def test_zrodla_i_aktualnosc(self):
        w = self.wpis("DU/2000/1", {ZM: [ref("DU/2019/1")], TJK: [ref("DU/2020/5")]})
        self.assertEqual(w["zrodla"], ["html_tj", "lawcodex", "lexifina"])
        self.assertEqual(w["zrodlo_glowne"], "html_tj")
        self.assertEqual(w["data_tj"], "2020-03-01")
        self.assertEqual(w["nowele_po_tj"], 0)
        self.assertTrue(w["na_biezacym_tj"]["lawcodex"])

    def test_lawcodex_na_starym_tj(self):
        w = self.wpis("DU/2002/3", {ZM: [ref("DU/2021/1"), ref("DU/2026/2")], TJK: [ref("DU/2020/5")]})
        self.assertFalse(w["na_biezacym_tj"]["lawcodex"])
        self.assertEqual(w["nowele_po_tj"], 2)

    def test_pierwotny_bez_zmian_i_brak_tekstu(self):
        w = self.wpis("DU/2001/2", {})
        self.assertTrue(w["na_biezacym_tj"]["lawcodex"])
        self.assertIsNone(w["tj"])
        brak = self.wpis("DU/1999/9", {})
        self.assertEqual(brak["zrodla"], [])
        self.assertIsNone(brak["zrodlo_glowne"])

    def test_podsumowanie_i_odsetek_niezmapowanych(self):
        wpisy = [self.wpis("DU/2000/1", {TJK: [ref("DU/2020/5")], ZM: [ref("DU/2026/1")]}),
                 self.wpis("DU/2001/2", {}), self.wpis("DU/1999/9", {})]
        wpisy[0]["status"] = "akt posiada tekst jednolity"
        p = pt.podsumuj(wpisy, self.ZR, {w["eli"] for w in wpisy}, ["konstytucja/x.md"])
        self.assertEqual(p["ustawy_w_mocy"], 3)
        self.assertEqual(p["bez_zadnego_tekstu"], 1)
        self.assertEqual(p["z_tj"], 1)
        self.assertEqual(p["z_nowela_po_tj"], 1)
        self.assertEqual(p["bez_tj_bez_zmian_tekst_pierwotny_aktualny"], 2)
        m = p["lawcodex_mapowanie"]
        self.assertEqual((m["plikow"], m["bez_mapowania_eli"]), (4, 1))
        self.assertEqual(m["odsetek_bez_mapowania"], 0.25)
        self.assertEqual(m["poza_naszymi_ustawami_w_mocy"], 1)
        self.assertIn("| z nowela po najnowszym t.j. | 1 |", pt.tabela_md(p))


class WczytywanieTest(unittest.TestCase):
    def test_lawcodex_i_html_tj_i_lexifina(self):
        with tempfile.TemporaryDirectory() as t:
            t = pathlib.Path(t)
            (t / "lc" / "ustawy" / "2024").mkdir(parents=True)
            (t / "lc" / "kodeksy").mkdir()
            (t / "lc" / "konstytucja").mkdir()
            (t / "lc" / "dekrety").mkdir()
            (t / "lc" / "ustawy" / "2024" / "du-2024-5-x.md").write_text(
                '---\nidentifier: "DU/2024/5"\ntext_version: "tekst jednolity"\nconsolidated_text: "Dz.U. 2026 poz. 795"\n---\ntresc',
                encoding="utf-8")
            (t / "lc" / "ustawy" / "2024" / "zepsuty.md").write_text("---\ntitle: x\n---\n", encoding="utf-8")
            mapa, nie = pt.wczytaj_lawcodex(t / "lc")
            self.assertEqual(mapa["DU/2024/5"]["tj"], "DU/2026/795")
            self.assertEqual(nie, ["ustawy/2024/zepsuty.md"])
            (t / "h").mkdir()
            (t / "h" / "2000_1.html").write_text("<p>x", encoding="utf-8")
            (t / "h" / "2000_2.html").write_text("", encoding="utf-8")
            self.assertEqual(pt.wczytaj_html_tj(t / "h"), {"DU/2000/1"})
            (t / "lx" / "data").mkdir(parents=True)
            (t / "lx" / "data" / "ustawy.csv").write_text(
                "katalog,adres,eli,tytul,w_zyciu_od,tekst_jednolity\na,b,DU/2004/963,c,2019-01-01,DU/2019/1606\n", encoding="utf-8")
            (t / "lx" / "akty.csv").write_text(
                "akt,adres,eli,tytul,z_dnia,ogloszony,w_zyciu_od,wiersze,rodzaj\nK,a,DU/1964/93,t,d,o,w,1,tekst ogłoszony\nK,a,DU/1971/252,t,d,o,w,1,zmiana\n",
                encoding="utf-8")
            lx = pt.wczytaj_lexifina(t / "lx")
            self.assertEqual(set(lx), {"DU/2004/963", "DU/1964/93"})
            self.assertEqual(lx["DU/2004/963"]["tj"], "DU/2019/1606")

    def test_cache_refs_bez_sieci(self):
        with tempfile.TemporaryDirectory() as t:
            t = pathlib.Path(t)
            (t / "cache").mkdir()
            (t / "cache" / "2000_1.json").write_text(json.dumps({ZM: [ref("DU/2001/1")]}), encoding="utf-8")
            r, skad = pt.pobierz_refs("DU/2000/1", t / "cache", True, t / "acts", 0)
            self.assertEqual(skad, "cache")
            (t / "acts" / "2000").mkdir(parents=True)
            (t / "acts" / "2000" / "2.json").write_text(json.dumps({"references": {ZM: [{"id": "DU/2001/1"}]}}), encoding="utf-8")
            r, skad = pt.pobierz_refs("DU/2000/2", t / "cache", True, t / "acts", 0)
            self.assertEqual((skad, pt.zmieniajace(r)), ("acts", ["DU/2001/1"]))
            self.assertEqual(pt.pobierz_refs("DU/2000/3", t / "cache", True, t / "acts", 0), (None, "brak"))

    def test_wpisz_do_docs_zastepuje_blok(self):
        with tempfile.TemporaryDirectory() as t:
            f = pathlib.Path(t) / "d.md"
            f.write_text("# Stan\n", encoding="utf-8")
            pt.wpisz_do_docs(f, "STARA")
            pt.wpisz_do_docs(f, "NOWA")
            tekst = f.read_text(encoding="utf-8")
            self.assertIn("NOWA", tekst)
            self.assertNotIn("STARA", tekst)
            self.assertEqual(tekst.count(pt.ZNACZNIK_OD), 1)


if __name__ == "__main__":
    unittest.main()
