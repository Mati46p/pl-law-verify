"""Ponowny OCR skanow z analiza ukladu i kolejnoscia czytania (PaddleOCR 3.x, PPStructureV3).

Krok OCR (venv z paddle, venv-paddle w C:/models; osobny od glownego Pythona):
  C:/models/venv-paddle/Scripts/python -m tools.ocr_korekta.ocr_uklad ocr --akty 1934_364,1936_88
Pomiar zgodnosci slow z HF (zwykly Python, bez paddle):
  python -m tools.ocr_korekta.ocr_uklad mierz --akty 1934_364,1936_88,1997_483,2026_1214

Wyjscie: data/ocr_uklad/<akt>/p-N.txt (bloki w kolejnosci czytania) i p-N.json (etykieta, ramka, tekst).
Pamiec: nie uruchamiac razem z lake build.
"""
import argparse
from pathlib import Path
import json
import re
import sys
import time

from . import sciezki as sc

AKTY = ["1934_364", "1936_88", "1997_483", "2026_1214"]
WYJSCIE = sc.DANE / "ocr_uklad"
WYNIK = sc.REPO / "results" / "ocr_uklad.json"
DPI = 250
SEP = chr(10)
POMIN_ETYKIETY = {"header", "footer", "number", "header_image", "footer_image", "aside_text"}


def blok_pola(b, nazwa, domyslnie=None):
    if isinstance(b, dict):
        return b.get(nazwa, domyslnie)
    return getattr(b, nazwa, domyslnie)


def wyciagnij_bloki(res) -> list[dict]:
    """Bloki ukladu w kolejnosci czytania z wyniku PPStructureV3 (obsluguje obiekty i slowniki)."""
    lista = res["parsing_res_list"] if hasattr(res, "__getitem__") else res.parsing_res_list
    bloki = []
    for b in lista:
        bb = blok_pola(b, "bbox", None) or blok_pola(b, "block_bbox", None)
        bloki.append({
            "label": str(blok_pola(b, "label", None) or blok_pola(b, "block_label", "")),
            "bbox": [float(x) for x in (bb if bb is not None else [])],
            "text": str(blok_pola(b, "content", None) or blok_pola(b, "block_content", "") or ""),
        })
    return bloki


def tekst_strony(bloki: list[dict]) -> str:
    wiersze = []
    for b in bloki:
        if b["label"] in POMIN_ETYKIETY:
            continue
        t = re.sub(r"<[^>]+>", " ", b["text"])
        t = re.sub(r"[ \t]+", " ", t).strip()
        if t:
            wiersze.append(t)
    return "\n".join(wiersze)


def napraw_laczenie_linii():
    """PaddleX skleja linie bloku bez spacji, gdy linia nie konczy sie litera lacinska (polskie ogonki,
    przecinek, cyfra: "Pocztowej,II."). Dokladamy spacje na koncu linii, poza dzieleniem wyrazu (mysl-nik)."""
    from paddlex.inference.pipelines.layout_parsing.layout_objects import TextLine
    if getattr(TextLine, "_spacja_zalatana", False):
        return
    oryg = TextLine.format_line

    def format_line(self, *a, **k):
        w = oryg(self, *a, **k)
        konczy_myslnikiem = bool(self.spans) and self.spans[-1].text.endswith("-")
        if w and not konczy_myslnikiem and not w.endswith((" ", chr(10))):
            w += " "
        return w

    TextLine.format_line = format_line
    TextLine._spacja_zalatana = True


def uruchom_ocr(akty: list[str], zrodlo=None, wyjscie=None, tabele=False):
    import numpy as np
    import pypdfium2 as pdfium
    from paddleocr import PPStructureV3
    napraw_laczenie_linii()

    # bez rozpoznawania tabel tekst regionow "table" zostaje pusty (takze zwykle akapity w takim regionie)
    pipe = PPStructureV3(
        lang="pl",
        use_doc_orientation_classify=True, use_doc_unwarping=False,
        use_textline_orientation=False, use_table_recognition=tabele,
        use_formula_recognition=False, use_chart_recognition=False, use_seal_recognition=False,
        use_region_detection=True, enable_mkldnn=False,
    )
    for akt in akty:
        pdf = pdfium.PdfDocument(str((zrodlo or sc.PDF) / f"{akt}.pdf"))
        cel = (wyjscie or WYJSCIE) / akt
        cel.mkdir(parents=True, exist_ok=True)
        print(f"=== {akt}: {len(pdf)} stron", flush=True)
        for i in range(len(pdf)):
            n = i + 1
            if (cel / f"p-{n}.json").exists():
                continue  # wznowienie
            t0 = time.time()
            obraz = np.array(pdf[i].render(scale=DPI / 72).to_pil().convert("RGB"))[:, :, ::-1]
            res = pipe.predict(obraz)[0]
            bloki = wyciagnij_bloki(res)
            (cel / f"p-{n}.txt").write_text(tekst_strony(bloki), encoding="utf-8")
            (cel / f"p-{n}.json").write_text(json.dumps({"akt": akt, "strona": n, "bloki": bloki},
                                                         ensure_ascii=False, indent=1), encoding="utf-8")
            print(f"  s.{n}: {len(bloki)} blokow, {time.time()-t0:.0f}s", flush=True)


