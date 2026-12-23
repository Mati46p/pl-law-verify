"""Pobiera PDF tekstu ujednoliconego (typ U, Kancelaria Sejmu) dla aktow tj_nieaktualny / pierwotny_zmieniony.

Uzycie: python -I tools/fetch_u.py [--odswiez] [DU/RRRR/POZ ...]   (bez argumentow: wszystkie z data/aktualnosc.json)
--odswiez: pobiera ponownie takze akty z indeksu, a nazwe pliku U bierze z ELI, nie z zapisanych metadanych (tekst U zmienia sie po kazdej noweli).
Katalog danych: LEAN_PL_LAW_DATA, a bez niej <repo>/data.
Zapis: data/pdf_u/RRRR_POZ.pdf, indeks data/pdf_u/index.json. Wznawialne, 1 zapytanie na 4 s.
Szczegoly aktu bierze z data/acts/RRRR/POZ.json, gdy ma texts[]; inaczej 1 zapytanie do ELI.
WAF (HTML zamiast JSON/PDF) = przerwa 60/120/300 s; 5 kolejnych bledow = przerwanie.
"""
import json
import os
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DANE = pathlib.Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
OUT = DANE / "pdf_u"
INDEX = OUT / "index.json"
BASE = "https://api.sejm.gov.pl/eli/acts"
STATUSY = {"tj_nieaktualny", "pierwotny_zmieniony"}
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 5
_ostatnie = 0.0


def pobierz(url: str) -> bytes:
    global _ostatnie
    d = 4 - (time.time() - _ostatnie)
    if d > 0:
        time.sleep(d)
    req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
    try:
        with urllib.request.urlopen(req, timeout=120) as r:
            return r.read()
    finally:
        _ostatnie = time.time()


def waf(b: bytes) -> bool:
    return b[:500].lstrip().lower().startswith((b"<html", b"<!doctype")) or b"Request Rejected" in b[:500]


def zapisz_indeks(idx: dict) -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    tmp = INDEX.with_suffix(".tmp")
    tmp.write_text(json.dumps(idx, ensure_ascii=False, indent=1), encoding="utf-8")
    tmp.replace(INDEX)


def texts_lokalnie(rok: str, poz: str):
    p = DANE / "acts" / rok / f"{poz}.json"
    if p.exists():
        t = json.loads(p.read_text(encoding="utf-8")).get("texts")
        if t:
            return t
    return None


def przetworz(adres: str, idx: dict, odswiez: bool = False) -> str:
    _, rok, poz = adres.split("/")
    texts = None if odswiez else texts_lokalnie(rok, poz)
    if texts is None:
        b = pobierz(f"{BASE}/DU/{rok}/{poz}")
        if waf(b):
            raise RuntimeError("WAF (json)")
        texts = json.loads(b).get("texts") or []
    u = next((t for t in texts if t.get("type") == "U"), None)
    if not u and odswiez and (idx.get(adres) or {}).get("ma_u"):
        return "zniknal_u"  # zostaje poprzedni plik
    if not u:
        idx[adres] = {"ma_u": False, "plik": None, "naglowek_opracowano_na_podstawie": None}
        return "bez_u"
    b = pobierz(f"{BASE}/DU/{rok}/{poz}/text/U/{u['fileName']}")
    if waf(b) or not b.startswith(b"%PDF"):
        raise RuntimeError("WAF/nie-PDF")
    plik = OUT / f"{rok}_{poz}.pdf"
    plik.write_bytes(b)
    idx[adres] = {"ma_u": True, "plik": f"{rok}_{poz}.pdf", "naglowek_opracowano_na_podstawie": None}
    return "ok"


def main() -> None:
    OUT.mkdir(parents=True, exist_ok=True)
    idx = json.loads(INDEX.read_text(encoding="utf-8")) if INDEX.exists() else {}
    odswiez = "--odswiez" in sys.argv
    podane = [a for a in sys.argv[1:] if a != "--odswiez"]
    if podane:
        adresy = podane
    else:
        akt = json.loads((DANE / "aktualnosc.json").read_text(encoding="utf-8"))
        adresy = [a for a, v in akt.items() if v.get("status") in STATUSY]
    ok = bez = 0
    kolejne = 0
    for i, adres in enumerate(adresy, 1):
        if adres in idx and not odswiez:
            continue
        try:
            w = przetworz(adres, idx, odswiez)
            kolejne = 0
            ok += w == "ok"
            bez += w == "bez_u"
            zapisz_indeks(idx)
            print(f"[{i}/{len(adresy)}] {adres} {w}", flush=True)
        except Exception as e:
            kolejne += 1
            print(f"blad {adres}: {e} (kolejne {kolejne})", flush=True)
            if kolejne >= MAX_BLEDOW:
                print("PRZERWANO: 5 kolejnych bledow", flush=True)
                zapisz_indeks(idx)
                sys.exit(1)
            time.sleep(PRZERWY[min(kolejne - 1, len(PRZERWY) - 1)])
    zapisz_indeks(idx)
    bez_u = sorted(a for a, v in idx.items() if not v["ma_u"])
    (OUT / "bez_u.json").write_text(json.dumps(bez_u, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"koniec: pobrane {ok}, bez U {bez}", flush=True)


if __name__ == "__main__":
    main()
