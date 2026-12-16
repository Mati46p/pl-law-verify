"""Pobiera brakujace rozporzadzenia w mocy z ELI: metadane, HTML (gdy textHTML), PDF (gdy brak HTML).

Uzycie:
  python tools/fetch_rozp_eli.py meta                 metadane z listy ELI -> data/acts/RRRR/POZ.json (tylko brakujace)
  python tools/fetch_rozp_eli.py tekst [--limit N]    HTML i PDF, wznawialnie, <= 4 zapytania/s
  python tools/fetch_rozp_eli.py raport [--nazwa X]   results/pokrycie_rozp[_X].json

Lista: data/eli_wszystko_inforce.json (klucz DU). Nic nie kasuje, istniejace pliki pomija.
Kolejnosc: obowiazujace i posiadajace TJ, potem objete TJ, potem reszta (jednorazowe itd.).
Blad/WAF: backoff 60, 120, 300 s; po MAX_BLEDOW kolejnych bledach przerwanie.
Katalog data: zmienna PLV_DATA, inaczej ROOT/data, inaczej data glownego repo (worktree jej nie ma).
"""
import json
import os
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
GLOWNE = pathlib.Path(r"C:\Users\mati0\pl-law-verify")


def _data() -> pathlib.Path:
    if os.environ.get("PLV_DATA"):
        return pathlib.Path(os.environ["PLV_DATA"])
    if (ROOT / "data" / "eli_wszystko_inforce.json").exists():
        return ROOT / "data"
    return GLOWNE / "data"


DATA = _data()
TYP = "Rozporządzenie"
PRIORYTET_1 = {"obowiązujący", "akt posiada tekst jednolity"}
PRIORYTET_2 = {"akt objęty tekstem jednolitym"}
PRZERWY = [60, 120, 300]
MAX_BLEDOW = 8
ODSTEP = 0.26  # <= 4 zapytania/s
UA = {"User-Agent": "pl-law-verify/0.1"}


def wczytaj_liste(sciezka=None) -> list:
    p = sciezka or DATA / "eli_wszystko_inforce.json"
    d = json.loads(pathlib.Path(p).read_text(encoding="utf-8"))
    return [a for a in d["DU"] if a.get("type") == TYP]


def grupa(akt: dict) -> int:
    s = akt.get("status")
    return 0 if s in PRIORYTET_1 else 1 if s in PRIORYTET_2 else 2


def kolejnosc(lista: list) -> list:
    return sorted(lista, key=lambda a: (grupa(a), a["year"], a["pos"]))


def sciezki(akt: dict, data=None) -> dict:
    d = data or DATA
    k = f"{akt['year']}_{akt['pos']}"
    return {"meta": d / "acts" / str(akt["year"]) / f"{akt['pos']}.json",
            "html": d / "html_rozp" / f"{k}.html", "pdf": d / "pdf_rozp" / f"{k}.pdf"}


def zrodlo(akt: dict, data=None) -> tuple:
    """(status, zrodlo, brak) dla jednego aktu."""
    s = sciezki(akt, data)
    meta = s["meta"].exists()
    if s["html"].exists():
        return ("ok", "html", [] if meta else ["meta"])
    if s["pdf"].exists():
        return ("ok", "pdf", [] if meta else ["meta"])
    brak = [] if meta else ["meta"]
    if akt.get("textHTML"):
        brak.append("html")
    elif akt.get("textPDF"):
        brak.append("pdf")
    else:
        return ("bez_tekstu", None, brak)
    return ("brak", None, brak)


def raport(lista: list, data=None) -> dict:
    akty = {}
    licz = {"ok_html": 0, "ok_pdf": 0, "brak": 0, "bez_tekstu": 0, "brak_meta": 0}
    for a in lista:
        st, zr, brak = zrodlo(a, data)
        akty[f"{a['year']}_{a['pos']}"] = {"status": st, "zrodlo": zr, "brak": brak,
                                           "status_aktu": a.get("status")}
        licz["ok_" + zr if zr else st] += 1
        licz["brak_meta"] += "meta" in brak
    return {"liczba": len(lista), "podsumowanie": licz, "akty": akty}