def _klucze(tekst: str) -> list[str]:
    from . import zestaw
    return [zestaw.klucz(w) for w in tekst.split()]


def zgodnosc(tekst: str, hf_md: str) -> dict:
    """Udzial slow zgodnych z HF: rowne / max(liczba slow naszych, HF), dopasowanie Levenshtein na slowach."""
    from rapidfuzz.distance import Levenshtein
    from . import zestaw
    p, h = _klucze(tekst), [zestaw.klucz(w) for w in zestaw.slowa_hf(hf_md)]
    rowne = sum(op.src_end - op.src_start for op in Levenshtein.opcodes(p, h) if op.tag == "equal")
    return {"slowa_nasze": len(p), "slowa_hf": len(h), "zgodne": rowne,
            "zgodnosc_proc": round(100.0 * rowne / max(len(p), len(h), 1), 2)}


def _tekst_katalogu(k) -> str:
    return "\n".join(sc.czytaj(p) for p in sc.lista_stron(k)) if k.exists() else ""


def mierz(akty: list[str]):
    from . import korekta, leksykon, zestaw
    leks = leksykon.wczytaj(2)
    hf = zestaw.wczytaj_hf(akty)
    wynik = json.loads(WYNIK.read_text(encoding="utf-8")) if WYNIK.exists() else {}
    for akt in akty:
        md = hf.get(akt, {}).get("md")
        if not md:
            print(akt, "brak HF")
            continue
        przed = zgodnosc(_tekst_katalogu(sc.PDF / akt), md)
        po = zgodnosc(_tekst_katalogu(WYJSCIE / akt), md)
        # potok bez LLM na tekscie po ukladzie: 2+3 (bez HF) i 2+3+4 (z zestawieniem z HF)
        strony = {int(p.stem.split("-")[1]): sc.czytaj(p) for p in sc.lista_stron(WYJSCIE / akt)}
        w23 = korekta.popraw_akt(akt, strony, korekta.parsuj_warstwy("2,3"), leks)[0]
        w234 = korekta.popraw_akt(akt, strony, korekta.parsuj_warstwy("2,3,4"), leks, md)[0]
        z23 = zgodnosc(SEP.join(w23[n] for n in sorted(w23)), md)
        z234 = zgodnosc(SEP.join(w234[n] for n in sorted(w234)), md)
        wynik.setdefault("zgodnosc_z_hf", {})[akt] = {"przed": przed, "po_ukladzie": po,
                                                      "po_2_3": z23, "po_2_3_4": z234}
        print(f"{akt}: przed {przed['zgodnosc_proc']}%  po ukladzie {po['zgodnosc_proc']}%  "
              f"po 2+3 {z23['zgodnosc_proc']}%  po 2+3+4 {z234['zgodnosc_proc']}%", flush=True)
    WYNIK.parent.mkdir(parents=True, exist_ok=True)
    WYNIK.write_text(json.dumps(wynik, ensure_ascii=False, indent=1), encoding="utf-8")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("tryb", choices=["ocr", "mierz"])
    ap.add_argument("--akty", default=",".join(AKTY))
    ap.add_argument("--zrodlo", help="katalog z PDF (domyslnie data/pdf)")
    ap.add_argument("--wyjscie", help="katalog wyniku (domyslnie data/ocr_uklad)")
    ap.add_argument("--wszystkie", action="store_true", help="wszystkie PDF z --zrodlo")
    ap.add_argument("--tabele", action="store_true", help="rozpoznawaj tabele (bez tego tekst regionow table ginie)")
    a = ap.parse_args()
    zr = Path(a.zrodlo) if a.zrodlo else None
    akty = sorted(p.stem for p in zr.glob("*.pdf")) if a.wszystkie and zr else a.akty.split(",")
    if a.tryb == "ocr":
        uruchom_ocr(akty, zr, Path(a.wyjscie) if a.wyjscie else None, a.tabele)
    else:
        mierz(akty)


if __name__ == "__main__":
    main()
