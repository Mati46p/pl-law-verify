"""Najnowsza wersja tekstu dla kazdej ustawy w mocy i ocena, czy jest aktualna (Refs #70).

Uzycie: python tools/tekst_aktualny.py [--limit N] [--na-dzien RRRR-MM-DD] [--bez-tekstow]
Wejscie: data/lists (ustawy w mocy), data/acts (metadane ELI, offline) i zrodla tekstu:
  data/lawcodex (md z naglowkiem), data/lexifina_pl (ustawa/RRRR/POZ: README.md + art-*.md),
  data/html_tj (rok_poz.html z fetch_tj.py). data/ocr_uklad (OCR skanu aktu, p-N.txt; wersja = data ogloszenia, zrodlo najslabsze).
  data/pdf_u (tekst ujednolicony Kancelarii Sejmu, odczyt tekst_u.py, stan na aktualnosc.STAN_NA).
Dowod aktualnosci (decyzja wlasciciela 2026-12-22): results/dowod_aktualnosci.json (dowod_aktualnosci.py). Ustawa, ktorej nowele
  wymienia naglowek U, dostaje tekst pdf_u; ustawa bez nowel albo z dowodem "bez zmiany" zostaje przy najlepszym tekscie bazy
  (data wersji >= data bazy); reszta wymaga nakladki brakujacych nowel (`do_nalozenia`). Bez dowodu ustawa nie jest aktualna.
Kolejnosc: dowod_aktualnosci -> tekst_aktualny -> nakladka/uruchom -> tekst_aktualny --po-nakladce (sam wykaz, bez zapisu tekstow).
Ustawa, ktora nie wymaga nakladania nowel, bierze tekst urzedowy (t.j. albo ogloszony z ELI) przed zbiorami wtornymi: LawCodex ma
  akty z poprzestawiana kolejnoscia i bez art. 1 (DU/1995/504, DU/1996/409). Nowele nakladamy na tekst, na ktorym je czytano.
Data wersji tekstu:
  lawcodex: t.j. -> data obwieszczenia t.j.; tekst ogloszony -> data ogloszenia aktu; tekst ujednolicony
    (Kancelaria Sejmu) -> data pobrania (`retrieved`, gorne ograniczenie: stan na pobranie);
  lexifina: "stan na RRRR-MM-DD" z README (data wejscia w zycie ostatniej ujetej zmiany), inaczej w_zyciu_od z
    ustawy.csv, inaczej data obwieszczenia t.j./aktu;
  html_tj: data obwieszczenia najnowszego t.j. (fetch_tj.py pobiera najnowszy).
Wybor: najpozniejsza data wersji; remis rozstrzyga kolejnosc html_tj, lawcodex, lexifina.
czy_aktualny = data_wersji >= data wejscia w zycie ostatniej noweli po t.j. (brak noweli = aktualny); data
  wejscia z references, a gdy jej brak, data ogloszenia noweli. Z --na-dzien noweli liczy sie tylko z wejsciem
  <= dzien (jak aktualnosc.nowele_po), a wersje pozniejsze niz dzien sa pomijane.
Weryfikacja (#70): na probie 10 aktow lawcodex z nowela po t.j. zmiany z ostatniej noweli sa w tekscie (porownanie z ELI text.html/pdf), data pobrania jako data wersji zostaje.
Przyczyna nieaktualnosci: "nowela_po_wersji" (z polem nakladka_potrzebna=true) (zrodlo starsze niz nowela) albo "bez_tekstu".
Wyjscie: results/tekst_aktualny_nieaktualne.json (same nieaktualne), data/tekst_aktualny/<RRRR_POZ>.txt (tekst bez naglowka; gitignore), results/tekst_aktualny.json
  {podsumowanie, akty:[{akt, zrodlo, data_wersji, ostatnia_nowela, czy_aktualny, przyczyna}]}.
Dane zrodlowe sa niezaufane: czytamy tylko tekst (regex, bez wykonywania).
"""
import argparse
import hashlib
import functools
import json
import os
import re
from collections import Counter
from concurrent.futures import ProcessPoolExecutor, ThreadPoolExecutor
from pathlib import Path

import aktualnosc
import tekst_u
import nowele_po_tj
import pokrycie_tekstu as pt
import zrodla_tekstu
from tekst_do_html import popraw_cudzyslowy_ocr

