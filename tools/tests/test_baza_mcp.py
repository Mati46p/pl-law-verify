"""Testy serwera MCP warstwy bazy (tools/baza/mcp_server.py).

Pomijane, gdy nie ma pakietu `mcp` (pip install mcp).
"""
import asyncio
import os
import sys
import unittest
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
FIXTURES = Path(__file__).resolve().parent / "fixtures" / "baza"
sys.path.insert(0, str(REPO))

try:
    import mcp  # noqa: F401
    MCP_DOSTEPNE = True
except ImportError:
    MCP_DOSTEPNE = False

OCZEKIWANE = {"akt", "przepis", "usterki", "sprzecznosci", "odeslania", "szukaj"}


@unittest.skipUnless(MCP_DOSTEPNE, "brak pakietu mcp (pip install mcp)")
class TestBazaMcp(unittest.TestCase):
    @classmethod
    def setUpClass(cls):
        os.environ["BAZA_REPO"] = str(FIXTURES)
        import importlib
        import tools.baza.mcp_server as srv
        importlib.reload(srv)
        cls.srv = srv

    def test_lista_narzedzi(self):
        narzedzia = asyncio.run(self.srv.mcp.list_tools())
        nazwy = {t.name for t in narzedzia}
        self.assertEqual(len(nazwy), 6)
        self.assertEqual(nazwy, OCZEKIWANE)

    def test_sprzecznosci_zwraca_dowod(self):
        wynik = self.srv.sprzecznosci()
        self.assertIsInstance(wynik, list)
        self.assertGreater(len(wynik), 0)
        for rekord in wynik:
            self.assertIn("dowod", rekord)
            self.assertIn("cytat", rekord["dowod"])


if __name__ == "__main__":
    unittest.main()
