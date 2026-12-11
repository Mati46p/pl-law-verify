"""Potok korekty: warstwy 2 (normalizacja), 4 (zestawienie z HF), 3 (leksykon: ogonki, sklejenia).

Kolejnosc wykonania: 2 -> 4 -> 3. Slowa zgodne z HF sa zablokowane dla warstwy 3 (oba OCR
czytaja to samo, wiec nie "poprawiamy"). Kazda zmiana slowa przechodzi przez bramke.
Oryginal (data/pdf/<akt>/p-N.txt) nie jest ruszany; wynik: data/ocr_poprawione/<akt>/.

Uzycie:
  python -m tools.ocr_korekta.korekta --warstwy 2,3,4 --zbior dev
  python -m tools.ocr_korekta.korekta --warstwy 2,3 --akty 1997_483
Warstwa "3" = "3d" (ogonki) + "3s" (sklejenia); mozna podac osobno.
"""
import argparse
import json
import re
from collections import Counter
from dataclasses import dataclass

from . import bramka, diakrytyki, leksykon, normalizuj, sciezki as sc, sklejenia, warstwa_llm, zestaw


def parsuj_warstwy(s) -> set[str]:
    if isinstance(s, (set, list, tuple)):
        s = ",".join(s)
    wynik = set()
    for w in str(s).replace(" ", "").split(","):
        if not w:
            continue
        if w == "3":
            wynik |= {"3d", "3s"}
        elif w in {"2", "3d", "3s", "4", "5"}:
            wynik.add(w)
        else:
            raise ValueError(f"nieznana warstwa: {w}")
    return wynik


@dataclass
class Tok:
    tekst: str
    zablok: bool = False


def _tokeny(tekst: str) -> list[list[Tok]]:
    return [[Tok(t) for t in linia.split()] for linia in tekst.split("\n")]


def _render(linie: list[list[Tok]]) -> str:
    return "\n".join(" ".join(t.tekst for t in l) for l in linie)


def _lewo(linia: list[Tok], k: int) -> str:
    return " ".join(t.tekst for t in linia[max(0, k - 3):k])


def _wielkosc(wzor: str, nowy: str) -> str:
    if len(wzor) > 1 and wzor.isupper():
        return nowy.upper()
    if wzor[:1].isupper():
        return nowy[:1].upper() + nowy[1:]
    return nowy


def _warstwa_hf(strony: dict, hf_md: str, leks, akt, zmiany, stat):
    """Zastepuje slowa Paddle spoza leksykonu slowem HF znanym w leksykonie; zgodne blokuje."""
    plasko = [(n, li, k) for n in sorted(strony) for li, l in enumerate(strony[n]) for k in range(len(l))]
    toks = [strony[n][li][k] for n, li, k in plasko]
    klucze_p = [zestaw.klucz(t.tekst) for t in toks]
    klucze_h = [zestaw.klucz(w) for w in zestaw.slowa_hf(hf_md)]
    zablok, sporne = zestaw.dopasuj(klucze_p, klucze_h)
    for i in zablok:
        toks[i].zablok = True
    for sp in sporne:
        if sp["i1"] - sp["i0"] != 1 or not (1 <= len(sp["h"]) <= 2):
            continue
        i = sp["i0"]
        n, li, k = plasko[i]
        tok = toks[i]
        a, b = zestaw.rdzen_span(tok.tekst)
        rdzen = tok.tekst[a:b]
        if leks.zna(rdzen) or not rdzen.isalpha():
            continue
        h = sp["h"]
        if len(h) == 1:
            nowy, zrodlo = _wielkosc(rdzen, h[0]), "hf"
        elif "".join(h) == rdzen.lower():
            nowy, zrodlo = _wielkosc(rdzen, h[0]) + " " + h[1], "hf-sklejenie"
        else:
            continue
        ok, powod = bramka.dopusc(rdzen, nowy, _lewo(strony[n][li], k), leks)
        if not ok:
            stat["odrzucone"][powod] += 1
            continue
        tok.tekst = tok.tekst[:a] + nowy + tok.tekst[b:]
        tok.zablok = True
        stat["zmiany"][zrodlo] += 1
        zmiany.append({"przed": rdzen, "po": nowy, "zrodlo": zrodlo, "akt": akt, "strona": n})


