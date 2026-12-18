"""Dane do strony "prawo": graf aktow ze stanem weryfikacji i licznik.

Uzycie: python tools/prawo_dane.py [--results results] [--acts PlLaw/Acts] [--benchmark data/benchmark_lean_us_law.json]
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
    """Jawny --acts albo PlLaw/Acts wzgledem repo. Bez zgadywania po maszynie (wynik musi byc powtarzalny)."""
    k = pathlib.Path(jawny) if jawny else ROOT / "PlLaw" / "Acts"
    return k if k.is_dir() else None


ODESLANIE_RE = re.compile(KROTKA + r"(\d+), (\d+)⟩")
ELI_RE = re.compile(r'\s*eli := "(.*)"\s*$')


def odeslania_z_linii(linia):
    """Linia `  refs := [...]` -> lista par (numer zrodla, numer celu) wg numeracji `addrs`."""
    return [(int(a), int(b)) for a, b in ODESLANIE_RE.findall(linia)]


def czytaj_lean_akt(tekst):
    """Z tresci pliku aktu: {"eli", "adresy" (addrs wg numerow), "refs" [(zrodlo, cel)]}.
    Jedyne zrodlo odeslan wewnetrznych dla `czytaj_lean_tekst` (licznik) i dla tools/graph_all.py (graf)."""
    eli, adresy, refs = None, [], []
    for l in tekst.splitlines():
        if l.startswith("  eli :="):
            m = ELI_RE.match(l)
            if m:
                eli = json.loads('"' + m.group(1) + '"')
        elif l.startswith("  addrs := #["):
            adresy = json.loads(l[len("  addrs := #"):])
        elif l.startswith("  refs :="):
            refs = odeslania_z_linii(l)
    return {"eli": eli, "adresy": adresy, "refs": refs}


def czytaj_lean_tekst(tekst):
    """Z tresci pliku aktu: (tytul, liczba jednostek, liczba odeslan, liczba twierdzen)."""
    tytul, jednostki, odeslania, tw = None, 0, 0, 0
    for l in tekst.splitlines():
        if l.startswith("theorem "):
            tw += 1
        elif l.startswith("  units :="):
            jednostki = l.count(KROTKA)
        elif l.startswith("  refs :="):
            odeslania = len(odeslania_z_linii(l))
        elif l.startswith("  title :="):
            m = re.match(r'\s*title := "(.*)"\s*$', l)
            if m:
                tytul = m.group(1).replace('\\"', '"').replace("\\\\", "\\")
    return tytul, jednostki, odeslania, tw


SORRY_RE = re.compile(r"\bsorry\b")


def kod_bez_komentarzy(tekst):
    """Tresc Lean bez komentarzy `--`, blokowych `/- -/` (zagniezdzonych) i literalow stringow `"..."`
    (w miejsce wycietych znakow zostaje spacja, nowe linie zostaja)."""
    out, i, n, glebokosc = [], 0, len(tekst), 0
    while i < n:
        c, d = tekst[i], tekst[i + 1:i + 2]
        if glebokosc:
            if c == "/" and d == "-":
                glebokosc, i = glebokosc + 1, i + 2
            elif c == "-" and d == "/":
                glebokosc, i = glebokosc - 1, i + 2
            else:
                out.append(c if c == "\n" else " ")
                i += 1
        elif c == "/" and d == "-":
            glebokosc, i = 1, i + 2
        elif c == "-" and d == "-":
            while i < n and tekst[i] != "\n":
                i += 1
        elif c == '"':
            i += 1
            while i < n and tekst[i] != '"':
                i += 2 if tekst[i] == "\\" else 1
            i += 1
            out.append(" ")
        else:
            out.append(c)
            i += 1
    return "".join(out)


def licz_artykuly_i_sorry(tekst):
    """Z tresci pliku: (liczba jednostek `.art` z linii `units`, liczba `sorry` w kodzie).
    Artykul to najnizsza jednostka redakcyjna porownywana z sekcja USC/CFR (spec 002)."""
    art = 0
    for l in tekst.splitlines():
        if l.startswith("  units :="):
            art = l.count(", .art" + "⟩")
    return art, len(SORRY_RE.findall(kod_bez_komentarzy(tekst)))


def zlicz_katalog(katalog_acts):
    """Liczby po stronie PL bez buildu: artykuly (pliki aktow), sorry i pliki .lean w calym PlLaw
    (rodzic katalogu aktow, rekurencyjnie; ten sam zakres co lean-us-law, ktore liczy cale repo).
    Brak katalogu -> pola None."""
    if katalog_acts is None:
        return {"artykuly": None, "sorry": None, "pliki_lean": None}
    art = sorry = 0
    for p in sorted(pathlib.Path(katalog_acts).glob("DU_*.lean")):
        art += licz_artykuly_i_sorry(p.read_text(encoding="utf-8"))[0]
    pliki = sorted(pathlib.Path(katalog_acts).parent.rglob("*.lean"))
    for p in pliki:
        sorry += licz_artykuly_i_sorry(p.read_text(encoding="utf-8"))[1]
    return {"artykuly": art, "sorry": sorry, "pliki_lean": len(pliki)}


def porownanie(pl, lean):
    """4 osobne pary PL vs lean-us-law, bez sumy i bez wspolnego wyniku (spec 002).
    Pole lean None (brak benchmarku) albo brak liczby -> None po tej stronie."""
    lean = lean if isinstance(lean, dict) else {}
    return [
        {"miara": "jednostka_redakcyjna", "opis": "artykuly PL vs sekcje USC+CFR",
         "pl": pl.get("artykuly"), "lean_us_law": lean.get("jednostki")},
        {"miara": "twierdzenia", "opis": "twierdzenia", "pl": pl.get("twierdzenia"),
         "lean_us_law": lean.get("twierdzenia")},
        {"miara": "sorry", "opis": "sorry", "pl": pl.get("sorry"), "lean_us_law": lean.get("sorry")},
        {"miara": "pliki_lean", "opis": "pliki .lean", "pl": pl.get("pliki_lean"),
         "lean_us_law": lean.get("pliki_lean")},
    ]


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


def licznik(wezly, katalog, benchmark, dodatkowe=None):
    czyste = sum(1 for w in wezly if w["stan"] == "czysty")
    czasy = wczytaj(katalog, "build_times.json", {})
    meta = wczytaj(katalog, "meta.json", {})
    diag = wczytaj(katalog, "diagnostics.json", {})
    data = str(meta.get("data") or diag.get("data_uruchomienia") or "")[:10] or None
    n = len(wezly)
    dod = dodatkowe or {}
    pl = {"akty": n, "jednostki": sum(w["jednostki"] for w in wezly),
                   "odeslania": sum(w["odeslania"] for w in wezly),
                   "twierdzenia": sum(w["twierdzenia"] for w in wezly),
                   "akty_czyste": czyste, "proc_czystych": round(100 * czyste / n, 1) if n else 0.0,
                   "czas_buildu_s": round(sum(czasy.values()), 1), "data": data,
                   "artykuly": dod.get("artykuly"), "sorry": dod.get("sorry"),
                   "pliki_lean": dod.get("pliki_lean")}
    return {"pl": pl, "lean_us_law": benchmark, "porownanie": porownanie(pl, benchmark)}


def zapisz(sciezka, obj):
    sciezka.write_text(json.dumps(obj, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--results", default="results")
    ap.add_argument("--acts", "--lean", dest="acts", default=None, help="katalog z DU_*.lean (domyslnie PlLaw/Acts w repo)")
    ap.add_argument("--benchmark", default=str(ROOT / "data" / "benchmark_lean_us_law.json"))
    a = ap.parse_args()
    kat = pathlib.Path(a.results)
    graf = wczytaj(kat, "graph.json", None)
    if graf is None:
        raise SystemExit(f"Brak {kat / 'graph.json'}")
    lean = katalog_lean(a.acts)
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
    zapisz(out / "licznik.json", licznik(wezly, kat, bench, zlicz_katalog(lean)))
    print(f"prawo: {len(wezly)} wezlow, {len(krawedzie)} krawedzi -> {out}")


if __name__ == "__main__":
    main()