ROOT = Path(__file__).resolve().parent.parent
STAN_NA_RE = re.compile(r"stan na (\d{4}-\d{2}-\d{2})")


def tekst_lawcodex(kat: Path, plik: str) -> str:
    t = (kat / plik).read_text(encoding="utf-8")
    koniec = t.find("\n---", 3) if t.startswith("---") else -1
    return t[koniec + 4:].lstrip("\n") if koniec > 0 else t


def tekst_lexifina(kat: Path, eli: str) -> tuple[str, str | None] | None:
    _, rok, poz = eli.split("/")
    d = kat / "ustawa" / rok / str(int(poz))
    czesci = ([d / "README.md"] if (d / "README.md").is_file() else []) + sorted(d.glob("art-*.md"))
    if not czesci or not any(c.name.startswith("art-") for c in czesci):
        return None
    tekst = "\n\n".join(c.read_text(encoding="utf-8") for c in czesci)
    m = STAN_NA_RE.search(tekst[:2000])
    return tekst, (m.group(1) if m else None)


def tekst_html(plik: Path) -> str:
    h = plik.read_text(encoding="utf-8", errors="replace")
    h = re.sub(r"(?is)<(script|style).*?</\1>", " ", h)
    h = re.sub(r"(?i)<br\s*/?>|</(p|div|tr|li|h\d)>", "\n", h)
    return re.sub(r"[ \t]+", " ", re.sub(r"<[^>]+>", "", h)).strip()


def tekst_ocr(kat: Path, rok: str, poz: str) -> str | None:
    """Tekst z OCR ukladu (data/ocr_uklad/RRRR_POZ/p-N.txt): strony po kolei, naglowki i stopki odfiltrowane juz w ocr_uklad."""
    d = kat / f"{rok}_{poz}"
    if not d.is_dir():
        return None
    strony = sorted(d.glob("p-*.txt"), key=lambda p: int(p.stem.split("-")[1]))
    if not strony:
        return None
    wiersze = chr(10).join(p.read_text(encoding="utf-8", errors="replace").strip() for p in strony).split(chr(10))
    # Strona Dz.U. mieści kilka aktów: ogon poprzedniego aktu (przed tytulem) i poczatek nastepnego (po podpisie) tna sie
    start = next((i for i, w in enumerate(wiersze) if re.match(r"USTAWA(\s|$)", w.strip())), None)
    if start is not None:
        wiersze = wiersze[start - 1:] if start and re.fullmatch(r"\d{1,4}", wiersze[start - 1].strip()) else wiersze[start:]
        koniec = next((i for i, w in enumerate(wiersze) if re.match(r"(Prezydent Rzeczypospolitej Polskiej|Marsza.ek Sejmu)\s*:", w.strip())), None)
        if koniec is not None:
            wiersze = wiersze[:koniec + 1]
    t = chr(10).join(popraw_cudzyslowy_ocr(w) for w in wiersze).strip()
    return t or None


RECZNE = ROOT / "data" / "tekst_reczny"  # w repo: <rok>_<poz> tekstu jednolitego


# Akty do nalozenia nowel, ktorych tekst w LawCodex jest poprzestawiany: baza to tekst ogloszony z ELI.
POSZATKOWANE = frozenset({"DU/1995/25", "DU/1995/504", "DU/1996/409"})
# LawCodex ma pod tymi pozycjami tresc INNEJ ustawy (sasiednia pozycja Dz.U.); zostaje tekst ogloszony z ELI.
# Wykryte i pilnowane przez zgodnosc_tytulu.py (Refs #105).
CUDZA_TRESC = frozenset({"DU/1990/171", "DU/1991/7", "DU/1991/371", "DU/1992/85", "DU/1996/401", "DU/2009/1709",
                         "DU/2013/1036", "DU/2016/738", "DU/2018/1693"})


