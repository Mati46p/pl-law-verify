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
Wynik: results/norm_candidates.json, lista {a, b, klasa, model, cytaty, ...}. Czysty Python, bez solvera.

Parowanie (T012): domyslnie czynnosc i podmiot musza byc identyczne. Z `--emb` (lub obiektem `Podobienstwo`)
para jest tez kandydatem, gdy podobienstwo kosinusowe embeddingow nazw czynnosci (podkreslenia -> spacje) >= prog_czynnosci
i podmiotu >= prog_podmiotu (identyczny podmiot ma 1.0). Model: sentence-transformers, lokalny, cache w data/cache/.
Uzycie: python tools/kandydaci.py [--normy plik_albo_katalog] [--out results/norm_candidates.json] [--out-dir results/z3]
        [--emb [--prog-czynnosci 0.96 --prog-podmiotu 0.90]]
Domyslnie katalog data/norms: wynik per plik (results/z3/<plik>) i lacznie (results/z3/lacznie.json).
"""
import argparse
import hashlib
import json
import os

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
PARY = ({"obowiazek", "zakaz"}, {"uprawnienie", "zakaz"})


MODEL_EMB = "intfloat/multilingual-e5-small"
PROG_CZYNNOSCI = 0.96   # dobrane na benchmarku (plan.md, T012), nie pod pojedyncze przypadki
PROG_PODMIOTU = 0.90


def _tekst(nazwa: str) -> str:
    return nazwa.replace("_", " ")


class Embedder:
    """Embeddingi nazw (model sentence-transformers ladowany leniwie, cache na dysku: data/cache/emb_<model>.json).
    Prefiks `query: ` wymagany przez rodzine e5."""

    def __init__(self, model: str = MODEL_EMB, cache_dir: str | None = None):
        self.model_nazwa, self._model = model, None
        d = cache_dir or os.path.join(KORZEN, "data", "cache")
        self.cache_plik = os.path.join(d, "emb_" + hashlib.md5(model.encode()).hexdigest()[:8] + ".json")
        self.cache: dict[str, list[float]] = {}
        if os.path.exists(self.cache_plik):
            self.cache = json.load(open(self.cache_plik, encoding="utf-8"))
        self._brudny = False

    def __call__(self, teksty: list[str]):
        import numpy as np
        brak = sorted({t for t in teksty if t not in self.cache})
        if brak:
            if self._model is None:
                from sentence_transformers import SentenceTransformer
                self._model = SentenceTransformer(self.model_nazwa, device="cpu")
            wek = self._model.encode(["query: " + t for t in brak], normalize_embeddings=True, batch_size=64)
            for t, v in zip(brak, wek):
                self.cache[t] = [round(float(x), 6) for x in v]
            self._brudny = True
        return np.array([self.cache[t] for t in teksty], dtype="float32")

    def zapisz(self) -> None:
        if self._brudny:
            os.makedirs(os.path.dirname(self.cache_plik), exist_ok=True)
            with open(self.cache_plik, "w", encoding="utf-8") as f:
                json.dump(self.cache, f)
            self._brudny = False


class Podobienstwo:
    """Podobienstwo kosinusowe nazw czynnosci i podmiotow. `embed`: list[str] -> macierz (n, d) znormalizowana
    (w testach sztuczne wektory)."""

    def __init__(self, embed, prog_czynnosci: float = PROG_CZYNNOSCI, prog_podmiotu: float = PROG_PODMIOTU):
        self.embed, self.prog_czynnosci, self.prog_podmiotu = embed, prog_czynnosci, prog_podmiotu

    def _macierz(self, nazwy: list[str]):
        import numpy as np
        unik = sorted(set(nazwy))
        idx = {n: i for i, n in enumerate(unik)}
        v = np.asarray(self.embed([_tekst(n) for n in unik]), dtype="float32")
        s = v @ v.T
        return s, idx

    def pary(self, normy: list[dict]) -> dict[tuple[int, int], float]:
        """{(i, j): podobienstwo czynnosci} dla i<j, gdzie czynnosc >= prog i podmiot >= prog (albo identyczne)."""
        import numpy as np
        sc, ic = self._macierz([n["czynnosc"] for n in normy])
        sp, ip = self._macierz([n["podmiot"] for n in normy])
        c = np.array([ic[n["czynnosc"]] for n in normy])
        p = np.array([ip[n["podmiot"]] for n in normy])
        sim_c, sim_p = sc[np.ix_(c, c)], sp[np.ix_(p, p)]
        ok = (sim_c >= self.prog_czynnosci) & (sim_p >= self.prog_podmiotu)
        # identyczne nazwy zawsze sparowane, niezaleznie od zaokraglen floatow
        ok |= (c[:, None] == c[None, :]) & (p[:, None] == p[None, :])
        # identycznosc jednej nazwy przy drugiej podobnej: sim identycznych = 1 (>= kazdy prog <= 1)
        ii, jj = np.where(np.triu(ok, 1))
        return {(int(i), int(j)): float(sim_c[i, j]) for i, j in zip(ii, jj)}


def atom(w: str) -> tuple[str, bool]:
    """(nazwa faktu, czy wymagany jako prawdziwy)."""
    return (w[5:], False) if w.startswith("brak_") else (w, True)


def _stan(wymog: dict[str, bool], warunki: list[str]) -> dict[str, bool] | None:
    """Dodaje atomy warunkow do wymagan; None, gdy fakt jest wymagany i zaprzeczony naraz."""
    wynik = dict(wymog)
    for w in warunki:
        nazwa, poz = atom(w)
        if wynik.setdefault(nazwa, poz) != poz:
            return None
    return wynik


def _swiat(wymog: dict[str, bool], wyjatki: list[list[str]]) -> dict[str, bool] | None:
    """Wymagania rozszerzone tak, by zadna z koniunkcji `wyjatki` nie zachodzila (wystarczy zaprzeczyc jednemu
    atomowi); wybor o najmniejszej liczbie prawdziwych faktow, albo None. Warunki to koniunkcje atomow,
    wiec sprzecznosc to fakt wymagany i zaprzeczony naraz (zastepuje solver)."""
    if not wyjatki:
        return wymog
    wyj, reszta = wyjatki[0], wyjatki[1:]
    najlepszy = None
    for w in sorted(wyj):
        nazwa, poz = atom(w)
        if wymog.get(nazwa, not poz) != (not poz):
            continue   # fakt juz wymagany tak, ze wyjatek zachodzi (albo nie da sie go zaprzeczyc)
        kand = _swiat({**wymog, nazwa: not poz}, reszta)
        if kand is not None and (najlepszy is None or sum(kand.values()) < sum(najlepszy.values())):
            najlepszy = kand
    return najlepszy


def kandydaci(normy: list[dict], podobienstwo: "Podobienstwo | None" = None) -> list[dict]:
    # normy sporne (rozjazd dwoch niezaleznych lektur, tools/waliduj_normy.py --zgodnosc) nie biora udzialu
    normy = [n for n in normy if n.get("pewnosc") != "sporna"]

    wyjatki_dla: dict[str, list[dict]] = {}
    for e in normy:
        for cel in e["wyjatki_od"]:
            wyjatki_dla.setdefault(cel, []).append(e)

    def szczegolna(a: dict, b: dict) -> tuple[dict, dict, str] | None:
        """(norma szczegolna, ogolna, zrodlo) albo None. Pole `szczegolna_wobec` ma pierwszenstwo
        przed regula automatyczna: warunki A to scisly nadzbior warunkow B (ta sama czynnosc i podmiot)."""
        sa, sb = a["id"] in b.get("szczegolna_wobec", []), b["id"] in a.get("szczegolna_wobec", [])
        if sa != sb:
            return (a, b, "pole") if sa else (b, a, "pole")
        if sa and sb:
            return None
        if (a["czynnosc"], a["podmiot"]) != (b["czynnosc"], b["podmiot"]):
            return None   # regula automatyczna tylko dla tej samej nazwy czynnosci i podmiotu (tryb --emb: pary podobne, nie identyczne)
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
        wyjatki = [e for n in (a, b) for e in wyjatki_dla.get(n["id"], [])]
        baza = _stan({}, a["warunki"] + b["warunki"])
        if baza is None:
            return None
        if wyj:
            swiat = _swiat(baza, [e["warunki"] for n in (a, b) for e in wyjatki_dla.get(n["id"], [])])
        else:
            swiat = None
            for e in wyjatki:
                kand = _stan(baza, e["warunki"])
                if kand is not None and (swiat is None or sum(kand.values()) < sum(swiat.values())):
                    swiat = kand
        if swiat is None:
            return None
        uzyte = {atom(w)[0] for n in (a, b) for w in n["warunki"]}
        for e in wyjatki:
            uzyte |= {atom(w)[0] for w in e["warunki"]}
        return {x: swiat.get(x, False) for x in sorted(uzyte)}   # niewymagane fakty: falsz (najmniejszy zbior prawdziwych)

    wynik = []
    if podobienstwo is None:
        pary = [(i, j, 1.0) for i in range(len(normy)) for j in range(i + 1, len(normy))
                if normy[i]["czynnosc"] == normy[j]["czynnosc"] and normy[i]["podmiot"] == normy[j]["podmiot"]]
    else:
        pary = [(i, j, s) for (i, j), s in sorted(podobienstwo.pary(normy).items())]
    for i, j, sim in pary:
        a, b = normy[i], normy[j]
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
                  **({"czynnosc_b": b["czynnosc"], "podmiot_b": b["podmiot"], "podobienstwo_czynnosci": round(sim, 4)}
                     if (a["czynnosc"], a["podmiot"]) != (b["czynnosc"], b["podmiot"]) else {}),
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
    ap.add_argument("--emb", action="store_true", help="parowanie przez embeddingi (T012)")
    ap.add_argument("--prog-czynnosci", type=float, default=PROG_CZYNNOSCI)
    ap.add_argument("--prog-podmiotu", type=float, default=PROG_PODMIOTU)
    ap.add_argument("--out-dir", default=os.path.join(KORZEN, "results", "z3"),
                    help="przy katalogu: wyniki per plik i lacznie.json")
    a = ap.parse_args()
    global kandydaci
    if a.emb:
        emb = Embedder()
        pod = Podobienstwo(emb, a.prog_czynnosci, a.prog_podmiotu)
        _bazowa = kandydaci
        kandydaci = lambda n: _bazowa(n, pod)  # noqa: E731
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
