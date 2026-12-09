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


if __name__ == "__main__":
    unittest.main()
