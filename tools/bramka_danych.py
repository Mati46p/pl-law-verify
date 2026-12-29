"""Bramka danych (Refs #76, #90): czy dane sa kompletne, zanim ktokolwiek odpali `lake build`.

Uzycie: python tools/bramka_danych.py [--root KAT] [--out PLIK] [--docs] [--offline]
Kod wyjscia: 0 = zielona, 1 = czerwona (co najmniej jedno kryterium nie przeszlo albo brakuje pliku wejsciowego).

Zakres (decyzja wlasciciela, faza 1 = 100% ustaw): WSZYSTKIE ustawy, ktore ELI (DU, type=Ustawa, inForce=1) podaje,
bez wyjatkow (dzis 6129). Liczba z ELI /acts/search; bez sieci ostatni zapis results/eli_w_mocy.json; brak i sieci,
i zapisu = czerwone. Grupy wg statusu ELI:
  samodzielne  `obowiazujacy` + `akt posiada tekst jednolity` (wymagaja pelnego tekstu aktualnego),
  pierwotne    reszta: `akt objety tekstem jednolitym`, `akt jednorazowy`, inne (wymagaja tekstu pierwotnego
               sparsowanego na jednostki).

Wejscie (wzgledem --root): results/tekst_aktualny.json, results/brak_tekstu.json, results/ocr_kolejka_slabe.json
(opcjonalny), results/faults.json, PlLaw/Acts i PlLaw/ExtActs (moduly Lean) oraz dwa pliki z innych paczek:
  results/pokrycie_6129.json        {"akty": [{"akt": "DU/R/P", "zrodlo": str|null, "sparsowany": bool}]}
                                    (dopuszczalna tez sama lista); `zrodlo` niepuste = akt ma tekst, `sparsowany` =
                                    tekst rozbity na jednostki; brak wpisu = brak tekstu,
  results/weryfikacja_nakladki.json {"akty": [{"akt": "DU/R/P", "zgodnosc": 0..1}]} (zgodnosc silnika z oficjalnym TJ).
Brak ktoregos pliku = czerwone z komunikatem (bramka niczego z nich nie liczy sama).
Wyjscie: results/bramka_danych.json oraz, z --docs, sekcja liczb w docs/stan-danych.md miedzy znacznikami.

Kryteria (kazde czerwone: liczba + lista aktow; podsumowanie "X/N gotowych"):
  1. liczba_ustaw      liczba ustaw z ELI inForce=1 (zrodlo wykazu, > 0),
  2. ma_tekst          KAZDA ustawa z ELI ma jakikolwiek tekst (pokrycie_6129.json),
  3. tekst_pelny       samodzielne: pelny tekst aktualny z dowodem (`dowod_aktualnosci` w tekst_aktualny.json: kazda nowela
                       w naglowku tekstu ujednoliconego Sejmu, nalozona albo udowodniona jako niezmieniajaca ustawy),
  4. tekst_pierwotny   pierwotne: tekst pierwotny sparsowany na jednostki (pokrycie_6129.json),
  5. kolejka_ocr       zadna ustawa nie czeka w brak_tekstu.json (wpisy wynik=="ma_tekst" pomijane) ani w kolejce
                       slabego OCR (ocr_kolejka_slabe.json, bez producenta; liczy sie tylko akt bez aktualnego tekstu),
  6. id_zdublowany     zero usterek `id_zdublowany` w tresci ustaw poza udokumentowanymi wada zrodla (WYJATKI_ID_ZDUBLOWANY),
  7. odeslania         odeslania do nieistniejacej jednostki poza usterkami ustawodawcy (kategoria `prawo`)
                       nie przekraczaja PROG_ODESLAN_DO_NIEISTNIEJACEJ,
  8. cudza_tresc       zaden tekst nie jest trescia innej ustawy (zgodnosc_tytulu.py: zbior zrodlowy mylil pozycje Dz.U.),
  9. modul_lean        kazda z ustaw ma modul Lean: PlLaw/Acts lub PlLaw/ExtActs,
Informacja, nie kryterium (decyzja wlasciciela 2026-12-22, zastepuje #115 w zakresie bramki; praca nad silnikiem: #101):
     zgodnosc_silnika  poprawnosc silnika nakladki: zgodnosc_silnika (liczy rozbieznosci przyczyna silnik/nieustalona; wada danych
                       tylko z dowodem przy rozbieznosci, #115; fallback na `zgodnosc`) >= PROG_ZGODNOSCI dla kazdej ustawy
                       we weryfikacja_nakladki.json (wypisuje ustawy ponizej progu).
Opisy norm (#71) NIE sa kryterium.
"""
import argparse
import datetime
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import aktualnosc  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
PROG_ZGODNOSCI = 1.0  # minimalna zgodnosc silnika nakladki z oficjalnym tekstem jednolitym (100%)
PROG_ODESLAN_DO_NIEISTNIEJACEJ = 0  # akceptowalna liczba odeslan do nieistniejacej jednostki (bez kategorii `prawo`)
# id_zdublowany, ktorego zrodlem jest sam tekst aktu (a nie parser): usterka zostaje w results/faults.json (kategoria
# `zrodlo`, z twierdzeniem dup_k, gdy jest), ale nie czerwieni kryterium. Klucz: (ELI, surowe id jednostki z ISAP).
# Dowod: dwa niezalezne zrodla tekstu (data/html_tj ISAP i data/tekst_aktualny z obwieszczenia) maja ten sam dubel; id w
# module Lean sa mimo to unikalne (sufiks "~2", tools/parse_act.py:_unikalne_w_zal). Nowy wpis wymaga takiego dowodu (#105).
WYJATKI_ID_ZDUBLOWANY = {
    # KSH: dwa rozdzialy z numerem "Rozdzial 4" (Przeksztalcenie spolki kapitalowej w inna / Transgraniczne
    # przeksztalcenie spolek kapitalowych, dodany przypisem 107); spis tresci obwieszczenia ma oba jako "Rozdzial 4".
    ("DU/2000/1037", "titl_IV-bran_III-chpt_4"): "usterka ustawodawcy: dwa rozdzialy o numerze 4",
    # art. 59 ust. 3: pkt 1, 2, 2 (drugi powinien miec numer 3); obwieszczenie ma "2)" dwa razy.
    ("DU/2016/64", "chpt_5-arti_59-para_3-pint_2"): "usterka ustawodawcy: ust. 3 ma dwa pkt 2",
    # art. 9 ust. 4: pkt 1, 2, 3, 3 (czlon "jest to uzasadnione..." ma ponownie "3)"); obwieszczenie ma "3)" dwa razy.
    ("DU/2018/1137", "arti_9-para_4-pint_3"): "usterka ustawodawcy: ust. 4 ma dwa pkt 3",
    # art. 46 ust. 1: legenda wzoru (Jkgs(i-1), Jkgk(i-1)) zapisana w zrodle jako dwie jednostki "1)" z tekstem
    # "-kgs(i" / "-kgk(i"; ten sam artefakt wzoru w obu zrodlach, tresc normatywna bez zmian (to nie numeracja pkt).
    # art. 3 pkt 10 ma dwa razy "b)" (po ust. 3 dodaje sie ust. 3a-3h; ust. 10 otrzymuje brzmienie); tak samo w PDF Dziennika Ustaw, s. 5 i 7.
    ("DU/2012/1385", "arti_3-pint_10-lett_b"): "usterka ustawodawcy: art. 3 pkt 10 ma dwie lit. b",
    # art. 15 ma dwa razy "3)" (w art. 24 i w art. 44); tak samo w PDF Dziennika Ustaw.
    ("DU/2018/1608", "arti_15-pint_3"): "usterka ustawodawcy: art. 15 ma dwa pkt 3",
    # art. 1 ma dwa razy "10)" (w art. 23 i w art. 24); tak samo w PDF Dziennika Ustaw. Litery drugiego pkt 10 powtarzaja id pierwszego.
    ("DU/2019/1726", "arti_1-pint_10"): "usterka ustawodawcy: art. 1 ma dwa pkt 10",
    ("DU/2019/1726", "arti_1-pint_10-lett_a"): "usterka ustawodawcy: litera drugiego pkt 10",
    ("DU/2019/1726", "arti_1-pint_10-lett_b"): "usterka ustawodawcy: litera drugiego pkt 10",
    ("DU/2019/1726", "arti_1-pint_10-lett_c"): "usterka ustawodawcy: litera drugiego pkt 10",
    # zalacznik (tabela oplat): HTML ELI zawiera wiersz 17.12 dwa razy, raz zagniezdzony w grupie 17; tresc ta sama.
    ("DU/2004/895", "none_I-none_17-none_17.12"): "wada zapisu HTML ELI: wiersz tabeli zapisany dwa razy",
    ("DU/2007/905", "chpt_6-arti_46-para_1-pint_1"): "artefakt zapisu wzoru w zrodle: legenda wzoru jako dwa pkt 1",
}
STATUSY_SAMODZIELNE = ("obowiązujący", "akt posiada tekst jednolity")
ZNACZNIK_OD = "<!-- bramka_danych:start -->"
ZNACZNIK_DO = "<!-- bramka_danych:end -->"
LIMIT_WYPISU = 20


