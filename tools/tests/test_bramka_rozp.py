import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import bramka_rozp as b  # noqa: E402


def akt(status, zr=None, st="obowiązujący"):
    return {"status": status, "zrodlo": zr, "brak": [], "status_aktu": st}


class TestBramkaRozp(unittest.TestCase):
    def test_zielona_i_info(self):
        pok = {"akty": {"2020_1": akt("ok", "html"), "2020_2": akt("bez_tekstu", None, "akt jednorazowy")}}
        kol = {"skany_do_ocr": [], "ocr_wykonany": 3, "bledy_odczytu": []}
        k, info = b.sprawdz(pok, kol)
        self.assertTrue(all(c["stan"] == "zielone" for c in k))
        self.assertEqual(info["brak_tekstu_wg_eli"], {"2020_2": "akt jednorazowy"})

    def test_czerwone(self):
        pok = {"akty": {"2020_1": akt("brak"), "2020_2": akt("ok", "pdf")}}
        kol = {"skany_do_ocr": [{"akt": "2020_2", "strony": 2}], "ocr_wykonany": 0, "bledy_odczytu": []}
        k, _ = b.sprawdz(pok, kol)
        s = {c["id"]: c for c in k}
        self.assertEqual(s["ma_tekst"]["akty"], ["2020_1"])
        self.assertEqual(s["kolejka_ocr"]["akty"], ["2020_2"])

    def test_pusta_lista(self):
        k, _ = b.sprawdz({"akty": {}}, {"skany_do_ocr": [], "ocr_wykonany": 0, "bledy_odczytu": []})
        self.assertEqual(k[0]["stan"], "czerwone")


if __name__ == "__main__":
    unittest.main()
