"""Pobiera najnowszy tekst jednolity (TJ) ustaw z data/acts do <dane>/html_tj/RRRR_POZ.html.

Uzycie: python tools/fetch_tj.py [--dane KATALOG]   (LEAN_PL_LAW_DATA albo <repo>/data)
Nazwa pliku = rok_pozycja AKTU (nie obwieszczenia). Indeks: data/tj_index.json {akt: {tj, data}}.
api.sejm.gov.pl, 1 zapytanie na 3 s, istniejace pomijane, blad = 60 s przerwy i dalej.

Tryb --historia (Refs #95, czesc #76): WSZYSTKIE historyczne t.j. ustaw z listy ELI (--lista, klucz "DU",
type == "Ustawa", references "Inf. o tek..." = obwieszczenia). Wynik: <dane>/html_tj_hist/<rok>_<poz>/<rok_tj>_<poz_tj>.html
(brak HTML w ELI: .pdf obok i wpis w <dane>/html_tj_hist/kolejka_ocr.json, OCR nie jest uruchamiany) oraz
<dane>/html_tj_hist/index.json {ustawa: [{tj, data, plik, format}]}. <= 4 zapytania/s, wznawialne (istniejace pliki
i wpisy indeksu pomijane). Najnowszy t.j. z html_tj kopiowany lokalnie, bez zapytania.
"""
import argparse
import json
import os
import pathlib
import re
import shutil
import time
import urllib.error
import urllib.request

import aktualnosc

ROOT = pathlib.Path(__file__).resolve().parent.parent
MIESIACE = {m: i for i, m in enumerate(
    "stycznia lutego marca kwietnia maja czerwca lipca sierpnia wrzesnia pazdziernika listopada grudnia".split(), 1)}


def data_z_html(tresc: bytes) -> str | None:
    """Data obwieszczenia ('z dnia 3 lipca 2025 r.') -> ISO; None gdy nie znaleziono."""
    t = tresc[:20000].decode("utf-8", errors="replace")
    t = t.translate(str.maketrans("źżóćęąśłń", "zzocea" + "sln"))
    m = re.search(r"z dnia (\d{1,2}) (\w+) (\d{4})", t)
    if m and m[2] in MIESIACE:
        return f"{m[3]}-{MIESIACE[m[2]]:02d}-{int(m[1]):02d}"
    return None


API = "https://api.sejm.gov.pl/eli/acts"
PRZERWA = 0.3  # s miedzy zapytaniami: < 4 zapytan/s razem z opoznieniem odpowiedzi
POZ_RE = re.compile(r"^DU/\d+/\d+$")


def zadania_z_listy(lista: list[dict]) -> dict[str, list[str]]:
    """Lista ELI (klucz DU) -> {ustawa: [t.j. posortowane po (rok, poz)]}; tylko type == Ustawa i poprawne ELI."""
    wyn: dict[str, set[str]] = {}
    for i in lista:
        if i.get("type") != "Ustawa":
            continue
        tj = {t for t in aktualnosc.wpisy(i.get("references"), aktualnosc.PREFIKS_TJ) if POZ_RE.match(t)}
        if tj:
            wyn.setdefault(f"DU/{i['year']}/{i['pos']}", set()).update(tj)
    return {a: sorted(t, key=aktualnosc.pozycja) for a, t in sorted(wyn.items(), key=lambda kv: aktualnosc.pozycja(kv[0]))}


def sciezka_hist(kat: pathlib.Path, akt: str, tj: str, ext: str) -> pathlib.Path:
    """<kat>/<rok>_<poz>/<rok_tj>_<poz_tj>.<ext>"""
    return kat / "{}_{}".format(*akt.split("/")[1:]) / ("{}_{}.{}".format(*tj.split("/")[1:], ext))


def pobierz(url: str, pauza: float = PRZERWA) -> bytes | None:
    """Tresc albo None dla 404. Inne bledy (WAF, siec) po 3 probach wyjatek."""
    for proba in range(3):
        time.sleep(pauza)
        try:
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if b"Request Rejected" in tresc[:500]:
                raise RuntimeError("WAF")
            return tresc
        except urllib.error.HTTPError as e:
            if e.code == 404:
                return None
            err = e
        except Exception as e:
            err = e
        if proba == 2:
            raise err
        time.sleep(20 * (proba + 1))


def pobierz_tj(kat: pathlib.Path, akt: str, tj: str, daty: dict, lokalny: pathlib.Path | None, pob=pobierz) -> dict:
    """Jeden t.j.: wpis indeksu {tj, data, plik, format}. HTML (niepusty) > kopia lokalna > PDF (+ kolejka OCR)."""
    _, trok, tpoz = tj.split("/")
    url = f"{API}/DU/{trok}/{tpoz}"
    ht = sciezka_hist(kat, akt, tj, "html")
    pdf = ht.with_suffix(".pdf")
    ht.parent.mkdir(parents=True, exist_ok=True)
    tresc = None
    if ht.is_file() and ht.stat().st_size > 0:
        tresc = ht.read_bytes()
    elif lokalny and lokalny.is_file() and lokalny.stat().st_size > 0:
        tresc = lokalny.read_bytes()
        ht.write_bytes(tresc)
    else:
        tresc = pob(url + "/text.html")
        if tresc:
            ht.write_bytes(tresc)
    data = daty.get(tj)
    if tresc:
        return {"tj": tj, "data": data or data_z_html(tresc), "plik": ht.name, "format": "html"}
    if not (pdf.is_file() and pdf.stat().st_size > 0):
        p = pob(url + "/text.pdf")
        if not p:
            return {"tj": tj, "data": data, "plik": None, "format": "brak"}
        pdf.write_bytes(p)
    return {"tj": tj, "data": data, "plik": pdf.name, "format": "pdf"}


