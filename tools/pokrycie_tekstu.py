"""Pokrycie aktualnym tekstem: dla kazdej ustawy w mocy (status "obowiazujacy" 2865 + "akt posiada tekst jednolity" 821) czy mamy aktualny tekst i z jakiego zrodla.

Uzycie: python tools/pokrycie_tekstu.py [--offline] [--limit N] [--pauza S]
          [--html-tj KAT] [--kondej KAT] [--lawcodex KAT] [--lexifina KAT]
Wejscie: data/lists (obowiazujace ustawy), data/acts (metadane ELI), data/aktualnosc.json,
  zrodla tekstu: data/html_tj (niepusty plik rok_poz.html), data/kondej, data/lawcodex, data/lexifina_pl.
Nowele po t.j.: ELI API /eli/acts/DU/{rok}/{poz}/references (klucz "Akty zmieniajace"; kazdy wpis ma
  {"act": {ELI, announcementDate, ...}}), cache surowej odpowiedzi w data/cache/eli_refs/RRRR_POZ.json.
  --offline: tylko cache, a gdy brak wpisu, pole references z data/acts (inny ksztalt: {"id", "date"}).
Porzadek "po": (rok, pozycja) Dz.U., jak w aktualnosc.py.
Wyjscie: results/pokrycie_tekstu.json, tabela w docs/stan-danych.md (sekcja miedzy znacznikami).
Dane zrodlowe sa niezaufane: czytamy tylko tekst (naglowek YAML parsowany regexem, bez wykonywania).
"""
import argparse
import csv
import json
import re
import time
import urllib.request
from collections import Counter
from pathlib import Path

import aktualnosc

ROOT = Path(__file__).resolve().parent.parent
API = "https://api.sejm.gov.pl/eli/acts/"
STATUSY_W_MOCY = ("obowiązujący", "akt posiada tekst jednolity")  # oba oznaczaja ustawe w mocy
ZRODLA = ("html_tj", "lawcodex", "lexifina", "kondej")  # kolejnosc pierwszenstwa
ZNACZNIK_OD = "<!-- pokrycie_tekstu:start -->"
ZNACZNIK_DO = "<!-- pokrycie_tekstu:end -->"
ELI_RE = re.compile(r"^DU/(\d{4})/(\d+)$")
CYTAT_RE = re.compile(r"Dz\.\s?U\.\s*(\d{4})(?:\s+nr\s*\d+)?\s+poz\.\s*(\d+)")
NAZWA_RE = re.compile(r"^du-(\d{4})-(\d+)(?:-|\.md$)")
PRZESUN_BAJTY = 4096


# ---------- mapowanie identyfikatorow ----------

def eli_z_tekstu(identyfikator: str | None, cytat: str | None = None, nazwa: str | None = None) -> str | None:
    """Mapuje akt LawCodex na ELI: identyfikator DU/rok/poz, potem adres "Dz.U. rok ... poz. N", potem nazwa pliku."""
    if identyfikator and ELI_RE.match(identyfikator.strip()):
        return identyfikator.strip()
    if cytat:
        m = CYTAT_RE.search(cytat)
        if m:
            return f"DU/{m.group(1)}/{int(m.group(2))}"
    if nazwa:
        m = NAZWA_RE.match(nazwa)
        if m:
            return f"DU/{m.group(1)}/{int(m.group(2))}"
    return None


def eli_z_cytatu_tj(tekst: str | None) -> str | None:
    """"Dz.U. 2026 poz. 795" -> DU/2026/795 (pole consolidated_text LawCodex)."""
    return eli_z_tekstu(None, tekst)


def naglowek(tekst: str) -> dict:
    """Pola `klucz: "wartosc"` z bloku --- ... --- na poczatku pliku (plaskie, bez YAML)."""
    if not tekst.startswith("---"):
        return {}
    koniec = tekst.find("\n---", 3)
    blok = tekst[3:koniec if koniec > 0 else PRZESUN_BAJTY]
    out = {}
    for linia in blok.splitlines():
        m = re.match(r"^([A-Za-z_]+):\s*(.*)$", linia)
        if m:
            out[m.group(1)] = m.group(2).strip().strip('"')
    return out