def kandydaci(eli: str, tj: str | None, ogl: dict, zr: dict, na_dzien: str | None) -> list[dict]:
    """Wersje tekstu aktu: {zrodlo, data_wersji, baza, wczytaj}; wczytaj() zwraca tekst."""
    out = []
    pierwotna = ogl.get(eli)
    # plik html_tj starszego t.j. (nowy ogloszono po pobraniu) nie jest tekstem nowego
    if eli in zr["html_tj"] and tj and zr.get("tj_index", {}).get(eli, {}).get("tj", tj) == tj:
        _, rok, poz = eli.split("/")
        out.append({"zrodlo": "html_tj", "data_wersji": ogl.get(tj), "baza": tj,
                    "wczytaj": lambda: tekst_html(zr["html_tj_kat"] / f"{rok}_{poz}.html")})
    lc = zr["lawcodex_meta"].get(eli)
    _, rok, poz = eli.split("/")
    if pierwotna and f"{rok}_{poz}" in zr.get("html", ()):
        out.append({"zrodlo": "html", "data_wersji": pierwotna, "baza": eli,
                    "wczytaj": lambda: tekst_html(zr["html_kat"] / f"{rok}_{poz}.html")})
    if lc and eli not in CUDZA_TRESC | POSZATKOWANE:
        wers = lc.get("text_version") or ""
        if lc.get("tj"):
            d, baza = ogl.get(lc["tj"]), lc["tj"]
        elif wers.startswith("tekst og"):
            d, baza = pierwotna, eli
        else:  # tekst ujednolicony (Kancelaria Sejmu): stan na pobranie
            d, baza = lc.get("retrieved"), None
        out.append({"zrodlo": "lawcodex", "data_wersji": d, "baza": baza, "wersja": wers,
                    "wczytaj": lambda lc=lc: tekst_lawcodex(zr["lawcodex_kat"], lc["plik"])})
    lx = zr["lexifina_meta"].get(eli) if eli not in CUDZA_TRESC | POSZATKOWANE else None
    if lx:
        wynik = tekst_lexifina(zr["lexifina_kat"], eli)
        if wynik:
            tekst, stan = wynik
            d = stan or lx.get("w_zyciu_od") or ogl.get(lx.get("tj") or eli)
            out.append({"zrodlo": "lexifina", "data_wersji": d, "baza": lx.get("tj"), "wczytaj": lambda t=tekst: t})
    _, rok, poz = eli.split("/")
    if pierwotna and zr.get("ocr_kat") and (zr["ocr_kat"] / f"{rok}_{poz}").is_dir():
        # OCR skanu aktu ogloszonego: wersja = data ogloszenia (najslabsze zrodlo, wygrywa tylko gdy innych brak)
        out.append({"zrodlo": "ocr_uklad", "data_wersji": pierwotna, "baza": eli,
                    "wczytaj": lambda: tekst_ocr(zr["ocr_kat"], rok, poz) or ""})
    wlasny = RECZNE / f"{rok}_{poz}.txt"
    if pierwotna and wlasny.is_file():  # akt ogloszony przepisany z obrazu: w ELI tylko skan, a LawCodex gubil artykuly (Refs #105)
        out = [k for k in out if k["baza"] != eli]
        out.append({"zrodlo": "ocr_uklad", "data_wersji": pierwotna, "baza": eli, "wczytaj": lambda: wlasny.read_text(encoding="utf-8")})
    if tj and tj != eli and ogl.get(tj) and zr.get("ocr_kat"):
        _, rtj, ptj = tj.split("/")
        reczny = RECZNE / f"{rtj}_{ptj}.txt"
        if reczny.is_file():  # skan przepisany z obrazu, bo OCR gubil wiersze (Refs #105); jedyne zrodlo tej wersji
            out = [k for k in out if k["baza"] != tj]
            out.append({"zrodlo": "ocr_uklad", "data_wersji": ogl[tj], "baza": tj, "wczytaj": lambda: reczny.read_text(encoding="utf-8")})
            return [k for k in out if k["data_wersji"] and not (na_dzien and k["data_wersji"] > na_dzien)]
        if (zr["ocr_kat"] / f"{rtj}_{ptj}").is_dir():  # skan obwieszczenia z tekstem jednolitym (np. DU/1932/236 <- DU/1934/364)
            out.append({"zrodlo": "ocr_uklad", "data_wersji": ogl[tj], "baza": tj,
                        "wczytaj": lambda: tekst_ocr(zr["ocr_kat"], rtj, ptj) or ""})
    return [k for k in out if k["data_wersji"] and not (na_dzien and k["data_wersji"] > na_dzien)]