def stem(eli: str) -> str:
    """DU/2024/1061 -> DU_2024_1061 (nazwa modulu Lean)."""
    return eli.replace("/", "_")


def kryterium(kid: str, opis: str, akty: list[str], uwaga: str = "") -> dict:
    akty = sorted(set(akty), key=lambda e: tuple(int(x) if x.isdigit() else 0 for x in re.split(r"\D+", e)))
    return {"id": kid, "opis": opis, "stan": "zielone" if not akty else "czerwone", "liczba": len(akty),
            "akty": akty, **({"uwaga": uwaga} if uwaga else {})}


def bez_danych(kid: str, opis: str, n: int, plik: str) -> dict:
    """Kryterium, ktorego wejscie nie istnieje: czerwone dla calego zakresu, bez listy aktow."""
    return {"id": kid, "opis": opis, "stan": "czerwone", "liczba": n, "akty": [], "brak_danych": True,
            "uwaga": f"brak {plik}"}


def _lista(dane, klucz="akty"):
    return dane.get(klucz, []) if isinstance(dane, dict) else dane


def sprawdz(eli_w_mocy: list[dict], tekst_aktualny: list[dict], brak_tekstu: list[dict], ocr_slabe: list[str],
            faults: list[dict], moduly_acts: set[str], moduly_ext: set[str],
            pokrycie=None, zgodnosc_tytulu=None) -> list[dict]:
    """Czysta funkcja: wejscia juz wczytane (pokrycie None = brak pliku), wynik to lista kryteriow."""
    wszystkie = {i["ELI"] for i in eli_w_mocy}
    samodzielne = {i["ELI"] for i in eli_w_mocy if i.get("status") in STATUSY_SAMODZIELNE}
    pierwotne = wszystkie - samodzielne
    n = len(wszystkie)
    wpisy = {w["akt"]: w for w in tekst_aktualny}
    k = [{"id": "liczba_ustaw", "opis": "liczba ustaw z ELI (inForce=1), zakres bramki", "stan": "zielone" if n else "czerwone",
          "liczba": n, "akty": []}]
    if pokrycie is None:
        k.append(bez_danych("ma_tekst", "kazda ustawa ma jakikolwiek tekst", n, "results/pokrycie_6129.json"))
        k.append(bez_danych("tekst_pierwotny", "objete TJ / jednorazowe / inne: tekst pierwotny sparsowany", len(pierwotne),
                            "results/pokrycie_6129.json"))
    else:
        p = {w["akt"]: w for w in _lista(pokrycie)}
        k.append(kryterium("ma_tekst", "kazda ustawa ma jakikolwiek tekst", [e for e in wszystkie if (p.get(e) or {}).get("zrodlo") in (None, "", "brak")]))  # "brak" to wpis bez tekstu, nie zrodlo (#123)
        k.append(kryterium("tekst_pierwotny", "objete TJ / jednorazowe / inne: tekst pierwotny sparsowany",
                           [e for e in pierwotne if not (p.get(e) or {}).get("sparsowany")]))
    k.append(kryterium("tekst_pelny", "samodzielne (obowiazujace + posiada TJ): pelny tekst aktualny z dowodem",
                       [e for e in samodzielne if not (wpisy.get(e) or {}).get("zrodlo") or not wpisy[e].get("czy_aktualny")
                        or not wpisy[e].get("dowod_aktualnosci")]))
    # brak_tekstu.json: wpis z wynik=="ma_tekst" juz ma tekst, wiec nie czeka w kolejce.
    # pokrycie_6129.json: akt ze zrodlem i sparsowanym tekstem (np. lawcodex po zaslepce ISAP) tez juz nie czeka na OCR.
    pokr = {w["akt"]: w for w in _lista(pokrycie)} if pokrycie is not None else {}
    kolejka = {b["akt"] for b in brak_tekstu if b["akt"] in wszystkie and b.get("wynik") != "ma_tekst"
               and not ((pokr.get(b["akt"]) or {}).get("zrodlo") not in (None, "", "brak") and (pokr.get(b["akt"]) or {}).get("sparsowany"))}
    # ocr_kolejka_slabe.json: lista slugow "RRRR_POZ" zapisana jednorazowo, BEZ producenta (nic jej nie odswieza);
    # sama obecnosc w niej nie dowodzi braku tekstu, wiec liczy sie tylko akt bez aktualnego tekstu w tekst_aktualny.
    slabe = {"DU/" + s.replace("_", "/", 1) for s in ocr_slabe}
    slabe = {e for e in slabe if not ((wpisy.get(e) or {}).get("zrodlo") and wpisy[e].get("czy_aktualny"))}
    # slaby OCR przestaje blokowac, gdy akt ma sparsowany tekst z lepszego (nie-OCR) zrodla, np. lawcodex (DU/2025/303, #105)
    slabe = {e for e in slabe if not ((pokr.get(e) or {}).get("sparsowany")
                                      and any(z != "ocr" for z in (pokr.get(e) or {}).get("zrodla", [])))}
    k.append(kryterium("kolejka_ocr", "brak aktow w kolejce OCR / brak_tekstu", list(kolejka | (slabe & wszystkie))))
    k.append(kryterium("id_zdublowany", "id_zdublowany = 0 w tresci ustaw (poza WYJATKI_ID_ZDUBLOWANY)",
                       [u["eli"] for u in faults if u["rodzaj"] == "id_zdublowany" and u["eli"] in wszystkie
                        and (u["eli"], u.get("przepis")) not in WYJATKI_ID_ZDUBLOWANY]))
    nieistn = [u["eli"] for u in faults if u["rodzaj"] == "odeslanie_do_nieistniejacej_jednostki"
               and u["kategoria"] != "prawo" and u["eli"] in wszystkie]
    k.append(kryterium(
        "odeslania", f"odeslania do nieistniejacej jednostki (poza usterkami ustawodawcy) <= {PROG_ODESLAN_DO_NIEISTNIEJACEJ}",
        nieistn if len(nieistn) > PROG_ODESLAN_DO_NIEISTNIEJACEJ else [],
        uwaga=f"{len(nieistn)} odeslan" if len(nieistn) > PROG_ODESLAN_DO_NIEISTNIEJACEJ else ""))
    if zgodnosc_tytulu is None:
        k.append(bez_danych("cudza_tresc", "tekst kazdej ustawy jest jej trescia, nie innej ustawy", n, "results/zgodnosc_tytulu.json"))
    else:
        k.append(kryterium("cudza_tresc", "tekst kazdej ustawy jest jej trescia, nie innej ustawy",
                           [x["akt"] for x in zgodnosc_tytulu["cudza_tresc"] if x["akt"] in wszystkie]))
    k.append(kryterium("modul_lean", "kazda ustawa ma modul Lean (PlLaw/Acts lub PlLaw/ExtActs)",
                       [e for e in wszystkie if stem(e) not in moduly_acts and stem(e) not in moduly_ext]))
    return k


