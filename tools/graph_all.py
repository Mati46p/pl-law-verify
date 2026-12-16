"""Graf dwupoziomowy wszystkich dostepnych aktow: akty (metadane) i przepisy (artykuly z HTML).

Uzycie: python tools/graph_all.py [--dane KATALOG] [--out results/graph.json]
Krawedzie: odeslanie (art -> art w tym samym akcie), odeslanie_zewn (art/akt -> inny akt, z lexlinkow),
zmienia (akt zmieniajacy/uchylajacy -> akt zmieniany, z metadanych references).
Odeslania wewnetrzne pochodza z tych samych danych co `refs` w PlLaw/Acts/DU_*.lean (prawo_dane.czytaj_lean_akt);
bez plikow Lean (tryb --samples, testy) z parsuj(). Krawedz odeslanie jest na poziomie artykulow i niesie `waga`
= liczba odeslan jednostek (ust./pkt/lit.), ktore sie na nia zwijaja; odeslania w obrebie jednego artykulu nie
tworza krawedzi (liczone w stats.odeslania.wewnatrz_artykulu). Cykle: osobno dla odeslan i dla zmian.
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
from prawo_dane import czytaj_lean_akt, katalog_lean  # noqa: E402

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


TYPY_ODESLAN = ("odeslanie", "odeslanie_zewn")
TYPY_ZMIAN = ("zmienia",)


def art_z_adresu(adres_tekst):
    """'art. 8 ust. 1' -> '8' (adresy z `addrs` w Lean sa juz znormalizowane przez norm())."""
    c = adres_tekst.split()
    return c[1] if len(c) > 1 and c[0] == "art." else None


def wczytaj_lean(katalog):
    """{eli: {"adresy", "refs"}} z plikow PlLaw/Acts/DU_*.lean."""
    wynik = {}
    for p in sorted(pathlib.Path(katalog).glob("DU_*.lean")):
        a = czytaj_lean_akt(p.read_text(encoding="utf-8"))
        wynik[a["eli"] or "DU/" + p.stem[3:].replace("_", "/")] = a
    return wynik


def zbuduj(akty, teksty, lean=None):
    """akty: {eli: {"tytul", "references"}}; teksty: {eli: wynik parsuj()}; lean: {eli: wynik wczytaj_lean()}.
    Zwraca (wezly, krawedzie, wagi, liczniki odeslan). Akt z `lean` ma odeslania wewnetrzne z Lean, nie z tekstu."""
    lean = lean or {}
    wezly = {}  # id -> (typ, eli, etykieta)
    kraw = set()  # (src, dst, typ)
    wagi = collections.Counter()  # (src, dst, "odeslanie") -> liczba odeslan jednostek
    licz = collections.Counter()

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
    for eli, a in lean.items():
        akt(eli)
        art = [art_z_adresu(x) for x in a["adresy"]]
        for x in set(art) - {None}:
            wezly[f"{eli}#art_{x}"] = ("przepis", eli, f"art. {x}")
        for s_, d_ in a["refs"]:
            licz["razem"] += 1
            sa, da = art[s_], art[d_]
            if da is None:
                licz["poza_baza"] += 1
            elif sa == da:
                licz["wewnatrz_artykulu"] += 1
            else:  # zrodlo poza artykulem (np. zalacznik): wezel aktu, jak zrodlo() w tekscie
                k = (f"{eli}#art_{sa}" if sa else eli, f"{eli}#art_{da}", "odeslanie")
                kraw.add(k)
                wagi[k] += 1
    for eli, w in teksty.items():
        akt(eli)
        wlasny = eli in lean
        arty = {art_z_id(j["id"]) for j in w["jednostki"]} - {None}
        if not wlasny:
            for a in arty:
                wezly[f"{eli}#art_{a}"] = ("przepis", eli, f"art. {a}")

        def zrodlo(z):
            a = art_z_id(z)  # lexlinki z tekstu moga wskazywac artykul, ktorego wersja z Lean nie ma: wtedy caly akt
            return f"{eli}#art_{a}" if a and f"{eli}#art_{a}" in wezly else eli
        for o in [] if wlasny else w["odeslania"]:
            licz["razem"] += 1
            d = norm(o["art"])
            s = zrodlo(o["z"])
            if d not in arty:
                licz["poza_baza"] += 1
                # rozporzadzenie bez artykulow: "art. N" to ustawa, nie ten akt (#70); inaczej cel naprawde brakuje
                licz["poza_baza:" + ("brak_artykulu" if arty else "akt_bez_artykulow")] += 1
            elif s == f"{eli}#art_{d}":
                licz["wewnatrz_artykulu"] += 1
            else:
                k = (s, f"{eli}#art_{d}", "odeslanie")
                kraw.add(k)
                wagi[k] += 1
        for l in w["linki"]:
            if l["do"] != eli:
                akt(l["do"])
                kraw.add((zrodlo(l["z"]), l["do"], "odeslanie_zewn"))
    return wezly, sorted(kraw), wagi, licz


def cykle_typow(ids, kraw, typy):
    """Skladowe silnie spojne (>1 wezla) liczone tylko na krawedziach danych typow."""
    nast = {v: set() for v in ids}
    for s, d, t in kraw:
        if t in typy:
            nast[s].add(d)
    return sorted(sorted(sk) for sk in silnie_spojne(ids, nast) if len(sk) > 1)


def analiza(wezly, kraw, top=20, przyklady=20):
    ids = sorted(wezly)
    nast = {v: set() for v in ids}
    wej, wyj = collections.Counter(), collections.Counter()
    for s, d, _ in kraw:
        nast[s].add(d)
        wej[d] += 1
        wyj[s] += 1
    c_odes = cykle_typow(ids, kraw, TYPY_ODESLAN)
    c_zmian = cykle_typow(ids, kraw, TYPY_ZMIAN)
    cykle = sorted(c_odes + c_zmian)
    w_petli = {v for c in cykle for v in c}
    huby = [{"id": v, "in_degree": n} for v, n in sorted(wej.items(), key=lambda x: (-x[1], x[0]))[:top]]
    sieroty = [v for v in ids if wezly[v][0] == "przepis" and not wej[v] and not wyj[v]]
    lancuch = najdluzszy_lancuch(ids, {v: sorted(nast[v]) for v in ids}, w_petli)
    return {"cycles": cykle, "cycles_odeslania": c_odes, "cycles_zmiany": c_zmian, "hubs": huby,
            "orphans": {"liczba": len(sieroty), "przyklady": sieroty[:przyklady]},
            "longest_chain": lancuch}


def graf(akty, teksty, lean=None):
    wezly, kraw, wagi, licz = zbuduj(akty, teksty, lean)
    a = analiza(wezly, kraw)
    typy = collections.Counter(t for _, _, t in kraw)
    waga_odes = sum(wagi.values())
    return {
        "nodes": [{"id": v, "typ": wezly[v][0], "eli": wezly[v][1], "etykieta": wezly[v][2]} for v in sorted(wezly)],
        "edges": [({"src": s, "dst": d, "typ": t, "waga": wagi[(s, d, t)]} if t == "odeslanie"
                   else {"src": s, "dst": d, "typ": t}) for s, d, t in kraw],
        **a,
        "stats": {"akty": sum(1 for n in wezly.values() if n[0] == "akt"),
                  "przepisy": sum(1 for n in wezly.values() if n[0] == "przepis"),
                  "krawedzie": dict(sorted(typy.items())),
                  "odeslania": {"zrodlo": "lean" if lean else "html", "razem": licz["razem"],
                                "krawedzie_waga": waga_odes, "wewnatrz_artykulu": licz["wewnatrz_artykulu"],
                                "poza_baza": licz["poza_baza"],
                                "poza_baza_wg_przyczyny": {k.split(":", 1)[1]: n for k, n in sorted(licz.items())
                                                           if k.startswith("poza_baza:")}},
                  "cykle": len(a["cycles"]), "cykle_odeslania": len(a["cycles_odeslania"]),
                  "cykle_zmiany": len(a["cycles_zmiany"]),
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
    ap.add_argument("--acts", help="katalog z DU_*.lean (domyslnie PlLaw/Acts w repo); zrodlo odeslan wewnetrznych")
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
    lean = None if a.samples else wczytaj_lean(katalog_lean(a.acts) or sys.exit("brak katalogu PlLaw/Acts"))
    g = graf(akty, teksty, lean)
    out = pathlib.Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(g, ensure_ascii=False, indent=1), encoding="utf-8")
    print("stats:", g["stats"], "orphans:", g["orphans"]["liczba"])
    for h in g["hubs"][:5]:
        print("hub:", h)


if __name__ == "__main__":
    main()