def zapisz_meta(lista: list, data=None) -> int:
    n = 0
    for a in lista:
        p = sciezki(a, data)["meta"]
        if p.exists():
            continue
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(a, ensure_ascii=False, indent=1), encoding="utf-8")
        n += 1
    return n


def pobierz(url: str) -> bytes:
    with urllib.request.urlopen(urllib.request.Request(url, headers=UA), timeout=120) as r:
        tresc = r.read()
    if b"Request Rejected" in tresc[:500]:
        raise RuntimeError("WAF")
    return tresc


def tekst(limit=None) -> None:
    lista = kolejnosc(wczytaj_liste())
    (DATA / "html_rozp").mkdir(parents=True, exist_ok=True)
    (DATA / "pdf_rozp").mkdir(parents=True, exist_ok=True)
    stan = {"html": 0, "pdf": 0, "pusty_html": 0, "bledy": 0, "przerwano": False}
    kolejne = 0
    ostatnie = 0.0

    def zapytanie(url):
        nonlocal ostatnie
        czekaj = ODSTEP - (time.monotonic() - ostatnie)
        if czekaj > 0:
            time.sleep(czekaj)
        ostatnie = time.monotonic()
        return pobierz(url)

    for a in lista:
        s = sciezki(a)
        if s["html"].exists() or s["pdf"].exists():
            continue
        if limit is not None and stan["html"] + stan["pdf"] >= limit:
            break
        y, p = a["year"], a["pos"]
        try:
            if a.get("textHTML"):
                t = zapytanie(f"https://eli.gov.pl/api/acts/DU/{y}/{p}/text.html")
                if t.strip():
                    s["html"].write_bytes(t)
                    stan["html"] += 1
                    kolejne = 0
                    continue
                stan["pusty_html"] += 1
            if a.get("textPDF"):
                t = zapytanie(f"https://api.sejm.gov.pl/eli/acts/DU/{y}/{p}/text.pdf")
                if not t.startswith(b"%PDF"):
                    raise RuntimeError("to nie PDF")
                s["pdf"].write_bytes(t)
                stan["pdf"] += 1
            kolejne = 0
        except Exception as e:
            stan["bledy"] += 1
            kolejne += 1
            print("blad", y, p, e, flush=True)
            if kolejne >= MAX_BLEDOW:
                stan["przerwano"] = True
                break
            time.sleep(PRZERWY[min(kolejne - 1, len(PRZERWY) - 1)])
        if (stan["html"] + stan["pdf"]) % 200 == 0:
            print(json.dumps(stan), flush=True)
    (DATA / "pdf_rozp" / "_stan_eli.json").write_text(json.dumps(stan, indent=1), encoding="utf-8")
    print(json.dumps(stan), flush=True)
    if stan["przerwano"]:
        sys.exit(1)


def main() -> None:
    cmd = sys.argv[1] if len(sys.argv) > 1 else ""
    if cmd == "meta":
        print("zapisane metadane:", zapisz_meta(wczytaj_liste()))
    elif cmd == "tekst":
        lim = int(sys.argv[sys.argv.index("--limit") + 1]) if "--limit" in sys.argv else None
        tekst(lim)
    elif cmd == "raport":
        nazwa = sys.argv[sys.argv.index("--nazwa") + 1] if "--nazwa" in sys.argv else None
        out = ROOT / "results" / (f"pokrycie_rozp_{nazwa}.json" if nazwa else "pokrycie_rozp.json")
        out.parent.mkdir(exist_ok=True)
        r = raport(wczytaj_liste())
        out.write_text(json.dumps(r, ensure_ascii=False, indent=1), encoding="utf-8")
        print(out, json.dumps(r["podsumowanie"]))
    else:
        print(__doc__)
        sys.exit(2)


if __name__ == "__main__":
    main()
