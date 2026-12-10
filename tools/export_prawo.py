"""Eksport danych dla strony z-dykty.pl/prawo (kontrakt wersja "1", patrz docs/kontrakt-prawo.md).

Uzycie: python tools/export_prawo.py --wejscie results --wyjscie dist/prawo

Wejscie (brak pliku = pusta sekcja):
- faults.json: lista usterek {eli, przepis, kategoria, rodzaj, twierdzenie, cytat, link}.
- werdykty_usterek.json: lista {stem, przepis, odeslanie, werdykt, typ, uwaga}. `stem` to
  "RRRR_POZ" -> eli "DU/RRRR/POZ". Klucz dopasowania: (eli, przepis). Gdy dla klucza jest wiele
  werdyktow (rozne odeslania), wybierany jest ten, ktorego `odeslanie` wystepuje w cytacie
  usterki; w ostatecznosci pierwszy. Usterka bez werdyktu ma werdykt/typ/uwaga = null.
- graph.json: {nodes:[{id,etykieta,typ,...}], edges:[{src,dst,typ}]} -> wezly/krawedzie
  (z=src, do=dst, rodzaj=typ); wnioski wezla = liczba usterek aktu o tym eli.
  Tytul aktu = etykieta wezla typu "akt", o ile rozni sie od samego eli, inaczej null.

Wyjscie: indeks.json, wnioski.json, graf.json oraz plaskie pliki akt_<eli z '/' -> '_'>.json.
Tylko stdlib.
"""
import argparse
import hashlib
import json
import subprocess
from datetime import datetime, timezone
from pathlib import Path

WERSJA = "1"
REPO = "Mati46p/pl-law-verify"


def wczytaj(sciezka, domyslne):
    try:
        return json.loads(Path(sciezka).read_text(encoding="utf-8"))
    except (FileNotFoundError, json.JSONDecodeError):
        return domyslne


def id_wniosku(u):
    surowe = "|".join(str(u.get(k, "")) for k in ("eli", "przepis", "rodzaj", "cytat"))
    return hashlib.sha1(surowe.encode("utf-8")).hexdigest()[:12]


def indeks_werdyktow(werdykty):
    wynik = {}
    for w in werdykty:
        eli = "DU/" + w.get("stem", "").replace("_", "/", 1)
        wynik.setdefault((eli, w.get("przepis", "")), []).append(w)
    return wynik


def wybierz_werdykt(lista, cytat):
    if not lista:
        return None
    for w in lista:
        if w.get("odeslanie") and w["odeslanie"] in cytat:
            return w
    return lista[0]


def zbuduj_wnioski(usterki, werdykty):
    idx = indeks_werdyktow(werdykty)
    wynik, widziane = [], set()
    for u in usterki:
        w = wybierz_werdykt(idx.get((u.get("eli", ""), u.get("przepis", ""))), u.get("cytat", ""))
        rek = {
            "id": id_wniosku(u), "eli": u.get("eli", ""), "przepis": u.get("przepis", ""),
            "kategoria": u.get("kategoria", ""), "rodzaj": u.get("rodzaj", ""),
            "werdykt": w.get("werdykt") if w else None, "typ": w.get("typ") if w else None,
            "twierdzenie": u.get("twierdzenie", ""), "cytat": u.get("cytat", ""),
            "link": u.get("link", ""), "uwaga": w.get("uwaga") if w else None,
        }
        if rek["id"] in widziane:
            continue
        widziane.add(rek["id"])
        wynik.append(rek)
    return wynik


def zbuduj_graf(graf, liczniki):
    wezly = [{"id": n["id"], "etykieta": n.get("etykieta") or n["id"], "wnioski": liczniki.get(n["id"], 0)}
             for n in graf.get("nodes", [])]
    kraw = [{"z": e["src"], "do": e["dst"], "rodzaj": e.get("typ", "")} for e in graf.get("edges", [])]
    return wezly, kraw


def commit(korzen):
    try:
        return subprocess.run(["git", "-C", str(korzen), "rev-parse", "HEAD"], capture_output=True,
                              text=True, check=True).stdout.strip() or "nieznany"
    except Exception:
        return "nieznany"


def zapisz(sciezka, obj):
    Path(sciezka).write_text(json.dumps(obj, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")


def eksportuj(wejscie, wyjscie):
    wejscie, wyjscie = Path(wejscie), Path(wyjscie)
    wyjscie.mkdir(parents=True, exist_ok=True)
    wnioski = zbuduj_wnioski(wczytaj(wejscie / "faults.json", []), wczytaj(wejscie / "werdykty_usterek.json", []))
    graf = wczytaj(wejscie / "graph.json", {})
    po_akcie = {}
    for w in wnioski:
        po_akcie.setdefault(w["eli"], []).append(w)
    liczniki = {eli: len(v) for eli, v in po_akcie.items()}
    wezly, kraw = zbuduj_graf(graf, liczniki)
    tytuly = {}
    for n in graf.get("nodes", []):
        if n.get("typ") == "akt" and n.get("etykieta") and n["etykieta"] != n["id"]:
            tytuly[n["id"]] = n["etykieta"]
    elis = sorted(set(po_akcie) | {n["id"] for n in graf.get("nodes", []) if n.get("typ") == "akt"})
    elis = [e for e in elis if e in po_akcie]  # indeks i pliki: tylko akty z wnioskami
    for eli in elis:
        zapisz(wyjscie / f"akt_{eli.replace('/', '_')}.json",
               {"wersja": WERSJA, "eli": eli, "tytul": tytuly.get(eli), "wnioski": po_akcie[eli]})
    wg = lambda k: {x: sum(1 for w in wnioski if w[k] == x) for x in sorted({w[k] for w in wnioski})}
    zapisz(wyjscie / "indeks.json", {
        "wersja": WERSJA, "wygenerowano": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "zrodlo": {"repo": REPO, "commit": commit(Path(__file__).resolve().parent.parent)},
        "statystyki": {"akty": len(elis), "wnioski": len(wnioski),
                       "wg_kategorii": wg("kategoria"), "wg_rodzaju": wg("rodzaj")},
        "akty": [{"eli": e, "tytul": tytuly.get(e), "wnioski": len(po_akcie[e])} for e in elis]})
    zapisz(wyjscie / "wnioski.json", {"wersja": WERSJA, "wnioski": wnioski})
    zapisz(wyjscie / "graf.json", {"wersja": WERSJA, "wezly": wezly, "krawedzie": kraw})
    return len(elis), len(wnioski), len(wezly), len(kraw)


def main():
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("--wejscie", default="results")
    p.add_argument("--wyjscie", default="dist/prawo")
    a = p.parse_args()
    akty, wn, wz, kr = eksportuj(a.wejscie, a.wyjscie)
    print(f"akty={akty} wnioski={wn} wezly={wz} krawedzie={kr}")


if __name__ == "__main__":
    main()
