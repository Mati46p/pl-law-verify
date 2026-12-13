"""Generuje PlLaw/Cycles.lean z results/graph.json: dane skladowych petli plus jedno twierdzenie na rodzaj petli.

Uzycie: python tools/gen_cycles_lean.py [--graf results/graph.json] [--out PlLaw/Cycles.lean]
Refleksja (Refs #65): konkretnej petli generator juz nie wylicza. Kazda skladowa to lista krawedzi (tylko danego rodzaju: odeslania albo zmiany,
wezly numerowane od 0 w kolejnosci id), a wyszukiwarke petli `PlLaw.findCycle` i jej ogolny dowod (`findCycle_sound`, PlLaw/Graph.lean)
sprawdza jadro jednym `decide +kernel` na rodzaj (`allHaveCycle`). Brak petli w skladowej = twierdzenie nie przejdzie.
"""
import argparse
import collections
import json
import pathlib

ROOT = pathlib.Path(__file__).resolve().parent.parent


TYPY = {"cycles_odeslania": ("odeslanie", "odeslanie_zewn"), "cycles_zmiany": ("zmienia",)}


def skladowe(graf):
    """[(skladowa, typy krawedzi)] w kolejnosci: cykle odeslan, potem zmian. Stary graph.json (tylko `cycles`): wszystkie typy."""
    if any(k in graf for k in TYPY):
        return [(sorted(sk), set(t)) for k, t in TYPY.items() for sk in sorted(graf.get(k, []))]
    return [(sorted(sk), None) for sk in sorted(graf.get("cycles", []))]


NAZWY = {("odeslanie", "odeslanie_zewn"): "odeslania", ("zmienia",): "zmiany", None: "petle"}


def wezel_startowy(sk, pary):
    """Wezel skladowej z najkrotszym cyklem (BFS po krawedziach `pary`), remisy: pierwszy w kolejnosci id.
    Wyszukiwarka `findCycle` szuka petli przez wezel 0; krotka petla przez wezel 0 = tani przebieg w jadrze.
    Wybor nie wplywa na poprawnosc: `findCycle_sound` obowiazuje dla kazdego wezla startowego."""
    nast = collections.defaultdict(list)
    for s, d in pary:
        nast[s].append(d)
    najlepszy = None
    for v in sk:
        glebokosc, kolejka, widziane = 0, [v], {v}
        dl = None
        while kolejka and dl is None:
            glebokosc += 1
            nastepna = []
            for x in kolejka:
                for y in nast[x]:
                    if y == v:
                        dl = glebokosc
                        break
                    if y not in widziane:
                        widziane.add(y)
                        nastepna.append(y)
                if dl is not None:
                    break
            kolejka = nastepna
        if dl is not None and (najlepszy is None or dl < najlepszy[0]):
            najlepszy = (dl, v)
            if dl <= 2:
                break
    if najlepszy is None:
        raise ValueError(f"brak cyklu w skladowej {sk[:3]}")
    return najlepszy[1]


def lean(graf):
    wyjscie = ["import PlLaw.Graph", "", "/-! Wygenerowane przez tools/gen_cycles_lean.py z results/graph.json. Nie edytuj. -/",
               "", "set_option maxRecDepth 1000000", "", "namespace PlLaw.Cycles", ""]
    nast = {None: collections.defaultdict(set)}  # typ -> src -> {dst}; None = wszystkie typy
    for e in graf["edges"]:
        nast[None][e["src"]].add(e["dst"])
        nast.setdefault(e["typ"], collections.defaultdict(set))[e["src"]].add(e["dst"])
    grupy = collections.defaultdict(list)  # nazwa -> [(opis wezlow, krawedzie)]
    for sk, typy in skladowe(graf):
        zbior = set(sk)
        # tylko krawedzie danych typow wewnatrz skladowej: cykl odeslan nie korzysta z krawedzi zmian i odwrotnie
        pary = sorted({(v, d) for t in (typy or [None]) for v in sk for d in nast.get(t, {}).get(v, ()) if d in zbior})
        start = wezel_startowy(sk, pary)
        sk = [start] + [v for v in sk if v != start]
        idx = {v: i for i, v in enumerate(sk)}
        nazwa = NAZWY[tuple(sorted(typy)) if typy else None]
        kraw = sorted((idx[s], idx[d]) for s, d in pary)
        grupy[nazwa].append((", ".join(f"{i}={v}" for v, i in idx.items()), kraw))
    for nazwa in ("odeslania", "zmiany", "petle"):
        sk = grupy.get(nazwa)
        if not sk:
            continue
        # jedna krotka definicja na skladowa (elaboracja jednego wielkiego literalu jest nieliniowa); `noncomputable`: dane tylko dla jadra
        for n, (opis, kraw) in enumerate(sk, 1):
            wyjscie.append(f"-- {opis}")
            wyjscie.append(f"noncomputable def {nazwa}_{n} : List (Nat × Nat) := [{', '.join(f'({a}, {b})' for a, b in kraw)}]")
        wyjscie.append("")
        wyjscie.append(f"/-- Skladowe petli ({nazwa}): lista krawedzi na skladowa, wezly od 0 (wezel 0 lezy na najkrotszej petli skladowej). -/")
        wyjscie.append(f"noncomputable def {nazwa} : List (List (Nat × Nat)) := [{', '.join(f'{nazwa}_{n}' for n in range(1, len(sk) + 1))}]")
        wyjscie.append("")
        wyjscie.append(f"/-- Kazda skladowa ({nazwa}) ma petle przez wezel 0: jedno sprawdzenie jadra dla calego grafu. -/")
        wyjscie.append(f"theorem cykle_{nazwa} : PlLaw.allHaveCycle {nazwa} = true := by decide +kernel")
        wyjscie.append("")
        wyjscie.append(f"theorem cykle_{nazwa}_sa_petlami : ∀ e ∈ {nazwa}, ∃ c, PlLaw.isCycle e c = true :=")
        wyjscie.append(f"  PlLaw.allHaveCycle_sound _ cykle_{nazwa}")
        wyjscie.append("")
    wyjscie.append("end PlLaw.Cycles")
    return chr(10).join(wyjscie) + chr(10)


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
