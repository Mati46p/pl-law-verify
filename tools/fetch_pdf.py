"""Pobiera PDF aktow, dla ktorych nie mamy HTML (tekst tylko w PDF), do data/pdf/ (np. pod OCR).

Akt z TJ: PDF tekstu jednolitego, gdy brak data/html_tj; bez TJ: PDF tekstu pierwotnego, gdy brak data/html.
Plik: data/pdf/<rok>_<poz>.pdf wg ELI pobranego tekstu; data/pdf/lista.tsv = akt, pobrany ELI, plik.
Pomija pliki juz pobrane. 1 zapytanie na sekunde.
"""
import json
import pathlib
import time
import urllib.request

ROOT = pathlib.Path(__file__).resolve().parent.parent
DATA = ROOT / "data"
PDF = DATA / "pdf"


def ma_html(p: pathlib.Path) -> bool:
    # pusty HTML z API = tekst tylko w PDF
    return p.exists() and p.stat().st_size > 0


def main() -> None:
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
