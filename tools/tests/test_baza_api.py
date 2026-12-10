import pathlib
import sys
import unittest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))

try:
    import fastapi  # noqa: F401
    from fastapi.testclient import TestClient
    from baza import api
    from baza.dane import Baza
    HAS_FASTAPI = True
except ImportError:
    HAS_FASTAPI = False

FIX = pathlib.Path(__file__).resolve().parent / "fixtures" / "baza"


@unittest.skipUnless(HAS_FASTAPI, "brak fastapi (pip install -r requirements-api.txt)")
class TestBazaApi(unittest.TestCase):
    def setUp(self):
        self._oryginal = api.baza
        api.baza = Baza(FIX)
        self.klient = TestClient(api.app)

    def tearDown(self):
        api.baza = self._oryginal

    def test_domyslny_katalog_repo(self):
        self.assertEqual(api.KATALOG_REPO,
                         pathlib.Path(api.__file__).resolve().parents[2])

    def test_akt(self):
        r = self.klient.get("/akty/DU/1956/57")
        self.assertEqual(r.status_code, 200)
        self.assertEqual(r.json()["tytul"], "Ustawa testowa")
        r = self.klient.get("/akty/1956_57")
        self.assertEqual(r.status_code, 200)

    def test_akt_nieznany_404(self):
        self.assertEqual(self.klient.get("/akty/DU/2000/1").status_code, 404)

    def test_przepis(self):
        r = self.klient.get("/akty/DU/1956/57/przepisy/3")
        self.assertEqual(r.status_code, 200)
        self.assertTrue(r.json()["w_grafie"])

    def test_przepis_nieznany_404(self):
        self.assertEqual(
            self.klient.get("/akty/DU/1956/57/przepisy/99").status_code, 404)

    def test_odeslania(self):
        r = self.klient.get("/akty/DU/1956/57/odeslania")
        self.assertEqual(r.status_code, 200)
        dane = r.json()
        self.assertEqual(len(dane), 1)
        self.assertEqual(dane[0]["kierunek"], "wychodzace")
        self.assertEqual(dane[0]["zrodlo_przepis"], "art. 3")

    def test_usterki_filtr_i_stronicowanie(self):
        r = self.klient.get("/usterki", params={"rodzaj": "brak_celu"})
        self.assertEqual(r.status_code, 200)
        dane = r.json()
        self.assertGreaterEqual(len(dane), 1)
        self.assertTrue(all(u["rodzaj"] == "brak_celu" for u in dane))
        strona = self.klient.get("/usterki", params={"limit": 1, "offset": 0}).json()
        self.assertEqual(len(strona), 1)

    def test_sprzecznosci(self):
        r = self.klient.get("/sprzecznosci", params={"klasa": "pozorna"})
        self.assertEqual(r.status_code, 200)
        self.assertEqual(len(r.json()), 1)
        self.assertEqual(self.klient.get(
            "/sprzecznosci", params={"klasa": "nieistnieje"}).json(), [])

    def test_szukaj(self):
        r = self.klient.get("/szukaj", params={"q": "odsyła", "limit": 20})
        self.assertEqual(r.status_code, 200)
        self.assertGreaterEqual(len(r.json()), 1)
        self.assertEqual(self.klient.get("/szukaj").status_code, 422)

    def test_limit_ograniczony_do_1000(self):
        self.assertEqual(self.klient.get("/usterki", params={"limit": 5000}).status_code, 422)
        self.assertEqual(self.klient.get("/sprzecznosci", params={"limit": 5000}).status_code, 422)
        self.assertEqual(self.klient.get("/szukaj", params={"q": "a", "limit": 5000}).status_code, 422)
        self.assertEqual(self.klient.get("/usterki", params={"offset": -1}).status_code, 422)

    def test_tylko_get(self):
        r = self.klient.post("/akty/DU/1956/57")
        self.assertEqual(r.status_code, 405)


if __name__ == "__main__":
    unittest.main()
