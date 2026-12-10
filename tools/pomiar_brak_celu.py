"""Pomiar odesłań przeniesionych do odeslania_obce z powodem brak_celu:* (Refs #24).

Uzycie: python tools/pomiar_brak_celu.py [--limit N] [--samples-only] [--procesy 8] [--limit-s 120]
        python tools/pomiar_brak_celu.py --probka N --seed S   (losowanie z results/brak_celu.json)
Wynik: results/brak_celu.json = lista {akt, jednostka, cel, powod, tekst<=400}; z --probka: results/brak_celu_probka.json.
Zbior jak build_all (samples + data/html, TJ ma pierwszenstwo); kazdy akt w osobnym procesie z limitem czasu.
Nie zmienia parsera.
"""
import argparse
import collections
import concurrent.futures as cf
import json
import os
import pathlib
import random
import subprocess
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import build_all  # noqa: E402

ROOT = build_all.ROOT
WYNIK = ROOT / "results" / "brak_celu.json"
PROBKA = ROOT / "results" / "brak_celu_probka.json"


def zbierz(sciezka: str) -> list[dict]:
    """Odeslania brak_celu:* jednego aktu."""
    from parse_act import parsuj
    stem = pathlib.Path(sciezka).stem
    w = parsuj(sciezka)
    tekst = {j["id"]: j.get("tekst", "") for j in w["jednostki"]}
    wynik = []
    for o in w["odeslania_obce"]:
        if not str(o.get("powod", "")).startswith("brak_celu:"):
            continue
        t = tekst.get(o["z"]) or o.get("tekst", "")
        wynik.append({"akt": stem, "jednostka": o["z"], "cel": o.get("tekst", ""), "powod": o["powod"],
                      "tekst": " ".join(t.split())[:400]})
    return wynik


def licz(lista: list[dict]) -> dict:
    return dict(sorted(collections.Counter(x["powod"] for x in lista).items()))


def probka(lista: list[dict], n: int, seed: int) -> list[dict]:
    """Warstwy po powod, proporcjonalnie do liczebnosci, min 3 na powod (lub cala warstwa, gdy mniejsza)."""
    rng = random.Random(seed)
    warstwy: dict[str, list[dict]] = collections.defaultdict(list)
    for x in lista:
        warstwy[x["powod"]].append(x)
    wyb = []
    for p in sorted(warstwy):
        w = warstwy[p]
        k = min(len(w), max(3, round(n * len(w) / len(lista))))
        wyb += rng.sample(w, k)
    return sorted(wyb, key=lambda x: (x["powod"], build_all.klucz(x["akt"]), x["jednostka"]))


def zapisz(sciezka: pathlib.Path, dane: list[dict]) -> None:
    sciezka.parent.mkdir(exist_ok=True)
    sciezka.write_text(json.dumps(dane, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--jeden", metavar="HTML", help="tryb wewnetrzny: jeden akt -> JSON na stdout")
    ap.add_argument("--limit", type=int, help="oprocz samples: tylko tyle pierwszych aktow z data/html")
    ap.add_argument("--samples-only", action="store_true")
    ap.add_argument("--limit-s", type=int, default=120, help="limit czasu na akt (s)")
    ap.add_argument("--procesy", type=int, default=8)
    ap.add_argument("--probka", type=int, metavar="N")
    ap.add_argument("--seed", type=int, default=24)
    a = ap.parse_args()
    if a.jeden:
        print(json.dumps(zbierz(a.jeden), ensure_ascii=False))
        return
    if a.probka:
        lista = json.loads(WYNIK.read_text(encoding="utf-8"))
        wyb = probka(lista, a.probka, a.seed)
        zapisz(PROBKA, wyb)
        print(f"probka: {len(wyb)} z {len(lista)} (seed {a.seed}); per powod: {licz(wyb)}")
        return
    html = build_all.znajdz_html()
    tj = build_all.znajdz_tj()
    if a.samples_only:
        html = {k: v for k, v in html.items() if v.parent.name == "samples"}
    if a.limit is not None:
        dane = sorted((k for k, v in html.items() if v.parent.name != "samples"), key=build_all.klucz)[: a.limit]
        html = {k: v for k, v in html.items() if v.parent.name == "samples" or k in dane}
    if not html:
        sys.exit("Brak plikow HTML (samples/ ani data/html/)")
    pliki = [(k, tj.get(k) or html[k]) for k in sorted(html, key=build_all.klucz)]
    bledy = []

    def jeden(kp):
        try:
            c = subprocess.run([sys.executable, __file__, "--jeden", str(kp[1])], capture_output=True,
                               text=True, encoding="utf-8", timeout=a.limit_s,
                               env={**os.environ, "PYTHONUTF8": "1"})  # stdout dziecka w UTF-8, nie cp1250
            return json.loads(c.stdout)
        except Exception as e:  # noqa: BLE001  (timeout, wywrotka parsera)
            bledy.append(f"{kp[0]}: {type(e).__name__}")
            return []

    with cf.ThreadPoolExecutor(max_workers=a.procesy) as ex:
        wyniki = list(ex.map(jeden, pliki))
    lista = [x for r in wyniki for x in r]
    zapisz(WYNIK, lista)
    print(f"akty: {len(pliki)}, odeslan brak_celu: {len(lista)}, bledy/timeouty: {len(bledy)} {bledy[:10]}")
    for p, n in licz(lista).items():
        print(f"  {p}: {n}")
    print("2008_1570:", sum(1 for x in lista if x["akt"] == "2008_1570"), "odeslan")


if __name__ == "__main__":
    main()