# ---------- zrodla tekstu ----------

def wczytaj_html_tj(kat: Path) -> set[str]:
    out = set()
    if kat.is_dir():
        for p in kat.glob("*.html"):
            if p.stat().st_size > 0 and re.match(r"^\d{4}_\d+$", p.stem):
                rok, poz = p.stem.split("_")
                out.add(f"DU/{rok}/{int(poz)}")
    return out


def wczytaj_kondej(kat: Path) -> dict[str, dict]:
    out = {}
    for p in (kat / "unified" / "akty" / "DU").glob("*/*/akt.md"):
        out[f"DU/{p.parent.parent.name}/{int(p.parent.name)}"] = {"stan_na": naglowek(p.read_text(encoding="utf-8")[:PRZESUN_BAJTY]).get("stan_na")}
    return out


def wczytaj_lawcodex(kat: Path) -> tuple[dict[str, dict], list[str]]:
    """(ELI -> metadane, lista plikow bez mapowania). Zakres: konstytucja, kodeksy, ustawy, dekrety."""
    mapa, niezmapowane = {}, []
    for podkat in ("konstytucja", "kodeksy", "ustawy", "dekrety"):
        for p in sorted((kat / podkat).rglob("*.md")):
            h = naglowek(p.read_text(encoding="utf-8")[:PRZESUN_BAJTY])
            eli = eli_z_tekstu(h.get("identifier"), h.get("official_citation"), p.name)
            if not eli:
                niezmapowane.append(str(p.relative_to(kat)).replace("\\", "/"))
                continue
            mapa[eli] = {"text_version": h.get("text_version"), "tj": eli_z_cytatu_tj(h.get("consolidated_text")),
                         "last_amended": h.get("last_amended"), "text_format": h.get("text_format"),
                         "podkatalog": podkat, "retrieved": h.get("retrieved"),
                         "plik": str(p.relative_to(kat)).replace("\\", "/")}
    return mapa, niezmapowane


def wczytaj_lexifina(kat: Path) -> dict[str, dict]:
    out = {}
    p = kat / "data" / "ustawy.csv"
    if p.is_file():
        for w in csv.DictReader(p.open(encoding="utf-8")):
            if w.get("eli"):
                out[w["eli"]] = {"tj": w.get("tekst_jednolity") or None, "w_zyciu_od": w.get("w_zyciu_od") or None}
    p = kat / "akty.csv"
    if p.is_file():  # kodeksy: wiersze z tekstem ogloszonym (rodzaj "tekst ogłoszony") to akty pierwotne
        for w in csv.DictReader(p.open(encoding="utf-8")):
            if w.get("rodzaj", "").startswith("tekst og") and w.get("eli"):
                out.setdefault(w["eli"], {"tj": None, "w_zyciu_od": w.get("w_zyciu_od") or None})
    return out


# ---------- nowele po t.j. ----------

def zmieniajace(refs: dict) -> list[str]:
    """Znormalizowane ELI aktow zmieniajacych z odpowiedzi /references ({"act": {...}}) albo z pola references
    metadanych aktu ({"id": ...}). Klucze maja zepsute polskie znaki: dopasowanie po prefiksie."""
    out = []
    for k, v in (refs or {}).items():
        if k.startswith(aktualnosc.PREFIKS_ZMIENIAJACE):
            for w in v:
                eli = (w.get("act") or {}).get("ELI") or w.get("id")
                if eli:
                    out.append(eli)
    return sorted(set(out), key=aktualnosc.pozycja)


def tj_z_refs(refs: dict) -> list[str]:
    out = []
    for k, v in (refs or {}).items():
        if k.startswith(aktualnosc.PREFIKS_TJ):
            for w in v:
                eli = (w.get("act") or {}).get("ELI") or w.get("id")
                if eli:
                    out.append(eli)
    return sorted(set(out), key=aktualnosc.pozycja)


def nowele_po(refs: dict, tj: str | None) -> list[str]:
    zm = zmieniajace(refs)
    if tj:
        return [z for z in zm if aktualnosc.pozycja(z) > aktualnosc.pozycja(tj)]
    return zm


