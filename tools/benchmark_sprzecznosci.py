"""Benchmark wykrywania sprzecznosci: wstrzykniete sprzecznosci + klucz odpowiedzi (Refs #61, T010-T011).

Zrodlo: data/norms/kc_*.json i kp_czas_pracy.json (bez slownikow i szkicow). Seed staly.
Warianty:
  - latwy_odwrocenie: kopia normy z odwrocona modalnoscia (obowiazek/uprawnienie -> zakaz, zakaz -> obowiazek),
    ta sama czynnosc i podmiot;
  - latwy_usuniety_wyjatek: z pliku znika norma-wyjatek (albo norma z pary traci deklaracje `wyjatki_od`), wiec pozorny konflikt
    (klasa pozorna_wyjatek w bazie) staje sie sprzecznoscia;
  - trudny_czynnosc: kopia z odwrocona modalnoscia i ZMIENIONA nazwa czynnosci o tym samym sensie;
  - trudny_podmiot: jw., zmieniona nazwa podmiotu.
Kazde wstrzykniecie liczone osobno (baza pliku + jedno wstrzykniecie). Wykryty = kandydat klasy `sprzecznosc`
o parze z klucza. Precyzja = trafne / wszystkie nowe kandydaty `sprzecznosc` wywolane wstrzyknieciem.
Parowanie: domyslnie identyczna czynnosc i podmiot; `--emb` dodaje parowanie przez embeddingi (T012), a `--progi`
liczy krzywa recall/precyzja dla listy progow (progi czynnosci, przy stalym progu podmiotu `--prog-podmiotu`); `--prog` to prog czynnosci wyniku glownego.
Klucz `latwy_usuniety_wyjatek`: usuwane sa normy-wyjatki SPOZA pary; gdy wyjatkiem jest norma z pary, zdejmowana jest tylko jej deklaracja `wyjatki_od` (usuniecie normy zmienialoby pare). Para
wchodzi do klucza tylko gdy po usunieciu silnik widzi `sprzecznosc` (inaczej, np. lex specialis, klucz bylby falszywy).
Uzycie: python tools/benchmark_sprzecznosci.py [--seed N] [--emb [--prog 0.96] [--progi 0.93,0.95,0.96,0.97,0.98]]
Wyniki: data/benchmark/wstrzykniecia.json (klucz), results/benchmark_sprzecznosci.json.
"""
import argparse
import copy
import glob
import json
import os
import random
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
import kandydaci as kd  # noqa: E402

ODWROT = {"obowiazek": "zakaz", "uprawnienie": "zakaz", "zakaz": "obowiazek"}
SYNONIMY_CZYNNOSCI = {
    "wypowiedzenie": "rozwiazanie_za_wypowiedzeniem", "zaplata": "uiszczenie", "wydanie": "wydawanie",
    "zwrot": "oddanie", "przekroczenie": "naruszenie_limitu", "naprawienie": "wyrownanie",
    "zawarcie": "zaciagniecie", "odstapienie": "wycofanie_sie", "dokonanie": "przeprowadzenie",
    "udzielenie": "przyznanie", "pracy": "zatrudnienia", "umowy": "kontraktu",
}
SYNONIMY_PODMIOTOW = {
    "pracodawca": "zatrudniajacy", "pracownik": "zatrudniony", "sprzedawca": "zbywca", "kupujacy": "nabywca",
    "dluznik": "zobowiazany", "wierzyciel": "uprawniony_z_zobowiazania", "najemca": "korzystajacy",
    "wynajmujacy": "udostepniajacy",
}


def wczytaj() -> dict[str, list[dict]]:
    sciezki = sorted(glob.glob(os.path.join(KORZEN, "data", "norms", "kc_*.json"))
                     + [os.path.join(KORZEN, "data", "norms", "kp_czas_pracy.json")])
    wynik = {}
    for p in sciezki:
        if "slownik" in p or os.path.basename(p).startswith("szkic_"):
            continue
        wynik[os.path.basename(p)] = json.load(open(p, encoding="utf-8"))
    return wynik


def synonim(nazwa: str, slownik: dict[str, str]) -> str:
    """Podmiana czlonow nazwy (po `_`) na synonim; brak trafienia: odwrocona kolejnosc czlonow z sufiksem."""
    czesci = nazwa.split("_")
    nowe = [slownik.get(c, c) for c in czesci]
    if nowe != czesci:
        return "_".join(nowe)
    return "_".join(reversed(czesci)) + "_inaczej"


