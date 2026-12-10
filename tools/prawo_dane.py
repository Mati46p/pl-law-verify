"""Dane do strony "prawo": graf aktow ze stanem weryfikacji i licznik.

Uzycie: python tools/prawo_dane.py [--results results] [--lean PlLaw/Acts] [--benchmark data/benchmark_lean_us_law.json]
Wejscia: results/graph.json, faults.json, ext_faults.json, build_times.json, meta.json, diagnostics.json
(poza graph.json kazde opcjonalne) oraz pliki PlLaw/Acts/DU_*.lean (jednostki, odeslania, twierdzenia).
Wyjscie: <results>/prawo/graf.json i <results>/prawo/licznik.json (deterministyczne, posortowane).
"""
import argparse
import collections
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
GLOWNE_REPO = pathlib.Path(r"C:\Users\mati0\pl-law-verify")
KROTKA = "\u27e8"  # lewy nawias krotki Lean


def wczytaj(katalog, nazwa, domyslnie):
    p = pathlib.Path(katalog) / nazwa
    if not p.is_file():
        return domyslnie
    return json.loads(p.read_text(encoding="utf-8"))


def stem_z_eli(eli):
    return eli.replace("/", "_")


def eli_z_wezla(wid):
    return wid.split("#", 1)[0]


def katalog_lean(jawny=None):
    """Pliki Lean sa w gicie tylko czesciowo: wygrywa katalog z wieksza liczba aktow."""
    kandydaci = [pathlib.Path(jawny)] if jawny else [ROOT / "PlLaw" / "Acts", GLOWNE_REPO / "PlLaw" / "Acts"]
    najlepszy, n = None, -1
    for k in kandydaci:
        if not k.is_dir():
            continue
        m = len(list(k.glob("DU_*.lean")))
        if m > n:
            najlepszy, n = k, m
    return najlepszy


def czytaj_lean_tekst(tekst):
    """Z tresci pliku aktu: (tytul, liczba jednostek, liczba odeslan, liczba twierdzen)."""
    tytul, jednostki, odeslania, tw = None, 0, 0, 0
    for l in tekst.splitlines():
        if l.startswith("theorem "):
            tw += 1
        elif l.startswith("  units :="):
            jednostki = l.count(KROTKA)
        elif l.startswith("  refs :="):
            odeslania = l.count(KROTKA)
        elif l.startswith("  title :="):
            m = re.match(r'\s*title := "(.*)"\s*$', l)
            if m:
                tytul = m.group(1).replace('\\"', '"').replace("\\\\", "\\")
    return tytul, jednostki, odeslania, tw


def stan(faults, martwe):
    if faults > 0:
        return "usterki"
    return "martwe" if martwe > 0 else "czysty"


def zbuduj(wezly_lean, graf, usterki):
    """wezly_lean: {stem: (tytul, jednostki, odeslania, twierdzenia)}; graf: graph.json; usterki: faults.json."""
    faults, martwe = collections.Counter(), collections.Counter()
    for u in usterki:
        tw = u.get("twierdzenie", "")
        stem = stem_z_eli(u.get("eli", ""))
        if tw.endswith(".faults_broken"):
            faults[stem] += 1
        elif tw.endswith(".dead_faults"):
            martwe[stem] += 1
    etykiety = {n["id"]: n.get("etykieta") for n in graf.get("nodes", []) if n.get("typ") == "akt"}
    wezly = []
    for stem in sorted(wezly_lean):
        tytul, jedn, odes, tw = wezly_lean[stem]
        eli = "DU/" + stem[3:].replace("_", "/")
        if not tytul or tytul == eli:
            tytul = etykiety.get(eli)
        if tytul == eli:
            tytul = None
        wezly.append({"id": stem, "tytul": tytul or None, "stan": stan(faults[stem], martwe[stem]),
                      "faults": faults[stem], "deadFaults": martwe[stem],
                      "jednostki": jedn, "odeslania": odes, "twierdzenia": tw})
    ids = {w["id"] for w in wezly}
    wagi = collections.Counter()
    for e in graf.get("edges", []):
        z, d = stem_z_eli(eli_z_wezla(e["src"])), stem_z_eli(eli_z_wezla(e["dst"]))
        if z != d and z in ids and d in ids:
            wagi[(z, d)] += 1
    krawedzie = [{"z": z, "do": d, "waga": w} for (z, d), w in sorted(wagi.items())]
    return wezly, krawedzie


def licznik(wezly, katalog, benchmark):
    czyste = sum(1 for w in wezly if w["stan"] == "czysty")
    czasy = wczytaj(katalog, "build_times.json", {})
    meta = wczytaj(katalog, "meta.json", {})
    diag = wczytaj(katalog, "diagnostics.json", {})
    data = str(meta.get("data") or diag.get("data_uruchomienia") or "")[:10] or None
    n = len(wezly)
    return {"pl": {"akty": n, "jednostki": sum(w["jednostki"] for w in wezly),
                   "odeslania": sum(w["odeslania"] for w in wezly),
                   "twierdzenia": sum(w["twierdzenia"] for w in wezly),
                   "akty_czyste": czyste, "proc_czystych": round(100 * czyste / n, 1) if n else 0.0,
                   "czas_buildu_s": round(sum(czasy.values()), 1), "data": data},
            "lean_us_law": benchmark}


def zapisz(sciezka, obj):
    sciezka.write_text(json.dumps(obj, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", default="results")
    ap.add_argument("--lean", default=None)
    ap.add_argument("--benchmark", default=str(ROOT / "data" / "benchmark_lean_us_law.json"))
    a = ap.parse_args()
    kat = pathlib.Path(a.results)
    graf = wczytaj(kat, "graph.json", None)
    if graf is None:
        raise SystemExit(f"Brak {kat / 'graph.json'}")
    lean = katalog_lean(a.lean)
    if lean is None:
        raise SystemExit("Brak katalogu PlLaw/Acts")
    wezly_lean = {p.stem: czytaj_lean_tekst(p.read_text(encoding="utf-8")) for p in sorted(lean.glob("DU_*.lean"))}
    usterki = wczytaj(kat, "faults.json", []) + wczytaj(kat, "ext_faults.json", [])
    wezly, krawedzie = zbuduj(wezly_lean, graf, usterki)
    bp = pathlib.Path(a.benchmark)
    bench = json.loads(bp.read_text(encoding="utf-8")) if bp.is_file() else None
    out = kat / "prawo"
    out.mkdir(parents=True, exist_ok=True)
    zapisz(out / "graf.json", {"wezly": wezly, "krawedzie": krawedzie})
    zapisz(out / "licznik.json", licznik(wezly, kat, bench))
    print(f"prawo: {len(wezly)} wezlow, {len(krawedzie)} krawedzi -> {out}")


if __name__ == "__main__":
    main()
