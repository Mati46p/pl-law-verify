"""Warstwa tekstowa PDF (born-digital, Dz.U. od 1990) -> data/pdf_tekst/RRRR_POZ.txt, akapity zlozone z wierszy (Refs #70).

Dla nowel bez HTML w ELI. Starsze skany (przed 1990) maja zla warstwe tekstowa: tam OCR ukladu (data/ocr_uklad).
Uzycie: python tools/nakladka/pdf_tekst.py [--akty 2025_1531,...]  (domyslnie nowele z results/nakladka_do_przegladu.json bez HTML)
Wymaga pypdfium2.
"""
import argparse
import json
import os
import re
from pathlib import Path

DANE = Path(os.environ.get("OCR_DANE") or r"C:\Users\mati0\pl-law-verify\data")
ROOT = Path(__file__).resolve().parent.parent.parent
SZUM = re.compile(r"^(DZIENNIK USTAW|RZECZYPOSPOLITEJ POLSKIEJ|Warszawa, dnia .*|Poz\. \d+|Dziennik Ustaw\s*[–-]\s*\d+\s*[–-]\s*Poz\. \d+|"
                  r"Dziennik Ustaw\s*[–-]\s*Poz\.\s*\d+\s*[–-]\s*\d+|© Kancelaria Sejmu.*|s\. \d+/\d+|\d{1,3})$")
START = re.compile(r"^(?:Art\.\s*\d+[a-z]{0,3}(?:\^\d+)?\.|\d+[a-z]{0,3}\.\s|\d+[a-z]{0,3}\)|[a-z]\)|[–—-]\s|„|\"|USTAWA$|ROZPORZĄDZENIE|DEKRET|z dnia |Rozdział|Dział|Prezydent Rzeczypospolitej)")
MIEKKI = "\ufffe\u00ad\uffff"


def akapity(wiersze: list[str]) -> list[str]:
    out: list[str] = []
    for w in wiersze:
        w = w.replace("\xa0", " ").strip()
        if not w or SZUM.match(w):
            continue
        if out and not START.match(w):
            if out[-1] and out[-1][-1] in MIEKKI:
                out[-1] = out[-1][:-1] + w
            else:
                out[-1] = out[-1] + " " + w
        else:
            out.append(w)
    return [a.replace("\ufffe", "").replace("\u00ad", "") for a in out]


def wyciagnij(pdf: Path) -> str:
    import pypdfium2 as pdfium
    d = pdfium.PdfDocument(str(pdf))
    wiersze = []
    for i in range(len(d)):
        wiersze += d[i].get_textpage().get_text_range().replace("\r", "").split("\n")
    return "\n".join(akapity(wiersze)) + "\n"


def znajdz_pdf(k: str) -> Path | None:
    """PDF aktu w data/pdf, pdf_u albo pdf_rozp (Refs #103)."""
    return next((p for d in ("pdf", "pdf_u", "pdf_rozp") if (p := DANE / d / f"{k}.pdf").is_file()), None)


def akty_z_wad() -> list[str]:
    """Nowele bez tekstu z results/wady_zrodla_nakladka.json (klucz brak_tekstu_noweli)."""
    w = json.loads((ROOT / "results" / "wady_zrodla_nakladka.json").read_text(encoding="utf-8"))
    return sorted("_".join(n.split("/")[1:]) for n in w["wada_zrodla"]["brak_tekstu_noweli"]["nowele"])


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--akty", default="")
    ap.add_argument("--z-wad", action="store_true", help="nowele z wady_zrodla_nakladka.json")
    ap.add_argument("--brakujace", default="", help="zapisz liste nowel bez PDF/tekstu do pliku JSON")
    a = ap.parse_args()
    if a.z_wad:
        akty = akty_z_wad()
    elif a.akty:
        akty = a.akty.split(",")
    else:
        pr = json.loads((ROOT / "results" / "nakladka_do_przegladu.json").read_text(encoding="utf-8"))
        akty = sorted({"_".join(b["nowela"].split("/")[1:]) for b in pr if b["powod"] == "brak_tekstu_noweli"})
    cel = DANE / "pdf_tekst"
    cel.mkdir(exist_ok=True)
    n = 0
    brak = []
    for k in akty:
        pdf = znajdz_pdf(k)
        if (cel / f"{k}.txt").is_file() or (DANE / "ocr_uklad" / k).is_dir():
            continue
        if int(k[:4]) < 1990 or pdf is None:
            brak.append(k)
            continue
        (cel / f"{k}.txt").write_text(wyciagnij(pdf), encoding="utf-8", newline="\n")
        n += 1
    print("zapisane", n, "brak zrodla", len(brak))
    if a.brakujace:
        Path(a.brakujace).write_text(json.dumps(brak, indent=1), encoding="utf-8")


if __name__ == "__main__":
    main()
