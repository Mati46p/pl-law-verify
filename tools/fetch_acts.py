"""Pobiera metadane ustaw w mocy z API Sejmu ELI do data/acts/.

Uzycie: python tools/fetch_acts.py [--od 1918] [--do 2026] [--typ Ustawa]
Powtarzalne: plik istniejacy z tym samym changeDate nie jest pobierany ponownie.
"""
import argparse
import json
import pathlib
import time
import urllib.request

API = "https://api.sejm.gov.pl/eli/acts"
W_MOCY = {"obowiązujący", "akt posiada tekst jednolity"}
DATA = pathlib.Path(__file__).resolve().parent.parent / "data" / "acts"


def get_json(url: str):
    # WAF Sejmu przy zbyt szybkim tempie zwraca HTML zamiast JSON; czekamy coraz dluzej.
    for proba in range(5):
        try:
            time.sleep(3)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=60) as r:
                return json.load(r)
        except Exception as e:
            if proba == 4:
                raise RuntimeError(f"{url}: {e}") from e
            time.sleep(300 * (proba + 1))


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--od", type=int, default=1918)
    ap.add_argument("--do", type=int, default=2026)
    ap.add_argument("--typ", default="Ustawa")
    a = ap.parse_args()

    indeks = []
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
    sufiks = "" if a.typ == "Ustawa" else "_" + a.typ.lower().replace("ą", "a").replace("ó", "o")
    (DATA / f"index{sufiks}.json").write_text(json.dumps(sorted(indeks), indent=0), encoding="utf-8")
    (DATA / f"failed{sufiks}.json").write_text(json.dumps(nieudane, ensure_ascii=False, indent=0), encoding="utf-8")
    print("ustaw w mocy:", len(indeks), "nieudane:", len(nieudane))


if __name__ == "__main__":
    main()