def zgodnosc_silnika(wszystkie: set[str], weryfikacja) -> dict | None:
    """Zgodnosc silnika nakladki z historia oficjalnych t.j. (informacja o narzedziu, nie o danych); None = brak pomiaru."""
    if weryfikacja is None:
        return None
    z = [w.get("zgodnosc_silnika", w.get("zgodnosc", 0)) for w in _lista(weryfikacja) if w["akt"] in wszystkie]
    return {"ustawy_zmierzone": len(z), "w_pelni_zgodne": sum(x >= PROG_ZGODNOSCI for x in z),
            "srednia": round(sum(z) / len(z), 4) if z else None}


def gotowe(kryteria: list[dict], n: int) -> int:
    """Liczba ustaw bez zadnego czerwonego kryterium; kryterium bez danych wejsciowych = 0 gotowych."""
    if n == 0 or any(c.get("brak_danych") for c in kryteria):
        return 0
    niegotowe = set()
    for c in kryteria:
        niegotowe |= set(c["akty"])
    return n - len(niegotowe)


def info_eli(eli_w_mocy: list[dict]) -> dict:
    """Liczby ustaw ELI inForce wg statusu (informacja, nie kryterium)."""
    from collections import Counter
    return {"razem": len(eli_w_mocy), "wg_statusu": dict(Counter(i.get("status") or "bez statusu" for i in eli_w_mocy)),
            "samodzielne": sum(1 for i in eli_w_mocy if i.get("status") in STATUSY_SAMODZIELNE)}


