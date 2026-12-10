"""API HTTP bazy prawa: wyłącznie odczyt (GET) wyników z `dane.Baza`.

Katalog repo: zmienna BAZA_REPO, a gdy brak – dwa poziomy nad tym plikiem.
"""
import os
from pathlib import Path

from fastapi import FastAPI, HTTPException, Query

from .dane import Baza

KATALOG_REPO = Path(os.environ.get("BAZA_REPO") or Path(__file__).resolve().parents[2])

baza = Baza(KATALOG_REPO)
app = FastAPI(title="Baza prawa")


# Trasy z `{eli:path}` muszą iść przed gołym `/akty/{eli:path}`,
# bo ELI zawiera ukośniki i inaczej połknęłyby sufiks.
@app.get("/akty/{eli:path}/przepisy/{nr}")
def przepis(eli: str, nr: str):
    wynik = baza.przepis(eli, nr)
    if wynik is None:
        raise HTTPException(status_code=404, detail="Brak przepisu")
    return wynik


@app.get("/akty/{eli:path}/odeslania")
def odeslania(eli: str):
    return baza.odeslania(eli)


@app.get("/akty/{eli:path}")
def akt(eli: str):
    wynik = baza.akt(eli)
    if wynik is None:
        raise HTTPException(status_code=404, detail="Brak aktu")
    return wynik


@app.get("/usterki")
def usterki(
    eli: str | None = None,
    rodzaj: str | None = None,
    kategoria: str | None = None,
    limit: int = Query(50, ge=0, le=1000),
    offset: int = Query(0, ge=0),
):
    return baza.usterki(eli=eli, rodzaj=rodzaj, kategoria=kategoria,
                        limit=limit, offset=offset)


@app.get("/sprzecznosci")
def sprzecznosci(
    klasa: str | None = None,
    przepis: str | None = None,
    limit: int = Query(50, ge=0, le=1000),
    offset: int = Query(0, ge=0),
):
    return baza.sprzecznosci(klasa=klasa, przepis=przepis,
                             limit=limit, offset=offset)


@app.get("/szukaj")
def szukaj(q: str = Query(...), limit: int = Query(20, ge=0, le=1000)):
    return baza.szukaj(q, limit=limit)
