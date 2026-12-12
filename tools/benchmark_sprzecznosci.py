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
Parowanie: domyslnie identyczna czynnosc i podmiot; `--emb` dodaje parowanie przez embeddingi (T012).
Klucz `latwy_usuniety_wyjatek`: usuwane sa normy-wyjatki SPOZA pary; gdy wyjatkiem jest norma z pary, zdejmowana jest tylko jej deklaracja `wyjatki_od` (usuniecie normy zmienialoby pare). Para
wchodzi do klucza tylko gdy po usunieciu silnik widzi `sprzecznosc` (inaczej, np. lex specialis, klucz bylby falszywy).
Podzial (Refs #61, review): wstrzykniecia i pary synonimow (SYNONIMY_*) dzielone 50/50 stalym seedem na trening i test;
zrodla norm i pary synonimow nie wystepuja w obu. Progi (siatka czynnosc x podmiot) wybierane wg F1 TYLKO na treningu,
recall/precyzja raportowane na ttescie (zbior odlozony).
Uzycie: python tools/benchmark_sprzecznosci.py [--seed N] [--emb [--prog X --prog-podmiotu Y] [--progi ... --progi-podmiotu ...]]
Wyniki: data/benchmark/wstrzykniecia.json (klucz), results/benchmark_sprzecznosci.json.
"""
import argparse
import copy
import glob
import hashlib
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


def podzial_synonimow(seed: int) -> dict[str, tuple[dict, dict]]:
    """Podzial par synonimow 50/50 (staly seed): {podzial: (slownik_czynnosci, slownik_podmiotow)}.
    Para synonimow trafia do dokladnie jednego podzialu, wiec progi stroione na treningu nie widza synonimow testu."""
    pary = sorted([("c", k) for k in SYNONIMY_CZYNNOSCI] + [("p", k) for k in SYNONIMY_PODMIOTOW])
    random.Random(seed).shuffle(pary)
    polowa = len(pary) // 2
    wynik = {}
    for nazwa, czesc in (("trening", pary[:polowa]), ("test", pary[polowa:])):
        wynik[nazwa] = ({k: SYNONIMY_CZYNNOSCI[k] for t, k in czesc if t == "c"},
                        {k: SYNONIMY_PODMIOTOW[k] for t, k in czesc if t == "p"})
    return wynik


def podzial_normy(klucz: str, seed: int) -> str:
    """Stabilny podzial 50/50 po kluczu (id normy albo pary), niezalezny od kolejnosci."""
    h = hashlib.sha256(f"{seed}:{klucz}".encode()).digest()[0]
    return "trening" if h % 2 == 0 else "test"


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
    syn = podzial_synonimow(seed)

    def dodaj(plik, id_zr, wariant, trudnosc, podzial):
        zr = next(n for n in dane[plik] if n["id"] == id_zr)
        n = copy.deepcopy(zr)
        n.update(id=f"bm-{len(wst):03d}", modalnosc=ODWROT[zr["modalnosc"]], wyjatki_od=[], szczegolna_wobec=[],
                 pewnosc="wysoka", uwagi=f"wstrzykniete: {wariant}")
        if wariant == "trudny_czynnosc":
            n["czynnosc"] = synonim(zr["czynnosc"], syn[podzial][0])
        elif wariant == "trudny_podmiot":
            n["podmiot"] = synonim(zr["podmiot"], syn[podzial][1])
        uzyte.add(id_zr)
        wst.append({"id": n["id"], "wariant": wariant, "trudnosc": trudnosc, "podzial": podzial, "plik": plik, "zrodlo": id_zr,
                    "wstrzykniete": n, "oczekiwane": [sorted([n["id"], id_zr])]})

    # po 50% kazdego wariantu na podzial; zrodlo normy przypisane do podzialu stabilnie (hash), bez wspolnych zrodel
    for wariant, trudnosc, ile in (("latwy_odwrocenie", "latwy", 15), ("trudny_czynnosc", "trudny", 8),
                                   ("trudny_podmiot", "trudny", 8)):
        for podzial in ("trening", "test"):
            zrobione = 0
            for plik, id_zr in pula:
                if zrobione >= ile:
                    break
                if id_zr in uzyte or podzial_normy(f"{plik}:{id_zr}", seed) != podzial:
                    continue
                dodaj(plik, id_zr, wariant, trudnosc, podzial)
                zrobione += 1

    przydzial: dict = {}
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
            # pary dzielace norme trafiaja do tego samego podzialu (zadna norma nie jest w obu)
            pod_wyj = next((przydzial[(plik, i)] for i in sorted(ids) if (plik, i) in przydzial),
                           podzial_normy(f"{plik}:{'+'.join(sorted(ids))}", seed))
            przydzial.update({(plik, i): pod_wyj for i in ids})
            wst.append({"id": f"bm-{len(wst):03d}", "wariant": "latwy_usuniety_wyjatek", "trudnosc": "latwy",
                        "podzial": pod_wyj, "plik": plik, "zrodlo": sorted(ids), "usuniete": usun, "zdjete_wyjatki_od": zdjete,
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


def f1(m: dict) -> float:
    r, p = m["recall"] or 0.0, m["precyzja"] or 0.0
    return 2 * r * p / (r + p) if r + p else 0.0


def wybierz_progi(trening: list[dict], emb, progi_c: list[float], progi_p: list[float]) -> tuple[tuple[float, float], list[dict]]:
    """Siatka progow oceniana WYLACZNIE na treningu; wybor: max F1 (remis: wyzsze progi). Test tu nie wchodzi."""
    siatka = []
    for pc in progi_c:
        for pp in progi_p:
            w = ocen(trening, kd.Podobienstwo(emb, pc, pp))
            siatka.append({"prog_czynnosci": pc, "prog_podmiotu": pp, "f1": round(f1(w["ogolem"]), 4),
                           "ogolem": w["ogolem"], "latwe": w["latwe"], "trudne": w["trudne"], "per_wariant": w["per_wariant"]})
    najlepszy = max(siatka, key=lambda r: (r["f1"], r["prog_czynnosci"], r["prog_podmiotu"]))
    return (najlepszy["prog_czynnosci"], najlepszy["prog_podmiotu"]), siatka


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--seed", type=int, default=2026)
    ap.add_argument("--emb", action="store_true", help="parowanie przez embeddingi (T012)")
    ap.add_argument("--prog", type=float, default=None, help="reczny prog czynnosci (domyslnie: wybor na treningu)")
    ap.add_argument("--prog-podmiotu", type=float, default=None)
    ap.add_argument("--progi", default="0.93,0.95,0.96,0.97,0.98", help="siatka progow czynnosci (trening)")
    ap.add_argument("--progi-podmiotu", default="0.80,0.85,0.88,0.90", help="siatka progow podmiotu (trening)")
    ap.add_argument("--out", default=os.path.join(KORZEN, "results", "benchmark_sprzecznosci.json"))
    a = ap.parse_args()
    wst = generuj(a.seed)
    kd.zapisz(os.path.join(KORZEN, "data", "benchmark", "wstrzykniecia.json"), wst)
    trening = [w for w in wst if w["podzial"] == "trening"]
    test = [w for w in wst if w["podzial"] == "test"]
    pod, emb, siatka = None, None, None
    prog_c, prog_p = a.prog, a.prog_podmiotu
    if a.emb:
        emb = kd.Embedder()
        if prog_c is None or prog_p is None:
            (pc, pp), siatka = wybierz_progi(trening, emb, [float(x) for x in a.progi.split(",")],
                                             [float(x) for x in a.progi_podmiotu.split(",")])
            prog_c = pc if prog_c is None else prog_c
            prog_p = pp if prog_p is None else prog_p
        pod = kd.Podobienstwo(emb, prog_c, prog_p)
    wynik = ocen(test, pod)   # wynik glowny: ZBIOR ODLOZONY (test)
    wynik["seed"] = a.seed
    wynik["zbior"] = "test (odlozony; progi dobrane wylacznie na treningu)"
    wynik["wstrzykniec_trening"], wynik["wstrzykniec_test"] = len(trening), len(test)
    wynik["trening_ogolem"] = ocen(trening, pod)["ogolem"]
    wynik["parowanie"] = {"tryb": "embeddingi" if a.emb else "identyczne", "model": kd.MODEL_EMB if a.emb else None,
                          "prog_czynnosci": prog_c, "prog_podmiotu": prog_p}
    if siatka:
        wynik["siatka_progow_trening"] = siatka
    if emb:
        emb.zapisz()
    kd.zapisz(a.out, wynik)
    for k in ("ogolem", "latwe", "trudne", "per_wariant"):
        print("test", k, wynik[k])
    print("trening", wynik["trening_ogolem"], "progi", prog_c, prog_p)
    for k in siatka or []:
        print("trening prog", k["prog_czynnosci"], k["prog_podmiotu"], "F1", k["f1"], k["ogolem"]["recall"], k["ogolem"]["precyzja"])
    print("recall < 50%:", wynik["punkt_decyzyjny_recall_ponizej_50"])


if __name__ == "__main__":
    main()
