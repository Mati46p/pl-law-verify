import json
import pathlib
import sys
import tempfile
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import bramka_danych as bd  # noqa: E402
import build_all  # noqa: E402

ELI = [{"ELI": "DU/2000/1", "status": "obowiązujący"}, {"ELI": "DU/2000/2", "status": "akt posiada tekst jednolity"},
       {"ELI": "DU/2000/3", "status": "akt objęty tekstem jednolitym"}, {"ELI": "DU/2000/4", "status": "akt jednorazowy"}]
WSZ = {i["ELI"] for i in ELI}
MODULY = {e.replace("/", "_") for e in WSZ}


def wyniki(**nadpisz):
    dane = dict(eli_w_mocy=ELI,
                tekst_aktualny=[{"akt": e, "zrodlo": "lawcodex", "czy_aktualny": True, "dowod_aktualnosci": "brak_nowel"} for e in WSZ],
                brak_tekstu=[], ocr_slabe=[], faults=[], moduly_acts=MODULY, moduly_ext=MODULY,
                pokrycie={"akty": [{"akt": e, "zrodlo": "lawcodex", "sparsowany": True} for e in WSZ]},
                zgodnosc_tytulu={"cudza_tresc": []})
    dane.update(nadpisz)
    return {k["id"]: k for k in bd.sprawdz(**dane)}


