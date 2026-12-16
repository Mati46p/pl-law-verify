import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import bramka_danych as bd  # noqa: E402
import build_all  # noqa: E402

USTAWY = {"DU/2000/1", "DU/2000/2"}


def wyniki(**nadpisz):
    dane = dict(ustawy=USTAWY,
                tekst_aktualny=[{"akt": e, "zrodlo": "lawcodex", "czy_aktualny": True} for e in USTAWY],
                brak_tekstu=[], ocr_slabe=[], faults=[],
                moduly_acts={"DU_2000_1", "DU_2000_2"}, moduly_ext={"DU_2000_1", "DU_2000_2"})
    dane.update(nadpisz)
    return {k["id"]: k for k in bd.sprawdz(**dane)}


class SprawdzTest(unittest.TestCase):
    def setUp(self):
        self._lic = bd.OCZEKIWANA_LICZBA_USTAW
        bd.OCZEKIWANA_LICZBA_USTAW = 2

    def tearDown(self):
        bd.OCZEKIWANA_LICZBA_USTAW = self._lic

    def test_zielona(self):
        self.assertTrue(all(k["stan"] == "zielone" for k in wyniki().values()))

    def test_zla_liczba_ustaw(self):
        bd.OCZEKIWANA_LICZBA_USTAW = 3
        self.assertEqual(wyniki()["liczba_ustaw"]["stan"], "czerwone")

    def test_brak_tekstu_i_nakladka(self):
        w = wyniki(tekst_aktualny=[{"akt": "DU/2000/1", "zrodlo": None, "czy_aktualny": False},
                                   {"akt": "DU/2000/2", "zrodlo": "lawcodex", "czy_aktualny": False}])
        self.assertEqual(w["ma_tekst"]["akty"], ["DU/2000/1"])
        self.assertEqual(w["tekst_pelny"]["akty"], ["DU/2000/2"])

    def test_kolejka_ocr_tylko_ustawy_w_mocy(self):
        w = wyniki(brak_tekstu=[{"akt": "DU/2000/1"}, {"akt": "DU/1999/9"}], ocr_slabe=["2000_2", "2026_5"])
        self.assertEqual(w["kolejka_ocr"]["akty"], ["DU/2000/1", "DU/2000/2"])

    def test_id_zdublowany(self):
        f = [{"eli": "DU/2000/2", "rodzaj": "id_zdublowany", "kategoria": "zrodlo"},
             {"eli": "DU/1999/9", "rodzaj": "id_zdublowany", "kategoria": "zrodlo"}]
        self.assertEqual(wyniki(faults=f)["id_zdublowany"]["akty"], ["DU/2000/2"])

    def test_odeslania_usterka_ustawodawcy_nie_liczy_sie(self):
        r = "odeslanie_do_nieistniejacej_jednostki"
        self.assertEqual(wyniki(faults=[{"eli": "DU/2000/1", "rodzaj": r, "kategoria": "prawo"}])["odeslania"]["stan"], "zielone")
        self.assertEqual(wyniki(faults=[{"eli": "DU/2000/1", "rodzaj": r, "kategoria": "niepewne"}])["odeslania"]["stan"], "czerwone")

    def test_brak_modulow(self):
        w = wyniki(moduly_acts={"DU_2000_1"}, moduly_ext=set())
        self.assertEqual(w["modul_acts"]["akty"], ["DU/2000/2"])
        self.assertEqual(w["modul_extacts"]["liczba"], 2)


class ZbierzTest(unittest.TestCase):
    def test_brak_plikow_to_czerwone_a_nie_wyjatek(self):
        with tempfile.TemporaryDirectory() as t:
            w = bd.zbierz(pathlib.Path(t))
        self.assertFalse(w["zielona"])
        self.assertTrue(any(k["id"] == "brak_pliku" for k in w["kryteria"]))

    def test_sekcja_docs_podmienia_miedzy_znacznikami(self):
        w = {"data": "2026-12-16", "zielona": False, "ustawy_w_mocy": 5,
             "kryteria": [{"opis": "x", "stan": "czerwone", "liczba": 2}]}
        with tempfile.TemporaryDirectory() as t:
            p = pathlib.Path(t) / "s.md"
            p.write_text(f"# S\n\n{bd.ZNACZNIK_OD}\nstare\n{bd.ZNACZNIK_DO}\n\nkoniec\n", encoding="utf-8")
            bd.zapisz_docs(p, w)
            bd.zapisz_docs(p, w)
            tekst = p.read_text(encoding="utf-8")
        self.assertNotIn("stare", tekst)
        self.assertEqual(tekst.count(bd.ZNACZNIK_OD), 1)
        self.assertIn("| x | czerwone | 2 |", tekst)
        self.assertTrue(tekst.endswith("koniec\n"))


class OcrZapasowyTest(unittest.TestCase):
    def test_brak_katalogu_ocr(self):
        with tempfile.TemporaryDirectory() as t:
            stare = build_all.DATA
            build_all.DATA = pathlib.Path(t)
            try:
                self.assertIsNone(build_all.tekst_z_ocr_zapasowy("2000_1", pathlib.Path(t)))
            finally:
                build_all.DATA = stare

    def test_tekst_ocr_daje_html(self):
        with tempfile.TemporaryDirectory() as t:
            d = pathlib.Path(t)
            (d / "ocr_uklad" / "2000_1").mkdir(parents=True)
            (d / "ocr_uklad" / "2000_1" / "p-1.txt").write_text("USTAWA\nz dnia 1 stycznia 2000 r.\nArt. 1. Treść.\n", encoding="utf-8")
            stare = build_all.DATA
            build_all.DATA = d
            try:
                plik = build_all.tekst_z_ocr_zapasowy("2000_1", d)
            finally:
                build_all.DATA = stare
            self.assertTrue(plik and plik.read_text(encoding="utf-8").strip())
