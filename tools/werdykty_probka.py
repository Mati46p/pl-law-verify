"""Losowanie warstwowe usterek do werdyktow: results/faults.json -> results/werdykty_probka.json.

Warstwa = pole `rodzaj`. Z kazdej warstwy losujemy `--n` usterek (albo wszystkie, gdy warstwa jest mniejsza),
generatorem `random.Random(seed)` po wczesniejszym posortowaniu populacji (eli, przepis, cytat), wiec wynik jest
powtarzalny. Dla warstw o duzym zageszczeniu w kilku aktach (id_zdublowany, art_bez_numeru) najpierw bierzemy
po jednej usterce z kazdego aktu, dopiero potem uzupelniamy.
Uzycie: python tools/werdykty_probka.py [--seed 20261211] [--out results/werdykty_probka.json]
Werdykty (results/werdykty_usterek.json) wydaje sie czytajac tekst zrodlowy przepisu; ten skrypt tylko wskazuje, co czytac.
"""
import argparse
import collections
import json
import pathlib
import random

ROOT = pathlib.Path(__file__).resolve().parent.parent
SEED = 20261211
KWOTY = {"odeslanie_do_nieistniejacej_jednostki": 30, "odeslanie_do_uchylonego": 30, "id_zdublowany": 15,
         "art_bez_numeru": 15, "brak_tekstu": 10}
JEDEN_Z_AKTU = ("id_zdublowany", "art_bez_numeru")


def losuj(usterki: list[dict], seed: int = SEED, kwoty: dict | None = None) -> list[dict]:
    kwoty = KWOTY if kwoty is None else kwoty
    rng = random.Random(seed)
    wynik = []
    for rodzaj in sorted(kwoty):
        pula = sorted((u for u in usterki if u.get("rodzaj") == rodzaj),
                      key=lambda u: (u.get("eli", ""), u.get("przepis", ""), u.get("cytat", "")))
        rng.shuffle(pula)
        n = kwoty[rodzaj]
        if rodzaj in JEDEN_Z_AKTU:
            widziane, wybrane = set(), []
            for u in pula:
                if u["eli"] not in widziane:
                    widziane.add(u["eli"])
                    wybrane.append(u)
                if len(wybrane) == n:
                    break
            wybrane += [u for u in pula if u not in wybrane][: n - len(wybrane)]
        else:
            wybrane = pula[:n]
        wynik += wybrane
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--faults", default=str(ROOT / "results" / "faults.json"))
    ap.add_argument("--out", default=str(ROOT / "results" / "werdykty_probka.json"))
    ap.add_argument("--seed", type=int, default=SEED)
    a = ap.parse_args()
    with open(a.faults, encoding="utf-8") as f:
        usterki = [u for u in json.load(f) if u.get("kategoria") != "regula"]
    probka = losuj(usterki, a.seed)
    populacja = collections.Counter(u["rodzaj"] for u in usterki)
    wyjscie = {
        "seed": a.seed, "metoda": "warstwy po polu rodzaj, random.Random(seed) po sortowaniu (eli, przepis, cytat)",
        "warstwy": {r: {"populacja": populacja[r], "probka": sum(1 for u in probka if u["rodzaj"] == r)} for r in sorted(KWOTY)},
        "usterki": [{k: u.get(k) for k in ("eli", "przepis", "rodzaj", "kategoria", "twierdzenie", "cytat")} for u in probka],
    }
    with open(a.out, "w", encoding="utf-8", newline="\n") as f:
        json.dump(wyjscie, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"probka: {len(probka)} usterek, seed {a.seed}")


if __name__ == "__main__":
    main()
