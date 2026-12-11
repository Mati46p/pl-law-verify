"""Pobiera teksty aktow Monitora Polskiego w mocy do data/mp/html/ i data/mp/pdf/ (1 zapytanie na 4 s).

Uzycie: python tools/fetch_texts_mp.py [--limit N]
Z data/mp/acts/RRRR/POZ.json (status obowiazujacy / akt posiada tekst jednolity):
- textHTML: HTML z eli.gov.pl (.../acts/MP/R/P/text.html) -> data/mp/html/R_P.html;
- pusty HTML albo brak, a textPDF: PDF -> data/mp/pdf/R_P.pdf. PDF idzie z api.sejm.gov.pl/eli
  (eli.gov.pl/api zwraca dla text.pdf blad 500 - sprawdzone na 3 aktach).
Pomija istniejace pliki. Stan: data/mp/_stan_tekstow.json. 'Request Rejected' = WAF.
Blad/WAF: przerwa 60, 120, 300 s; po 5 kolejnych bledach przerwanie.
"""
import json
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
MP = ROOT / "data" / "mp"
HTML = MP / "html"
PDF = MP / "pdf"
STATUSY = {"obowiązujący", "akt posiada tekst jednolity"}
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 5
ODSTEP = 4
UA = {"User-Agent": "pl-law-verify/0.1"}


def pobierz(url: str) -> bytes:
    time.sleep(ODSTEP)
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120) as r:
        tresc = r.read()
    if b"Request Rejected" in tresc[:500]:
        raise RuntimeError("WAF")
    return tresc


def main() -> None:
    limit = int(sys.argv[sys.argv.index("--limit") + 1]) if "--limit" in sys.argv else None
    HTML.mkdir(parents=True, exist_ok=True)
    PDF.mkdir(parents=True, exist_ok=True)
    stan = {"w_mocy": 0, "html": 0, "pdf": 0, "nic": 0, "pobrane": 0, "istnialy": 0,
            "bledy": 0, "przerwano": False}

    def zapisz() -> None:
        (MP / "_stan_tekstow.json").write_text(json.dumps(stan, ensure_ascii=False, indent=1), encoding="utf-8")

    kolejne = 0
    for p in sorted((MP / "acts").glob("*/*.json")):
        try:
            akt = json.loads(p.read_text(encoding="utf-8"))
        except Exception:
            continue
        if akt.get("status") not in STATUSY:
            continue
        stan["w_mocy"] += 1
        nazwa = f"{akt['year']}_{akt['pos']}"
        h, f = HTML / f"{nazwa}.html", PDF / f"{nazwa}.pdf"
        if h.exists() or f.exists():
            stan["istnialy"] += 1
            stan["html" if h.exists() else "pdf"] += 1
            continue
        if not akt.get("textHTML") and not akt.get("textPDF"):
            stan["nic"] += 1
            continue
        if limit is not None and stan["pobrane"] >= limit:
            continue
        baza = f"{akt['year']}/{akt['pos']}"
        url = baza
        try:
            if akt.get("textHTML"):
                url = f"https://eli.gov.pl/api/acts/MP/{baza}/text.html"
                tresc = pobierz(url)
                if tresc.strip():
                    h.write_bytes(tresc)
                    stan["html"] += 1
                    stan["pobrane"] += 1
                    kolejne = 0
                    continue
            if akt.get("textPDF"):
                url = f"https://api.sejm.gov.pl/eli/acts/MP/{baza}/text.pdf"
                tresc = pobierz(url)
                if not tresc.startswith(b"%PDF"):
                    raise RuntimeError("to nie PDF")
                f.write_bytes(tresc)
                stan["pdf"] += 1
                stan["pobrane"] += 1
            else:
                stan["nic"] += 1
            kolejne = 0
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
