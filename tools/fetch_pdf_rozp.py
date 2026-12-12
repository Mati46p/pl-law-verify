"""Pobiera PDF rozporzadzen w mocy, ktore nie maja HTML (tekst tylko w PDF), do data/pdf_rozp/.

Uzycie: python tools/fetch_pdf_rozp.py [--limit N]
Z data/acts/RRRR/POZ.json: type == "Rozporządzenie", status obowiazujacy / akt posiada tekst
jednolity, brak data/html_rozp/RRRR_POZ.html, jest textPDF. PDF idzie z api.sejm.gov.pl/eli
(eli.gov.pl/api zwraca dla text.pdf blad 500, jak dla MP). Plik: data/pdf_rozp/RRRR_POZ.pdf.
Pomija istniejace pliki, wiec mozna wznawiac. Stan: data/pdf_rozp/_stan.json.
Blad/WAF: przerwa 60, 120, 300 s; po 5 kolejnych bledach przerwanie.
"""
import json
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / "data"
HTML = DATA / "html_rozp"
PDF = DATA / "pdf_rozp"
STATUSY = {"obowiązujący", "akt posiada tekst jednolity"}
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 5
ODSTEP = 2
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
    PDF.mkdir(parents=True, exist_ok=True)
    stan = {"kandydaci": 0, "pobrane": 0, "istnialy": 0, "bledy": 0, "przerwano": False}

    def zapisz() -> None:
        (PDF / "_stan.json").write_text(json.dumps(stan, ensure_ascii=False, indent=1), encoding="utf-8")

    kolejne = 0
    for p in sorted((DATA / "acts").glob("*/*.json")):
        try:
            akt = json.loads(p.read_text(encoding="utf-8"))
        except Exception:
            continue
        if akt.get("type") != "Rozporządzenie" or akt.get("status") not in STATUSY:
            continue
        nazwa = f"{p.parent.name}_{p.stem}"
        if (HTML / f"{nazwa}.html").exists() or not akt.get("textPDF"):
            continue
        stan["kandydaci"] += 1
        cel = PDF / f"{nazwa}.pdf"
        if cel.exists():
            stan["istnialy"] += 1
            continue
        if limit is not None and stan["pobrane"] >= limit:
            continue
        url = f"https://api.sejm.gov.pl/eli/acts/DU/{p.parent.name}/{p.stem}/text.pdf"
        try:
            tresc = pobierz(url)
            if not tresc.startswith(b"%PDF"):
                raise RuntimeError("to nie PDF")
            cel.write_bytes(tresc)
            stan["pobrane"] += 1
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