def pobierz_refs(eli: str, cache: Path, offline: bool, acts: Path, pauza: float) -> tuple[dict | None, str]:
    """(refs, skad): skad in cache | api | acts | brak. Surowa odpowiedz /references trafia do cache."""
    _, rok, poz = eli.split("/")
    p = cache / f"{rok}_{poz}.json"
    if p.is_file():
        return json.loads(p.read_text(encoding="utf-8")), "cache"
    if not offline:
        for proba in range(3):
            try:
                time.sleep(pauza)
                req = urllib.request.Request(f"{API}DU/{rok}/{poz}/references", headers={"User-Agent": "pl-law-verify/0.1"})
                with urllib.request.urlopen(req, timeout=60) as r:
                    d = json.load(r)
                cache.mkdir(parents=True, exist_ok=True)
                p.write_text(json.dumps(d, ensure_ascii=False), encoding="utf-8")
                return d, "api"
            except Exception as e:  # WAF, timeout: dluzsza przerwa
                print("blad", eli, e, flush=True)
                time.sleep(30 * (proba + 1))
    z = acts / rok / f"{poz}.json"
    if z.is_file():
        return json.loads(z.read_text(encoding="utf-8")).get("references") or {}, "acts"
    return None, "brak"


# ---------- skladanie wyniku ----------

def wpis_aktu(eli: str, tytul: str | None, status: str | None, refs: dict | None, skad_refs: str, zrodla: dict, daty_list: dict) -> dict:
    tj_all = tj_z_refs(refs)
    tj = max(tj_all, key=aktualnosc.pozycja) if tj_all else None
    po = nowele_po(refs, tj)
    lc = zrodla["lawcodex_meta"].get(eli)
    lx = zrodla["lexifina_meta"].get(eli)
    ma = {"html_tj": eli in zrodla["html_tj"], "lawcodex": lc is not None, "lexifina": lx is not None,
          "kondej": eli in zrodla["kondej"]}
    pierwsze = next((z for z in ZRODLA if ma[z]), None)
    # czy zrodlo opiera sie na najnowszym t.j. (lub, bez t.j., czy akt nie ma zmian)
    na_biezacym = {}
    if ma["lawcodex"]:
        na_biezacym["lawcodex"] = (lc["tj"] == tj) if tj else (not po)
    if ma["lexifina"]:
        na_biezacym["lexifina"] = (lx["tj"] == tj) if tj else (not po)
    if ma["html_tj"]:
        na_biezacym["html_tj"] = tj is not None  # data/html_tj pobiera fetch_tj.py: najnowszy t.j. z references
    return {"eli": eli, "tytul": tytul, "status": status, "tj": tj, "data_tj": daty_list.get(tj) if tj else None,
            "zrodla": [z for z in ZRODLA if ma[z]], "zrodlo_glowne": pierwsze,
            "na_biezacym_tj": na_biezacym, "lawcodex_wersja": lc["text_version"] if lc else None,
            "lawcodex_tj": lc["tj"] if lc else None, "nowele_po_tj": len(po), "nowele_po_tj_eli": po,
            "refs_skad": skad_refs}


