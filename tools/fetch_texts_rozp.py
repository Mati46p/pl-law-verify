"""Pobiera tekst HTML rozporzadzen w mocy z eli.gov.pl do data/html_rozp/ (1 zapytanie na 4 s).

Uzycie: python tools/fetch_texts_rozp.py [--limit N]
Wybiera z data/acts/RRRR/POZ.json akty type == "Rozporządzenie" i status w {obowiazujacy,
akt posiada tekst jednolity}, z textHTML. Pomija istniejace pliki, wiec uruchomienie
mozna powtarzac (nowe metadane). Pusty HTML = tylko PDF, nie zapisujemy. Stan: _stan.json.
WAF/blad: przerwa 60, 120, 300 s; po 5 kolejnych bledach przerwanie.
"""
import json
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
ACTS = ROOT / "data" / "acts"
OUT = ROOT / "data" / "html_rozp"
STATUSY = {"obowiązujący", "akt posiada tekst jednolity"}
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 5
ODSTEP = 4


def main() -> None:
    limit = int(sys.argv[sys.argv.index("--limit") + 1]) if "--limit" in sys.argv else None
    OUT.mkdir(parents=True, exist_ok=True)
    stan = {"w_mocy": 0, "z_html": 0, "pobrane": 0, "istnialy": 0, "pusty_tylko_pdf": 0,
            "bledy": 0, "waf": 0, "przerwano": False}

    def zapisz() -> None:
        (OUT / "_stan.json").write_text(json.dumps(stan, ensure_ascii=False, indent=1), encoding="utf-8")

    kolejne = 0
    for p in sorted(ACTS.glob("*/*.json")):
        try:
            akt = json.loads(p.read_text(encoding="utf-8"))
        except Exception:
            continue  # plik w trakcie zapisu
        if akt.get("type") != "Rozporządzenie" or akt.get("status") not in STATUSY:
            continue
        stan["w_mocy"] += 1
        if not akt.get("textHTML"):
            continue
        stan["z_html"] += 1
        cel = OUT / f"{akt['year']}_{akt['pos']}.html"
        if cel.exists():
            stan["istnialy"] += 1
            continue
        if limit is not None and stan["pobrane"] >= limit:
            continue
        url = f"https://eli.gov.pl/api/acts/DU/{akt['year']}/{akt['pos']}/text.html"
        try:
            time.sleep(ODSTEP)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if b"Request Rejected" in tresc[:500]:
                stan["waf"] += 1
                raise RuntimeError("WAF")
            kolejne = 0
            if len(tresc) == 0:
                stan["pusty_tylko_pdf"] += 1
                continue
            cel.write_bytes(tresc)
            stan["pobrane"] += 1
            if stan["pobrane"] % 25 == 0:
                zapisz()
        except Exception as e:
            stan["bledy"] += 1
            kolejne += 1
            print("blad", url, e, flush=True)
            zapisz()
            if kolejne >= MAX_BLEDOW:
                stan["przerwano"] = True
                zapisz()
                print(f"PRZERWANO: {MAX_BLEDOW} bledow z rzedu", flush=True)
                sys.exit(1)
            time.sleep(PRZERWY[min(kolejne - 1, len(PRZERWY) - 1)])
    zapisz()
    print(json.dumps(stan, ensure_ascii=False), flush=True)


if __name__ == "__main__":
    main()