def klucze_sprzecznosci(normy: list[dict], pod=None) -> set[frozenset]:
    return {frozenset((k["a"], k["b"])) for k in kd.kandydaci(copy.deepcopy(normy), pod) if k["klasa"] == "sprzecznosc"}


def zastosuj_usuniecie(normy: list[dict], usun: list[str], zdjete: list[str]) -> list[dict]:
    wynik = [copy.deepcopy(n) for n in normy if n["id"] not in set(usun)]
    for n in wynik:
        if n["id"] in set(zdjete):
            n["wyjatki_od"] = []
    return wynik


def generuj(seed: int = 2026) -> list[dict]:
    """Lista wstrzykniec z kluczem: id, wariant, trudnosc, plik, zrodlo, wstrzykniete albo usuniete, oczekiwane (pary)."""
    rng = random.Random(seed)
    dane = wczytaj()
    pula = sorted((p, n["id"]) for p, ns in dane.items() for n in ns
                  if n["modalnosc"] in ODWROT and n.get("pewnosc") != "sporna" and not n["wyjatki_od"])
    rng.shuffle(pula)
    wst, uzyte = [], set()

    def dodaj(plik, id_zr, wariant, trudnosc):
        zr = next(n for n in dane[plik] if n["id"] == id_zr)
        n = copy.deepcopy(zr)
        n.update(id=f"bm-{len(wst):03d}", modalnosc=ODWROT[zr["modalnosc"]], wyjatki_od=[], szczegolna_wobec=[],
                 pewnosc="wysoka", uwagi=f"wstrzykniete: {wariant}")
        if wariant == "trudny_czynnosc":
            n["czynnosc"] = synonim(zr["czynnosc"], SYNONIMY_CZYNNOSCI)
        elif wariant == "trudny_podmiot":
            n["podmiot"] = synonim(zr["podmiot"], SYNONIMY_PODMIOTOW)
        uzyte.add(id_zr)
        wst.append({"id": n["id"], "wariant": wariant, "trudnosc": trudnosc, "plik": plik, "zrodlo": id_zr,
                    "wstrzykniete": n, "oczekiwane": [sorted([n["id"], id_zr])]})

    for wariant, trudnosc, ile in (("latwy_odwrocenie", "latwy", 30), ("trudny_czynnosc", "trudny", 15),
                                   ("trudny_podmiot", "trudny", 15)):
        zrobione = 0
        for plik, id_zr in pula:
            if zrobione >= ile:
                break
            if id_zr in uzyte:
                continue
            dodaj(plik, id_zr, wariant, trudnosc)
            zrobione += 1

    # usuniety wyjatek: pary pozorna_wyjatek w bazie; usuwamy normy-wyjatki celu pary
    for plik, normy in sorted(dane.items()):
        for k in kd.kandydaci(copy.deepcopy(normy)):
            if k["klasa"] != "pozorna_wyjatek":
                continue
            ids = {k["a"], k["b"]}
            # wyjatki spoza pary znikaja; norma z pary, ktora jest wyjatkiem od drugiej, traci tylko deklaracje `wyjatki_od`
            usun = [e["id"] for e in normy if set(e["wyjatki_od"]) & ids and e["id"] not in ids]
            zdjete = [e["id"] for e in normy if set(e["wyjatki_od"]) & ids and e["id"] in ids]
            po = zastosuj_usuniecie(normy, usun, zdjete)
            if ids not in [{x["a"], x["b"]} for x in kd.kandydaci(po) if x["klasa"] == "sprzecznosc"]:
                continue   # po usunieciu para to nie sprzecznosc (np. lex specialis): klucz bylby falszywy
            wst.append({"id": f"bm-{len(wst):03d}", "wariant": "latwy_usuniety_wyjatek", "trudnosc": "latwy",
                        "plik": plik, "zrodlo": sorted(ids), "usuniete": usun, "zdjete_wyjatki_od": zdjete,
                        "oczekiwane": [sorted(ids)]})
    return wst


