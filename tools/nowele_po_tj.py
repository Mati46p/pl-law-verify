"""Mierzy, ile aktow z tekstem jednolitym (t.j.) ma nowele ogloszone po najnowszym t.j.

Uzycie: python tools/nowele_po_tj.py [--offline] [--akty DU/1964/93,...] [--kodeksy] [--limit N] [--na-dzien RRRR-MM-DD]
Wejscie: data/lists (akty ze statusem "akt posiada tekst jednolity"), ELI API
(api.sejm.gov.pl/eli/acts/DU/{rok}/{poz}, pole references).
Cache: data/eli_cache/RRRR_POZ.json (surowa odpowiedz). --offline czyta tylko cache, a gdy brak wpisu,
metadane z data/acts (ta sama odpowiedz API, pobrana wczesniej przez fetch_acts.py).
Wyjscie: results/nowele_po_tj.json (z --na-dzien: podsumowanie.na_dzien; bez flagi bez filtra dat).
Porzadek "po": (rok, pozycja) Dz.U., jak w aktualnosc.py. Daty w references to daty WEJSCIA w zycie
(data_wejscia); data_ogloszenia pochodzi z data/lists (announcementDate). Data t.j. = announcementDate
obwieszczenia t.j. Throttling jak fetch_acts.py: 1 zapytanie na 3 s, WAF = dluzsza przerwa.
"""
import argparse
import glob
import json
import os
import pathlib
import time
import urllib.request

import aktualnosc

ROOT = pathlib.Path(__file__).resolve().parent.parent
API = "https://api.sejm.gov.pl/eli/acts/"
DANE = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
CACHE = DANE / "eli_cache"
STATUS_TJ = "akt posiada tekst jednolity"
KODEKSY = ["DU/1964/93", "DU/1964/296", "DU/1997/553", "DU/1974/141", "DU/1997/555", "DU/1964/59"]


def wczytaj_listy() -> dict:
    """ELI -> {announcementDate, status, title} ze wszystkich data/lists."""
    out = {}
    for f in glob.glob(str(DANE / "lists" / "DU_*.json")):
        for i in json.load(open(f, encoding="utf-8")).get("items", []):
            out[i["ELI"]] = {"data": i.get("announcementDate"), "status": i.get("status"), "title": i.get("title")}
    return out


def pobierz(akt: str, offline: bool):
    _, rok, poz = akt.split("/")
    p = CACHE / f"{rok}_{poz}.json"
    if p.is_file():
        return json.loads(p.read_text(encoding="utf-8"))
    if offline:
        z = DANE / "acts" / rok / f"{poz}.json"
        return json.loads(z.read_text(encoding="utf-8")) if z.is_file() else None
    for proba in range(4):
        try:
            time.sleep(3)
            req = urllib.request.Request(API + f"DU/{rok}/{poz}", headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=60) as r:
                d = json.load(r)
            CACHE.mkdir(parents=True, exist_ok=True)
            p.write_text(json.dumps(d, ensure_ascii=False), encoding="utf-8")
            return d
        except Exception as e:
            print("blad", akt, e, flush=True)
            time.sleep(60 * (proba + 1))
    return None


def wpis(meta: dict, listy: dict, akt: str, na_dzien: str | None = None):
    """Z `na_dzien`: t.j. obwieszczony <= dzien, nowele z wejsciem w zycie <= dzien (logika w aktualnosc.py)."""
    ogl = {e: v["data"] for e, v in listy.items() if v.get("data")} if na_dzien else None
    tj = aktualnosc.najnowszy_tj(meta, na_dzien, ogl)
    if not tj:
        return None
    wejscia = aktualnosc.wejscia_zmian(meta)
    po = aktualnosc.nowele_po(meta, tj, na_dzien)
    return {"akt": akt, "tytul": (listy.get(akt) or {}).get("title") or meta.get("title"), "tj": tj,
            "data_tj": (listy.get(tj) or {}).get("data"),
            "nowele_po": [{"id": z, "data_ogloszenia": (listy.get(z) or {}).get("data"), "data_wejscia": wejscia[z]}
                          for z in po]}


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--offline", action="store_true")
    ap.add_argument("--akty", default="")
    ap.add_argument("--kodeksy", action="store_true", help="tylko kodeksy (KC, KPC, KK, KP, KPK, KRO; KP = DU/1974/141)")
    ap.add_argument("--limit", type=int, default=0)
    aktualnosc.dodaj_flage(ap)
    ap.add_argument("--out", default=str(ROOT / "results" / "nowele_po_tj.json"))
    a = ap.parse_args()
    listy = wczytaj_listy()
    if a.akty:
        akty = a.akty.split(",")
    elif a.kodeksy:
        akty = KODEKSY
    else:
        akty = sorted((k for k, v in listy.items() if v["status"] == STATUS_TJ), key=aktualnosc.pozycja)
    if a.limit:
        akty = akty[:a.limit]
    wyniki, braki = [], []
    for akt in akty:
        meta = pobierz(akt, a.offline)
        w = wpis(meta, listy, akt, a.na_dzien) if meta else None
        (wyniki if w else braki).append(w or akt)
    z_nowelami = [w for w in wyniki if w["nowele_po"]]
    wynik = {"podsumowanie": {"akty_z_tj": len(wyniki), "z_nowela_po_tj": len(z_nowelami),
                              "odsetek": round(len(z_nowelami) / len(wyniki), 4) if wyniki else None,
                              "nowele_razem": sum(len(w["nowele_po"]) for w in wyniki),
                              "bez_tj_lub_metadanych": len(braki), "tryb": "offline" if a.offline else "api",
                              **({"na_dzien": a.na_dzien} if a.na_dzien else {})},
             "akty": wyniki, "pominiete": braki}
    out = pathlib.Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(wynik, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(wynik["podsumowanie"])


if __name__ == "__main__":
    main()
