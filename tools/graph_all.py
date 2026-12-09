"""Graf dwupoziomowy wszystkich dostepnych aktow: akty (metadane) i przepisy (artykuly z HTML).

Uzycie: python tools/graph_all.py [--dane KATALOG] [--out results/graph.json]
Krawedzie: odeslanie (art -> art w tym samym akcie), odeslanie_zewn (art/akt -> inny akt, z lexlinkow),
zmienia (akt zmieniajacy/uchylajacy -> akt zmieniany, z metadanych references).
"""
import argparse
import collections
import glob
import json
import os
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
from check_refs import adres, norm  # noqa: E402
from graph import najdluzszy_lancuch, silnie_spojne  # noqa: E402
from parse_act import parsuj  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
GLOWNE_REPO = pathlib.Path(r"C:\Users\mati0\pl-law-verify")


def katalog_danych(jawny=None):
    """Dane sa ignorowane przez git: worktree, potem glowne repo; wygrywa katalog z wiekszym data/acts."""
    kandydaci = [pathlib.Path(jawny)] if jawny else [
        pathlib.Path(os.environ["LEAN_PL_LAW_ROOT"]) if os.environ.get("LEAN_PL_LAW_ROOT") else None,
        ROOT, GLOWNE_REPO]
    najlepszy, n = None, -1
    for k in kandydaci:
        if k is None or not (k / "data").is_dir():
            continue
        m = len(glob.glob(str(k / "data" / "acts" / "*" / "*.json")))
        if m > n:
            najlepszy, n = k, m
    return najlepszy


def art_z_id(jid):
    x = adres(jid)[0]
    return norm(x) if x else None


def kierunek_zmiany(klucz):
    """Klucz references (moze miec popsute polskie znaki): 'in' = akt zmieniajacy ten, 'out' = ten zmienia."""
    k = klucz.lower()
    if k.startswith("akty zmieniaj") or k.startswith("akty uchylaj"):
        return "in"
    if k.startswith("akty zmienione") or k.startswith("akty uchylone") or k.startswith("akty uznane za uchylone"):
        return "out"
    return None


def zbuduj(akty, teksty):
    """akty: {eli: {"tytul", "references"}}; teksty: {eli: wynik parsuj()}. Zwraca slownik grafu."""
    wezly = {}  # id -> (typ, eli, etykieta)
    kraw = set()  # (src, dst, typ)

    def akt(eli, tytul=None):
        wezly.setdefault(eli, ("akt", eli, tytul or eli))
        if tytul and wezly[eli][2] == eli:
            wezly[eli] = ("akt", eli, tytul)

    for eli, m in akty.items():
        akt(eli, m.get("tytul"))
    for eli, m in akty.items():
        for klucz, lista in (m.get("references") or {}).items():
            kier = kierunek_zmiany(klucz)
            if not kier:
                continue
            for r in lista:
                inny = r.get("id") if isinstance(r, dict) else None
                if not inny or inny == eli:
                    continue
                akt(inny)
                kraw.add((inny, eli, "zmienia") if kier == "in" else (eli, inny, "zmienia"))
    for eli, w in teksty.items():
        akt(eli)
        arty = {art_z_id(j["id"]) for j in w["jednostki"]} - {None}
        for a in arty:
            wezly[f"{eli}#art_{a}"] = ("przepis", eli, f"art. {a}")

        def zrodlo(z):
            a = art_z_id(z)
            return f"{eli}#art_{a}" if a else eli
        for o in w["odeslania"]:
            d = norm(o["art"])
            s = zrodlo(o["z"])
            if d in arty and s != f"{eli}#art_{d}":
                kraw.add((s, f"{eli}#art_{d}", "odeslanie"))
        for l in w["linki"]:
            if l["do"] != eli:
                akt(l["do"])
                kraw.add((zrodlo(l["z"]), l["do"], "odeslanie_zewn"))
    return wezly, sorted(kraw)


