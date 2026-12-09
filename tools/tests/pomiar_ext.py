"""Pomiar odeslan tekstowych na wszystkich tekstach: python tools/tests/pomiar_ext.py [--probka N --seed S --out plik.json]."""
import argparse
import glob
import json
import pathlib
import random
import sys
from collections import Counter

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import ext_refs  # noqa: E402
import parse_act  # noqa: E402

DANE = str(pathlib.Path.home() / "pl-law-verify" / "data")


CACHE = pathlib.Path(__file__).resolve().parent / ".cache_parse"


def parsuj(f):
    """parse_act.parsuj z cache na dysku (parsowanie ~1400 tekstow trwa minuty)."""
    import pickle
    c = CACHE / (pathlib.Path(f).name + ".pkl")
    if c.exists():
        return pickle.loads(c.read_bytes())
    w = parse_act.parsuj(f)
    CACHE.mkdir(exist_ok=True)
    c.write_bytes(pickle.dumps(w))
    return w


def _buduj(f):
    parsuj(f)


def zbuduj_cache(pliki, rownolegle=6, limit=300):
    """Parsowanie rownolegle, kazdy plik w osobnym procesie z limitem czasu (gigantyczne kodeksy potrafia wisiec)."""
    import multiprocessing as mp
    import time
    kolejka, dzialajace, wolne = list(pliki), [], []
    while kolejka or dzialajace:
        while kolejka and len(dzialajace) < rownolegle:
            f = kolejka.pop()
            if (CACHE / (pathlib.Path(f).name + ".pkl")).exists():
                continue
            p = mp.Process(target=_buduj, args=(f,))
            p.start()
            dzialajace.append((p, f, time.time()))
        time.sleep(0.5)
        for t in list(dzialajace):
            p, f, t0 = t
            if not p.is_alive():
                dzialajace.remove(t)
            elif time.time() - t0 > limit:
                p.kill()
                dzialajace.remove(t)
                wolne.append(f)
    return wolne


def zbierz(meta):
    wszystkie = []
    for f in sorted(glob.glob(DANE + "/html/*.html")):
        if not (CACHE / (pathlib.Path(f).name + ".pkl")).exists():
            print("pominiety (parsowanie ponad limit):", f, file=sys.stderr)
            continue
        try:
            for r in ext_refs.z_wyniku(parsuj(f), meta):
                if r["sposob"] == "tekst":
                    wszystkie.append({"plik": pathlib.Path(f).name, **r})
        except Exception as e:  # noqa: BLE001
            print("blad", f, e, file=sys.stderr)
    return wszystkie


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--probka", type=int, default=40)
    ap.add_argument("--seed", type=int, default=17)
    ap.add_argument("--out")
    a = ap.parse_args()
    meta = ext_refs.Metadane(DANE)
    zbuduj_cache(sorted(glob.glob(DANE + "/html/*.html")))
    w = zbierz(meta)
    print("tekstowych:", len(w), "dopasowanych:", sum(1 for r in w if r["dst"]),
          "bez celu:", sum(1 for r in w if not r["dst"]), dict(Counter(r["status"] for r in w)))
    dop = [r for r in w if r["dst"]]
    random.Random(a.seed).shuffle(dop)
    for i, r in enumerate(dop[:a.probka], 1):
        print(f"\n#{i} {r['plik']} -> {r['dst']} ({meta.akty.get(r['dst'], {}).get('title', '?')[:110]})\n   {r['cytat']!r}")
    if a.out:
        pathlib.Path(a.out).write_text(json.dumps(w, ensure_ascii=False), encoding="utf-8")
