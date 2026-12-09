"""PlLaw/NormsKC.lean z norm typowanych i kandydatow na sprzecznosc (Refs #11).

Uzycie: python tools/gen_norms_lean.py
Wejscie: data/norms/kc_535_602.json, data/norms/slownik.json, results/norm_candidates.json
Wyjscie: PlLaw/NormsKC.lean - definicje norm, lista `normyKC` oraz dla kazdego kandydata N:
  def swiat_N, theorem konflikt_N (konflikt n_a n_b swiat_N = true := by decide)
  i theorem konfliktPelny_N (z uwzglednieniem wyjatkow). Bez `sorry`.
Numeracja: id normy = indeks w pliku; podmioty, czynnosci i fakty = indeks w liscie posortowanej.
"""
import json
import os
import re

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))


def ident(s: str) -> str:
    return "n_" + re.sub(r"[^0-9A-Za-z]", "_", s)


def atom(w: str) -> tuple[str, bool]:
    return (w[5:], False) if w.startswith("brak_") else (w, True)


def generuj(normy: list[dict], kandydaci: list[dict]) -> str:
    podmioty = sorted({n["podmiot"] for n in normy})
    czynnosci = sorted({n["czynnosc"] for n in normy})
    fakty = sorted({atom(w)[0] for n in normy for w in n["warunki"]})
    pi = {x: i for i, x in enumerate(podmioty)}
    ci = {x: i for i, x in enumerate(czynnosci)}
    fi = {x: i for i, x in enumerate(fakty)}
    nid = {n["id"]: i for i, n in enumerate(normy)}
    L = ["import PlLaw.Norms", "",
         "/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kc_535_602.json. Nie edytować ręcznie.", "",
         "Podmioty: " + ", ".join(f"{i}={x}" for x, i in pi.items()), "-/"]
    L += ["", "namespace PlLaw", "", "open Modalnosc", ""]
    for n in normy:
        pos = [fi[atom(w)[0]] for w in n["warunki"] if atom(w)[1]]
        neg = [fi[atom(w)[0]] for w in n["warunki"] if not atom(w)[1]]
        wyj = [nid[x] for x in n["wyjatki_od"]]
        L.append(f"/-- {n['przepis']}: {n['czynnosc']} (czynnosc {ci[n['czynnosc']]}) -/")
        L.append(f"def {ident(n['id'])} : Norma :=\n  {{ id := {nid[n['id']]}, podmiot := {pi[n['podmiot']]}, modalnosc := {n['modalnosc']}, "
                 f"czynnosc := {ci[n['czynnosc']]},\n    warunki := {pos}, bez := {neg}, wyjatkiOd := {wyj} }}")
    L += ["", "/-- Wszystkie normy KC art. 535–602 (kolejność jak w data/norms/kc_535_602.json). -/",
          "def normyKC : List Norma :=\n  [" + ",\n   ".join(ident(n["id"]) for n in normy) + "]", ""]
    for k, c in enumerate(kandydaci, 1):
        swiat = [fi[x] for x, val in c["model"].items() if val]
        L.append(f"/-- Świat dla kandydata {k}: {c['a']} vs {c['b']} ({c['czynnosc']}). Prawdziwe fakty: "
                 + ", ".join(x for x, val in c["model"].items() if val) + ". -/")
        L.append(f"def swiat_{k} : List Nat := {swiat}")
        L.append(f"theorem konflikt_{k} : konflikt {ident(c['a'])} {ident(c['b'])} swiat_{k} = true := by decide")
        L.append(f"theorem konfliktPelny_{k} : konfliktPelny normyKC {ident(c['a'])} {ident(c['b'])} swiat_{k} = true := by decide")
        L.append("")
    L.append("end PlLaw")
    return "\n".join(L) + "\n"


def main() -> None:
    d = os.path.join(KORZEN, "data", "norms")
    normy = json.load(open(os.path.join(d, "kc_535_602.json"), encoding="utf-8"))
    kand = json.load(open(os.path.join(KORZEN, "results", "norm_candidates.json"), encoding="utf-8"))
    kod = generuj(normy, kand)
    with open(os.path.join(KORZEN, "PlLaw", "NormsKC.lean"), "w", encoding="utf-8", newline="\n") as f:
        f.write(kod)
    print(f"normy: {len(normy)}, twierdzenia: {len(kand)}")


if __name__ == "__main__":
    main()