def _warstwa_leksykon(strony: dict, leks, akt, zmiany, stat, ogonki: bool, sklej: bool):
    for n in sorted(strony):
        min_kand = diakrytyki.min_kand_dla(_render(strony[n]))
        for linia in strony[n]:
            for k, tok in enumerate(linia):
                if tok.zablok:
                    continue
                lewo = _lewo(linia, k)

                def podmien(m, lewo=lewo, n=n, min_kand=min_kand):
                    s = m.group(0)
                    if leks.zna(s):
                        return s
                    # fragment wyrazu przy lacznik (podzial na koncu linii, zlozenie): nie ruszamy
                    pocz, kon = m.start(), m.end()
                    napis = m.string
                    if (pocz > 0 and napis[pocz - 1] in normalizuj.MYSLNIKI) or                             (kon < len(napis) and napis[kon] in normalizuj.MYSLNIKI):
                        return s
                    for zrodlo, wlaczona, fn in (("diakrytyki", ogonki, lambda x: diakrytyki.popraw(x, leks, min_kand=min_kand)),
                                                 ("sklejenia", sklej, lambda x: sklejenia.podziel(x, leks))):
                        if not wlaczona:
                            continue
                        w = fn(s)
                        if not w:
                            continue
                        po = " ".join(w) if isinstance(w, list) else w
                        ok, powod = bramka.dopusc(s, po, lewo, leks)
                        if not ok:
                            stat["odrzucone"][powod] += 1
                            continue
                        stat["zmiany"][zrodlo] += 1
                        zmiany.append({"przed": s, "po": po, "zrodlo": zrodlo, "akt": akt, "strona": n})
                        return po
                    return s

                tok.tekst = sc.SLOWO.sub(podmien, tok.tekst)


_KAND: dict = {}


def _kandydaci(leks):
    if id(leks) not in _KAND:
        _KAND[id(leks)] = warstwa_llm.Kandydaci(leks)
    return _KAND[id(leks)]


def popraw_akt(akt: str, strony_surowe: dict, warstwy: set, leks, hf_md: str | None = None,
               model: str = "llm", odpowiedz=None):
    """strony_surowe: {nr: tekst}. Zwraca (strony: {nr: tekst}, zmiany: list, statystyki: dict).

    Warstwa 5 (LLM) wymaga dzialajacego serwera (serwer.ps1); `odpowiedz` pozwala podstawic atrape."""
    zmiany: list = []
    stat = {"zmiany": Counter(), "odrzucone": Counter()}
    teksty = dict(strony_surowe)
    if "2" in warstwy:
        for n, t in teksty.items():
            teksty[n], z = normalizuj.normalizuj(t, lambda s: leks.czest(s))
            for e in z:
                e.update(akt=akt, strona=n)
                stat["zmiany"][e["zrodlo"]] += 1
            zmiany += z
    if not warstwy - {"2"}:
        return teksty, zmiany, stat
    strony = {n: _tokeny(t) for n, t in teksty.items()}
    if "4" in warstwy and hf_md:
        _warstwa_hf(strony, hf_md, leks, akt, zmiany, stat)
    if warstwy & {"3d", "3s"}:
        _warstwa_leksykon(strony, leks, akt, zmiany, stat, "3d" in warstwy, "3s" in warstwy)
    if "5" in warstwy:
        warstwa_llm.warstwa(strony, leks, akt, zmiany, stat, model, _kandydaci(leks),
                            **({"odpowiedz": odpowiedz} if odpowiedz else {}))
    return {n: _render(l) for n, l in strony.items()}, zmiany, stat


def surowe(akt: str) -> dict:
    return {int(p.stem.split("-")[1]): sc.czytaj(p) for p in sc.lista_stron(sc.PDF / akt)}


def zapisz(akt: str, strony: dict, zmiany: list):
    cel = sc.POPRAWIONE / akt
    cel.mkdir(parents=True, exist_ok=True)
    for n, t in strony.items():
        (cel / f"p-{n}.txt").write_text(t, encoding="utf-8")
    with open(cel / "zmiany.jsonl", "w", encoding="utf-8") as f:
        for z in zmiany:
            f.write(json.dumps(z, ensure_ascii=False) + "\n")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("--warstwy", default="2,3,4")
    ap.add_argument("--zbior", choices=["dev", "test", "zloty", "wszystkie"])
    ap.add_argument("--akty", help="lista aktow po przecinku, np. 1997_483")
    ap.add_argument("--min-czest", type=int, default=2)
    ap.add_argument("--model", default="llm", help="etykieta modelu serwera (do dziennika: llm:<model>)")
    a = ap.parse_args()
    warstwy = parsuj_warstwy(a.warstwy)
    if a.akty:
        akty = a.akty.split(",")
    elif a.zbior in ("dev", "test"):
        akty = json.loads(sc.PODZIAL.read_text(encoding="utf-8"))[a.zbior]
    elif a.zbior == "zloty":
        akty = sorted(p.name for p in sc.ZLOTY.iterdir() if p.is_dir())
    else:
        akty = sorted(p.name for p in sc.PDF.iterdir() if p.is_dir())
    leks = leksykon.wczytaj(a.min_czest)
    hf = zestaw.wczytaj_hf(akty) if "4" in warstwy else {}
    suma = Counter()
    for akt in akty:
        strony, zmiany, stat = popraw_akt(akt, surowe(akt), warstwy, leks, hf.get(akt, {}).get("md"), a.model)
        zapisz(akt, strony, zmiany)
        suma.update(stat["zmiany"])
    print(f"{len(akty)} aktow -> {sc.POPRAWIONE}; zmiany wg zrodla: {dict(suma)}")


if __name__ == "__main__":
    main()
