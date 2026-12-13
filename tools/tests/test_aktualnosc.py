import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import aktualnosc  # noqa: E402
import build_all  # noqa: E402
import fetch_tj  # noqa: E402

ZM = "Akty zmieniaj�ce"  # zepsute polskie znaki w kluczach
TJK = "Inf. o tek�cie jednolitym"


def meta(zm=(), tj=()):
    r = {}
    if zm:
        r[ZM] = [{"id": i, "date": "2000-01-01"} for i in zm]
    if tj:
        r[TJK] = [{"id": i} for i in tj]
    return {"ELI": "DU/1997/554", "references": r}


class TestAktualnosc(unittest.TestCase):
    def test_cztery_statusy(self):
        self.assertEqual(aktualnosc.ocena(meta())["status"], "pierwotny_bez_zmian")
        self.assertEqual(aktualnosc.ocena(meta(zm=["DU/2001/5"]))["status"], "pierwotny_zmieniony")
        self.assertEqual(aktualnosc.ocena(meta(zm=["DU/2001/5"], tj=["DU/2002/1"]))["status"], "aktualny_tj")
        self.assertEqual(aktualnosc.ocena(meta(zm=["DU/2001/5", "DU/2003/9"], tj=["DU/2002/1"]))["status"],
                         "tj_nieaktualny")

    def test_najnowszy_tj_po_roku_i_pozycji(self):
        m = meta(tj=["DU/2013/1144", "DU/2023/1690", "DU/2023/99", "DU/2018/1872"])
        self.assertEqual(aktualnosc.najnowszy_tj(m), "DU/2023/1690")

    def test_pozycja_porownanie_liczbowe_nie_tekstowe(self):
        # pozycja 1000 > 999 (porownanie tekstowe dalo by odwrotnie); ten sam rok
        o = aktualnosc.ocena(meta(zm=["DU/2020/1000"], tj=["DU/2020/999"]))
        self.assertEqual(o["status"], "tj_nieaktualny")
        self.assertEqual(o["zmiany_po_tj"], ["DU/2020/1000"])

    def test_zmiana_w_roku_obwieszczenia_przed_nim_jest_uwzgledniona(self):
        self.assertEqual(aktualnosc.ocena(meta(zm=["DU/2020/50"], tj=["DU/2020/60"]))["status"], "aktualny_tj")

    def test_brak_pobranego_tj_to_pierwotny(self):
        m = meta(zm=["DU/2001/5"], tj=["DU/2002/1"])
        self.assertEqual(aktualnosc.ocena(m, None)["status"], "pierwotny_zmieniony")

    def test_wszystkie_z_katalogu(self):
        d = pathlib.Path(tempfile.mkdtemp())
        (d / "acts" / "1997").mkdir(parents=True)
        (d / "acts" / "1997" / "554.json").write_text(json.dumps(meta(zm=["DU/2001/5"])), encoding="utf-8")
        w = aktualnosc.wszystkie(d)
        self.assertEqual(w["DU/1997/554"]["status"], "pierwotny_zmieniony")

    def test_kategoria_usterek(self):
        self.assertEqual(build_all.kategoria_prawa("pierwotny_zmieniony"), "niepewne")
        for s in ("aktualny_tj", "tj_nieaktualny", "pierwotny_bez_zmian", "brak_metadanych"):
            self.assertEqual(build_all.kategoria_prawa(s), "prawo")

    def test_status_aktu_tj_tylko_gdy_plik(self):
        m = meta(zm=["DU/2001/5"], tj=["DU/2002/1"])
        self.assertEqual(build_all.status_aktu(m, None)["status"], "pierwotny_zmieniony")
        self.assertEqual(build_all.status_aktu(m, pathlib.Path("x"))["status"], "aktualny_tj")
        self.assertEqual(build_all.status_aktu({}, None)["status"], "brak_metadanych")

    def test_data_z_html(self):
        h = "<h1>z dnia 22 listopada 2017&nbsp;r.</h1>".encode()
        self.assertEqual(fetch_tj.data_z_html(h), "2017-11-22")
        self.assertEqual(fetch_tj.data_z_html("z dnia 3 września 2020 r.".encode()), "2020-09-03")
        self.assertIsNone(fetch_tj.data_z_html(b"brak"))