def odczyt_u(zadanie: tuple[str, str, list, list, list]) -> tuple[str, dict]:
    """(ELI, sciezka PDF, reczne rozstrzygniecia brzmien, daty wejscia nowel z naglowka, akty naglowka, na ktorym stoi dowod) -> (ELI, wynik tekst_u.odczytaj albo {"blad"})."""
    eli, plik, reczne, daty, akty = zadanie
    try:
        w = tekst_u.odczytaj(Path(plik), aktualnosc.STAN_NA, reczne, daty)
        return eli, w if tekst_u.naglowek(w["adnotacja"]) == set(akty) else {"blad": "naglowek_u_nieodswiezony"}
    except ValueError as e:
        reczny = RECZNE / f"U_{Path(plik).stem}.txt"  # zepsuta czcionka: tekst przepisany z obrazu stron
        if str(e) == tekst_u.ZEPSUTA and reczny.is_file():
            return eli, {"tekst": reczny.read_text(encoding="utf-8"), "nierozstrzygniete": []}
        return eli, {"blad": str(e)}


def zastosuj_dowod(w: dict, d: dict | None, kand: list[dict], ogl: dict, priorytet, u: dict | None) -> tuple[dict, dict | None]:
    """Wpis wykazu wg dowodu aktualnosci: wybor tekstu zgodnego z baza dowodu, `dowod_aktualnosci` i nowele do nalozenia.
    `u`: odczyt tekstu U (albo None). Zwraca (wpis, wybrany kandydat)."""
    w = {**w, "dowod_aktualnosci": None, "czy_aktualny": False}
    w.pop("nakladka_potrzebna", None)
    if d is None:
        return {**w, "przyczyna": "brak_dowodu"}, None
    baza = ogl.get(d["baza"]) or ""
    dobre = [k for k in kand if (k.get("baza") or d["baza"]) == d["baza"] and k["data_wersji"] >= baza]
    k = max(dobre, key=lambda x: (x["data_wersji"], -list(priorytet).index(x["zrodlo"])), default=None)
    if not d["do_nalozenia"]:  # sam tekst bazy jest aktualny, wiec wygrywa urzedowy
        k = next((x for z in ("html_tj", "html") for x in dobre if x["zrodlo"] == z and x["baza"] == d["baza"]), k)
    powod_u = None
    # swiezy t.j. bez HTML w ELI: tekst U opracowany na jego podstawie to jedyny tekst tej wersji (23 ustawy, 2026-12-22)
    if d["naglowek_u_zgodny"] and (d["dowod"] == "naglowek_u" or d["do_nalozenia"] or not dobre):
        if u and "blad" not in u and not u["nierozstrzygniete"]:
            k = {"zrodlo": "pdf_u", "data_wersji": aktualnosc.STAN_NA, "baza": d["baza"], "wczytaj": lambda: u["tekst"]}
        else:
            powod_u = (u or {}).get("blad") or ("niejasna_wersja" if u else "brak_pliku_u")
    if k is None:
        return {**w, "przyczyna": "brak_tekstu_bazy"}, None
    w.update(zrodlo=k["zrodlo"], data_wersji=k["data_wersji"], baza=d["baza"], przyczyna=None)
    if powod_u:  # nowele potwierdzone tylko naglowkiem U nie sa w innym tekscie: trzeba je nalozyc
        do = [z for z, x in d["nowele"].items() if x in (None, "naglowek_u")]
        w["tekst_u"] = powod_u
    else:
        do = d["do_nalozenia"]
    if do:
        return {**w, "przyczyna": "nowela_po_wersji", "nakladka_potrzebna": True, "do_nalozenia": do}, k
    return {**w, "czy_aktualny": True, "dowod_aktualnosci": d["dowod"]}, k


def data_ostatniej_nowelki(meta: dict, po: list[str], ogl: dict) -> str | None:
    wej = aktualnosc.wejscia_zmian(meta)
    daty = [wej.get(z) or ogl.get(z) for z in po]
    daty = [d for d in daty if d]
    return max(daty) if daty else None


