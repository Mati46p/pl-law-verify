"""Porownanie dwoch pomiarow nakladki (Refs #103).

Uzycie: python tools/porownaj_pomiary.py PRZED.json PO.json [--top 10] [--wyjscie wynik.json]
Wejscie: pliki z tools/weryfikacja_nakladki.py ({"akty":[{"akt","pary":[...]}], "klasy_bledow"}).
Pary identyfikuje klucz (tj_a, tj_b). Wynik: (a) pary wspolne, (b) pary nowe, (c) razem, (d) klasy roznic,
oraz lista spadkow z przyczyna. Przyczyna (heurystyka, kolejnosc regul):
  nowa_nowela  – zmienil sie zestaw nowel w parze,
  scalone      – zmienila sie liczba porownywanych jednostek (dzielenie scalonych jednostek),
  normalizacja – spadek wylacznie przez klasy typograficzne/interpunkcyjne (zmiana liczby `rozna:tylko_interpunkcja`),
  inne         – reszta.
"""
import argparse
import json
import statistics
import sys
from collections import Counter

KLASY_TYPO = ("rozna:tylko_interpunkcja",)


def wczytaj(sciezka):
    d = json.load(open(sciezka, encoding="utf-8"))
    return {(p["tj_a"], p["tj_b"]): p for a in d["akty"] for p in a["pary"]}, d.get("klasy_bledow", {})


def przyczyna(a, b):
    if sorted(a.get("nowele", [])) != sorted(b.get("nowele", [])):
        return "nowa_nowela"
    if a.get("jednostek") != b.get("jednostek"):
        return "scalone"
    ka, kb = a.get("klasy", {}), b.get("klasy", {})
    typo = any(ka.get(k, 0) != kb.get(k, 0) for k in KLASY_TYPO)
    reszta = any(ka.get(k, 0) < kb.get(k, 0) for k in set(ka) | set(kb) if k not in KLASY_TYPO)
    return "normalizacja" if typo and not reszta else "inne"


def statystyka(pary):
    z = [p["zgodnosc"] for p in pary if p.get("zgodnosc") is not None]
    return {"pary": len(z), "srednia": round(statistics.mean(z), 4) if z else None,
            "pary_100": sum(1 for x in z if x >= 1.0)}


def porownaj(przed, po, top=10):
    kp, kb = set(przed), set(po)
    wspolne = sorted(kp & kb)
    nowe = sorted(kb - kp)
    spadki = []
    for k in wspolne:
        a, b = przed[k], po[k]
        if a.get("zgodnosc") is None or b.get("zgodnosc") is None:
            continue
        if b["zgodnosc"] < a["zgodnosc"] - 1e-9:
            spadki.append({"para": "%s -> %s" % k, "przed": a["zgodnosc"], "po": b["zgodnosc"],
                           "spadek": round(a["zgodnosc"] - b["zgodnosc"], 4), "przyczyna": przyczyna(a, b)})
    spadki.sort(key=lambda s: -s["spadek"])
    return {
        "a_wspolne": {"przed": statystyka([przed[k] for k in wspolne]), "po": statystyka([po[k] for k in wspolne]),
                      "spadki": len(spadki), "spadki_wg_przyczyny": dict(Counter(s["przyczyna"] for s in spadki)),
                      "top_spadki": spadki[:top]},
        "b_nowe": statystyka([po[k] for k in nowe]),
        "c_wszystkie": {"przed": statystyka(list(przed.values())), "po": statystyka(list(po.values()))},
        "pary_usuniete": len(kp - kb),
    }


def klasy(przed, po):
    return {k: [przed.get(k, 0), po.get(k, 0)] for k in sorted(set(przed) | set(po), key=lambda k: -max(przed.get(k, 0), po.get(k, 0)))}


def main(argv=None):
    ap = argparse.ArgumentParser()
    ap.add_argument("przed")
    ap.add_argument("po")
    ap.add_argument("--top", type=int, default=10)
    ap.add_argument("--wyjscie")
    a = ap.parse_args(argv)
    (pp, kp), (pb, kb) = wczytaj(a.przed), wczytaj(a.po)
    wynik = porownaj(pp, pb, a.top)
    wynik["d_klasy_przed_po"] = klasy(kp, kb)
    txt = json.dumps(wynik, ensure_ascii=False, indent=1)
    if a.wyjscie:
        open(a.wyjscie, "w", encoding="utf-8").write(txt + "\n")
    print(txt)


if __name__ == "__main__":
    sys.exit(main())
