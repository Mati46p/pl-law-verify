"""Ocena korekty na zlotym zbiorze (prawda = warstwa tekstowa PDF).

python -m tools.ocr_korekta.ocen --zbior dev --ablacja
python -m tools.ocr_korekta.ocen --zbior test --warstwy 2,3,4

Metryki liczone na tekscie z zwinietymi bialymi znakami; prawda przechodzi te sama normalizacje
(NFC, naglowki, dehyfenacja), zeby nie karac za rzeczy, ktore ma robic warstwa 2.
Wynik: results/ocr_korekta.json (klucz = zbior; wczesniejsze zbiory zostaja).
"""
import argparse
import json
import re
import time
from collections import Counter

from rapidfuzz.distance import Levenshtein

from . import korekta, leksykon, normalizuj, sciezki as sc, zestaw
from .zloty import akty_zbioru

ABLACJA = [
    ("surowy", ""), ("2", "2"), ("3d", "3d"), ("3s", "3s"), ("3", "3"), ("4", "4"),
    ("2+3", "2,3"), ("2+3+4", "2,3,4"),
]
_ODESL = re.compile(r"\d+|§|(?:art|ust|pkt|lit)", re.I)


def zwin(t: str) -> str:
    return " ".join(t.split())


def poprawne(hyp: list, ref: list) -> list[bool]:
    """Dla kazdego slowa referencji: czy wystepuje w bloku 'equal' dopasowania hyp->ref."""
    ok = [False] * len(ref)
    for op in Levenshtein.opcodes(hyp, ref):
        if op.tag == "equal":
            for j in range(op.dest_start, op.dest_end):
                ok[j] = True
    return ok


def _cyfry_odesl(t: str) -> list[str]:
    """Ciag liczb i markerow odesłań (art, ust, pkt, lit, §) w tekscie, w kolejnosci."""
    return [m.lower() for m in _ODESL.findall(t)]


def licz_strone(hyp: str, ref: str) -> dict:
    h, r = zwin(hyp), zwin(ref)
    hw, rw = h.split(), r.split()
    ok = poprawne(hw, rw)
    return {"znaki_ref": len(r), "znaki_blad": Levenshtein.distance(h, r),
            "slowa_ref": len(rw), "slowa_blad": Levenshtein.distance(hw, rw), "ok": ok, "rw": rw}


def ocen_akt(akt: str, warstwy: set, leks, hf: dict, cache: dict) -> dict:
    """Liczniki dla jednego aktu: baza (surowy) i wariant."""
    surowy = cache.setdefault(("surowe", akt), korekta.surowe(akt))
    prawda = cache.setdefault(("prawda", akt), {
        n: normalizuj.normalizuj(sc.czytaj(p), leks.czest)[0]
        for n, p in ((int(p.stem.split("-")[1]), p) for p in sc.lista_stron(sc.ZLOTY / akt))})
    md = hf.get(akt, {}).get("md")
    wyj, zmiany, stat = korekta.popraw_akt(akt, surowy, warstwy, leks, md)
    baza_cyfr = cache.get(("po2", akt))
    if baza_cyfr is None:
        baza_cyfr = cache[("po2", akt)] = korekta.popraw_akt(akt, surowy, {"2"}, leks)[0]
    wzor_cyfr = baza_cyfr if "2" in warstwy else surowy
    s = Counter()
    for n, ref in prawda.items():
        przed, po = surowy.get(n, ""), wyj.get(n, "")
        a, b = licz_strone(przed, ref), licz_strone(po, ref)
        for k in ("znaki_ref", "slowa_ref"):
            s[k] += b[k]
        s["cer_przed"] += a["znaki_blad"]
        s["cer_po"] += b["znaki_blad"]
        s["wer_przed"] += a["slowa_blad"]
        s["wer_po"] += b["slowa_blad"]
        for i, w in enumerate(b["rw"]):
            if a["ok"][i]:
                s["poprawne_przed"] += 1
                if not b["ok"][i]:
                    s["szkody"] += 1
            elif b["ok"][i]:
                s["naprawy"] += 1
            if any(ch in sc.OGONKI for ch in w):
                s["ogonki_ref"] += 1
                s["ogonki_przed"] += a["ok"][i]
                s["ogonki_po"] += b["ok"][i]
            if any(ch.isdigit() for ch in w):
                s["cyfry_ref"] += 1
                s["cyfry_prawda_przed"] += a["ok"][i]
                s["cyfry_prawda_po"] += b["ok"][i]
        s["strony"] += 1
        s["strony_cyfry_zgodne"] += _cyfry_odesl(wzor_cyfr.get(n, "")) == _cyfry_odesl(po)
    s["sklejenia"] = stat["zmiany"]["sklejenia"] + stat["zmiany"]["hf-sklejenie"]
    return {"s": s, "zmiany": stat["zmiany"], "odrzucone": stat["odrzucone"]}