class TestStanNaDzien(unittest.TestCase):
    """#19: ocena(meta, na_dzien) - akt, t.j. i nowele wzgledem dnia."""

    def test_bez_dnia_wynik_jak_dotad(self):
        m = meta(zm=["DU/2001/5", "DU/2003/9"], tj=["DU/2002/1"])
        self.assertEqual(aktualnosc.ocena(m), {"status": "tj_nieaktualny", "tj": "DU/2002/1",
                                               "zmiany_po_tj": ["DU/2003/9"]})

    def test_nowela_z_wejsciem_przed_i_po_dacie(self):
        m = meta(zm=["DU/2003/9"], tj=["DU/2002/1"])
        m["references"][ZM] = [{"id": "DU/2003/9", "date": "2010-05-01"}]
        ogl = {"DU/2002/1": "2002-06-01"}
        po = aktualnosc.ocena(m, "auto", "2010-05-01", ogl)
        przed = aktualnosc.ocena(m, "auto", "2010-04-30", ogl)
        self.assertEqual((po["status"], po["zmiany_po_tj"]), ("tj_nieaktualny", ["DU/2003/9"]))
        self.assertEqual((przed["status"], przed["zmiany_po_tj"]), ("aktualny_tj", []))
        self.assertEqual(przed["na_dzien"], "2010-04-30")

    def test_tj_przed_i_po_dacie(self):
        m = meta(tj=["DU/2002/1", "DU/2008/7"])
        ogl = {"DU/2002/1": "2002-06-01", "DU/2008/7": "2008-03-01"}
        self.assertEqual(aktualnosc.najnowszy_tj(m, "2008-02-28", ogl), "DU/2002/1")
        self.assertEqual(aktualnosc.najnowszy_tj(m, "2008-03-01", ogl), "DU/2008/7")
        self.assertIsNone(aktualnosc.najnowszy_tj(m, "2001-01-01", ogl))
        self.assertEqual(aktualnosc.najnowszy_tj(m), "DU/2008/7")
        # przed pierwszym t.j. akt jest "pierwotny"
        o = aktualnosc.ocena(meta(zm=["DU/2001/5"], tj=["DU/2002/1"]), "auto", "2001-12-31", ogl)
        self.assertEqual((o["status"], o["tj"]), ("pierwotny_zmieniony", None))

    def test_nowela_po_wspolna_funkcja_z_nowele_po_tj(self):
        import nowele_po_tj
        m = meta(tj=["DU/2002/1"])
        m["references"][ZM] = [{"id": "DU/2003/9", "date": "2030-01-01"}, {"id": "DU/2001/5", "date": "2001-02-02"}]
        w = nowele_po_tj.wpis(m, {}, "DU/1997/554")
        self.assertEqual([n["id"] for n in w["nowele_po"]], ["DU/2003/9"])  # bez dnia: jak dotad, takze przyszle
        w = nowele_po_tj.wpis(m, {}, "DU/1997/554", "2026-01-01")
        self.assertEqual(w["nowele_po"], [])

    def test_akt_uchylony_przed_i_po_dacie(self):
        m = {"ELI": "DU/1997/554", "entryIntoForce": "1998-01-01", "repealDate": "2020-01-01"}
        self.assertTrue(aktualnosc.obowiazuje_na_dzien(m, "2019-12-31"))
        self.assertFalse(aktualnosc.obowiazuje_na_dzien(m, "2020-01-01"))
        self.assertFalse(aktualnosc.obowiazuje_na_dzien(m, "1997-12-31"))  # jeszcze nie wszedl
        self.assertIsNone(aktualnosc.obowiazuje_na_dzien({"ELI": "X"}, "2020-01-01"))
        self.assertIs(aktualnosc.ocena(m, None, "2019-01-01")["obowiazuje_na_dzien"], True)

    def test_uchylenie_z_aktu_uchylajacego(self):
        uchylajacy = {"ELI": "DU/2019/1", "references": {"Akty uchylone": [{"id": "DU/1997/554", "date": "2020-01-01"}]}}
        uch = aktualnosc.indeks_uchylen([uchylajacy])
        self.assertEqual(uch, {"DU/1997/554": "2020-01-01"})
        cel = {"ELI": "DU/1997/554", "entryIntoForce": "1998-01-01"}
        self.assertTrue(aktualnosc.obowiazuje_na_dzien(cel, "2019-06-01", uch))
        self.assertFalse(aktualnosc.obowiazuje_na_dzien(cel, "2021-06-01", uch))

    def test_odeslanie_do_uchylonego_wzgledem_dnia(self):
        import ext_refs
        d = pathlib.Path(tempfile.mkdtemp())
        (d / "acts" / "2019").mkdir(parents=True)
        (d / "acts" / "2019" / "1.json").write_text(json.dumps(
            {"ELI": "DU/2019/1", "references": {"Akty uchylone": [{"id": "DU/2000/7", "date": "2020-01-01"}]}}),
            encoding="utf-8")
        (d / "lists").mkdir()
        (d / "lists" / "DU_2000.json").write_text(json.dumps(
            {"items": [{"pos": 7, "ELI": "DU/2000/7", "status": "uchylony", "announcementDate": "2000-01-01"}]}),
            encoding="utf-8")
        self.assertEqual(ext_refs.Metadane(str(d)).status("DU/2000/7"), ext_refs.UCHYLONY)  # bez dnia jak dotad
        self.assertEqual(ext_refs.Metadane(str(d), "2019-06-01").status("DU/2000/7"), ext_refs.OBOWIAZUJACY)
        self.assertEqual(ext_refs.Metadane(str(d), "2020-01-01").status("DU/2000/7"), ext_refs.UCHYLONY)

    def test_flaga_data_walidowana(self):
        self.assertEqual(aktualnosc.poprawna_data("2026-01-01"), "2026-01-01")
        with self.assertRaises(Exception):
            aktualnosc.poprawna_data("01.01.2026")


if __name__ == "__main__":
    unittest.main()
