"""Bramka rozporzadzen (Refs #107, faza 3 spec 003). Tylko odczyt danych.

Uzycie: python tools/bramka_rozp.py [--out PLIK] [--pokrycie PLIK]
Kod wyjscia: 0 = zielona, 1 = czerwona.
Wyjscia WYLACZNIE: results/bramka_rozp.json i results/pokrycie_rozp.json (nigdy bramka_danych.json
ani pokrycie_6129.json). Katalog danych: PLV_DATA, inaczej ROOT/data, inaczej data glownego repo.

Zakres: wszystkie rozporzadzenia DU z eli_wszystko_inforce.json (dzis 21331). Kryteria:
  1. liczba_aktow  lista ELI niepusta; `oczekiwana` = 21331 z speca (informacja, lista rosnie z dnia na dzien),
  2. ma_tekst      kazdy akt, ktoremu ELI podaje textHTML albo textPDF, ma plik HTML lub PDF (R1),
  3. kolejka_ocr   zaden skan (PDF bez warstwy tekstu) nie czeka na OCR (kolejka_ocr_rozp.kolejka),
  4. brak_tekstu   akty bez textHTML i textPDF w ELI (status `bez_tekstu`): INFORMACJA ze statusem z ELI,
                   nie blokuje (R1 dopuszcza status bez_tekstu z ELI); czerwone tylko dla aktu, ktory
                   bez tekstu nie jest zgodny z ELI (nie zdarza sie: to samo co ma_tekst).
"""
import argparse
import datetime
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))
import fetch_rozp_eli as eli  # noqa: E402
import kolejka_ocr_rozp as kol  # noqa: E402

ROOT = pathlib.Path(__file__).resolve().parent.parent
OCZEKIWANA = 21331
LIMIT_WYPISU = 20


def kryterium(kid: str, opis: str, akty: list[str], uwaga: str = "") -> dict:
    akty = sorted(set(akty))
    return {"id": kid, "opis": opis, "stan": "zielone" if not akty else "czerwone", "liczba": len(akty),
            "akty": akty, **({"uwaga": uwaga} if uwaga else {})}


def sprawdz(pokrycie: dict, kolejka: dict) -> tuple[list[dict], dict]:
    """Czysta funkcja: pokrycie = wynik fetch_rozp_eli.raport, kolejka = kolejka_ocr_rozp.kolejka."""
    akty = pokrycie["akty"]
    n = len(akty)
    k = [{"id": "liczba_aktow", "opis": "liczba rozporzadzen z ELI (inForce), zakres bramki",
          "stan": "zielone" if n else "czerwone", "liczba": n, "akty": [],
          "uwaga": f"oczekiwana wg speca {OCZEKIWANA}" + ("" if n == OCZEKIWANA else f", jest {n}")}]
    k.append(kryterium("ma_tekst", "kazdy akt z textHTML/textPDF w ELI ma plik HTML lub PDF",
                       [a for a, w in akty.items() if w["status"] == "brak"]))
    k.append(kryterium("kolejka_ocr", "brak skanow czekajacych na OCR",
                       [s["akt"] for s in kolejka["skany_do_ocr"]],
                       uwaga=f"OCR wykonany: {kolejka['ocr_wykonany']}"))
    bez = {a: w["status_aktu"] for a, w in akty.items() if w["status"] == "bez_tekstu"}
    info = {"brak_tekstu_wg_eli": bez, "bledy_odczytu_pdf": kolejka["bledy_odczytu"]}
    k.append({"id": "brak_tekstu", "opis": "akty bez tekstu w ELI (status bez_tekstu), informacja", "stan": "zielone",
              "liczba": len(bez), "akty": sorted(bez), "informacja": True})
    return k, info


def zbierz() -> tuple[dict, dict]:
    d = eli.DATA
    lista = eli.wczytaj_liste()
    pokrycie = eli.raport(lista)
    cp = d.parent / "results" / "ocr_noc_triaz.json"
    cache = json.loads(cp.read_text(encoding="utf-8")) if cp.exists() else {}
    kolejka = kol.kolejka(d, cache)
    kryteria, info = sprawdz(pokrycie, kolejka)
    wynik = {"data": datetime.date.today().isoformat(), "zielona": all(c["stan"] == "zielone" for c in kryteria),
             "akty_w_zakresie": pokrycie["liczba"], "pokrycie": pokrycie["podsumowanie"], "info": info,
             "kryteria": kryteria}
    return wynik, pokrycie


def wypisz(w: dict) -> None:
    for c in w["kryteria"]:
        print(f"[{'OK ' if c['stan'] == 'zielone' else 'BRAK'}] {c['id']}: {c['opis']} ({c['liczba']})"
              + (f" - {c['uwaga']}" if c.get("uwaga") else ""))
        if c["stan"] != "zielone" and c["akty"]:
            print(f"       akty: {', '.join(c['akty'][:LIMIT_WYPISU])}" + (" ..." if len(c["akty"]) > LIMIT_WYPISU else ""))
    print("BRAMKA ROZPORZADZEN: " + ("ZIELONA" if w["zielona"] else "CZERWONA"))


def main() -> int:
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--out", default=str(ROOT / "results" / "bramka_rozp.json"))
    ap.add_argument("--pokrycie", default=str(ROOT / "results" / "pokrycie_rozp.json"))
    a = ap.parse_args()
    w, pokrycie = zbierz()
    for plik, tresc in ((a.out, w), (a.pokrycie, pokrycie)):
        p = pathlib.Path(plik)
        p.parent.mkdir(parents=True, exist_ok=True)
        p.write_text(json.dumps(tresc, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    wypisz(w)
    return 0 if w["zielona"] else 1


if __name__ == "__main__":
    sys.exit(main())