def w_zakresie(eli: list[dict]) -> list[dict]:
    """Zakres = ustawy ogloszone w Dz.U. do dnia STAN_NA, na ktory liczymy stan prawa; pozniejsze wejda po jego przesunieciu.
    Filtr dziala przy zapisie, bo eli_w_mocy.json czytaja tez dowod_aktualnosci, pokrycie_6129 i gen_etap_a. Bez niego bramka czerwieniala z kazda nowa ustawa (2026-12-21: DU/2026/1752-1755)."""
    return [i for i in eli if (i.get("ogloszona") or "") <= aktualnosc.STAN_NA]


def pobierz_eli_w_mocy(zapis: pathlib.Path, strona: int = 1000, pauza: float = 0.25, siec: bool = True) -> list[dict] | None:
    """Wszystkie ustawy DU z ELI inForce=1 (ELI + status). Siec nie dziala -> ostatni zapis; brak zapisu -> None.
    Tempo ~4 zapytan/s (limit ~5/s). Udany odczyt nadpisuje zapis."""
    try:
        if not siec:
            raise RuntimeError("tryb offline")
        import fetch_acts
        pozycje, offset, razem = [], 0, None
        while razem is None or offset < razem:
            d = fetch_acts.get_json(f"{fetch_acts.API}/search?publisher=DU&type=Ustawa&inForce=1&limit={strona}&offset={offset}",
                                    pauza=pauza, przerwa=5)
            razem = d["totalCount"]
            if not d["items"]:
                break
            pozycje += [{"ELI": i["ELI"], "status": i["status"], "ogloszona": i.get("promulgation")} for i in d["items"]]
            offset += len(d["items"])
        if len(pozycje) != razem:
            raise RuntimeError(f"ELI: {len(pozycje)} z {razem}")
        po_dniu = len(pozycje)
        pozycje = w_zakresie(pozycje)
        print(f"ELI inForce=1: {po_dniu}, w zakresie (ogloszone do {aktualnosc.STAN_NA}): {len(pozycje)}")
        zapis.parent.mkdir(parents=True, exist_ok=True)
        zapis.write_text(json.dumps({"data": datetime.date.today().isoformat(), "items": pozycje}, ensure_ascii=False) + "\n",
                         encoding="utf-8", newline="\n")
        return pozycje
    except Exception as e:  # noqa: BLE001 - brak sieci to nie wyjatek bramki
        print(f"ELI niedostepne ({str(e)[:100]}), uzywam ostatniego zapisu", file=sys.stderr)
        if zapis.is_file():
            return json.loads(zapis.read_text(encoding="utf-8"))["items"]
        return None


