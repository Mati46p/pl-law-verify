"""Kandydaci sprzecznosci miedzy normami typowanymi (Refs #11).

Para norm o tej samej czynnosci i tym samym podmiocie, z modalnosciami (obowiazek, zakaz)
albo (uprawnienie, zakaz), jest kandydatem na sprzecznosc, gdy istnieje swiat (przypisanie
faktow), w ktorym obie normy sie stosuja. Norma `n` stosuje sie, gdy:
  - zachodza wszystkie jej warunki (`brak_X` = fakt X nie zachodzi), oraz
  - nie zachodzi zaden wyjatek: dla kazdej normy `e`, ktora ma `n` w `wyjatki_od`, jej warunki sa niespelnione.
Klasy kandydata (pole `klasa`):
  - sprzecznosc: obie normy stosuja sie naraz, nic ich nie rozdziela;
  - pozorna_lex_specialis: stosuja sie naraz tylko przy pominieciu relacji szczegolna/ogolna. Relacja to pole
    `szczegolna_wobec` albo (gdy pole nie rozstrzyga w zadna strone) regula: warunki A to scisly nadzbior warunkow B
    przy tej samej czynnosci i podmiocie, wtedy A jest szczegolna wobec B;
  - pozorna_wyjatek: konflikt znosi wyjatek zadeklarowany w tekscie (`wyjatki_od`).
Wynik: results/norm_candidates.json, lista {a, b, klasa, model, cytaty, ...}. Zaleznosc: z3-solver.

Uzycie: python tools/z3_check.py [--normy plik_albo_katalog] [--out results/norm_candidates.json] [--out-dir results/z3]
Domyslnie katalog data/norms: wynik per plik (results/z3/<plik>) i lacznie (results/z3/lacznie.json).
"""
import argparse
import json
import os

import z3

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PARY = ({"obowiazek", "zakaz"}, {"uprawnienie", "zakaz"})


def atom(w: str) -> tuple[str, bool]:
    """(nazwa faktu, czy wymagany jako prawdziwy)."""
    return (w[5:], False) if w.startswith("brak_") else (w, True)


def kandydaci(normy: list[dict]) -> list[dict]:
    # normy sporne (rozjazd dwoch niezaleznych lektur, tools/waliduj_normy.py --zgodnosc) nie biora udzialu w Z3
    normy = [n for n in normy if n.get("pewnosc") != "sporna"]
    zmienne: dict[str, z3.BoolRef] = {}

    def v(nazwa: str) -> z3.BoolRef:
        if nazwa not in zmienne:
            zmienne[nazwa] = z3.Bool(nazwa)
        return zmienne[nazwa]

    def warunki(n: dict) -> z3.BoolRef:
        cz = []
        for w in n["warunki"]:
            nazwa, poz = atom(w)
            cz.append(v(nazwa) if poz else z3.Not(v(nazwa)))
        return z3.And(*cz) if cz else z3.BoolVal(True)

    wyjatki_dla: dict[str, list[dict]] = {}
    for e in normy:
        for cel in e["wyjatki_od"]:
            wyjatki_dla.setdefault(cel, []).append(e)

    def stosuje(n: dict, z_wyjatkami: bool = True) -> z3.BoolRef:
        wyl = [z3.Not(warunki(e)) for e in wyjatki_dla.get(n["id"], [])] if z_wyjatkami else []
        return z3.And(warunki(n), *wyl)

    def szczegolna(a: dict, b: dict) -> tuple[dict, dict, str] | None:
        """(norma szczegolna, ogolna, zrodlo) albo None. Pole `szczegolna_wobec` ma pierwszenstwo
        przed regula automatyczna: warunki A to scisly nadzbior warunkow B (ta sama czynnosc i podmiot)."""
        sa, sb = a["id"] in b.get("szczegolna_wobec", []), b["id"] in a.get("szczegolna_wobec", [])
        if sa != sb:
            return (a, b, "pole") if sa else (b, a, "pole")
        if sa and sb:
            return None
        wa, wb = set(a["warunki"]), set(b["warunki"])
        if wa > wb:
            return a, b, "warunki"
        if wb > wa:
            return b, a, "warunki"
        return None

    def rozwiaz(a: dict, b: dict, wyj: bool):
        """Swiat, w ktorym obie normy sie stosuja (wyj=True: z wyjatkami z tekstu), albo None.
        wyj=False: warunki obu norm spelnione i zachodzi jakis wyjatek od nich (swiadek konfliktu,
        ktory wyjatek znosi); modele maja wtedy komplet faktow wyjatkow."""
        o = z3.Optimize()
        wyjatki = [e for n in (a, b) for e in wyjatki_dla.get(n["id"], [])]
        if wyj:
            o.add(stosuje(a, True), stosuje(b, True))
        else:
            o.add(warunki(a), warunki(b))
            if wyjatki:
                o.add(z3.Or(*[warunki(e) for e in wyjatki]))
        uzyte = {atom(w)[0] for n in (a, b) for w in n["warunki"]}
        for e in wyjatki:
            uzyte |= {atom(w)[0] for w in e["warunki"]}
        for x in sorted(uzyte):
            o.add_soft(z3.Not(v(x)))   # model z mozliwie malym zbiorem prawdziwych faktow
        if o.check() != z3.sat:
            return None
        m = o.model()
        return {x: bool(z3.is_true(m.eval(v(x), model_completion=True))) for x in sorted(uzyte)}

    wynik = []
    for i, a in enumerate(normy):
        for b in normy[i + 1:]:
            if a["czynnosc"] != b["czynnosc"] or a["podmiot"] != b["podmiot"]:
                continue
            if {a["modalnosc"], b["modalnosc"]} not in PARY:
                continue
            spec = szczegolna(a, b)
            z_wyj = rozwiaz(a, b, True)
            if z_wyj is not None:
                # norma szczegolna wyklucza ogolna w swoim zakresie, wiec obie naraz sie nie stosuja
                klasa, model = ("pozorna_lex_specialis", z_wyj) if spec else ("sprzecznosc", z_wyj)
            else:
                surowy = rozwiaz(a, b, False)
                if surowy is None:
                    continue   # normy nie stosuja sie nigdy razem
                klasa, model = "pozorna_wyjatek", surowy   # konflikt znosi wyjatek zapisany w tekscie
            rekord = {"a": a["id"], "b": b["id"], "klasa": klasa, "czynnosc": a["czynnosc"], "podmiot": a["podmiot"],
                      "modalnosci": [a["modalnosc"], b["modalnosc"]], "przepisy": [a["przepis"], b["przepis"]],
                      "model": model, "cytaty": [a["cytat"], b["cytat"]]}
            if klasa == "pozorna_lex_specialis":
                rekord["szczegolna"] = spec[0]["id"]
                rekord["ogolna"] = spec[1]["id"]
                rekord["zrodlo_relacji"] = spec[2]
            wynik.append(rekord)
    return wynik