def analiza(wezly, kraw, top=20, przyklady=20):
    ids = sorted(wezly)
    nast = {v: set() for v in ids}
    wej, wyj = collections.Counter(), collections.Counter()
    for s, d, _ in kraw:
        nast[s].add(d)
        wej[d] += 1
        wyj[s] += 1
    cykle = sorted(sorted(sk) for sk in silnie_spojne(ids, nast) if len(sk) > 1)
    w_petli = {v for c in cykle for v in c}
    huby = [{"id": v, "in_degree": n} for v, n in sorted(wej.items(), key=lambda x: (-x[1], x[0]))[:top]]
    sieroty = [v for v in ids if wezly[v][0] == "przepis" and not wej[v] and not wyj[v]]
    lancuch = najdluzszy_lancuch(ids, {v: sorted(nast[v]) for v in ids}, w_petli)
    return {"cycles": cykle, "hubs": huby,
            "orphans": {"liczba": len(sieroty), "przyklady": sieroty[:przyklady]},
            "longest_chain": lancuch}


def graf(akty, teksty):
    wezly, kraw = zbuduj(akty, teksty)
    a = analiza(wezly, kraw)
    typy = collections.Counter(t for _, _, t in kraw)
    return {
        "nodes": [{"id": v, "typ": wezly[v][0], "eli": wezly[v][1], "etykieta": wezly[v][2]} for v in sorted(wezly)],
        "edges": [{"src": s, "dst": d, "typ": t} for s, d, t in kraw],
        **a,
        "stats": {"akty": sum(1 for n in wezly.values() if n[0] == "akt"),
                  "przepisy": sum(1 for n in wezly.values() if n[0] == "przepis"),
                  "krawedzie": dict(sorted(typy.items())), "cykle": len(a["cycles"]),
                  "najdluzszy_lancuch": len(a["longest_chain"])},
    }


def wczytaj(baza, dane=None, bez_html=False):
    """dane: katalog data (domyslnie baza/data); bez_html: tylko samples/ (tryb --samples)."""
    dane = pathlib.Path(dane) if dane else baza / "data"
    akty = {}
    for f in sorted(glob.glob(str(dane / "acts" / "*" / "*.json"))):
        d = json.load(open(f, encoding="utf-8", errors="replace"))
        eli = d.get("ELI") or f"DU/{d.get('year')}/{d.get('pos')}"
        akty[eli] = {"tytul": (d.get("title") or "")[:120], "references": d.get("references")}
    teksty = {}
    for f in sorted([] if bez_html else glob.glob(str(dane / "html" / "*.html"))):
        rok, poz = os.path.basename(f)[:-5].split("_")
        teksty[f"DU/{rok}/{poz}"] = parsuj(f)
    smp = baza / "samples" / "2024_1061.html"
    if "DU/2024/1061" not in teksty and smp.exists():
        teksty["DU/2024/1061"] = parsuj(str(smp))
    return akty, teksty


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane")
    ap.add_argument("--samples", action="store_true", help="tylko samples/ (bez data/html), katalog danych = repo/data")
    ap.add_argument("--out", default=str(ROOT / "results" / "graph.json"))
    a = ap.parse_args()
    dane = os.environ.get("LEAN_PL_LAW_DATA")
    if a.samples:
        baza, dane = ROOT, ROOT / "data"
    elif a.dane or not dane:
        baza, dane = katalog_danych(a.dane), None
    else:
        baza = ROOT
    if not baza:
        sys.exit("brak katalogu data/")
    akty, teksty = wczytaj(baza, dane, a.samples)
    g = graf(akty, teksty)
    out = pathlib.Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(g, ensure_ascii=False, indent=1), encoding="utf-8")
    print("stats:", g["stats"], "orphans:", g["orphans"]["liczba"])
    for h in g["hubs"][:5]:
        print("hub:", h)


if __name__ == "__main__":
    main()