class SprawdzTest(unittest.TestCase):
    def test_zielona(self):
        self.assertTrue(all(k["stan"] == "zielone" for k in wyniki().values()))
        self.assertEqual(wyniki()["liczba_ustaw"]["liczba"], 4)

    def test_brak_pokrycia_i_weryfikacji_to_czerwone_z_komunikatem(self):
        w = wyniki(pokrycie=None)
        for kid in ("ma_tekst", "tekst_pierwotny"):
            self.assertEqual(w[kid]["stan"], "czerwone")
            self.assertIn("brak results/", w[kid]["uwaga"])
        self.assertEqual(w["ma_tekst"]["liczba"], 4)
        self.assertEqual(w["tekst_pierwotny"]["liczba"], 2)

    def test_ma_tekst_dotyczy_wszystkich_a_pierwotny_tylko_niesamodzielnych(self):
        p = {"akty": [{"akt": "DU/2000/1", "zrodlo": "x", "sparsowany": False},
                      {"akt": "DU/2000/3", "zrodlo": "x", "sparsowany": False},
                      {"akt": "DU/2000/4", "zrodlo": None, "sparsowany": False}]}
        w = wyniki(pokrycie=p)
        self.assertEqual(w["ma_tekst"]["akty"], ["DU/2000/2", "DU/2000/4"])
        self.assertEqual(w["tekst_pierwotny"]["akty"], ["DU/2000/3", "DU/2000/4"])
        self.assertEqual(wyniki(pokrycie=p["akty"])["ma_tekst"]["liczba"], 2)  # sama lista tez dziala

    def test_zrodlo_brak_to_nie_tekst(self):
        """2026-12-29: "brak" liczylo sie jako zrodlo, wiec ma_tekst nie moglo sie zaczerwienic (#123)."""
        p = {"akty": [{"akt": e, "zrodlo": "brak" if e == "DU/2000/2" else "html", "sparsowany": True} for e in WSZ]}
        self.assertEqual(wyniki(pokrycie=p)["ma_tekst"]["akty"], ["DU/2000/2"])

    def test_silnik_jest_informacja_a_nie_kryterium(self):
        """Decyzja wlasciciela 2026-12-22: bramka mierzy dane, zgodnosc silnika idzie do raportu."""
        self.assertNotIn("zgodnosc_silnika", wyniki())
        w = bd.zgodnosc_silnika(set(WSZ), {"akty": [{"akt": "DU/2000/1", "zgodnosc": 0.5, "zgodnosc_silnika": 1.0},
                                                    {"akt": "DU/2000/2", "zgodnosc": 0.8}, {"akt": "DU/1900/1", "zgodnosc": 0.1}]})
        self.assertEqual(w, {"ustawy_zmierzone": 2, "w_pelni_zgodne": 1, "srednia": 0.9})
        self.assertIsNone(bd.zgodnosc_silnika(set(WSZ), None))

    def test_cudza_tresc(self):
        w = wyniki(zgodnosc_tytulu={"cudza_tresc": [{"akt": "DU/2000/1"}, {"akt": "DU/1900/1"}]})
        self.assertEqual(w["cudza_tresc"]["akty"], ["DU/2000/1"])
        self.assertEqual(wyniki(zgodnosc_tytulu=None)["cudza_tresc"]["stan"], "czerwone")

    def test_aktualny_bez_dowodu_jest_czerwony(self):
        ta = [{"akt": e, "zrodlo": "lawcodex", "czy_aktualny": True} for e in WSZ]
        self.assertEqual(wyniki(tekst_aktualny=ta)["tekst_pelny"]["stan"], "czerwone")

    def test_gotowe(self):
        k = list(wyniki(moduly_acts=MODULY - {"DU_2000_1"}, moduly_ext=MODULY - {"DU_2000_1"}).values())
        self.assertEqual(bd.gotowe(k, 4), 3)
        self.assertEqual(bd.gotowe(list(wyniki(pokrycie=None).values()), 4), 0)

    def test_brak_tekstu_i_nakladka(self):
        w = wyniki(tekst_aktualny=[{"akt": "DU/2000/1", "zrodlo": None, "czy_aktualny": False},
                                   {"akt": "DU/2000/2", "zrodlo": "lawcodex", "czy_aktualny": False}])
        self.assertEqual(w["tekst_pelny"]["akty"], ["DU/2000/1", "DU/2000/2"])  # tylko samodzielne, pierwotne nie wchodza

    def test_kolejka_ocr_tylko_ustawy_w_mocy(self):
        w = wyniki(brak_tekstu=[{"akt": "DU/2000/1"}, {"akt": "DU/1999/9"}], ocr_slabe=["2000_2", "2026_5"],
                   tekst_aktualny=[{"akt": "DU/2000/2", "zrodlo": None, "czy_aktualny": False}],
                   pokrycie={"akty": []})
        self.assertEqual(w["kolejka_ocr"]["akty"], ["DU/2000/1", "DU/2000/2"])

    def test_kolejka_ocr_pomija_ma_tekst_i_akty_z_aktualnym_tekstem(self):
        w = wyniki(brak_tekstu=[{"akt": "DU/2000/1", "wynik": "ma_tekst"}, {"akt": "DU/2000/3", "wynik": "brak"}],
                   ocr_slabe=["2000_2", "2000_4"],
                   tekst_aktualny=[{"akt": "DU/2000/2", "zrodlo": "lawcodex", "czy_aktualny": True},
                                   {"akt": "DU/2000/4", "zrodlo": "lawcodex", "czy_aktualny": False}])
        self.assertEqual(sorted(w["kolejka_ocr"]["akty"]), ["DU/2000/4"])

    def test_kolejka_ocr_pomija_akt_ze_sparsowanym_tekstem_z_pokrycia(self):
        pokr = {"akty": [{"akt": e, "zrodlo": "lawcodex", "sparsowany": e != "DU/2000/3"} for e in WSZ]}
        w = wyniki(brak_tekstu=[{"akt": "DU/2000/1", "wynik": "brak_tekstu"}, {"akt": "DU/2000/3", "wynik": "brak_tekstu"}],
                   pokrycie=pokr)
        self.assertEqual(w["kolejka_ocr"]["akty"], ["DU/2000/3"])

    def test_kolejka_ocr_slaby_ocr_pomijany_gdy_jest_sparsowane_zrodlo_nie_ocr(self):
        ta = [{"akt": e, "zrodlo": "lawcodex", "czy_aktualny": False} for e in WSZ]
        pokr = {"akty": [{"akt": "DU/2000/2", "zrodlo": "ocr", "zrodla": ["ocr", "lawcodex"], "sparsowany": True},
                         {"akt": "DU/2000/4", "zrodlo": "ocr", "zrodla": ["ocr"], "sparsowany": True}]}
        w = wyniki(tekst_aktualny=ta, ocr_slabe=["2000_2", "2000_4"], pokrycie=pokr)
        self.assertEqual(w["kolejka_ocr"]["akty"], ["DU/2000/4"])

    def test_id_zdublowany(self):
        f = [{"eli": "DU/2000/2", "rodzaj": "id_zdublowany", "kategoria": "zrodlo"},
             {"eli": "DU/1999/9", "rodzaj": "id_zdublowany", "kategoria": "zrodlo"}]
        self.assertEqual(wyniki(faults=f)["id_zdublowany"]["akty"], ["DU/2000/2"])

    def test_odeslania_usterka_ustawodawcy_nie_liczy_sie(self):
        r = "odeslanie_do_nieistniejacej_jednostki"
        self.assertEqual(wyniki(faults=[{"eli": "DU/2000/1", "rodzaj": r, "kategoria": "prawo"}])["odeslania"]["stan"], "zielone")
        self.assertEqual(wyniki(faults=[{"eli": "DU/2000/1", "rodzaj": r, "kategoria": "niepewne"}])["odeslania"]["stan"], "czerwone")

    def test_info_eli(self):
        i = bd.info_eli(ELI)
        self.assertEqual((i["razem"], i["samodzielne"], i["wg_statusu"]["akt jednorazowy"]), (4, 2, 1))

    def test_zapis_eli_gdy_brak_sieci(self):
        with tempfile.TemporaryDirectory() as t:
            z = pathlib.Path(t) / "eli.json"
            self.assertIsNone(bd.pobierz_eli_w_mocy(z, siec=False))
            z.write_text('{"data": "x", "items": [{"ELI": "DU/2000/1", "status": "obowiązujący"}]}', encoding="utf-8")
            self.assertEqual(bd.pobierz_eli_w_mocy(z, siec=False)[0]["ELI"], "DU/2000/1")

    def test_brak_modulow(self):
        w = wyniki(moduly_acts={"DU_2000_1"}, moduly_ext={"DU_2000_2"})
        self.assertEqual(w["modul_lean"]["akty"], ["DU/2000/3", "DU/2000/4"])  # wystarczy Acts albo ExtActs


