"""Pobiera PDF aktow, dla ktorych nie mamy HTML (tekst tylko w PDF), do data/pdf/ (np. pod OCR).

Akt z TJ: PDF tekstu jednolitego, gdy brak data/html_tj; bez TJ: PDF tekstu pierwotnego, gdy brak data/html.
Plik: data/pdf/<rok>_<poz>.pdf wg ELI pobranego tekstu; data/pdf/lista.tsv = akt, pobrany ELI, plik.
Pomija pliki juz pobrane. 1 zapytanie na sekunde.
Tryb --lista PLIK (wykaz ELI): PDF tekstu pierwotnego kazdej ustawy, ktora nie ma zadnego lokalnego tekstu
(patrz pokrycie_6129.py), do data/pdf/<rok>_<poz>.pdf; zapisuje data/pdf/kolejka_ocr_6129.txt (klucze do OCR,
rozdzielone przecinkami, gotowe dla `ocr_uklad ocr --akty`). Katalog danych: PLV_DATA.
"""
import argparse
import json
import os
import pathlib
import sys
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = pathlib.Path(os.environ.get("PLV_DATA") or ROOT / "data")
PDF = DATA / "pdf"


def ma_html(p: pathlib.Path) -> bool:
    # pusty HTML z API = tekst tylko w PDF
    return p.exists() and p.stat().st_size > 0


def bez_tekstu(lista: list[dict], idx: dict[str, set[str]]) -> list[str]:
    """Klucze RRRR_POZ ustaw bez zadnego lokalnego tekstu."""
    return [k for k in (f"{x['ELI'].split('/')[1]}_{x['ELI'].split('/')[2]}" for x in lista)
            if not any(k in idx[z] for z in idx)]


def pobierz_liste(plik: str, pauza: float, kolejka_json: str | None = None) -> None:
    sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
    from pokrycie_6129 import indeks_zrodel, wczytaj_lista
    PDF.mkdir(parents=True, exist_ok=True)
    klucze = bez_tekstu(wczytaj_lista(plik), indeks_zrodel(DATA))
    ok = blad = 0
    kolejka = []
    for k in klucze:
        rok, poz = k.split("_")
        cel = PDF / f"{k}.pdf"
        if not (cel.exists() and cel.stat().st_size > 0):
            url = f"https://api.sejm.gov.pl/eli/acts/DU/{rok}/{poz}/text.pdf"
            try:
                time.sleep(pauza)
                req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
                with urllib.request.urlopen(req, timeout=120) as r:
                    tresc = r.read()
                if not tresc.startswith(b"%PDF"):
                    raise RuntimeError("to nie PDF")
                cel.write_bytes(tresc)
            except Exception as e:
                blad += 1
                print("blad", url, e, flush=True)
                continue
        ok += 1
        kolejka.append(k)
    (PDF / "kolejka_ocr_6129.txt").write_text(",".join(kolejka), encoding="utf-8")
    if kolejka_json:  # lista dla procesu OCR (uruchamia go osobna paczka; tu OCR sie nie odpala)
        wyj = pathlib.Path(kolejka_json)
        wyj.parent.mkdir(parents=True, exist_ok=True)
        wyj.write_text(json.dumps([{"akt": "DU/" + k.replace("_", "/"), "pdf": str(PDF / f"{k}.pdf")} for k in kolejka],
                                  ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"bez tekstu: {len(klucze)}, pdf gotowe: {ok}, bledy: {blad}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--lista")
    ap.add_argument("--pauza", type=float, default=1.0)
    ap.add_argument("--kolejka", default=str(ROOT / "results" / "kolejka_ocr_ustaw.json"),
                    help="wynik: [{akt, pdf}] ustaw do OCR")
    a = ap.parse_args()
    if a.lista:
        pobierz_liste(a.lista, a.pauza, a.kolejka)
        return
    PDF.mkdir(parents=True, exist_ok=True)
    aktualnosc = json.loads((DATA / "aktualnosc.json").read_text(encoding="utf-8"))
    wiersze, ok, blad = [], 0, 0
    for akt, info in sorted(aktualnosc.items()):
        _, rok, poz = akt.split("/")
        if info.get("tj"):
            if ma_html(DATA / "html_tj" / f"{rok}_{poz}.html"):
                continue
            eli = info["tj"]
        else:
            if ma_html(DATA / "html" / f"{rok}_{poz}.html"):
                continue
            eli = akt
        _, erok, epoz = eli.split("/")
        cel = PDF / f"{erok}_{epoz}.pdf"
        wiersze.append(f"{akt}\t{eli}\t{cel.name}")
        if cel.exists() and cel.stat().st_size > 0:
            ok += 1
            continue
        url = f"https://api.sejm.gov.pl/eli/acts/DU/{erok}/{epoz}/text.pdf"
        try:
            time.sleep(1)
            req = urllib.request.Request(url, headers={"User-Agent": "pl-law-verify/0.1"})
            with urllib.request.urlopen(req, timeout=120) as r:
                tresc = r.read()
            if not tresc.startswith(b"%PDF"):
                raise RuntimeError("to nie PDF")
            cel.write_bytes(tresc)
            ok += 1
        except Exception as e:
            blad += 1
            print("blad", url, e, flush=True)
    (PDF / "lista.tsv").write_text("akt\teli\tplik\n" + "\n".join(wiersze) + "\n", encoding="utf-8")
    print(f"pdf: {ok}, bledy: {blad}, lista: {len(wiersze)}")


if __name__ == "__main__":
    main()
