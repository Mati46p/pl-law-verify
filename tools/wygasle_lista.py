"""Lista "Przepisy wygasle" (results/wygasle.json, Refs #126 #127) z ocen kandydatow tools/wygasle.py.

Uzycie: python tools/wygasle_lista.py
Wejscie: results/wygasle_oceny.json (kazdy kandydat z ocena tak/nie i powodem) oraz results/oceny_znalezisk.json: przepisy po terminie
ocenione wczesniej jako trafne, ktorych szukanie nie obejmuje (ustawy zmieniajace i akty spoza wykazu ustaw).
Jeden wpis = jeden ustep (artykul bez ustepow): punkty tego samego wyliczenia nie sa osobnymi przepisami.
Przepis nowej oceny "nie" wygrywa ze starszym "trafne": kryterium jest dzis ostrzejsze (termin czynnosci to nie okres stosowania).
"""
import collections
import json
import pathlib
import re

ROOT = pathlib.Path(__file__).resolve().parent.parent
PUNKT_RE = re.compile(r"\s(?:pkt|lit\.|tiret)\s.*$")
MIESIACE = "stycznia lutego marca kwietnia maja czerwca lipca sierpnia września października listopada grudnia".split()


def ustep(przepis: str) -> str:
    return PUNKT_RE.sub("", przepis)


def adres_z_id(jid: str) -> str:
    """"arti_66-para_2b" -> "art. 66 ust. 2b", w rozporzadzeniu "chpt_5-para_46-pass_1" -> "§ 46 ust. 1"; adres juz czytelny zostaje."""
    if not re.match(r"(arti|para|chpt)_", jid):
        return jid
    nazwy = {"arti": "art.", "para": "ust." if "arti_" in jid else "§", "pass": "ust.", "pint": "pkt", "lett": "lit."}
    return " ".join(f"{nazwy[r]} {n}" for r, n in re.findall(r"(arti|para|pass|pint|lett)_([^-]+)", jid))


def ostatnia_data(tekst: str) -> str | None:
    """Najpozniejsza data z opisu ("31 grudnia 2006 r.", "do konca 2006 r.", "w latach 1999-2001") jako RRRR-MM-DD; None, gdy zadnej nie ma."""
    daty = [f"{r}-{MIESIACE.index(m) + 1:02d}-{int(d):02d}" for d, m, r in re.findall(rf"(\d{{1,2}}) ({'|'.join(MIESIACE)}) (\d{{4}})", tekst)]
    daty += [f"{r}-12-31" for para in re.findall(r"końca (\d{4})|latach \d{4}\s?[-–]\s?(\d{4})", tekst) for r in para if r]
    return max(daty, default=None)


def _adres_grupy(ust: str, wpisy: list[dict]) -> str:
    """Wspolny adres punktow jednego ustepu: "art. 5 ust. 1 pkt 1, 2", a glebiej pelne koncowki "pkt 1 lit. a, pkt 2 lit. a, b"."""
    przepisy = list(dict.fromkeys(w["przepis"] for w in wpisy))
    if ust in przepisy:
        return ust
    # litera punktu, ktory sam jest na liscie, nie jest osobnym adresem
    przepisy = [p for p in przepisy if not any(p.startswith(q + " ") for q in przepisy)]
    if len(przepisy) == 1:
        return przepisy[0]
    czesci, poprzedni = [], None
    for p in przepisy:
        rodzic, _, numer = p[len(ust):].rpartition(" ")
        czesci.append(numer if rodzic == poprzedni else (rodzic + " " + numer).strip())
        poprzedni = rodzic
    return f"{ust} " + ", ".join(czesci)


def zloz(oceny: list[dict], znaleziska: list[dict]) -> list[dict]:
    grupy, ocenione = collections.defaultdict(list), set()
    for o in oceny:
        klucz = (o["eli"], ustep(o["przepis"]))
        ocenione.add(klucz)
        if o["ocena"] == "tak":
            grupy[klucz].append(o)
    wynik = []
    for (eli, ust), wpisy in grupy.items():
        powody = list(dict.fromkeys(w["powod"] for w in wpisy))
        koniec = max((w["data_konca"] for w in wpisy if w["data_konca"]), default=None)
        powod = powody[0] if len(powody) == 1 else "Wszystkie okresy podane w tych punktach minęły" + (f", ostatni w {koniec[:4]} r." if koniec else ".")
        wynik.append({"id": wpisy[0]["id"], "eli": eli, "przepis": _adres_grupy(ust, wpisy), "cytat": wpisy[0]["cytat"], "data_konca": koniec,
                      "werdykt": "trafne", "powod": powod, "dowod": wpisy[0]["cytat"]})
    for z in znaleziska:
        przepis = adres_z_id(z["przepis"])
        if z["rodzaj"] != "przeterminowany" or z["werdykt"] != "trafne" or (z["eli"], ustep(przepis)) in ocenione:
            continue
        ocenione.add((z["eli"], ustep(przepis)))
        wynik.append({"id": z["id"], "eli": z["eli"], "przepis": przepis, "cytat": z.get("cytat") or z["dowod"] or "", "data_konca": z.get("data_konca") or ostatnia_data(z["powod"]),
                      "werdykt": "trafne", "powod": z["powod"], "dowod": z["dowod"]})
    liczby = lambda s: tuple((int(n), l) for n, l in re.findall(r"(\d+)([a-z]*)", s))
    return sorted(wynik, key=lambda w: (liczby(w["eli"]), liczby(w["przepis"]), w["id"]))


def main() -> None:
    kat = ROOT / "results"
    czytaj = lambda n: json.loads((kat / n).read_text(encoding="utf-8"))
    znaleziska = czytaj("oceny_znalezisk.json")
    from export_prawo import id_wniosku
    usterki = {id_wniosku(u): u for u in czytaj("faults.json") if u["rodzaj"] == "przeterminowany"}
    for z in znaleziska:  # cytat i date zna lista usterek, rejestr ocen trzyma sam dowod
        if u := usterki.get(z["id"]):
            z.update(cytat=u["cytat"], data_konca=u.get("data_konca"))
    lista = zloz(czytaj("wygasle_oceny.json"), znaleziska)
    (kat / "wygasle.json").write_text(json.dumps(lista, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(f"wygasle: {len(lista)} przepisow w {len({w['eli'] for w in lista})} aktach")


if __name__ == "__main__":
    main()
