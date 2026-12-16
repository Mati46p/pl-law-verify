"""Bramka danych (Refs #76): czy dane sa kompletne, zanim ktokolwiek odpali `lake build`.

Uzycie: python tools/bramka_danych.py [--root KAT] [--out PLIK] [--docs]
Kod wyjscia: 0 = zielona, 1 = czerwona (co najmniej jedno kryterium nie przeszlo albo brakuje pliku wejsciowego).

Wejscie (wzgledem --root, domyslnie korzen repo): data/lists (ustawy w mocy), results/tekst_aktualny.json,
results/brak_tekstu.json, results/ocr_kolejka_slabe.json (opcjonalny), results/faults.json,
PlLaw/Acts i PlLaw/ExtActs (moduly Lean).
Wyjscie: results/bramka_danych.json oraz, z --docs, sekcja liczb w docs/stan-danych.md miedzy znacznikami.

Kryteria (kazdy brak: liczba + lista aktow):
  1. liczba_ustaw      liczba ustaw w mocy = OCZEKIWANA_LICZBA_USTAW,
  2. ma_tekst          kazda ustawa w mocy ma jakikolwiek tekst (tekst_aktualny.json: zrodlo niepuste),
  3. tekst_pelny       tekst aktualny, bez czesciowej nakladki (czy_aktualny = true),
  4. kolejka_ocr       zadna ustawa w mocy nie czeka w brak_tekstu.json ani w kolejce slabego OCR,
  5. id_zdublowany     zero usterek `id_zdublowany` w tresci ustaw w mocy,
  6. odeslania         odeslania do nieistniejacej jednostki poza usterkami ustawodawcy (kategoria `prawo`)
                       nie przekraczaja PROG_ODESLAN_DO_NIEISTNIEJACEJ,
  7. modul_acts        kazda ustawa ma modul PlLaw/Acts (wynik analizy parsera),
  8. modul_extacts     kazda ustawa ma modul PlLaw/ExtActs,
  9. wykaz_z_eli       kazda ustawa z ELI (inForce=1) o statusie `obowiazujacy` / `akt posiada tekst jednolity`
                       jest w wykazie (data/lists). Liczba z ELI /acts/search; bez sieci ostatni zapis
                       results/eli_w_mocy.json; brak i sieci, i zapisu = czerwone.
Informacyjnie (nie kryterium, decyzja wlasciciela): liczba ustaw ELI inForce=1 o statusach `akt objety tekstem
jednolitym` i `akt jednorazowy` (celowo poza wykazem), pole `info_eli` w wyniku.
Opisy norm (#71) NIE sa kryterium.
"""
import argparse
import datetime
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

ROOT = pathlib.Path(__file__).resolve().parent.parent
OCZEKIWANA_LICZBA_USTAW = 3691  # zmierzone 2026-12-16: wykaz z ELI (obowiazujacy + posiada TJ), 3686 + 5 swiezych
PROG_ODESLAN_DO_NIEISTNIEJACEJ = 0  # akceptowalna liczba odeslan do nieistniejacej jednostki (bez kategorii `prawo`)
STATUSY_W_MOCY = ("obowiązujący", "akt posiada tekst jednolity")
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


def sprawdz(ustawy: set[str], tekst_aktualny: list[dict], brak_tekstu: list[dict], ocr_slabe: list[str],
            faults: list[dict], moduly_acts: set[str], moduly_ext: set[str],
            eli_w_mocy: list[dict] | None = None) -> list[dict]:
    """Czysta funkcja: wejscia juz wczytane, wynik to lista kryteriow."""
    wpisy = {w["akt"]: w for w in tekst_aktualny}
    k = []
    k.append({"id": "liczba_ustaw", "opis": f"liczba ustaw w mocy = {OCZEKIWANA_LICZBA_USTAW}",
              "stan": "zielone" if len(ustawy) == OCZEKIWANA_LICZBA_USTAW else "czerwone",
              "liczba": len(ustawy), "akty": []})
    k.append(kryterium("ma_tekst", "ustawa w mocy ma jakikolwiek tekst",
                       [e for e in ustawy if not (wpisy.get(e) or {}).get("zrodlo")]))
    k.append(kryterium("tekst_pelny", "tekst aktualny, bez czesciowej nakladki",
                       [e for e in ustawy if e in wpisy and wpisy[e].get("zrodlo") and not wpisy[e].get("czy_aktualny")]))
    kolejka = {b["akt"] for b in brak_tekstu if b["akt"] in ustawy}
    slabe = {"DU/" + s.replace("_", "/", 1) for s in ocr_slabe}
    k.append(kryterium("kolejka_ocr", "brak aktow w kolejce OCR / brak_tekstu", list(kolejka | (slabe & ustawy))))
    k.append(kryterium("id_zdublowany", "id_zdublowany = 0 w tresci ustaw",
                       [u["eli"] for u in faults if u["rodzaj"] == "id_zdublowany" and u["eli"] in ustawy]))
    nieistn = [u["eli"] for u in faults if u["rodzaj"] == "odeslanie_do_nieistniejacej_jednostki"
               and u["kategoria"] != "prawo" and u["eli"] in ustawy]
    k.append(kryterium(
        "odeslania", f"odeslania do nieistniejacej jednostki (poza usterkami ustawodawcy) <= {PROG_ODESLAN_DO_NIEISTNIEJACEJ}",
        nieistn if len(nieistn) > PROG_ODESLAN_DO_NIEISTNIEJACEJ else [],
        uwaga=f"{len(nieistn)} odeslan" if len(nieistn) > PROG_ODESLAN_DO_NIEISTNIEJACEJ else ""))
    k.append(kryterium("modul_acts", "ustawa ma modul PlLaw/Acts (wynik analizy)",
                       [e for e in ustawy if stem(e) not in moduly_acts]))
    k.append(kryterium("modul_extacts", "ustawa ma modul PlLaw/ExtActs",
                       [e for e in ustawy if stem(e) not in moduly_ext]))
    if eli_w_mocy is not None:
        k.append(kryterium("wykaz_z_eli", "ustawa z ELI (inForce, status obowiazujacy / posiada TJ) jest w wykazie",
                           [i["ELI"] for i in eli_w_mocy if i.get("status") in STATUSY_W_MOCY and i["ELI"] not in ustawy]))
    return k