def podsumuj(wpisy: list[dict], zrodla: dict, ustawy: set[str], lc_nie: list[str]) -> dict:
    n = len(wpisy)
    ma_tj = [w for w in wpisy if w["tj"]]
    z_tekstem = [w for w in wpisy if w["zrodla"]]
    lc_ust = set(zrodla["lawcodex_meta"])
    ostatnie = Counter(w["zrodlo_glowne"] or "brak" for w in wpisy)
    return {
        "ustawy_w_mocy": n,
        "z_jakims_tekstem": len(z_tekstem),
        "bez_zadnego_tekstu": n - len(z_tekstem),
        "zrodlo_glowne": dict(ostatnie),
        "ile_ma_zrodlo": {z: sum(1 for w in wpisy if z in w["zrodla"]) for z in ZRODLA},
        "z_tj": len(ma_tj),
        "bez_zadnego_tj": n - len(ma_tj),
        "bez_tj_ze_zmianami": sum(1 for w in wpisy if not w["tj"] and w["nowele_po_tj"]),
        "bez_tj_bez_zmian_tekst_pierwotny_aktualny": sum(1 for w in wpisy if not w["tj"] and not w["nowele_po_tj"]),
        "z_nowela_po_tj": sum(1 for w in ma_tj if w["nowele_po_tj"]),
        "nowele_po_tj_razem": sum(w["nowele_po_tj"] for w in ma_tj),
        "lawcodex_na_najnowszym_tj": sum(1 for w in wpisy if w["na_biezacym_tj"].get("lawcodex")),
        "lexifina_na_najnowszym_tj": sum(1 for w in wpisy if w["na_biezacym_tj"].get("lexifina")),
        "wg_statusu": {st: {"ustaw": sum(1 for w in wpisy if w["status"] == st),
                            "z_tj": sum(1 for w in wpisy if w["status"] == st and w["tj"]),
                            "z_nowela_po_tj": sum(1 for w in wpisy if w["status"] == st and w["tj"] and w["nowele_po_tj"])}
                       for st in STATUSY_W_MOCY},
        "lawcodex_wersje": dict(Counter(w["lawcodex_wersja"] for w in wpisy if w["lawcodex_wersja"])),
        "refs_skad": dict(Counter(w["refs_skad"] for w in wpisy)),
        "lawcodex_mapowanie": {
            "plikow": len(lc_ust) + len(lc_nie), "zmapowanych_na_eli": len(lc_ust),
            "bez_mapowania_eli": len(lc_nie),
            "odsetek_bez_mapowania": round(len(lc_nie) / (len(lc_ust) + len(lc_nie)), 4) if lc_ust or lc_nie else None,
            "poza_naszymi_ustawami_w_mocy": len(lc_ust - ustawy),
            "naszych_ustaw_nieobecnych_w_lawcodex": len(ustawy - lc_ust),
            "bez_mapowania_przyklady": lc_nie[:10]},
    }


def tabela_md(p: dict) -> str:
    n = p["ustawy_w_mocy"]
    pct = lambda x: f"{100 * x / n:.1f}%" if n else "-"
    w = ["| Zrodlo tekstu | Ustaw | Udzial |", "|---|---:|---:|"]
    for z in ZRODLA:
        w.append(f"| {z} (jako zrodlo, moze sie nakladac) | {p['ile_ma_zrodlo'][z]} | {pct(p['ile_ma_zrodlo'][z])} |")
    w += [f"| zrodlo glowne: {z} | {c} | {pct(c)} |" for z, c in sorted(p["zrodlo_glowne"].items())]
    w += ["", "| Miara | Ustaw | Udzial |", "|---|---:|---:|",
          f"| ustawy w mocy (obowiazujace + z t.j. w statusie) | {n} | 100% |",
          f"| z jakimkolwiek tekstem | {p['z_jakims_tekstem']} | {pct(p['z_jakims_tekstem'])} |",
          f"| z tekstem jednolitym (t.j.) w ELI | {p['z_tj']} | {pct(p['z_tj'])} |",
          f"| bez zadnego t.j. | {p['bez_zadnego_tj']} | {pct(p['bez_zadnego_tj'])} |",
          f"| z nowela po najnowszym t.j. | {p['z_nowela_po_tj']} | {pct(p['z_nowela_po_tj'])} |",
          f"| nowele po t.j. razem | {p['nowele_po_tj_razem']} | |",
          f"| LawCodex oparty na najnowszym t.j. | {p['lawcodex_na_najnowszym_tj']} | {pct(p['lawcodex_na_najnowszym_tj'])} |",
          f"| lexifina oparta na najnowszym t.j. | {p['lexifina_na_najnowszym_tj']} | {pct(p['lexifina_na_najnowszym_tj'])} |"]
    m = p["lawcodex_mapowanie"]
    w += ["", f"Mapowanie LawCodex na ELI: {m['zmapowanych_na_eli']} z {m['plikow']} plikow, bez mapowania "
          f"{m['bez_mapowania_eli']} ({100 * (m['odsetek_bez_mapowania'] or 0):.2f}%); "
          f"{m['poza_naszymi_ustawami_w_mocy']} aktow LawCodex poza naszymi ustawami w mocy, "
          f"{m['naszych_ustaw_nieobecnych_w_lawcodex']} naszych ustaw nieobecnych w LawCodex."]
    return "\n".join(w)