def wczytaj_json(p: pathlib.Path, brakujace: list[str], opcjonalny: bool = False):
    if not p.is_file():
        if not opcjonalny:
            brakujace.append(str(p))
        return None
    return json.loads(p.read_text(encoding="utf-8"))


def zbierz(root: pathlib.Path, siec: bool = True) -> dict:
    brak: list[str] = []
    eli = pobierz_eli_w_mocy(root / "results" / "eli_w_mocy.json", siec=siec)
    if eli is None:
        brak.append("ELI /acts/search (siec) i results/eli_w_mocy.json")
    ta = wczytaj_json(root / "results" / "tekst_aktualny.json", brak)
    bt = wczytaj_json(root / "results" / "brak_tekstu.json", brak)
    slabe = wczytaj_json(root / "results" / "ocr_kolejka_slabe.json", brak, opcjonalny=True) or []
    fa = wczytaj_json(root / "results" / "faults.json", brak)
    pokrycie = wczytaj_json(root / "results" / "pokrycie_6129.json", brak, opcjonalny=True)  # brak = kryterium bez_danych
    tytuly = wczytaj_json(root / "results" / "zgodnosc_tytulu.json", brak, opcjonalny=True)  # brak = kryterium bez_danych
    weryf = wczytaj_json(root / "results" / "weryfikacja_nakladki.json", brak, opcjonalny=True)
    acts = {p.stem for p in (root / "PlLaw" / "Acts").glob("DU_*.lean")}
    ext = {p.stem for p in (root / "PlLaw" / "ExtActs").glob("DU_*.lean")}
    silnik = zgodnosc_silnika({i["ELI"] for i in eli or []}, weryf)
    kryteria = sprawdz(eli or [], (ta or {}).get("akty", []), bt or [], slabe, fa or [], acts, ext, pokrycie, tytuly)
    for b in brak:  # brak pliku wejsciowego = czerwone, nie wyjatek
        kryteria.append({"id": "brak_pliku", "opis": "plik wejsciowy bramki istnieje", "stan": "czerwone",
                         "liczba": 1, "akty": [], "uwaga": b, "brak_danych": True})
    n = len(eli or [])
    zielona = all(c["stan"] == "zielone" for c in kryteria)
    return {"data": datetime.date.today().isoformat(), "stan_na": aktualnosc.STAN_NA, "zielona": zielona, "ustawy_w_zakresie": n,
            "gotowe": gotowe(kryteria, n), **({"info_eli": info_eli(eli)} if eli is not None else {}),
            "info_silnik": silnik, "kryteria": kryteria}