def historia(dane: pathlib.Path, lista_p: pathlib.Path, pob=pobierz, limit: int = 0) -> dict:
    kat = dane / "html_tj_hist"
    kat.mkdir(parents=True, exist_ok=True)
    idx_p = kat / "index.json"
    idx: dict[str, list[dict]] = json.loads(idx_p.read_text(encoding="utf-8")) if idx_p.is_file() else {}
    zad = zadania_z_listy(json.loads(lista_p.read_text(encoding="utf-8"))["DU"])
    daty = aktualnosc.daty_ogloszen(dane)
    najn = json.loads((ROOT / "data" / "tj_index.json").read_text(encoding="utf-8")) if (ROOT / "data" / "tj_index.json").is_file() else {}
    bylo = {(a, w["tj"]) for a, ws in idx.items() for w in ws if w.get("format") != "brak" or w.get("ostateczny")}
    n = 0

    def zapisz() -> None:
        idx_p.write_text(json.dumps(dict(sorted(idx.items(), key=lambda kv: aktualnosc.pozycja(kv[0]))),
                                    ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
        ocr = sorted(f"{a}:{w['tj']}" for a, ws in idx.items() for w in ws if w["format"] == "pdf")
        (kat / "kolejka_ocr.json").write_text(json.dumps(ocr, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")

    bledy = 0
    for akt, tjs in zad.items():
        for tj in tjs:
            if (akt, tj) in bylo:
                continue
            lok = dane / "html_tj" / "{}_{}.html".format(*akt.split("/")[1:]) if (najn.get(akt) or {}).get("tj") == tj else None
            try:
                w = pobierz_tj(kat, akt, tj, daty, lok, pob)
            except Exception as e:
                bledy += 1
                print("blad", akt, tj, e, flush=True)
                continue
            if w["format"] == "brak":
                w["ostateczny"] = True
            idx[akt] = [x for x in idx.get(akt, []) if x["tj"] != tj] + [w]
            idx[akt].sort(key=lambda x: aktualnosc.pozycja(x["tj"]))
            n += 1
            if n % 25 == 0:
                zapisz()
                print("postep", n, flush=True)
            if limit and n >= limit:
                zapisz()
                return {"nowe": n, "bledy": bledy}
    zapisz()
    return {"nowe": n, "bledy": bledy}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    ap.add_argument("--historia", action="store_true", help="pobierz wszystkie historyczne t.j. (html_tj_hist)")
    ap.add_argument("--lista", default="", help="lista ELI (domyslnie <dane>/eli_wszystko_inforce.json)")
    ap.add_argument("--limit", type=int, default=0)
    a = ap.parse_args()
    dane = pathlib.Path(a.dane)
    if a.historia:
        print(historia(dane, pathlib.Path(a.lista or dane / "eli_wszystko_inforce.json"), limit=a.limit))
        return
    cel_dir = dane / "html_tj"
    cel_dir.mkdir(parents=True, exist_ok=True)
    idx_p = ROOT / "data" / "tj_index.json"
    idx = json.loads(idx_p.read_text(encoding="utf-8")) if idx_p.is_file() else {}
    zadania = []
    for p in sorted((dane / "acts").glob("*/*.json"), key=lambda x: (int(x.parent.name), int(x.stem))):
        m = json.loads(p.read_text(encoding="utf-8"))
        tj = aktualnosc.najnowszy_tj(m)
        if tj:
            zadania.append((f"DU/{p.parent.name}/{p.stem}", p.parent.name, p.stem, tj))

    def zapisz() -> None:
        idx_p.write_text(json.dumps(dict(sorted(idx.items(), key=lambda kv: aktualnosc.pozycja(kv[0]))),
                                    ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")

    ok = blad = tylko_pdf = 0
    for akt, rok, poz, tj in zadania:
        cel = cel_dir / f"{rok}_{poz}.html"
        if cel.exists() and cel.stat().st_size == 0:
            tylko_pdf += 1  # stary pusty plik: tekst tylko w PDF, nie pobieramy ponownie
            continue
        if cel.exists():
            if akt not in idx or idx[akt].get("tj") != tj or not idx[akt].get("data"):
                idx[akt] = {"tj": tj, "data": data_z_html(cel.read_bytes())}
            ok += 1
            continue
        _, trok, tpoz = tj.split("/")
        url = f"https://api.sejm.gov.pl/eli/acts/DU/{trok}/{tpoz}/text.html"
        try:
            time.sleep(3)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if b"Request Rejected" in tresc[:500]:
                raise RuntimeError("WAF")
            if len(tresc) == 0:  # API Sejmu: tekst tylko w PDF, pusty HTML to nie sukces (tekst z drzewa HF: tree_to_html)
                tylko_pdf += 1
                continue
            cel.write_bytes(tresc)
            idx[akt] = {"tj": tj, "data": data_z_html(tresc)}
            ok += 1
            if ok % 20 == 0:
                zapisz()
        except Exception as e:
            blad += 1
            print("blad", url, e, flush=True)
            time.sleep(60)
    zapisz()
    print(f"tj: {ok}, tylko pdf: {tylko_pdf}, bledy: {blad}, akty z TJ: {len(zadania)}")


if __name__ == "__main__":
    main()
