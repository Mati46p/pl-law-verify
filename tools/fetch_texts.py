"""Pobiera tekst HTML ustaw z data/acts/ do data/html/ (z eli.gov.pl, 1 zapytanie na 3 s; akty z TJ pomijane).

Uzycie: python tools/fetch_texts.py
Pomija akty bez tekstu HTML i pliki juz pobrane. data/html/ nie trafia do gita.
"""
import json
import pathlib
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
ACTS = ROOT / "data" / "acts"
HTML = ROOT / "data" / "html"


def main() -> None:
    HTML.mkdir(parents=True, exist_ok=True)
    pliki = sorted(p for p in ACTS.glob("*/*.json"))
    # akty z tekstem jednolitym analizujemy na TJ (fetch_tj.py), tekst pierwotny zbedny
    akt_plik = ROOT / "data" / "aktualnosc.json"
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
