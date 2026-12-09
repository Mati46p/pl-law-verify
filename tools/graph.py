"""Graf odeslan wewnetrznych aktu na poziomie artykulow: pętle, huby, lancuchy.

Uzycie: python tools/graph.py samples/2024_1061.html --eli DU/2024/1061
Wynik: results/graph/DU_RRRR_POZ.json (wezly, krawedzie, petle, huby, najdluzszy lancuch).
"""
import argparse
import collections
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from check_refs import adres, norm  # noqa: E402
from parse_act import parsuj  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent


def silnie_spojne(wezly, kraw):
    """Tarjan iteracyjnie: skladowe silnie spojne (pętle to skladowe > 1 albo z petla wlasna)."""
    indeks, low, na_stosie, stos, wynik, licznik = {}, {}, set(), [], [], [0]
    for start in wezly:
        if start in indeks:
            continue
        praca = [(start, iter(kraw[start]))]
        indeks[start] = low[start] = licznik[0]; licznik[0] += 1
        stos.append(start); na_stosie.add(start)
        while praca:
            v, it = praca[-1]
            for w in it:
                if w not in indeks:
                    indeks[w] = low[w] = licznik[0]; licznik[0] += 1
                    stos.append(w); na_stosie.add(w)
                    praca.append((w, iter(kraw[w])))
                    break
                if w in na_stosie:
                    low[v] = min(low[v], indeks[w])
            else:
                praca.pop()
                if praca:
                    low[praca[-1][0]] = min(low[praca[-1][0]], low[v])
                if low[v] == indeks[v]:
                    sk = []
                    while True:
                        w = stos.pop(); na_stosie.discard(w); sk.append(w)
                        if w == v:
                            break
                    wynik.append(sk)
    return wynik


def najdluzszy_lancuch(wezly, kraw, w_petli):
    """Najdluzsza sciezka w grafie bez petli (wezly z petli pomijamy)."""
    pamiec = {}

    def dl(v, glebokosc=0):
        if v in pamiec:
            return pamiec[v]
        best = [v]
        for w in kraw[v]:
            if w in w_petli or w == v:
                continue
            p = dl(w, glebokosc + 1)
            if len(p) + 1 > len(best):
                best = [v] + p
        pamiec[v] = best
        return best

    sys.setrecursionlimit(100000)
    return max((dl(v) for v in wezly if v not in w_petli), key=len, default=[])


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--eli", required=True)
    a = ap.parse_args()
    w = parsuj(a.html)

    def art(jid):
        x = adres(jid)[0]
        return norm(x) if x else None

    wezly = sorted({art(j["id"]) for j in w["jednostki"] if art(j["id"])})
    kraw = collections.defaultdict(set)
    for o in w["odeslania"]:
        s, d = art(o["z"]), norm(o["art"])
        if s and d in wezly and s != d:
            kraw[s].add(d)
    for v in wezly:
        kraw[v]  # kazdy wezel ma wpis

    petle = [sorted(sk) for sk in silnie_spojne(wezly, kraw) if len(sk) > 1]
    w_petli = {v for p in petle for v in p}
    wejscia = collections.Counter(d for s in sorted(kraw) for d in sorted(kraw[s]))
    # remisy rozstrzyga nazwa artykulu (kolejnosc zbiorow zalezy od losowego hasha)
    huby = [{"art": v, "odeslan_do": n} for v, n in sorted(wejscia.items(), key=lambda x: (-x[1], x[0]))[:10]]
    lancuch = najdluzszy_lancuch(wezly, {v: sorted(kraw[v]) for v in kraw}, w_petli)

    wynik = {
        "eli": a.eli,
        "wezly": len(wezly),
        "krawedzie": [[s, d] for s in sorted(kraw) for d in sorted(kraw[s])],
        "petle": petle,
        "huby": huby,
        "najdluzszy_lancuch": lancuch,
        "bez_odeslan": sum(1 for v in wezly if not kraw[v] and not wejscia[v]),
    }
    cel = ROOT / "results" / "graph" / (a.eli.replace("/", "_") + ".json")
    cel.parent.mkdir(parents=True, exist_ok=True)
    cel.write_text(json.dumps(wynik, ensure_ascii=False, indent=1), encoding="utf-8")
    print(f"artykuly: {len(wezly)}, krawedzie: {len(wynik['krawedzie'])}, petle: {len(petle)}, "
          f"najdluzszy lancuch: {len(lancuch)}, bez odeslan: {wynik['bez_odeslan']}")
    print("petle:", petle[:5])
    print("huby:", huby[:5])
    print("lancuch:", " -> ".join(lancuch))


if __name__ == "__main__":
    main()
