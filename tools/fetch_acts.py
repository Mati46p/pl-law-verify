"""Pobiera metadane ustaw w mocy z API Sejmu ELI do data/acts/.

Uzycie: python tools/fetch_acts.py [--od 1918] [--do 2026] [--typ Ustawa]
Domyslny zakres konczy sie na biezacym roku, wiec nowe ustawy wpadaja przy kazdym przebiegu.
Czesciowy zakres (--od ROK) dopisuje do index.json, nie kasuje wpisow z innych lat.
Powtarzalne: plik istniejacy z tym samym changeDate nie jest pobierany ponownie.
"""
import argparse
import datetime
import json
import os
import pathlib
import time
import urllib.request

API = "https://api.sejm.gov.pl/eli/acts"
W_MOCY = {"obowiązujący", "akt posiada tekst jednolity"}
DATA = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or pathlib.Path(__file__).resolve().parent.parent / "data") / "acts"


HOST_GLOWNY = "https://api.sejm.gov.pl/eli/acts"
HOST_ZAPASOWY = "https://eli.gov.pl/api/acts"  # ten sam JSON (sprawdzone dla /DU/RRRR); PDF tu daje 500


def _pobierz(url: str):
    req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
    with urllib.request.urlopen(req, timeout=60) as r:
        return json.load(r)  # HTML zapory F5 zamiast JSON rzuca wyjatek


def get_json(url: str, pauza: float = 3, przerwa: float = 300):
    # WAF Sejmu przy zbyt szybkim tempie zwraca HTML zamiast JSON (albo 403/5xx/timeout):
    # w takim razie ta sama proba idzie od razu na host zapasowy ELI; dopiero gdy oba
    # zawioda, czekamy coraz dluzej.
    adresy = [url]
    if url.startswith(HOST_GLOWNY):
        adresy.append(HOST_ZAPASOWY + url[len(HOST_GLOWNY):])
    for proba in range(5):
        time.sleep(pauza)
        blad = None
        for adres in adresy:
            try:
                return _pobierz(adres)
            except Exception as e:
                blad = e
        if proba == 4:
            raise RuntimeError(f"{url}: {blad}") from blad
        time.sleep(przerwa * (proba + 1))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--od", type=int, default=1918)
    ap.add_argument("--do", type=int, default=datetime.date.today().year)
    ap.add_argument("--typ", default="Ustawa")
    a = ap.parse_args()

    sufiks = "" if a.typ == "Ustawa" else "_" + a.typ.lower().replace("ą", "a").replace("ó", "o")
    # wpisy spoza zakresu lat zostaja (przebieg czesciowy nie moze skracac indeksu)
    plik_indeksu = DATA / f"index{sufiks}.json"
    stary_indeks = json.loads(plik_indeksu.read_text(encoding="utf-8")) if plik_indeksu.is_file() else []
    indeks = [e for e in stary_indeks if not a.od <= int(e.split("/")[1]) <= a.do]
    nieudane = []
    for rok in range(a.od, a.do + 1):
        lista = get_json(f"{API}/DU/{rok}")
        # pelna lista roku (wszystkie statusy) – do sprawdzania, czy cel odeslania obowiazuje
        listy = DATA.parent / "lists"
        listy.mkdir(parents=True, exist_ok=True)
        (listy / f"DU_{rok}.json").write_text(json.dumps(lista, ensure_ascii=False), encoding="utf-8")
        for it in lista.get("items", []):
            if it.get("type") != a.typ or it["status"] not in W_MOCY:
                continue
            plik = DATA / str(rok) / f"{it['pos']}.json"
            if plik.exists():
                stary = json.loads(plik.read_text(encoding="utf-8"))
                if stary.get("changeDate") == it.get("changeDate"):
                    indeks.append(stary["ELI"])
                    continue
            try:
                szczegoly = get_json(f"https://eli.gov.pl/api/acts/DU/{rok}/{it['pos']}")
            except RuntimeError as e:
                nieudane.append(str(e)[:200])
                continue
            plik.parent.mkdir(parents=True, exist_ok=True)
            plik.write_text(json.dumps(szczegoly, ensure_ascii=False, indent=1), encoding="utf-8")
            indeks.append(szczegoly["ELI"])
        print(rok, len(indeks), flush=True)

    # inny typ niz Ustawa idzie do osobnych plikow, zeby nie nadpisac indeksu ustaw
    (DATA / f"index{sufiks}.json").write_text(json.dumps(sorted(indeks), indent=0), encoding="utf-8")
    (DATA / f"failed{sufiks}.json").write_text(json.dumps(nieudane, ensure_ascii=False, indent=0), encoding="utf-8")
    print("ustaw w mocy:", len(indeks), "nieudane:", len(nieudane))


if __name__ == "__main__":
    main()