def pliki_norm(sciezka: str) -> list[str]:
    """Plik albo katalog (wszystkie *.json z listami norm; slownik i szkice pomijane)."""
    if os.path.isdir(sciezka):
        return [os.path.join(sciezka, f) for f in sorted(os.listdir(sciezka))
                if f.endswith(".json") and not f.startswith("szkic_") and "slownik" not in f]
    return [sciezka]


def zapisz(sciezka: str, dane) -> None:
    os.makedirs(os.path.dirname(sciezka), exist_ok=True)
    with open(sciezka, "w", encoding="utf-8") as f:
        json.dump(dane, f, ensure_ascii=False, indent=1)
        f.write("\n")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--normy", default=os.path.join(KORZEN, "data", "norms"),
                    help="plik albo katalog z normami (domyslnie katalog data/norms)")
    ap.add_argument("--out", default=os.path.join(KORZEN, "results", "norm_candidates.json"),
                    help="wynik dla jednego pliku; przy katalogu: wynik pliku kc_535_602.json (kontrakt z Lean)")
    ap.add_argument("--out-dir", default=os.path.join(KORZEN, "results", "z3"),
                    help="przy katalogu: wyniki per plik i lacznie.json")
    a = ap.parse_args()
    pliki = pliki_norm(a.normy)
    if len(pliki) == 1 and not os.path.isdir(a.normy):
        normy = json.load(open(pliki[0], encoding="utf-8"))
        w = kandydaci(normy)
        zapisz(a.out, w)
        print(f"normy: {len(normy)}, kandydaci: {len(w)}")
        for k in w:
            print(" ", k["klasa"], k["a"], k["b"], k["czynnosc"])
        return
    wszystkie: list[dict] = []
    for p in pliki:
        normy = json.load(open(p, encoding="utf-8"))
        w = kandydaci(normy)
        nazwa = os.path.basename(p)
        zapisz(os.path.join(a.out_dir, nazwa), w)
        if nazwa == "kc_535_602.json":
            zapisz(a.out, w)
        wszystkie += normy
        print(f"{nazwa}: normy: {len(normy)}, kandydaci: {len(w)}")
        for k in w:
            print(" ", k["klasa"], k["a"], k["b"], k["czynnosc"])
    ids = [n["id"] for n in wszystkie]
    if len(set(ids)) != len(ids):
        raise SystemExit("zduplikowane id norm miedzy plikami")
    w = kandydaci(wszystkie)
    zapisz(os.path.join(a.out_dir, "lacznie.json"), w)
    print(f"lacznie: normy: {len(wszystkie)}, kandydaci: {len(w)}")
    for k in w:
        print(" ", k["klasa"], k["a"], k["b"], k["czynnosc"])


if __name__ == "__main__":
    main()