def info_eli(eli_w_mocy: list[dict]) -> dict:
    """Liczby ustaw ELI inForce wg statusu (informacja dla wlasciciela, nie kryterium)."""
    from collections import Counter
    c = Counter(i.get("status") for i in eli_w_mocy)
    return {"razem": len(eli_w_mocy), "w_wykazie_statusy": sum(c[x] for x in STATUSY_W_MOCY),
            "objety_tj": c["akt objęty tekstem jednolitym"], "jednorazowy": c["akt jednorazowy"],
            "inne": len(eli_w_mocy) - sum(c[x] for x in STATUSY_W_MOCY) - c["akt objęty tekstem jednolitym"] - c["akt jednorazowy"]}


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
            pozycje += [{"ELI": i["ELI"], "status": i["status"]} for i in d["items"]]
            offset += len(d["items"])
        if len(pozycje) != razem:
            raise RuntimeError(f"ELI: {len(pozycje)} z {razem}")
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


def ustawy_w_mocy(lists: pathlib.Path) -> set[str]:
    out = set()
    for f in sorted(lists.glob("DU_*.json")):
        for i in json.loads(f.read_text(encoding="utf-8")).get("items", []):
            if i.get("type") == "Ustawa" and i.get("status") in STATUSY_W_MOCY:
                out.add(i["ELI"])
    return out


def zbierz(root: pathlib.Path, siec: bool = True) -> dict:
    brak: list[str] = []
    ustawy = ustawy_w_mocy(root / "data" / "lists") if (root / "data" / "lists").is_dir() else set()
    if not ustawy:
        brak.append(str(root / "data" / "lists"))
    ta = wczytaj_json(root / "results" / "tekst_aktualny.json", brak)
    bt = wczytaj_json(root / "results" / "brak_tekstu.json", brak)
    slabe = wczytaj_json(root / "results" / "ocr_kolejka_slabe.json", brak, opcjonalny=True) or []
    fa = wczytaj_json(root / "results" / "faults.json", brak)
    acts = {p.stem for p in (root / "PlLaw" / "Acts").glob("DU_*.lean")}
    ext = {p.stem for p in (root / "PlLaw" / "ExtActs").glob("DU_*.lean")}
    eli = pobierz_eli_w_mocy(root / "results" / "eli_w_mocy.json", siec=siec)
    if eli is None:
        brak.append("ELI /acts/search (siec) i results/eli_w_mocy.json")
    kryteria = sprawdz(ustawy, (ta or {}).get("akty", []), bt or [], slabe, fa or [], acts, ext, eli)
    for b in brak:  # brak pliku wejsciowego = czerwone, nie wyjatek
        kryteria.append({"id": "brak_pliku", "opis": "plik wejsciowy bramki istnieje", "stan": "czerwone",
                         "liczba": 1, "akty": [], "uwaga": b})
    zielona = all(c["stan"] == "zielone" for c in kryteria)
    return {"data": datetime.date.today().isoformat(), "zielona": zielona, "ustawy_w_mocy": len(ustawy),
            **({"info_eli": info_eli(eli)} if eli is not None else {}), "kryteria": kryteria}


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
        print(f"INFO ELI inForce: razem {i['razem']}, w wykazie {i['w_wykazie_statusy']}, objety TJ {i['objety_tj']}, "
              f"jednorazowy {i['jednorazowy']}, inne {i['inne']} (poza wykazem decyduje wlasciciel)", file=out)
    print("BRAMKA: " + ("ZIELONA" if w["zielona"] else "CZERWONA"), file=out)


def sekcja_docs(w: dict) -> str:
    wiersze = ["| Kryterium | Stan | Liczba |", "|---|---|---:|"]
    for c in w["kryteria"]:
        wiersze.append(f"| {c['opis']} | {c['stan']} | {c['liczba']} |")
    return (f"{ZNACZNIK_OD}\n"
            f"Stan na {w['data']}: bramka **{'zielona' if w['zielona'] else 'czerwona'}**, ustaw w mocy: {w['ustawy_w_mocy']}.\n\n"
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
