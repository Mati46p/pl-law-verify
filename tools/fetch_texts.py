"""Pobiera tekst HTML ustaw z data/acts/ do data/html/ (z eli.gov.pl, 1 zapytanie na 3 s; akty z TJ pomijane).

Uzycie: python tools/fetch_texts.py [--lista PLIK] [--pauza S]
Tryb --lista (wykaz ELI, wszystkie statusy): pobiera tekst pierwotny kazdej ustawy z textHTML, ktorej nie ma jeszcze
w data/html (poza aktami z TJ, dla ktorych jest niepusty data/html_tj); pauza domyslnie 0.25 s (4 zapytania/s).
Katalog danych: zmienna PLV_DATA (domyslnie <repo>/data).
Pomija akty bez tekstu HTML i pliki juz pobrane. data/html/ nie trafia do gita.
"""
import argparse
import json
import os
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = pathlib.Path(os.environ.get("PLV_DATA") or ROOT / "data")
ACTS = DATA / "acts"
HTML = DATA / "html"
STATUS_TJ = "akt posiada tekst jednolity"
STATUS_OBJETY = "akt objęty tekstem jednolitym"


def do_pobrania(lista: list[dict], html: set[str], html_tj: set[str]) -> list[dict]:
    """Ustawy z wykazu, ktorych tekst pierwotny trzeba pobrac: ELI ma HTML, brak go lokalnie, a akt nie jest pokryty TJ."""
    wyn = []
    for x in lista:
        _, r, p = x["ELI"].split("/")
        k = f"{r}_{p}"
        if not x.get("textHTML") or k in html:
            continue
        if x.get("status") == STATUS_TJ and k in html_tj:
            continue
        wyn.append(x)
    # najpierw nowelizacje, ktorych tekst wchodzi do TJ (potrzebne do pomiaru silnika), potem reszta; kolejnosc stabilna
    return sorted(wyn, key=lambda x: x.get("status") != STATUS_OBJETY)


def pobierz_liste(plik: str, pauza: float) -> None:
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    from pokrycie_6129 import indeks_zrodel, wczytaj_lista
    idx = indeks_zrodel(DATA)
    cele = do_pobrania(wczytaj_lista(plik), idx["html"], idx["html_tj"])
    HTML.mkdir(parents=True, exist_ok=True)
    ok = pusty = blad = 0
    print("do pobrania:", len(cele), flush=True)
    for x in cele:
        _, r, p = x["ELI"].split("/")
        url = f"https://eli.gov.pl/api/acts/DU/{r}/{p}/text.html"
        try:
            time.sleep(pauza)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as resp:
                tresc = resp.read()
            if b"Request Rejected" in tresc[:500]:
                raise RuntimeError("WAF")
            if not tresc:
                pusty += 1  # tekst tylko w PDF
                continue
            (HTML / f"{r}_{p}.html").write_bytes(tresc)
            ok += 1
            if ok % 200 == 0:
                print("pobrane", ok, flush=True)
        except Exception as e:
            blad += 1
            print("blad", url, e, flush=True)
            time.sleep(60)
    print(f"html pobrane: {ok}, pusty html (tylko PDF): {pusty}, bledy: {blad}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--lista")
    ap.add_argument("--pauza", type=float, default=0.25)
    a = ap.parse_args()
    if a.lista:
        pobierz_liste(a.lista, a.pauza)
        return
    HTML.mkdir(parents=True, exist_ok=True)
    pliki = sorted(p for p in ACTS.glob("*/*.json"))
    # akty z tekstem jednolitym analizujemy na TJ (fetch_tj.py), tekst pierwotny zbedny
    akt_plik = DATA / "aktualnosc.json"
    aktualnosc = json.loads(akt_plik.read_text(encoding="utf-8")) if akt_plik.exists() else {}
    ok = brak = blad = tylko_pdf = 0
    for p in pliki:
        akt = json.loads(p.read_text(encoding="utf-8"))
        cel = HTML / f"{akt['year']}_{akt['pos']}.html"
        if cel.exists():
            ok += 1
            continue
        if not akt.get("textHTML"):
            brak += 1
            continue
        if aktualnosc.get(f"DU/{akt['year']}/{akt['pos']}", {}).get("tj"):
            continue
        # eli.gov.pl, bo api.sejm.gov.pl obsluguje rownolegle fetch_tj.py
        url = f"https://eli.gov.pl/api/acts/DU/{akt['year']}/{akt['pos']}/text.html"
        try:
            time.sleep(3)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if b"Request Rejected" in tresc[:500]:
                raise RuntimeError("WAF")
            if len(tresc) == 0:  # pusty HTML = tekst tylko w PDF; nie zapisujemy (tekst z drzewa HF: tree_to_html)
                tylko_pdf += 1
                continue
            cel.write_bytes(tresc)
            ok += 1
        except Exception as e:
            blad += 1
            print("blad", url, e, flush=True)
            time.sleep(60)
    print(f"html: {ok}, bez html (tylko PDF): {brak}, pusty html (tylko PDF): {tylko_pdf}, bledy: {blad}")


if __name__ == "__main__":
    main()
