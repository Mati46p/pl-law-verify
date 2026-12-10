"""Pobiera najnowszy tekst jednolity (TJ) ustaw z data/acts do <dane>/html_tj/RRRR_POZ.html.

Uzycie: python tools/fetch_tj.py [--dane KATALOG]   (LEAN_PL_LAW_DATA albo <repo>/data)
Nazwa pliku = rok_pozycja AKTU (nie obwieszczenia). Indeks: data/tj_index.json {akt: {tj, data}}.
api.sejm.gov.pl, 1 zapytanie na 3 s, istniejace pomijane, blad = 60 s przerwy i dalej.
"""
import argparse
import json
import os
import pathlib
import re
import time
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


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    a = ap.parse_args()
    dane = pathlib.Path(a.dane)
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
