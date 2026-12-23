"""Nowele, ktorych metadane ustawy jeszcze nie znaja (Refs #105).

Metadane ustaw (data/acts) pobrano 2026-12-09, a dowod aktualnosci jest na dzien STAN_NA, wiec nowela ogloszona pozniej nie ma jeszcze wpisu
w "Aktach zmieniajacych" ustawy. Ta sama relacje podaje sama nowela ("Akty zmienione"). Modul zbiera ja dla ustaw ogloszonych od pozycji
OD do STAN_NA i zapisuje do data/nowele_odwrotne.json: {nowela: {ogloszona, wejscie, uwagi, zmienia: [ELI]}}.

Uzycie: python tools/nowele_odwrotne.py   (1 zapytanie na 3 s; metadane juz pobrane bierze z LEAN_PL_LAW_DATA/acts)
"""
import json
import os
import sys
import time
import urllib.request
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
import aktualnosc  # noqa: E402

ROOT = Path(__file__).resolve().parent.parent
PLIK = ROOT / "data" / "nowele_odwrotne.json"
API = "https://api.sejm.gov.pl/eli/acts/DU/2026"
OD = 1500


def pobierz(url: str):
    time.sleep(3)
    with urllib.request.urlopen(urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"}), timeout=60) as r:
        return json.load(r)


def main() -> None:
    dane = Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
    wyn = {}
    for i in sorted(pobierz(API)["items"], key=lambda x: x["pos"]):
        if i["pos"] < OD or i["type"] != "Ustawa" or i["promulgation"] > aktualnosc.STAN_NA:
            continue
        f = dane / "acts" / "2026" / f"{i['pos']}.json"
        m = json.loads(f.read_text(encoding="utf-8")) if f.is_file() else pobierz(f"{API}/{i['pos']}")
        zm = [x["id"] for x in (m.get("references") or {}).get("Akty zmienione", []) if x.get("id")]
        if zm:
            wyn[f"DU/2026/{i['pos']}"] = {"ogloszona": m["promulgation"], "wejscie": m.get("entryIntoForce"), "uwagi": m.get("comments"), "zmienia": zm}
        elif "o zmianie" in m["title"] or "zmieniaj" in m["title"]:
            raise SystemExit(f"DU/2026/{i['pos']}: ustawa zmieniajaca bez listy zmienianych aktow, pobierz metadane ponownie: {f}")
    PLIK.write_text(json.dumps(wyn, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(f"nowele: {len(wyn)}, ostatnia {max(wyn, key=aktualnosc.pozycja)}")


if __name__ == "__main__":
    main()