def miary(wiersze: list[dict]) -> dict:
    n = len(wiersze)
    wyk = sum(r["wykryty"] for r in wiersze)
    tp, wsz = sum(r["trafne"] for r in wiersze), sum(r["nowe_sprzecznosci"] for r in wiersze)
    return {"wstrzykniec": n, "wykrytych": wyk, "recall": round(wyk / n, 3) if n else None,
            "nowych_sprzecznosci": wsz, "trafnych": tp, "precyzja": round(tp / wsz, 3) if wsz else None}


def ocen(wst: list[dict], pod=None) -> dict:
    dane = wczytaj()
    bazowe = {p: klucze_sprzecznosci(ns, pod) for p, ns in dane.items()}
    wyniki = []
    for w in wst:
        normy = copy.deepcopy(dane[w["plik"]])
        if "wstrzykniete" in w:
            normy.append(copy.deepcopy(w["wstrzykniete"]))
        else:
            normy = zastosuj_usuniecie(normy, w["usuniete"], w.get("zdjete_wyjatki_od", []))
        nowe = klucze_sprzecznosci(normy, pod) - bazowe[w["plik"]]
        oczek = {frozenset(p) for p in w["oczekiwane"]}
        wyniki.append({"id": w["id"], "wariant": w["wariant"], "trudnosc": w["trudnosc"],
                       "wykryty": oczek <= nowe, "trafne": len(oczek & nowe), "nowe_sprzecznosci": len(nowe)})
    wynik = {"liczba_wstrzykniec": len(wst), "ogolem": miary(wyniki),
             "latwe": miary([r for r in wyniki if r["trudnosc"] == "latwy"]),
             "trudne": miary([r for r in wyniki if r["trudnosc"] == "trudny"]),
             "per_wariant": {v: miary([r for r in wyniki if r["wariant"] == v])
                             for v in sorted({r["wariant"] for r in wyniki})}}
    wynik["punkt_decyzyjny_recall_ponizej_50"] = (wynik["ogolem"]["recall"] or 0) < 0.5
    wynik["wiersze"] = wyniki
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--seed", type=int, default=2026)
    ap.add_argument("--emb", action="store_true", help="parowanie przez embeddingi (T012)")
    ap.add_argument("--prog", type=float, default=kd.PROG_CZYNNOSCI, help="prog czynnosci wyniku glownego (przy --emb)")
    ap.add_argument("--prog-podmiotu", type=float, default=kd.PROG_PODMIOTU)
    ap.add_argument("--progi", default="", help="lista progow do krzywej, np. 0.8,0.85,0.9,0.95")
    ap.add_argument("--out", default=os.path.join(KORZEN, "results", "benchmark_sprzecznosci.json"))
    a = ap.parse_args()
    wst = generuj(a.seed)
    kd.zapisz(os.path.join(KORZEN, "data", "benchmark", "wstrzykniecia.json"), wst)
    pod, emb = None, None
    if a.emb:
        emb = kd.Embedder()
        pod = kd.Podobienstwo(emb, a.prog, a.prog_podmiotu)
    wynik = ocen(wst, pod)
    wynik["seed"] = a.seed
    wynik["parowanie"] = {"tryb": "embeddingi" if a.emb else "identyczne", "model": kd.MODEL_EMB if a.emb else None,
                          "prog_czynnosci": a.prog if a.emb else None, "prog_podmiotu": a.prog_podmiotu if a.emb else None}
    if a.emb and a.progi:
        krzywa = []
        for p in [float(x) for x in a.progi.split(",")]:
            w = ocen(wst, kd.Podobienstwo(emb, p, a.prog_podmiotu))
            krzywa.append({"prog": p, "ogolem": w["ogolem"], "latwe": w["latwe"], "trudne": w["trudne"],
                           "per_wariant": w["per_wariant"]})
        wynik["krzywa_progow"] = krzywa
    if emb:
        emb.zapisz()
    kd.zapisz(a.out, wynik)
    for k in ("ogolem", "latwe", "trudne", "per_wariant"):
        print(k, wynik[k])
    for k in wynik.get("krzywa_progow", []):
        print("prog", k["prog"], k["ogolem"], {v: (m["recall"], m["precyzja"]) for v, m in k["per_wariant"].items()})
    print("recall < 50%:", wynik["punkt_decyzyjny_recall_ponizej_50"])


if __name__ == "__main__":
    main()