def wpis(eli: str, meta: dict, ogl: dict, zr: dict, na_dzien: str | None, u: dict | None = None) -> tuple[dict, str | None]:
    tj = aktualnosc.najnowszy_tj(meta, na_dzien, ogl if na_dzien else None)
    po = aktualnosc.nowele_po(meta, tj, na_dzien)
    ost = data_ostatniej_nowelki(meta, po, ogl)
    kand = kandydaci(eli, tj, ogl, zr, na_dzien)
    if not kand:
        return {"akt": eli, "zrodlo": None, "data_wersji": None, "ostatnia_nowela": ost, "czy_aktualny": False,
                "przyczyna": "bez_tekstu", "zrodla_dostepne": []}, None
    najlepszy = max(kand, key=lambda k: (k["data_wersji"], -list(zr["priorytet"]).index(k["zrodlo"])))
    ok = not ost or najlepszy["data_wersji"] >= ost
    w = {"akt": eli, "zrodlo": najlepszy["zrodlo"], "data_wersji": najlepszy["data_wersji"], "ostatnia_nowela": ost,
         "czy_aktualny": ok, "przyczyna": None if ok else "nowela_po_wersji",
         **({} if ok else {"nakladka_potrzebna": True}),  # ELI nie wystawia osobnego tekstu ujednoliconego
         "zrodla_dostepne": {k["zrodlo"]: k["data_wersji"] for k in kand}}
    if najlepszy.get("baza"):
        w["baza"] = najlepszy["baza"]
    if zr.get("dowody") is not None and not na_dzien and eli in zr["dowody"]:
        w, k = zastosuj_dowod(w, zr["dowody"][eli], kand, ogl, zr["priorytet"], u)
        return w, k["wczytaj"]() if k else None
    return w, najlepszy["wczytaj"]()


def uzupelnij_z_acts(acts: Path, ustawy: dict, ogl: dict, od_roku: int = 0) -> list[str]:
    """Ustawy w mocy z metadanych (data/acts/RRRR/POZ.json), ktorych nie ma jeszcze w wykazach roczników (data/lists):
    swieze akty (DU/2026/1686, 1703, 1709, 1713 #105) mialy OCR, ale bez wpisu w wykazie nie mialy daty ogloszenia,
    wiec zrodlo ocr_uklad nie wchodzilo do wyboru. Filtr jak ustawy_w_mocy (ustawa, status w mocy) plus data ogloszenia
    (bez niej brak wersji tekstu) i rok >= `od_roku` (pierwszy rok wykazow). Uszkodzony JSON jest pomijany. Dopisuje do `ustawy` i `ogl` w miejscu; zwraca dopisane ELI."""
    def bajty(f: Path) -> bytes | None:
        try:
            return f.read_bytes()
        except OSError:
            return None

    nowe = []
    pliki = sorted(acts.glob("*/*.json"))
    with ThreadPoolExecutor(16) as ex:  # 27 tys. malych plikow: po kolei trwa to minuty
        tresci = ex.map(bajty, pliki)
    for f, b in zip(pliki, tresci):
        try:
            m = json.loads(b.decode("utf-8")) if b is not None else None
        except ValueError:
            continue
        if not isinstance(m, dict):
            continue
        eli = m.get("ELI") or f"DU/{f.parent.name}/{f.stem}"
        if m.get("type") != "Ustawa" or m.get("status") not in pt.STATUSY_W_MOCY or eli in ustawy:
            continue
        data_ogl = m.get("announcementDate")
        if not data_ogl or not str(f.parent.name).isdigit() or int(f.parent.name) < od_roku:
            continue
        ustawy[eli] = {"tytul": m.get("title"), "status": m["status"]}
        if not ogl.get(eli):
            ogl[eli] = data_ogl
        nowe.append(eli)
    return nowe