class ZbierzTest(unittest.TestCase):
    def test_brak_plikow_to_czerwone_a_nie_wyjatek(self):
        with tempfile.TemporaryDirectory() as t:
            w = bd.zbierz(pathlib.Path(t), siec=False)
        self.assertFalse(w["zielona"])
        self.assertTrue(any(k["id"] == "brak_pliku" for k in w["kryteria"]))

    def test_sekcja_docs_podmienia_miedzy_znacznikami(self):
        w = {"data": "2026-12-16", "zielona": False, "ustawy_w_zakresie": 5, "gotowe": 1,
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


class WyjatkiIdZdublowanyTest(unittest.TestCase):
    """#105: 4 dubele id z tekstu aktu (dowod w komentarzu WYJATKI_ID_ZDUBLOWANY) nie czerwienia kryterium."""

    def test_kazdy_wyjatek_pominiety(self):
        self.assertEqual(len(bd.WYJATKI_ID_ZDUBLOWANY), 11)
        for (eli, przepis) in bd.WYJATKI_ID_ZDUBLOWANY:
            f = [{"eli": eli, "przepis": przepis, "rodzaj": "id_zdublowany", "kategoria": "zrodlo"}]
            eli_w = [{"ELI": eli, "status": "obowiązujący"}]
            dane = dict(eli_w_mocy=eli_w, tekst_aktualny=[], brak_tekstu=[], ocr_slabe=[], faults=f,
                        moduly_acts=set(), moduly_ext=set())
            k = {x["id"]: x for x in bd.sprawdz(**dane)}["id_zdublowany"]
            self.assertEqual(k["akty"], [], eli)
            f.append({"eli": eli, "przepis": "arti_1-para_1", "rodzaj": "id_zdublowany", "kategoria": "zrodlo"})
            k = {x["id"]: x for x in bd.sprawdz(**dane)}["id_zdublowany"]
            self.assertEqual(k["akty"], [eli], eli)
