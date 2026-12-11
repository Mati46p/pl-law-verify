"""PlLaw/NormsKC.lean z norm typowanych i kandydatow na sprzecznosc (Refs #11).

Uzycie: python tools/gen_norms_lean.py
Wejscie: data/norms/kc_535_602.json, data/norms/slownik.json, results/norm_candidates.json
Wyjscie: PlLaw/NormsKC.lean - definicje norm, lista `normyKC` oraz dla kazdego kandydata N:
  klasa `sprzecznosc`: def swiat_N, theorem konflikt_N i konfliktPelny_N (z wyjatkami i lex specialis) = true;
  klasy pozorne: theorem konfliktSurowy_N (= true) i pozorny_N (konfliktPelny = false, `decide`). Bez `sorry`.
Numeracja: id normy = indeks w pliku; podmioty, czynnosci i fakty = indeks w liscie posortowanej.
"""
import json
import os
import re
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import normy_kodeksy  # noqa: E402


def ident(s: str) -> str:
    # „~N" (kolejna norma przepisu, Refs #57) -> "__N": inaczej kolidowalo z indeksem gornym (kpc-743-1_2 = art. 743 § 1^2)
    return "n_" + re.sub(r"[^0-9A-Za-z]", "_", s.replace("~", "__"))


def atom(w: str) -> tuple[str, bool]:
    return (w[5:], False) if w.startswith("brak_") else (w, True)


# Moduly: (plik norm, plik kandydatow, plik Lean, przestrzen nazw, opis zrodla w naglowku).
MODULY = [
    ("kc_535_602.json", "results/norm_candidates.json", "PlLaw/NormsKC.lean", "PlLaw", "kc_535_602.json"),
    ("kc_ksiega3_umowy.json", "results/z3/kc_ksiega3_umowy.json", "PlLaw/NormsKCUmowy.lean", "PlLaw.UmowyKC",
     "kc_ksiega3_umowy.json"),
]
# piloty poza KC (Refs #41): KP, KPA, KK; opis zrodla w komentarzu bierzemy z rejestru
for _k in normy_kodeksy.KODEKSY:
    _m = normy_kodeksy.modul(_k["modul"])
    MODULY.append((_m.PLIK, f"results/z3/{_m.PLIK}", _k["lean"], _k["przestrzen"], _m.PLIK))
OPISY_MODULOW = {_k["przestrzen"]: _k["nazwa"] for _k in normy_kodeksy.KODEKSY}


def generuj(normy: list[dict], kandydaci: list[dict], przestrzen: str = "PlLaw", zrodlo: str = "kc_535_602.json") -> str:
    # normy sporne sa poza swiatem Z3 (z3_check.kandydaci), wiec i poza modulem Lean
    normy = [n for n in normy if n.get("pewnosc") != "sporna"]
    podmioty = sorted({n["podmiot"] for n in normy})
    czynnosci = sorted({n["czynnosc"] for n in normy})
    fakty = sorted({atom(w)[0] for n in normy for w in n["warunki"]})
    pi = {x: i for i, x in enumerate(podmioty)}
    ci = {x: i for i, x in enumerate(czynnosci)}
    fi = {x: i for i, x in enumerate(fakty)}
    nid = {n["id"]: i for i, n in enumerate(normy)}
    # lex specialis: pole `szczegolna_wobec` plus relacje wykryte regula warunkow (zapisane w kandydatach)
    szcz = {n["id"]: {x for x in n.get("szczegolna_wobec", []) if x in nid} for n in normy}
    for k in kandydaci:
        if k["klasa"] == "pozorna_lex_specialis":
            szcz[k["szczegolna"]].add(k["ogolna"])
    L = ["import PlLaw.Norms", "",
         f"/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/{zrodlo}. Nie edytować ręcznie.", "",
         "Podmioty: " + ", ".join(f"{i}={x}" for x, i in pi.items()), "-/"]
    L += ["", f"namespace {przestrzen}", "", "open Modalnosc", ""]
    for n in normy:
        pos = [fi[atom(w)[0]] for w in n["warunki"] if atom(w)[1]]
        neg = [fi[atom(w)[0]] for w in n["warunki"] if not atom(w)[1]]
        wyj = [nid[x] for x in n["wyjatki_od"] if x in nid]
        L.append(f"/-- {n['przepis']}: {n['czynnosc']} (czynnosc {ci[n['czynnosc']]}) -/")
        L.append(f"def {ident(n['id'])} : Norma :=\n  {{ id := {nid[n['id']]}, podmiot := {pi[n['podmiot']]}, modalnosc := {n['modalnosc']}, "
                 f"czynnosc := {ci[n['czynnosc']]},\n    warunki := {pos}, bez := {neg}, wyjatkiOd := {wyj},"
                 f"\n    szczegolnaWobec := {sorted(nid[x] for x in szcz[n['id']])} }}")
    opis = (f"Wszystkie normy: {OPISY_MODULOW[przestrzen]} (kolejność jak w data/norms/{zrodlo})." if przestrzen in OPISY_MODULOW
            else "Wszystkie normy KC art. 535–602 (kolejność jak w data/norms/kc_535_602.json).")
    L += ["", f"/-- {opis} -/",
          "def normyKC : List Norma :=\n  [" + ",\n   ".join(ident(n["id"]) for n in normy) + "]", ""]
    for k, c in enumerate(kandydaci, 1):
        swiat = [fi[x] for x, val in c["model"].items() if val]
        L.append(f"/-- Świat dla kandydata {k} ({c['klasa']}): {c['a']} vs {c['b']} ({c['czynnosc']}). Prawdziwe fakty: "
                 + ", ".join(x for x, val in c["model"].items() if val) + ". -/")
        L.append(f"def swiat_{k} : List Nat := {swiat}")
        pa, pb = ident(c["a"]), ident(c["b"])
        if c["klasa"] == "sprzecznosc":
            L.append(f"theorem konflikt_{k} : konflikt {pa} {pb} swiat_{k} = true := by decide")
            L.append(f"theorem konfliktPelny_{k} : konfliktPelny normyKC {pa} {pb} swiat_{k} = true := by decide")
        else:   # pozorna: surowy konflikt jest, po uwzglednieniu wyjatku / lex specialis znika
            L.append(f"theorem konfliktSurowy_{k} : konflikt {pa} {pb} swiat_{k} = true := by decide")
            L.append(f"theorem pozorny_{k} : konfliktPelny normyKC {pa} {pb} swiat_{k} = false := by decide")
        L.append("")
    L.append(f"end {przestrzen}")
    return "\n".join(L) + "\n"


def main() -> None:
    for plik_norm, plik_kand, plik_lean, przestrzen, zrodlo in MODULY:
        normy = json.load(open(os.path.join(KORZEN, "data", "norms", plik_norm), encoding="utf-8"))
        kand = json.load(open(os.path.join(KORZEN, *plik_kand.split("/")), encoding="utf-8"))
        kod = generuj(normy, kand, przestrzen, zrodlo)
        with open(os.path.join(KORZEN, *plik_lean.split("/")), "w", encoding="utf-8", newline="\n") as f:
            f.write(kod)
        print(f"{plik_lean}: normy: {len(normy)}, twierdzenia: {len(kand)}")


if __name__ == "__main__":
    main()
