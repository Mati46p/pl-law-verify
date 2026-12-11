"""Pobiera orzeczenia Trybunalu Konstytucyjnego (Dz.U. i M.P.) z eli.gov.pl (1 zapytanie na 4 s).

Uzycie: python tools/fetch_tk.py [--limit N]
Wybiera z data/lists/DU_*.json i data/mp/lists/MP_*.json pozycje, ktorych tytul zaczyna sie od
"Wyrok|Postanowienie|Uchwala [Pelnego Skladu] Trybunalu Konstytucyjnego". Tekst: HTML do
data/tk/html/<publikator>_RRRR_POZ.html, a gdy brak HTML, PDF do data/tk/pdf/. Indeks
data/tk/index.json {adres: {sygnatura, data, rodzaj, tytul}} zapisywany zawsze (takze dla
niepobranych). Pomija istniejace pliki. WAF/blad: przerwa 60, 120, 300 s; po 5 kolejnych
bledach przerwanie. Nie scrapuje trybunal.gov.pl.
"""
import json
import pathlib
import re
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
OUT = ROOT / "data" / "tk"
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 5
ODSTEP = 4
MIESIACE = {"stycznia": 1, "lutego": 2, "marca": 3, "kwietnia": 4, "maja": 5, "czerwca": 6,
            "lipca": 7, "sierpnia": 8, "września": 9, "października": 10, "listopada": 11,
            "grudnia": 12}
RODZAJ = re.compile(r"^(Wyrok|Postanowienie|Uchwała)(?: Pełnego Składu)? Trybunału Konstytucyjnego")
DATA = re.compile(r"z dnia (\d{1,2}) (\w+) (\d{4})")
SYGN = re.compile(r"sygn\.? akt\.?\s+(.+?)\.?\s*$", re.IGNORECASE)


def wczytaj() -> list[dict]:
    wynik = []
    pliki = sorted((ROOT / "data" / "lists").glob("DU_*.json")) + sorted(
        (ROOT / "data" / "mp" / "lists").glob("MP_*.json"))
    for p in pliki:
        d = json.loads(p.read_text(encoding="utf-8"))
        for a in d["items"] if isinstance(d, dict) else d:
            if RODZAJ.match(a.get("title", "")):
                wynik.append(a)
    return wynik


def wpis(a: dict) -> dict:
    t = a["title"]
    m = DATA.search(t)
    data = None
    if m and m.group(2) in MIESIACE:
        data = f"{m.group(3)}-{MIESIACE[m.group(2)]:02d}-{int(m.group(1)):02d}"
    s = SYGN.search(t)
    return {"sygnatura": s.group(1).strip() if s else None, "data": data,
            "rodzaj": RODZAJ.match(t).group(1), "tytul": t}


def main() -> None:
    limit = int(sys.argv[sys.argv.index("--limit") + 1]) if "--limit" in sys.argv else None
    (OUT / "html").mkdir(parents=True, exist_ok=True)
    (OUT / "pdf").mkdir(parents=True, exist_ok=True)
    akty = wczytaj()
    indeks = {a["address"]: wpis(a) for a in akty}
    (OUT / "index.json").write_text(json.dumps(indeks, ensure_ascii=False, indent=1), encoding="utf-8")
    stan = {"wybrane": len(akty), "pobrane_html": 0, "pobrane_pdf": 0, "istnialy": 0,
            "bez_tekstu": 0, "bledy": 0, "waf": 0, "przerwano": False}

    def zapisz() -> None:
        (OUT / "_stan.json").write_text(json.dumps(stan, ensure_ascii=False, indent=1), encoding="utf-8")

    kolejne = 0
    nowe = 0
    for a in akty:
        if a.get("textHTML"):
            rozsz, katalog, ext = "html", "html", "html"
        elif a.get("textPDF"):
            rozsz, katalog, ext = "pdf", "pdf", "pdf"
        else:
            stan["bez_tekstu"] += 1
            continue
        nazwa = f"{a['publisher']}_{a['year']}_{a['pos']}.{ext}"
        cel = OUT / katalog / nazwa
        if cel.exists():
            stan["istnialy"] += 1
            continue
        if limit is not None and nowe >= limit:
            continue
        # eli.gov.pl zwraca dla PDF blad 500; PDF dziala tylko z api.sejm.gov.pl
        baza = "https://eli.gov.pl/api" if rozsz == "html" else "https://api.sejm.gov.pl/eli"
        url = f"{baza}/acts/{a['publisher']}/{a['year']}/{a['pos']}/text.{rozsz}"
        try:
            time.sleep(ODSTEP)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if b"Request Rejected" in tresc[:500]:
                stan["waf"] += 1
                raise RuntimeError("WAF")
            if len(tresc) == 0:
                raise RuntimeError("pusta odpowiedz")
            kolejne = 0
            cel.write_bytes(tresc)
            nowe += 1
            stan["pobrane_" + rozsz] += 1
            if nowe % 25 == 0:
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
