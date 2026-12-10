"""Serwer MCP (stdio) warstwy danych bazy pl-law-verify.

Narzędzia wołają metody `Baza` z dane.py. Każdy wynik zawiera pole `dowod`
(cytat, link, plik_lean), z którego budujesz przypisy.

Katalog repo: dwa poziomy nad tym plikiem; zmienna BAZA_REPO go nadpisuje.
"""
from __future__ import annotations

import os
from pathlib import Path

from mcp.server.mcpserver import MCPServer

try:
    from tools.baza.dane import Baza
except ImportError:  # uruchomienie jako skrypt: tools/baza jest na sys.path
    from dane import Baza

_domyslny = Path(__file__).resolve().parents[2]
baza = Baza(os.environ.get("BAZA_REPO") or _domyslny)

mcp = MCPServer("baza-prawa")


@mcp.tool()
def akt(eli: str):
    """Metryczka aktu (tytuł, status, typ, w mocy) po ELI, np. 'DU/1956/57'.

    Wynik zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    Brak aktu w bazie zwraca None.
    """
    return baza.akt(eli)


@mcp.tool()
def przepis(eli: str, nr: str):
    """Przepis aktu (np. nr='art. 5' lub '5') wraz z usterkami i odesłaniami.

    Wynik zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    Brak przepisu w grafie i bez usterek zwraca None.
    """
    return baza.przepis(eli, nr)


@mcp.tool()
def usterki(eli: str | None = None, rodzaj: str | None = None,
            kategoria: str | None = None, limit: int = 50, offset: int = 0):
    """Lista usterek w przepisach, z filtrami po akcie, rodzaju i kategorii.

    Każdy rekord zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    Stronicowanie: limit i offset.
    """
    limit = max(0, min(limit, 1000))
    offset = max(0, offset)
    return baza.usterki(eli=eli, rodzaj=rodzaj, kategoria=kategoria,
                        limit=limit, offset=offset)


@mcp.tool()
def sprzecznosci(klasa: str | None = None, przepis: str | None = None,
                 limit: int = 50, offset: int = 0):
    """Kandydaci na sprzeczności norm, z filtrami po klasie i przepisie.

    Każdy rekord zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    Stronicowanie: limit i offset.
    """
    limit = max(0, min(limit, 1000))
    offset = max(0, offset)
    return baza.sprzecznosci(klasa=klasa, przepis=przepis,
                             limit=limit, offset=offset)


@mcp.tool()
def odeslania(eli: str):
    """Odesłania wychodzące i przychodzące z grafu dla aktu o podanym ELI.

    Każdy rekord zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    """
    return baza.odeslania(eli)


@mcp.tool()
def szukaj(tekst: str, limit: int = 20):
    """Szukanie tekstu w usterkach i sprzecznościach (dopasowanie bez wielkości liter).

    Każdy rekord zawiera pole `dowod` do przypisów (cytat, link, plik_lean).
    """
    limit = max(0, min(limit, 1000))
    return baza.szukaj(tekst, limit=limit)


if __name__ == "__main__":
    mcp.run()
