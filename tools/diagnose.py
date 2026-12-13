"""Diagnostyka skali: parser + generator na wszystkich tekstach, Lean na probce.

Uzycie: python tools/diagnose.py [--data KAT] [--tmp KAT] [--bez-lean] [--workers 4]
Wynik: results/diagnostics.json. Raport docs/diagnostyka.md pisany na jego podstawie
(werdykty usterek: results/werdykty_usterek.json).
Nie zmienia parse_act.py / gen_lean.py; Lean generuje tylko do katalogu tymczasowego.
Pamiec Lean: tylko gdy dostepny psutil (opcjonalny).
"""
import argparse
import collections
import concurrent.futures as cf
import json
import os
import pathlib
import random
import re
import statistics
import subprocess
import sys
import tempfile
import time
import traceback

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
ROOT = pathlib.Path(__file__).resolve().parent.parent
NAZWA_RE = re.compile(r"^(\d{4})_(\d+)$")
SEED = 16
PELNY_ZBIOR = 3688


def analizuj(args):
    sciezka, tmp = args
    from gen_lean import generuj_pelny
    from parse_act import parsuj
    stem = pathlib.Path(sciezka).stem
    rok, poz = stem.split("_")
    r = {"stem": stem, "html_bajty": os.path.getsize(sciezka)}
    t = time.perf_counter()
    try:
        w = parsuj(sciezka)
    except Exception as e:  # noqa: BLE001
        r["parser_wyjatek"] = f"{type(e).__name__}: {e}"[:300]
        r["parser_slad"] = traceback.format_exc().strip().splitlines()[-3:]
        r["parse_s"] = round(time.perf_counter() - t, 3)
        return r
    r["parse_s"] = round(time.perf_counter() - t, 3)
    r["jednostki"] = len(w["jednostki"])
    r["odeslania"] = len(w["odeslania"])
    r["odeslania_obce"] = len(w["odeslania_obce"])
    r["usterki_zrodla"] = dict(collections.Counter(u["rodzaj"] for u in w["usterki_zrodla"]))
    r["usterki_zrodla_przyklady"] = [{"id": u["id_html"], "rodzaj": u["rodzaj"], "cytat": u["cytat"][:200]}
                                     for u in w["usterki_zrodla"][:3]]
    if not w["jednostki"]:
        return r
    t = time.perf_counter()
    try:
        luki_art: list = []
        kod, ok, zle, szcz, _ = generuj_pelny(sciezka, f"DU/{rok}/{poz}", stem, None, luki_art)
    except Exception as e:  # noqa: BLE001
        r["gen_wyjatek"] = f"{type(e).__name__}: {e}"[:300]
        r["gen_slad"] = traceback.format_exc().strip().splitlines()[-3:]
        return r
    r["gen_s"] = round(time.perf_counter() - t, 3)
    r["odeslania_ok"], r["usterki_prawa"] = ok, zle
    r["luki_numeracji"] = len(luki_art)
    r["luki_numeracji_lista"] = luki_art[:20]
    r["usterki_prawa_lista"] = [{"przepis": s["przepis"], "odeslanie": s["odeslanie"], "cytat": s["cytat"][:400]}
                                for s in szcz]
    p = pathlib.Path(tmp) / f"DU_{stem}.lean"
    p.write_text(kod, encoding="utf-8", newline="\n")
    r["lean_bajty"] = len(kod.encode())
    r["lean_plik"] = str(p)
    return r


def lean_run(plik):
    env = dict(os.environ)
    env["PATH"] = str(pathlib.Path.home() / ".elan" / "bin") + os.pathsep + env["PATH"]
    t = time.perf_counter()
    mem = None
    try:
        import psutil
        pr = psutil.Popen(["lake", "env", "lean", plik], cwd=ROOT, env=env, stdout=subprocess.PIPE,
                          stderr=subprocess.STDOUT, text=True, encoding="utf-8", errors="replace")
        szczyt = 0
        while pr.poll() is None:
            try:
                szczyt = max(szczyt, sum(c.memory_info().rss for c in [pr] + pr.children(recursive=True)))
            except Exception:  # noqa: BLE001
                pass
            time.sleep(0.2)
        out = pr.stdout.read()
        rc = pr.returncode
        mem = round(szczyt / 2**20)
    except ImportError:
        c = subprocess.run(["lake", "env", "lean", plik], cwd=ROOT, env=env, capture_output=True, text=True,
                           encoding="utf-8", errors="replace")
        out, rc = c.stdout + c.stderr, c.returncode
    return {"plik": pathlib.Path(plik).name, "s": round(time.perf_counter() - t, 2), "rc": rc,
            "pamiec_mb": mem, "blad": out[:300] if rc else ""}


