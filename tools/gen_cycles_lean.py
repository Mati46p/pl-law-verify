"""Generuje PlLaw/Cycles.lean z results/graph.json: dla kazdej petli dowod `isCycle ... = true`.

Uzycie: python tools/gen_cycles_lean.py [--graf results/graph.json] [--out PlLaw/Cycles.lean]
Krawedzie w twierdzeniu to tylko krawedzie skladowej silnie spojnej petli (danego rodzaju: odeslania albo zmiany), wezly numerowane od 0
w kolejnosci id. Konkretna petla (zamknieta sciezka) to najkrotszy cykl przez pierwszy wezel skladowej.
"""
import argparse
import collections
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent


def cykl_w_skladowej(skladowa, krawedzie):
    """Najkrotszy cykl przez pierwszy wezel skladowej (BFS), jako lista id z domknieciem."""
    start = skladowa[0]
    nast = collections.defaultdict(list)
    for s, d in krawedzie:
        nast[s].append(d)
    rodzic = {start: None}
    kolejka = collections.deque([start])
    while kolejka:
        v = kolejka.popleft()
        for w in sorted(nast[v]):
            if w == start:
                sciezka = [v]
                while rodzic[sciezka[-1]] is not None:
                    sciezka.append(rodzic[sciezka[-1]])
                return list(reversed(sciezka)) + [start]
            if w not in rodzic:
                rodzic[w] = v
                kolejka.append(w)
    raise ValueError(f"brak cyklu w skladowej {skladowa[:3]}")


TYPY = {"cycles_odeslania": ("odeslanie", "odeslanie_zewn"), "cycles_zmiany": ("zmienia",)}


def skladowe(graf):
    """[(skladowa, typy krawedzi)] w kolejnosci: cykle odeslan, potem zmian. Stary graph.json (tylko `cycles`): wszystkie typy."""
    if any(k in graf for k in TYPY):
        return [(sorted(sk), set(t)) for k, t in TYPY.items() for sk in sorted(graf.get(k, []))]
    return [(sorted(sk), None) for sk in sorted(graf.get("cycles", []))]


def lean(graf):
    wyjscie = ["import PlLaw.Graph", "", "/-! Wygenerowane przez tools/gen_cycles_lean.py z results/graph.json. Nie edytuj. -/",
               "", "namespace PlLaw.Cycles", ""]
    nast = {None: collections.defaultdict(set)}  # typ -> src -> {dst}; None = wszystkie typy
    for e in graf["edges"]:
        nast[None][e["src"]].add(e["dst"])
        nast.setdefault(e["typ"], collections.defaultdict(set))[e["src"]].add(e["dst"])
    for n, (sk, typy) in enumerate(skladowe(graf), 1):
        idx = {v: i for i, v in enumerate(sk)}
        zbior = set(sk)
        # tylko krawedzie danych typow wewnatrz skladowej: cykl odeslan nie korzysta z krawedzi zmian i odwrotnie
        pary = sorted({(v, d) for t in (typy or [None]) for v in sk for d in nast.get(t, {}).get(v, ()) if d in zbior})
        kraw = [(idx[s], idx[d]) for s, d in pary]
        c = cykl_w_skladowej(sk, pary)
        wyjscie.append(f"-- {', '.join(f'{i}={v}' for v, i in idx.items())}")
        wyjscie.append(f"def edges_{n} : List (Nat × Nat) := [{', '.join(f'({a}, {b})' for a, b in kraw)}]")
        wyjscie.append(f"theorem cycle_{n} : PlLaw.isCycle edges_{n} [{', '.join(str(idx[v]) for v in c)}] = true := by decide +kernel")
        wyjscie.append("")
    wyjscie.append("end PlLaw.Cycles")
    return "\n".join(wyjscie) + "\n"


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--graf", default=str(ROOT / "results" / "graph.json"))
    ap.add_argument("--out", default=str(ROOT / "PlLaw" / "Cycles.lean"))
    a = ap.parse_args()
    graf = json.load(open(a.graf, encoding="utf-8"))
    pathlib.Path(a.out).write_text(lean(graf), encoding="utf-8", newline="\n")
    print(f"petle: {len(skladowe(graf))} -> {a.out}")


if __name__ == "__main__":
    main()