def agreguj(wyniki: list[dict]) -> dict:
    s, zm, od = Counter(), Counter(), Counter()
    for w in wyniki:
        s.update(w["s"])
        zm.update(w["zmiany"])
        od.update(w["odrzucone"])
    ref_z, ref_s = max(s["znaki_ref"], 1), max(s["slowa_ref"], 1)

    def proc(a, b):
        return round(100.0 * a / b, 4) if b else None

    return {
        "cer_przed_proc": proc(s["cer_przed"], ref_z), "cer_po_proc": proc(s["cer_po"], ref_z),
        "wer_przed_proc": proc(s["wer_przed"], ref_s), "wer_po_proc": proc(s["wer_po"], ref_s),
        "szkody_proc_slow": proc(s["szkody"], ref_s),
        "szkody_proc_poprawnych": proc(s["szkody"], s["poprawne_przed"]),
        "szkody_slow": s["szkody"], "naprawy_slow": s["naprawy"],
        "ogonki_dokl_przed_proc": proc(s["ogonki_przed"], s["ogonki_ref"]),
        "ogonki_dokl_po_proc": proc(s["ogonki_po"], s["ogonki_ref"]),
        "cyfry_dokl_przed_proc": proc(s["cyfry_prawda_przed"], s["cyfry_ref"]),
        "cyfry_dokl_po_proc": proc(s["cyfry_prawda_po"], s["cyfry_ref"]),
        "zgodnosc_cyfr_odesl_proc": proc(s["strony_cyfry_zgodne"], s["strony"]),
        "sklejenia": s["sklejenia"], "zmiany": dict(zm), "odrzucone": dict(od),
        "slowa_ref": s["slowa_ref"], "strony": s["strony"],
    }


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("--zbior", choices=["dev", "test"], required=True)
    ap.add_argument("--warstwy", default="2,3,4")
    ap.add_argument("--ablacja", action="store_true", help="kazda warstwa osobno i narastajaco")
    ap.add_argument("--min-czest", type=int, default=2)
    ap.add_argument("--max", type=int, help="ogranicz liczbe aktow (proba)")
    ap.add_argument("--nie-zapisuj", action="store_true")
    a = ap.parse_args()

    akty = akty_zbioru(a.zbior)[: a.max]
    leks = leksykon.wczytaj(a.min_czest)
    hf = zestaw.wczytaj_hf(akty)
    ocr_hf = [x for x in akty if x in hf and hf[x]["pages"] and hf[x]["ocr_pages"] * 2 >= hf[x]["pages"]]
    warianty = ABLACJA if a.ablacja else [("surowy", ""), (a.warstwy.replace(",", "+"), a.warstwy)]
    cache: dict = {}
    wynik = {"zbior": a.zbior, "akty": len(akty), "min_czest": a.min_czest,
             "akty_hf_niezalezne_ocr": len(ocr_hf), "warianty": {}, "warianty_hf_niezalezne": {}}
    for nazwa, w in warianty:
        t0 = time.time()
        warstwy = korekta.parsuj_warstwy(w) if w else set()
        per = {akt: ocen_akt(akt, warstwy, leks, hf, cache) for akt in akty}
        wynik["warianty"][nazwa] = agreguj(list(per.values()))
        if ocr_hf and ("4" in warstwy):
            wynik["warianty_hf_niezalezne"][nazwa] = agreguj([per[x] for x in ocr_hf])
        m = wynik["warianty"][nazwa]
        print(f"{a.zbior:4} {nazwa:7} CER {m['cer_przed_proc']}->{m['cer_po_proc']}  "
              f"WER {m['wer_przed_proc']}->{m['wer_po_proc']}  szkody {m['szkody_slow']} "
              f"({m['szkody_proc_slow']}%)  naprawy {m['naprawy_slow']}  ogonki "
              f"{m['ogonki_dokl_przed_proc']}->{m['ogonki_dokl_po_proc']}  sklejenia {m['sklejenia']}  "
              f"cyfry/odesl {m['zgodnosc_cyfr_odesl_proc']}%  [{time.time()-t0:.0f}s]", flush=True)
    if not a.nie_zapisuj:
        sc.WYNIK.parent.mkdir(parents=True, exist_ok=True)
        calosc = json.loads(sc.WYNIK.read_text(encoding="utf-8")) if sc.WYNIK.exists() else {}
        calosc[a.zbior] = wynik
        sc.WYNIK.write_text(json.dumps(calosc, ensure_ascii=False, indent=1), encoding="utf-8")


if __name__ == "__main__":
    main()