def pct(xs, p):
    xs = sorted(xs)
    return xs[min(len(xs) - 1, int(round(p / 100 * (len(xs) - 1))))] if xs else None


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--data", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    ap.add_argument("--tmp")
    ap.add_argument("--bez-lean", action="store_true")
    ap.add_argument("--jeden", nargs=2, metavar=("HTML", "TMP"), help="tryb wewnetrzny: jeden akt -> JSON na stdout")
    ap.add_argument("--limit", type=int, default=120, help="limit czasu na akt (s)")
    ap.add_argument("--workers", type=int, default=4)
    import aktualnosc
    aktualnosc.dodaj_flage(ap)
    ap.add_argument("--procesy", type=int, default=8, help="rownolegle procesy fazy Python (parser + generator)")
    a = ap.parse_args()
    if a.jeden:
        print(json.dumps(analizuj(tuple(a.jeden))))
        return
    data = pathlib.Path(a.data)
    tmp = pathlib.Path(a.tmp or tempfile.mkdtemp(prefix="diag_lean_"))
    tmp.mkdir(parents=True, exist_ok=True)
    pliki = sorted(p for p in (data / "html").glob("*.html") if NAZWA_RE.match(p.stem))
    print(f"{len(pliki)} tekstow, Lean do {tmp}")

    def jeden(p):
        # osobny proces z limitem czasu: patologiczny plik nie blokuje calosci
        try:
            c = subprocess.run([sys.executable, __file__, "--jeden", str(p), str(tmp)], capture_output=True,
                               text=True, encoding="utf-8", timeout=a.limit)
            return json.loads(c.stdout)
        except subprocess.TimeoutExpired:
            return {"stem": p.stem, "html_bajty": p.stat().st_size, "parse_s": a.limit,
                    "parser_wyjatek": f"TIMEOUT: brak wyniku w {a.limit} s"}
        except Exception as e:  # noqa: BLE001
            return {"stem": p.stem, "html_bajty": p.stat().st_size, "parse_s": 0,
                    "parser_wyjatek": f"PROCES: {e}"[:200]}

    with cf.ThreadPoolExecutor(max_workers=a.procesy) as ex:
        wyniki = list(ex.map(jeden, pliki))

    wywrotki = collections.defaultdict(list)
    for r in wyniki:
        for k in ("parser_wyjatek", "gen_wyjatek"):
            if k in r:
                przyczyna = re.sub(r"\d+", "N", r[k])[:120]
                wywrotki[f"{k.split('_')[0]}: {przyczyna}"].append(r["stem"])
    zero = [r["stem"] for r in wyniki if r.get("jednostki") == 0]
    zrodlo = collections.Counter()
    prawo = collections.Counter()
    for r in wyniki:
        zrodlo.update(r.get("usterki_zrodla", {}))
        prawo["odeslanie_do_nieistniejacej_jednostki"] += r.get("usterki_prawa", 0)
        if r.get("luki_numeracji"):
            prawo["luka_numeracji"] += r["luki_numeracji"]
    top20 = sorted((r for r in wyniki if r.get("usterki_prawa")), key=lambda r: -r["usterki_prawa"])[:20]

    rng = random.Random(SEED)
    wszystkie_usterki = [(r["stem"], u) for r in wyniki for u in r.get("usterki_prawa_lista", [])]
    proba_usterek = [{"stem": s, **u} for s, u in rng.sample(wszystkie_usterki, min(20, len(wszystkie_usterki)))]

    lean = {}
    z_lean = [r for r in wyniki if r.get("lean_plik")]
    if not a.bez_lean and z_lean:
        najw = sorted(z_lean, key=lambda r: -r["lean_bajty"])[:100]
        reszta = [r for r in z_lean if r not in najw]
        losowe = random.Random(SEED).sample(reszta, min(100, len(reszta)))
        probka = [(r, "najwiekszy") for r in najw] + [(r, "losowy") for r in losowe]
        t0 = time.perf_counter()
        with cf.ThreadPoolExecutor(max_workers=a.workers) as ex:
            wyn = list(ex.map(lambda x: lean_run(x[0]["lean_plik"]), probka))
        scian = time.perf_counter() - t0
        for (r, grupa), l in zip(probka, wyn):
            l.update(grupa=grupa, stem=r["stem"], lean_bajty=r["lean_bajty"], jednostki=r["jednostki"],
                     odeslania_ok=r["odeslania_ok"], usterki_prawa=r["usterki_prawa"])

        def stat(l):
            s = [x["s"] for x in l]
            return {"n": len(s), "p50": pct(s, 50), "p95": pct(s, 95), "max": max(s) if s else None,
                    "srednia": round(statistics.mean(s), 2) if s else None, "suma": round(sum(s), 1)}
        losowe_s = [x for x in wyn if x["grupa"] == "losowy"]
        sr_los = statistics.mean(x["s"] for x in losowe_s)
        pam = [x["pamiec_mb"] for x in wyn if x["pamiec_mb"]]
        lean = {"wall_s_probki": round(scian, 1), "workers": a.workers,
                "wszystkie": stat(wyn), "najwieksze": stat([x for x in wyn if x["grupa"] == "najwiekszy"]),
                "losowe": stat(losowe_s), "bledy": [x for x in wyn if x["rc"]],
                "pamiec_mb": {"p50": pct(pam, 50), "max": max(pam)} if pam else None,
                "ekstrapolacja": {
                    "akty_z_lean": len(z_lean),
                    "cpu_s_pelny_zbior_srednia_losowych": round(sr_los * PELNY_ZBIOR),
                    "cpu_s_pelny_zbior_mediana_losowych": round(pct([x["s"] for x in losowe_s], 50) * PELNY_ZBIOR),
                    "uwaga": "czas jednego `lake env lean` (z startem i importem Basic); zbior 3688 aktow; "
                             "wall = cpu / liczba rdzeni"},
                "pomiary": wyn}

    for r in wyniki:
        r.pop("lean_plik", None)
    na_dzien = {}
    if a.na_dzien:  # #19: stan aktualnosci tekstow na dzien (bez flagi wyjscie bez zmian)
        ogl = aktualnosc.daty_ogloszen(data)
        uch = aktualnosc.indeks_uchylen(json.loads(p.read_text(encoding="utf-8")) for p in (data / "acts").glob("*/*.json"))
        ocen = {}
        for r in wyniki:
            rok, poz = r["stem"].split("_")
            pm = data / "acts" / rok / f"{poz}.json"
            if pm.is_file():
                ocen[r["stem"]] = aktualnosc.ocena(json.loads(pm.read_text(encoding="utf-8")), "auto", a.na_dzien, ogl, uch)
                r["aktualnosc_na_dzien"] = ocen[r["stem"]]["status"]
                r["obowiazuje_na_dzien"] = ocen[r["stem"]]["obowiazuje_na_dzien"]
        na_dzien = {"na_dzien": a.na_dzien,
                    "aktualnosc_na_dzien": dict(collections.Counter(o["status"] for o in ocen.values())),
                    "nie_obowiazuje_na_dzien": sorted(k for k, o in ocen.items() if o["obowiazuje_na_dzien"] is False)}
    wyjscie = {
        **na_dzien,
        "data_uruchomienia": time.strftime("%Y-%m-%d"), "seed": SEED, "tekstow": len(wyniki),
        "parse_s": {"suma": round(sum(r["parse_s"] for r in wyniki), 1),
                    "p50": pct([r["parse_s"] for r in wyniki], 50), "p95": pct([r["parse_s"] for r in wyniki], 95),
                    "max": max(r["parse_s"] for r in wyniki)},
        "jednostki_suma": sum(r.get("jednostki", 0) for r in wyniki),
        "odeslania_suma": sum(r.get("odeslania", 0) for r in wyniki),
        "wywrotki_parsera": {k: v for k, v in wywrotki.items() if not k.startswith("parser: TIMEOUT")},
        "timeouty": [r["stem"] for r in wyniki if str(r.get("parser_wyjatek", "")).startswith("TIMEOUT")],
        "akty_bez_tekstu": zero,
        "usterki_zrodla_wg_rodzaju": dict(zrodlo),
        "usterki_prawa_wg_rodzaju": dict(prawo),
        "usterki_prawa_top20": [{"stem": r["stem"], "usterki": r["usterki_prawa"],
                                 "odeslania": r["odeslania_ok"] + r["usterki_prawa"]} for r in top20],
        "proba_usterek_prawa": proba_usterek,
        "lean": lean,
        "akty": wyniki,
    }
    (ROOT / "results").mkdir(exist_ok=True)
    nazwa_out = f"diagnostics_{a.na_dzien}.json" if a.na_dzien else "diagnostics.json"  # z data nie nadpisuje kanonicznego
    (ROOT / "results" / nazwa_out).write_text(json.dumps(wyjscie, ensure_ascii=False, indent=1) + "\n",
                                                       encoding="utf-8", newline="\n")
    print("zapisano results/" + nazwa_out)


if __name__ == "__main__":
    main()
