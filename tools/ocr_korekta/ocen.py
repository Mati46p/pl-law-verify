"""Ocena korekty na zlotym zbiorze (prawda = warstwa tekstowa PDF).

python -m tools.ocr_korekta.ocen --zbior dev --ablacja
python -m tools.ocr_korekta.ocen --zbior test --warstwy 2,3,4
python -m tools.ocr_korekta.ocen --zbior dev --warstwy 2,3,4,5 --model bielik [--podproba 30]
Warstwa 5 (LLM): serwer musi dzialac (serwer.ps1); "przed" = wynik warstw 2+3+4, nie surowy OCR;
wynik w results/ocr_korekta.json pod [zbior]["warstwa5"][model].

Metryki liczone na tekscie z zwinietymi bialymi znakami; prawda przechodzi te sama normalizacje
(NFC, naglowki, dehyfenacja), zeby nie karac za rzeczy, ktore ma robic warstwa 2.
Wynik: results/ocr_korekta.json (klucz = zbior; wczesniejsze zbiory zostaja).
"""
import argparse
import json
import random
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


def ocen_akt(akt: str, warstwy: set, leks, hf: dict, cache: dict, model: str = "llm") -> dict:
    """Liczniki dla jednego aktu: baza (surowy albo warstwy 2+3+4 przy warstwie 5) i wariant."""
    surowy = cache.setdefault(("surowe", akt), korekta.surowe(akt))
    prawda = cache.setdefault(("prawda", akt), {
        n: normalizuj.normalizuj(sc.czytaj(p), leks.czest)[0]
        for n, p in ((int(p.stem.split("-")[1]), p) for p in sc.lista_stron(sc.ZLOTY / akt))})
    md = hf.get(akt, {}).get("md")
    t0 = time.time()
    wyj, zmiany, stat = korekta.popraw_akt(akt, surowy, warstwy, leks, md, model)
    czas = time.time() - t0
    if "5" in warstwy:  # przed = wynik bez LLM (te same warstwy 2,3,4)
        surowy = korekta.popraw_akt(akt, surowy, warstwy - {"5"}, leks, md)[0]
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
    s["pytania_llm"] = stat.get("pytania", 0)
    s["czas_ms"] = int(czas * 1000)
    return {"s": s, "zmiany": stat["zmiany"], "odrzucone": stat["odrzucone"],
            "llm_zmiany": [z for z in zmiany if z["zrodlo"].startswith("llm:")]}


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
        "pytania_llm": s["pytania_llm"], "czas_s": round(s["czas_ms"] / 1000, 1),
    }


def ocen_warstwa5(a, akty, leks, hf):
    """Warstwa 5 dla jednego modelu; checkpoint per akt (wznowienie po przerwaniu)."""
    warstwy = korekta.parsuj_warstwy(a.warstwy)
    ck_p = sc.ZLOTY / f"ck_warstwa5_{a.zbior}_{a.model}.json"
    ck = json.loads(ck_p.read_text(encoding="utf-8")) if ck_p.exists() else {}
    cache: dict = {}
    t0 = time.time()
    for i, akt in enumerate(akty, 1):
        if akt not in ck:
            w = ocen_akt(akt, warstwy, leks, hf, cache, a.model)
            ck[akt] = {"s": dict(w["s"]), "zmiany": dict(w["zmiany"]), "odrzucone": dict(w["odrzucone"]),
                       "llm_zmiany": w["llm_zmiany"]}
            ck_p.write_text(json.dumps(ck, ensure_ascii=False), encoding="utf-8")
            print(f"[{i}/{len(akty)}] {akt} {time.time()-t0:.0f}s", flush=True)
    wyniki = [{"s": Counter(v["s"]), "zmiany": Counter(v["zmiany"]), "odrzucone": Counter(v["odrzucone"])}
              for v in (ck[x] for x in akty)]
    m = agreguj(wyniki)
    m["przed"] = "2+3+4"
    m["po"] = "2+3+4+5"
    m["model"] = a.model
    m["akty"] = len(akty)
    m["podproba_ziarno_7"] = bool(a.podproba)
    m["llm_zmian"] = sum(len(ck[x]["llm_zmiany"]) for x in akty)
    print(f"{a.zbior} {a.model} CER {m['cer_przed_proc']}->{m['cer_po_proc']} WER {m['wer_przed_proc']}->{m['wer_po_proc']} "
          f"szkody {m['szkody_slow']} naprawy {m['naprawy_slow']} cyfry/odesl {m['zgodnosc_cyfr_odesl_proc']}% "
          f"czas {m['czas_s']}s pytan {m['pytania_llm']}", flush=True)
    if not a.nie_zapisuj:
        sc.WYNIK.parent.mkdir(parents=True, exist_ok=True)
        calosc = json.loads(sc.WYNIK.read_text(encoding="utf-8")) if sc.WYNIK.exists() else {}
        calosc.setdefault(a.zbior, {}).setdefault("warstwa5", {})[a.model] = m
        sc.WYNIK.write_text(json.dumps(calosc, ensure_ascii=False, indent=1), encoding="utf-8")


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawTextHelpFormatter)
    ap.add_argument("--zbior", choices=["dev", "test"], required=True)
    ap.add_argument("--warstwy", default="2,3,4")
    ap.add_argument("--ablacja", action="store_true", help="kazda warstwa osobno i narastajaco")
    ap.add_argument("--min-czest", type=int, default=2)
    ap.add_argument("--max", type=int, help="ogranicz liczbe aktow (proba)")
    ap.add_argument("--nie-zapisuj", action="store_true")
    ap.add_argument("--model", default="llm", help="etykieta modelu serwera (warstwa 5)")
    ap.add_argument("--podproba", type=int, help="stala podproba N aktow zbioru (ziarno 7)")
    a = ap.parse_args()

    akty = akty_zbioru(a.zbior)[: a.max]
    if a.podproba:
        akty = sorted(random.Random(7).sample(sorted(akty), a.podproba))
    leks = leksykon.wczytaj(a.min_czest)
    hf = zestaw.wczytaj_hf(akty)
    ocr_hf = [x for x in akty if x in hf and hf[x]["pages"] and hf[x]["ocr_pages"] * 2 >= hf[x]["pages"]]
    if "5" in korekta.parsuj_warstwy(a.warstwy) and not a.ablacja:
        return ocen_warstwa5(a, akty, leks, hf)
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
