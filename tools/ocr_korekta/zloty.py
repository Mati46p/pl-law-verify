"""Zloty zbior: prawda z warstwy tekstowej PDF dla aktow, ktore maja ja na kazdej stronie.

Uzycie: python -m tools.ocr_korekta.zloty
Zapis: data/ocr_zloty/<akt>/p-N.txt oraz data/ocr_zloty/podzial.json (dev 100 / test 200, ziarno 7).
"""
import json
import random
import shutil
import sys

import pypdfium2 as pdfium
from rapidfuzz.distance import Levenshtein

from . import sciezki as sc

MIN_ZNAKOW = 20  # strona z mniejsza iloscia tekstu nie liczy sie jako "ma warstwe"
MIN_PODOBIENSTWO = 0.6  # warstwa tekstowa vs Paddle (slowa, 30 pierwszych stron)
STRON_PODOBIENSTWA = 30
ZIARNO = 7
N_DEV, N_TEST = 100, 200


def tekst_stron(pdf_path) -> list[str] | None:
    """Teksty wszystkich stron albo None, gdy ktoras strona nie ma warstwy tekstowej."""
    pdf = pdfium.PdfDocument(str(pdf_path))
    try:
        wynik = []
        for i in range(len(pdf)):
            strona = pdf[i]
            tp = strona.get_textpage()
            t = tp.get_text_range().replace("\r\n", "\n").replace("\r", "\n")
            tp.close()
            strona.close()
            if len("".join(t.split())) < MIN_ZNAKOW:
                return None
            wynik.append(t)
        return wynik
    finally:
        pdf.close()


def podobienstwo(akt: str) -> float:
    """Zgodnosc slow warstwy tekstowej z Paddle. Skany maja w PDF stara, zla warstwe OCR
    (1934_364: 0,09) – to nie jest prawda, wiec takie akty wypadaja ze zlotego zbioru."""
    p_slowa, z_slowa = [], []
    for p in sc.lista_stron(sc.PDF / akt)[:STRON_PODOBIENSTWA]:
        p_slowa += sc.czytaj(p).split()
        z_slowa += sc.czytaj(sc.ZLOTY / akt / p.name).split()
    if not p_slowa or not z_slowa:
        return 0.0
    return Levenshtein.normalized_similarity(p_slowa, z_slowa)


def buduj() -> dict:
    sc.ZLOTY.mkdir(parents=True, exist_ok=True)
    akty, bez_warstwy, bez_paddle, zla_warstwa = [], [], [], []
    for kat in sorted(p for p in sc.PDF.iterdir() if p.is_dir()):
        akt = kat.name
        pdf_path = sc.PDF / f"{akt}.pdf"
        strony_paddle = sc.lista_stron(kat)
        if not pdf_path.exists() or not strony_paddle:
            bez_paddle.append(akt)
            continue
        gotowe = sc.lista_stron(sc.ZLOTY / akt)
        if len(gotowe) == len(strony_paddle):  # wynik z poprzedniego przebiegu
            if podobienstwo(akt) >= MIN_PODOBIENSTWO:
                akty.append(akt)
            else:
                zla_warstwa.append(akt)
                shutil.rmtree(sc.ZLOTY / akt)
            continue
        try:
            t = tekst_stron(pdf_path)
        except Exception as e:  # uszkodzony PDF
            print(f"{akt}: blad PDF {e}", file=sys.stderr)
            t = None
        if t is None or len(t) != len(strony_paddle):
            bez_warstwy.append(akt)
            continue
        cel = sc.ZLOTY / akt
        cel.mkdir(exist_ok=True)
        for i, tekst in enumerate(t, 1):
            (cel / f"p-{i}.txt").write_text(tekst, encoding="utf-8")
        if podobienstwo(akt) < MIN_PODOBIENSTWO:
            zla_warstwa.append(akt)
            shutil.rmtree(cel)
            continue
        akty.append(akt)
    los = random.Random(ZIARNO)
    mieszane = sorted(akty)
    los.shuffle(mieszane)
    podzial = {
        "ziarno": ZIARNO,
        "dev": sorted(mieszane[:N_DEV]),
        "test": sorted(mieszane[N_DEV : N_DEV + N_TEST]),
        "pozostale": len(mieszane) - N_DEV - N_TEST,
        "akty": len(akty),
        "wykluczone_zla_warstwa": zla_warstwa,
    }
    sc.PODZIAL.write_text(json.dumps(podzial, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"zloty: {len(akty)} aktow; bez warstwy/niezgodna liczba stron: {len(bez_warstwy)}; "
          f"bez PDF lub Paddle: {len(bez_paddle)}; "
          f"warstwa OCR skanu (podobienstwo < {MIN_PODOBIENSTWO}): {zla_warstwa}")
    return podzial


def akty_zbioru(zbior: str) -> list[str]:
    return json.loads(sc.PODZIAL.read_text(encoding="utf-8"))[zbior]


if __name__ == "__main__":
    buduj()
