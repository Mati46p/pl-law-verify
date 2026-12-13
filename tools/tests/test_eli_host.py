"""get_json: przy blokadzie hosta glownego (403, HTML zapory) lista idzie z hosta zapasowego ELI."""
import io
import json
import pathlib
import sys
import unittest
import urllib.error
from unittest import mock

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import fetch_acts  # noqa: E402


class Odp(io.BytesIO):
    def __enter__(self):
        return self

    def __exit__(self, *a):
        return False


def fałszywy(blad):
    wywolane = []

    def urlopen(req, timeout=0):
        wywolane.append(req.full_url)
        if "api.sejm.gov.pl" in req.full_url:
            if blad == "403":
                raise urllib.error.HTTPError(req.full_url, 403, "Forbidden", {}, None)
            return Odp(b"<html>The requested URL was rejected</html>")
        return Odp(json.dumps({"items": [1]}).encode())

    return urlopen, wywolane


class TestZapas(unittest.TestCase):
    def _sprawdz(self, blad):
        uo, w = fałszywy(blad)
        with mock.patch.object(fetch_acts.urllib.request, "urlopen", uo):
            wynik = fetch_acts.get_json(f"{fetch_acts.HOST_GLOWNY}/DU/2024", pauza=0, przerwa=0)
        self.assertEqual(wynik, {"items": [1]})
        self.assertEqual(w[-1], "https://eli.gov.pl/api/acts/DU/2024")

    def test_403(self):
        self._sprawdz("403")

    def test_html_zapory(self):
        self._sprawdz("html")

    def test_oba_hosty_padaja(self):
        def uo(req, timeout=0):
            raise urllib.error.HTTPError(req.full_url, 503, "x", {}, None)
        with mock.patch.object(fetch_acts.urllib.request, "urlopen", uo):
            with self.assertRaises(RuntimeError):
                fetch_acts.get_json(f"{fetch_acts.HOST_GLOWNY}/DU/2024", pauza=0, przerwa=0)


if __name__ == "__main__":
    unittest.main()
