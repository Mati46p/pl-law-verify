"""Pobiera TYLKO listy roczników DU (bez metadanych ustaw) do data/lists/DU_RRRR.json.

Uzycie: python tools/fetch_lists.py [--od 1918] [--do <biezacy rok>] [--odswiez-od <poprzedni rok>]
Istniejacy plik nie jest pobierany ponownie, poza latami >= --odswiez-od (tam wychodza nowe ustawy). Przy bledzie czeka 60 s i ponawia raz.
"""
import argparse
import datetime
import importlib.util
import json
import os
import pathlib
import sys
import time

HERE = pathlib.Path(__file__).resolve().parent
ROOT = HERE.parent
API = "https://api.sejm.gov.pl/eli/acts"
LISTY = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data") / "lists"

# get_json z fetch_acts.py (ten sam URL, User-Agent i przerwa 3 s przed zapytaniem)
_spec = importlib.util.spec_from_file_location("fetch_acts", HERE / "fetch_acts.py")
fa = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(fa)


def pobierz_liste(rok: int):
    try:
        return fa.get_json(f"{API}/DU/{rok}")
    except RuntimeError:
        time.sleep(60)
        return fa.get_json(f"{API}/DU/{rok}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--od", type=int, default=1918)
    ap.add_argument("--do", type=int, default=datetime.date.today().year)
    ap.add_argument("--odswiez-od", type=int, default=datetime.date.today().year - 1,
                    help="lata >= tego sa pobierane ponownie mimo istniejacego pliku")
    a = ap.parse_args()

    LISTY.mkdir(parents=True, exist_ok=True)
    nieudane = []
    pozycje = 0
    lata = 0
    for rok in range(a.od, a.do + 1):
        plik = LISTY / f"DU_{rok}.json"
        if plik.exists() and rok < a.odswiez_od:
            continue
        try:
            lista = pobierz_liste(rok)
        except RuntimeError as e:
            nieudane.append(str(e)[:200])
            print(rok, "BLAD", flush=True)
            continue
        plik.write_text(json.dumps(lista, ensure_ascii=False), encoding="utf-8")
        n = len(lista.get("items", []))
        pozycje += n
        lata += 1
        print(rok, n, flush=True)

    print("zapisano lat:", lata, "pozycji:", pozycje, "nieudane:", len(nieudane))
    for b in nieudane:
        print("BLAD:", b)


if __name__ == "__main__":
    main()