def tekst_po_nakladce(kat: Path, akt: str, sha: str | None) -> bool:
    """Czy na dysku lezy dokladnie ten tekst, ktory dala nakladka (nie sama baza)."""
    f = kat / f"{akt[3:].replace('/', '_')}.txt"
    return bool(sha) and f.is_file() and hashlib.sha256(f.read_bytes()).hexdigest() == sha


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    d = Path(os.environ.get("LEAN_PL_LAW_DATA") or ROOT / "data")
    ap.add_argument("--po-nakladce", action="store_true", help="wykaz po nakladka/uruchom.py; bez zapisu tekstow")
    ap.add_argument("--dowod", default=str(ROOT / "results" / "dowod_aktualnosci.json"))
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--akty", default="", help="proba na wybranych aktach (DU/R/P,...); wykaz obejmuje tylko je")
    ap.add_argument("--bez-tekstow", action="store_true", help="tylko JSON, bez zapisu data/tekst_aktualny/*.txt")
    aktualnosc.dodaj_flage(ap)
    ap.add_argument("--html-tj", default=str(d / "html_tj"))
    ap.add_argument("--lawcodex", default=str(d / "lawcodex"))
    ap.add_argument("--lexifina", default=str(d / "lexifina_pl"))
    ap.add_argument("--ocr", default=(os.environ.get("OCR_DANE") or str(d)) + "/ocr_uklad")
    ap.add_argument("--procesy", type=int, default=4, help="rownolegly odczyt PDF ujednoliconych")
    ap.add_argument("--teksty", default=str(d / "tekst_aktualny"))
    ap.add_argument("--out", default=str(ROOT / "results" / "tekst_aktualny.json"))
    a = ap.parse_args()
    ustawy = pt.ustawy_w_mocy(d / "lists")
    ogl = pt.daty_ogloszen(d / "lists")
    lata = [int(f.stem[3:]) for f in (d / "lists").glob("DU_*.json") if f.stem[3:].isdigit()]
    uzupelnij_z_acts(d / "acts", ustawy, ogl, min(lata, default=0))
    lc_meta, _ = pt.wczytaj_lawcodex(Path(a.lawcodex))
    zr = {"html_tj": pt.wczytaj_html_tj(Path(a.html_tj)), "html_tj_kat": Path(a.html_tj),
          "lawcodex_meta": lc_meta, "lawcodex_kat": Path(a.lawcodex),
          "lexifina_meta": pt.wczytaj_lexifina(Path(a.lexifina)), "lexifina_kat": Path(a.lexifina),
          "ocr_kat": Path(a.ocr), "html_kat": d / "html", "html": set(zrodla_tekstu.znajdz_html(ROOT, d)),
          "priorytet": ("html_tj", "lawcodex", "lexifina", "ocr_uklad", "html")}
    tji = d / "tj_index.json"
    zr["tj_index"] = json.loads(tji.read_text(encoding="utf-8")) if tji.is_file() else {}
    dowod = Path(a.dowod)
    zr["dowody"] = {x["akt"]: x for x in json.loads(dowod.read_text(encoding="utf-8"))["akty"]} if dowod.is_file() else None
    elis = sorted(ustawy, key=aktualnosc.pozycja)
    if a.akty:
        elis = [e for e in elis if e in set(a.akty.split(","))]
    if a.limit:
        elis = elis[:a.limit]
    tdir = Path(a.teksty)
    teksty_u: dict[str, dict] = {}
    if zr["dowody"] and not a.na_dzien:
        zad = [(e, str(d / "pdf_u" / f"{e[3:].replace('/', '_')}.pdf")) for e in elis if (x := zr["dowody"].get(e)) and x["naglowek_u_zgodny"]
               and (x["dowod"] == "naglowek_u" or x["do_nalozenia"] or x["baza"] != e and e not in zr["html_tj"])]
        nagl = json.loads((ROOT / "results" / "naglowki_u.json").read_text(encoding="utf-8"))
        brzm = json.loads(tekst_u.BRZMIENIA.read_text(encoding="utf-8")) if tekst_u.BRZMIENIA.is_file() else {}
        czesci = functools.cache(lambda z: aktualnosc.daty_czesciowe(nowele_po_tj.pobierz(z, True)))  # jedna nowela zmienia wiele ustaw

        def daty(e: str) -> list[str]:  # nowele po t.j. w calosci; wczesniejsze tylko czesciami, bo t.j. tez niesie zmiany przyszle
            w = aktualnosc.wejscia_zmian(nowele_po_tj.pobierz(e, True) or {})
            return sorted({x for z, x in w.items() if x and zr["dowody"][e]["nowele"].get(z) == "naglowek_u"}
                          | {x for z in w for x in czesci(z)})
        zad = [(e, p, brzm.get(e, []), daty(e),
                (nagl.get(e) or {}).get("akty", [])) for e, p in zad if Path(p).is_file()]
        with ProcessPoolExecutor(a.procesy) as ex:
            teksty_u = dict(ex.map(odczyt_u, zad, chunksize=2))
    wpisy, bez_metadanych = [], []
    for eli in elis:
        meta = nowele_po_tj.pobierz(eli, True)
        if meta is None:
            meta, bez_metadanych = {}, bez_metadanych + [eli]  # brak metadanych: brak t.j. i noweli (akt pierwotny)
        w, tekst = wpis(eli, meta, ogl, zr, a.na_dzien, teksty_u.get(eli))
        if w["czy_aktualny"] and not (tekst or "").strip():  # pusty odczyt nie jest tekstem, a na dysku zostalby poprzedni plik
            w.update(czy_aktualny=False, przyczyna="pusty_tekst", dowod_aktualnosci=None)
        if tekst and not a.bez_tekstow and not a.limit and not a.po_nakladce:
            tdir.mkdir(parents=True, exist_ok=True)
            _, rok, poz = eli.split("/")
            # .txt = zawsze swiezy tekst bazy; nakladka/uruchom.py naklada na niego nowele od nowa (stary .baza.txt bylby z innego zrodla)
            (tdir / f"{rok}_{poz}.baza.txt").unlink(missing_ok=True)
            (tdir / f"{rok}_{poz}.txt").write_text(tekst, encoding="utf-8", newline="\n")
        wpisy.append(w)
    nak = ROOT / "results" / "nakladka.json"
    nakladka_pod = None
    if nak.is_file() and not a.na_dzien and (a.po_nakladce or zr["dowody"] is None):  # wynik nakladki nowel (#70) dotyczy stanu na dzis
        nj = {x["akt"]: x for x in json.loads(nak.read_text(encoding="utf-8"))["akty"]}
        for w in wpisy:
            n = nj.get(w["akt"])
            if n and not w["czy_aktualny"] and w.get("nakladka_potrzebna") and set(n["nowele"]) == set(w.get("do_nalozenia", n["nowele"])):
                if n["czy_aktualny"] and "do_nalozenia" in w and not tekst_po_nakladce(tdir, w["akt"], n.get("sha256")):
                    w["przyczyna"] = "nakladka_nie_zapisana"
                    continue
                if n["czy_aktualny"] and "do_nalozenia" in w:
                    w["dowod_aktualnosci"] = n.get("dowod", "nakladka")
                w["czy_aktualny"], w["przyczyna"] = n["czy_aktualny"], n["przyczyna"]
                w["nakladka"] = {"operacje_ok": n["operacje_ok"], "operacje_blad": n["operacje_blad"]}
        nakladka_pod = json.loads(nak.read_text(encoding="utf-8"))["podsumowanie"]
    nieakt = [w for w in wpisy if not w["czy_aktualny"]]
    pod = {"ustawy_w_mocy": len(wpisy), "aktualne": sum(1 for w in wpisy if w["czy_aktualny"]),
           "nieaktualne": len(nieakt), "dowody": dict(Counter(w.get("dowod_aktualnosci") or "brak" for w in wpisy if "dowod_aktualnosci" in w)), "nieaktualne_wg_przyczyny": dict(Counter(w["przyczyna"] for w in nieakt)),
           "zrodlo_wybrane": dict(Counter(w["zrodlo"] or "brak" for w in wpisy)),
           **({"nakladka": nakladka_pod} if nakladka_pod else {}),
           "bez_metadanych_aktu": len(bez_metadanych), "teksty_zapisane_w": str(tdir.relative_to(ROOT)) if tdir.is_relative_to(ROOT) else str(tdir),
           **({"na_dzien": a.na_dzien} if a.na_dzien else {})}
    out = Path(a.out)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"podsumowanie": pod, "akty": wpisy}, ensure_ascii=False, indent=1) + "\n",
                   encoding="utf-8", newline="\n")
    lista = out.with_name(out.stem + "_nieaktualne.json")  # sam wykaz nieaktualnych (do pracy nad brakami)
    lista.write_text(json.dumps(nieakt, ensure_ascii=False, indent=1) + "\n",
                     encoding="utf-8", newline="\n")
    print(json.dumps(pod, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