def wypisz(w: dict, out=sys.stdout) -> None:
    for c in w["kryteria"]:
        znak = "OK " if c["stan"] == "zielone" else "BRAK"
        print(f"[{znak}] {c['id']}: {c['opis']} ({c['liczba']})", file=out)
        if c["stan"] != "zielone":
            if c.get("uwaga"):
                print(f"       {c['uwaga']}", file=out)
            lista = c["akty"]
            if lista:
                print(f"       akty ({len(lista)}): {', '.join(lista[:LIMIT_WYPISU])}" + (" ..." if len(lista) > LIMIT_WYPISU else ""), file=out)
    if w.get("info_eli"):
        i = w["info_eli"]
        st = ", ".join(f"{k} {v}" for k, v in sorted(i["wg_statusu"].items(), key=lambda x: -x[1]))
        print(f"INFO ELI inForce: razem {i['razem']} ({st}); samodzielne {i['samodzielne']}", file=out)
    if w.get("info_silnik"):
        s = w["info_silnik"]
        print(f"INFO silnik nakladki (#101): {s['w_pelni_zgodne']}/{s['ustawy_zmierzone']} ustaw w pelni zgodnych, srednia {s['srednia']}", file=out)
    print(f"GOTOWE: {w['gotowe']}/{w['ustawy_w_zakresie']}", file=out)
    print("BRAMKA: " + ("ZIELONA" if w["zielona"] else "CZERWONA"), file=out)


def sekcja_docs(w: dict) -> str:
    wiersze = ["| Kryterium | Stan | Liczba | Uwaga |", "|---|---|---:|---|"]
    for c in w["kryteria"]:
        wiersze.append(f"| {c['opis']} | {c['stan']} | {c['liczba']} | {c.get('uwaga', '')} |")
    return (f"{ZNACZNIK_OD}\n"
            f"Stan na {w['data']}: bramka **{'zielona' if w['zielona'] else 'czerwona'}**, gotowych {w['gotowe']}/{w['ustawy_w_zakresie']} ustaw (zakres: wszystkie z ELI inForce=1 ogłoszone do {w.get('stan_na', aktualnosc.STAN_NA)}).\n\n"
            + "\n".join(wiersze) + f"\n{ZNACZNIK_DO}")


def zapisz_docs(plik: pathlib.Path, w: dict) -> None:
    tekst = plik.read_text(encoding="utf-8")
    nowa = sekcja_docs(w)
    if ZNACZNIK_OD in tekst and ZNACZNIK_DO in tekst:
        przed, reszta = tekst.split(ZNACZNIK_OD, 1)
        _, po = reszta.split(ZNACZNIK_DO, 1)
        tekst = przed + nowa + po
    else:
        tekst = tekst.rstrip("\n") + "\n\n## Bramka danych\n\nGeneruje `python tools/bramka_danych.py --docs` (Refs #76).\n\n" + nowa + "\n"
    plik.write_text(tekst, encoding="utf-8", newline="\n")


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--root", default=str(ROOT), help="katalog z data/, results/ i PlLaw/ (domyslnie korzen repo)")
    ap.add_argument("--out", help="plik wyniku (domyslnie <korzen repo>/results/bramka_danych.json)")
    ap.add_argument("--offline", action="store_true", help="nie pytaj ELI, uzyj ostatniego zapisu")
    ap.add_argument("--docs", action="store_true", help="zapisz sekcje liczb w docs/stan-danych.md")
    a = ap.parse_args()
    w = zbierz(pathlib.Path(a.root), not a.offline)
    out = pathlib.Path(a.out) if a.out else ROOT / "results" / "bramka_danych.json"
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps(w, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    if a.docs:
        zapisz_docs(ROOT / "docs" / "stan-danych.md", w)
    wypisz(w)
    return 0 if w["zielona"] else 1


if __name__ == "__main__":
    sys.exit(main())
