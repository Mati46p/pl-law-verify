"""Kandydaci sprzecznosci miedzy normami typowanymi (Refs #11).

Para norm o tej samej czynnosci i tym samym podmiocie, z modalnosciami (obowiazek, zakaz)
albo (uprawnienie, zakaz), jest kandydatem na sprzecznosc, gdy istnieje swiat (przypisanie
faktow), w ktorym obie normy sie stosuja. Norma `n` stosuje sie, gdy:
  - zachodza wszystkie jej warunki (`brak_X` = fakt X nie zachodzi), oraz
  - nie zachodzi zaden wyjatek: dla kazdej normy `e`, ktora ma `n` w `wyjatki_od`, jej warunki sa niespelnione.
Wynik: results/norm_candidates.json, lista {a, b, model, cytaty, ...}. Zaleznosc: z3-solver.

Uzycie: python tools/z3_check.py [--normy data/norms/kc_535_602.json] [--out results/norm_candidates.json]
"""
import argparse
import json
import os

import z3

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PARY = ({"obowiazek", "zakaz"}, {"uprawnienie", "zakaz"})


def atom(w: str) -> tuple[str, bool]:
    """(nazwa faktu, czy wymagany jako prawdziwy)."""
    return (w[5:], False) if w.startswith("brak_") else (w, True)


def kandydaci(normy: list[dict]) -> list[dict]:
    zmienne: dict[str, z3.BoolRef] = {}

    def v(nazwa: str) -> z3.BoolRef:
        if nazwa not in zmienne:
            zmienne[nazwa] = z3.Bool(nazwa)
        return zmienne[nazwa]

    def warunki(n: dict) -> z3.BoolRef:
        cz = []
        for w in n["warunki"]:
            nazwa, poz = atom(w)
            cz.append(v(nazwa) if poz else z3.Not(v(nazwa)))
        return z3.And(*cz) if cz else z3.BoolVal(True)

    wyjatki_dla: dict[str, list[dict]] = {}
    for e in normy:
        for cel in e["wyjatki_od"]:
            wyjatki_dla.setdefault(cel, []).append(e)

    def stosuje(n: dict) -> z3.BoolRef:
        wyl = [z3.Not(warunki(e)) for e in wyjatki_dla.get(n["id"], [])]
        return z3.And(warunki(n), *wyl)

    wynik = []
    for i, a in enumerate(normy):
        for b in normy[i + 1:]:
            if a["czynnosc"] != b["czynnosc"] or a["podmiot"] != b["podmiot"]:
                continue
            if {a["modalnosc"], b["modalnosc"]} not in PARY:
                continue
            o = z3.Optimize()
            o.add(stosuje(a), stosuje(b))
            uzyte = {atom(w)[0] for n in (a, b) for w in n["warunki"]}
            for n in (a, b):
                for e in wyjatki_dla.get(n["id"], []):
                    uzyte |= {atom(w)[0] for w in e["warunki"]}
            for x in sorted(uzyte):
                o.add_soft(z3.Not(v(x)))   # model z mozliwie malym zbiorem prawdziwych faktow
            if o.check() != z3.sat:
                continue
            m = o.model()
            model = {x: bool(z3.is_true(m.eval(v(x), model_completion=True))) for x in sorted(uzyte)}
            wynik.append({"a": a["id"], "b": b["id"], "czynnosc": a["czynnosc"], "podmiot": a["podmiot"],
                          "modalnosci": [a["modalnosc"], b["modalnosc"]], "przepisy": [a["przepis"], b["przepis"]],
                          "model": model, "cytaty": [a["cytat"], b["cytat"]]})
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--normy", default=os.path.join(KORZEN, "data", "norms", "kc_535_602.json"))
    ap.add_argument("--out", default=os.path.join(KORZEN, "results", "norm_candidates.json"))
    a = ap.parse_args()
    normy = json.load(open(a.normy, encoding="utf-8"))
    w = kandydaci(normy)
    os.makedirs(os.path.dirname(a.out), exist_ok=True)
    with open(a.out, "w", encoding="utf-8") as f:
        json.dump(w, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"normy: {len(normy)}, kandydaci sprzecznosci: {len(w)}")
    for k in w:
        print(" ", k["a"], k["b"], k["czynnosc"])


if __name__ == "__main__":
    main()