def wpisz_do_docs(plik: Path, tabela: str) -> None:
    blok = f"{ZNACZNIK_OD}\n{tabela}\n{ZNACZNIK_DO}"
    tekst = plik.read_text(encoding="utf-8") if plik.is_file() else ""
    if ZNACZNIK_OD in tekst and ZNACZNIK_DO in tekst:
        i, j = tekst.index(ZNACZNIK_OD), tekst.index(ZNACZNIK_DO) + len(ZNACZNIK_DO)
        tekst = tekst[:i] + blok + tekst[j:]
    else:
        tekst = tekst.rstrip("\n") + "\n\n## Pokrycie aktualnym tekstem ustaw\n\n" \
            "Generuje `python tools/pokrycie_tekstu.py` (Refs #69). Szczegoly per ustawa: `results/pokrycie_tekstu.json`.\n\n" + blok + "\n"
    plik.write_text(tekst, encoding="utf-8", newline="\n")


def ustawy_w_mocy(lists: Path) -> dict[str, dict]:
    out = {}
    for f in sorted(lists.glob("DU_*.json")):
        for i in json.loads(f.read_text(encoding="utf-8")).get("items", []):
            if i.get("type") == "Ustawa" and i.get("status") in STATUSY_W_MOCY:
                out[i["ELI"]] = {"tytul": i.get("title"), "status": i["status"]}
    return out


def daty_ogloszen(lists: Path) -> dict[str, str]:
    out = {}
    for f in lists.glob("DU_*.json"):
        for i in json.loads(f.read_text(encoding="utf-8")).get("items", []):
            out[i["ELI"]] = i.get("announcementDate")
    return out


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    d = ROOT / "data"
    ap.add_argument("--offline", action="store_true")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--pauza", type=float, default=1.5, help="sekundy miedzy zapytaniami do API")
    ap.add_argument("--html-tj", default=str(d / "html_tj"))
    ap.add_argument("--kondej", default=str(d / "kondej"))
    ap.add_argument("--lawcodex", default=str(d / "lawcodex"))
    ap.add_argument("--lexifina", default=str(d / "lexifina_pl"))
    ap.add_argument("--out", default=str(ROOT / "results" / "pokrycie_tekstu.json"))
    ap.add_argument("--tekst-aktualny", default=str(ROOT / "results" / "tekst_aktualny.json"))
    ap.add_argument("--docs", default=str(ROOT / "docs" / "stan-danych.md"))
    a = ap.parse_args()
    ustawy = ustawy_w_mocy(d / "lists")
    daty = daty_ogloszen(d / "lists")
    lc_meta, lc_nie = wczytaj_lawcodex(Path(a.lawcodex))
    zrodla = {"html_tj": wczytaj_html_tj(Path(a.html_tj)), "kondej": wczytaj_kondej(Path(a.kondej)),
              "lawcodex_meta": lc_meta, "lexifina_meta": wczytaj_lexifina(Path(a.lexifina))}
    eli_lista = sorted(ustawy, key=aktualnosc.pozycja)
    if a.limit:
        eli_lista = eli_lista[:a.limit]
    wpisy = []
    for eli in eli_lista:
        refs, skad = pobierz_refs(eli, d / "cache" / "eli_refs", a.offline, d / "acts", a.pauza)
        wpisy.append(wpis_aktu(eli, ustawy[eli]["tytul"], ustawy[eli]["status"], refs, skad, zrodla, daty))
    p = podsumuj(wpisy, zrodla, set(ustawy), lc_nie)
    ta = Path(a.tekst_aktualny)
    if ta.is_file() and not a.limit:  # licznik aktualnych z tools/tekst_aktualny.py (Refs #70)
        p["tekst_aktualny"] = json.loads(ta.read_text(encoding="utf-8")).get("podsumowanie")
    out = Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"podsumowanie": p, "akty": wpisy}, ensure_ascii=False, indent=1) + "\n",
                   encoding="utf-8", newline="\n")
    if not a.limit:
        wpisz_do_docs(Path(a.docs), tabela_md(p))
    print(json.dumps(p, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
