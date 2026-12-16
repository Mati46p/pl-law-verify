"""Miernik poprawnosci silnika nakladki: starszy t.j. + nowele vs oficjalny nowszy t.j. (Refs #92, czesc #76 i #73).

Uzycie: python tools/weryfikacja_nakladki.py [--akty DU/2006/546,...] [--limit N] [--wyjscie results/weryfikacja_nakladki.json]
Dla kazdej ustawy z >=2 tekstami (tekst pierwotny, t.j. z data/html, wszystkie t.j. z data/html_tj_hist (i najnowszy z data/html_tj); lokalnie zwykle
tylko pierwotny + najnowszy t.j.) bierzemy kolejne pary (baza, t.j. oczekiwany), nakladamy nowele ogloszone miedzy nimi (porzadek Dz.U.; wejscie w zycie <= data ogloszenia TJ_b)
i porownujemy z TJ_b na poziomie jednostek (art/ust/pkt/lit/tiret). Klasy jednostki: zgodna / rozna / brakujaca / nadmiarowa.
Porownanie: normalizacja bialych znakow i typografii, bez adresow publikacyjnych i przypisow t.j. (N.norm_luzna).
Pary z nowela bez tekstu lokalnie sa pomijane (powod w `pominiete`), zeby brak danych nie liczyl sie jako blad silnika.
Wyjscie: {"podsumowanie", "akty":[{"akt","zgodnosc"(srednia z par, 0..1),"pary":[...]}], "pominiete", "klasy_bledow"}.
Dane (tylko odczyt): LEAN_PL_LAW_DATA albo C:\\Users\\mati0\\pl-law-verify\\data.
"""
import argparse
import functools
import json
import os
import re
import statistics
import sys
from collections import Counter
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import aktualnosc  # noqa: E402
import eli  # noqa: E402
import nakladka as N  # noqa: E402
import nowele_po_tj  # noqa: E402
import ocr_nowela  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402
from pobierz import sciezka  # noqa: E402

DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or r"C:\Users\mati0\pl-law-verify\data")
POZIOM = {"art": "art", "ust": "ust", "pkt": "pkt", "lit": "lit", "tir": "tiret"}


def adres(sc) -> str:
    return "/".join(f"{k}:{v}" for k, v in sc)


def poziom(sc) -> str:
    return POZIOM.get(sc[-1][0], sc[-1][0]) if sc else "?"


def _alnum(t: str) -> str:
    return re.sub(r"[\W_]+", "", (t or "").lower())


def klasa_roznicy(a, b) -> str:
    """a = wynik nakladki, b = oczekiwany t.j. (oba znormalizowane luzno); None = jednostki brak."""
    if b is None:
        return "nadmiarowa"
    if a is None:
        return "brakujaca"
    ua, ub = a.startswith("(uchylon") or a == "", b.startswith("(uchylon") or b == ""
    if ub and not ua:
        return "rozna:nie_uchylona_a_tj_uchylona"
    if ua and not ub:
        return "rozna:uchylona_a_tj_nie"
    if _alnum(a) == _alnum(b):
        return "rozna:tylko_interpunkcja"
    if a in b:
        return "rozna:wynik_krotszy"
    if b in a:
        return "rozna:wynik_dluzszy"
    wa, wb = set(a.split()), set(b.split())
    wsp = len(wa & wb) / max(1, len(wa | wb))
    return "rozna:podobna_tresc" if wsp >= 0.6 else "rozna:inna_tresc"


def typo(t: str) -> str:
    """Dodatkowa normalizacja typografii (tylko do miary pomocniczej): minus/ łączniki Unicode -> "-", "50 %" -> "50%", "1 500" -> "1500"."""
    t = re.sub("[" + chr(0x2212) + chr(0x2010) + "-" + chr(0x2015) + "]", "-", t)
    t = re.sub(r"\s+%", "%", t)
    return re.sub(r"(?<=\d)\s(?=\d{3}(?!\d))", "", t)


def porownaj(wynik: Tekst, oczek: Tekst, limit_roznic: int = 40, arty_bazy: set | None = None, baza: dict | None = None) -> dict:
    """arty_bazy = artykuly tekstu bazowego przed nalozeniem noweli (do rozpoznania wad zrodla, patrz nizej)."""
    a, b = N.slownik(wynik, True), N.slownik(oczek, True)
    pomin = {k[:1] for k, v in b.items() if len(k) == 1 and v.startswith("(pomini")}
    klucze = sorted((k for k in set(a) | set(b) if k[:1] not in pomin), key=lambda k: adres(k))
    roznice, klasy, poz = [], Counter(), Counter()
    typo_ok = 0
    for k in klucze:
        if a.get(k) == b.get(k):
            continue
        kl = klasa_roznicy(a.get(k), b.get(k))
        klasy[kl] += 1
        if k in a and k in b and typo(a[k]) == typo(b[k]):
            typo_ok += 1
        poz[poziom(k)] += 1
        if len(roznice) < limit_roznic:
            roznice.append({"adres": adres(k), "klasa": kl, "wynik": (a.get(k) or "")[:200], "oczekiwane": (b.get(k) or "")[:200]})
    n = len(klucze)
    # Wady zrodla (nie bledy silnika), liczone OSOBNO, naglowna zgodnosc ich nie wylacza:
    #  art_pominiety_w_tj: caly artykul jest w wyniku, ale t.j. go nie ma (t.j. pomija m.in. przepisy przejsciowe), a nakladka go nie ruszala
    #     (byl w tekscie bazowym) - kazda jednostka takiego artykulu to "nadmiarowa" bez winy silnika;
    #  art_poza_baza_i_wynikiem: caly artykul jest w t.j., ale nie ma go ani w bazie, ani w wyniku (t.j. bazowy go pomijal albo nowela
    #     spoza wykazu references albo operacja dodania sie nie udala - to ostatnie jest bledem silnika, wiec nie wchodzi do zgodnosc_bez_wad).
    wady = Counter()
    if arty_bazy is not None:
        arty_o = {k[:1] for k in b}
        arty_a = {k[:1] for k in a}
        for k in klucze:
            if k in a and k not in b and k[:1] not in arty_o and k[:1] in arty_bazy:
                wady["art_pominiety_w_tj"] += 1
            elif k in b and k not in a and k[:1] not in arty_a and k[:1] not in arty_bazy:
                wady["art_poza_baza_i_wynikiem"] += 1
    szk = nap = zm = None
    if baza is not None:  # szkody: jednostka byla zgodna z t.j. w tekscie bazowym, a po nalozeniu noweli juz nie; naprawione: odwrotnie
        pom = {k[:1] for k, v in b.items() if len(k) == 1 and v.startswith("(pomini")}
        kk = [k for k in set(baza) | set(a) | set(b) if k[:1] not in pom]
        szk = sum(1 for k in kk if baza.get(k) == b.get(k) and a.get(k) != b.get(k))
        zm = sum(1 for k in kk if baza.get(k) != b.get(k))
        nap = sum(1 for k in kk if baza.get(k) != b.get(k) and a.get(k) == b.get(k))
    n2 = n - wady["art_pominiety_w_tj"]
    zg_bez = round((n2 - (sum(klasy.values()) - wady["art_pominiety_w_tj"])) / n2, 4) if n2 else None
    return {"jednostek": n, "zgodne": n - sum(klasy.values()), "zgodnosc": round((n - sum(klasy.values())) / n, 4) if n else None,
            "klasy": dict(klasy), "poziomy_bledow": dict(poz), "wady_zrodla": dict(wady), "zgodnosc_bez_art_pominietych_w_tj": zg_bez,
            "zgodnosc_typo": round((n - sum(klasy.values()) + typo_ok) / n, 4) if n else None,
            "szkody": szk, "naprawione": nap, "do_naprawy_w_tj": zm,
            "roznice": roznice}


def zrodla(akt: str, meta: dict, idx: dict) -> dict[str, Path]:
    """ELI -> plik HTML dostepny lokalnie: tekst pierwotny aktu, t.j. z data/html, a najnowszy t.j. z data/html_tj/<akt>."""
    wyn = {}
    f = DANE / "html" / "{}_{}.html".format(*akt.split("/")[1:])
    if f.is_file() and f.stat().st_size > 0:
        wyn[akt] = f
    tj = [t for t in aktualnosc.wpisy(meta.get("references"), aktualnosc.PREFIKS_TJ)]
    for t in tj:
        if sciezka_tj(t):
            wyn[t] = sciezka_tj(t)
    najn = (idx.get(akt) or {}).get("tj") or (max(tj, key=aktualnosc.pozycja) if tj else None)
    h = DANE / "html_tj" / "{}_{}.html".format(*akt.split("/")[1:])
    if najn and h.is_file() and h.stat().st_size > 0 and najn not in wyn:
        wyn[najn] = h
    wyn.update(zrodla_historia(akt))
    return wyn


def zrodla_historia(akt: str) -> dict[str, Path]:
    """Wszystkie historyczne t.j. aktu z data/html_tj_hist/<rok>_<poz>/<rok_tj>_<poz_tj>.html (fetch_tj.py --historia, #95)."""
    kat = DANE / "html_tj_hist" / "{}_{}".format(*akt.split("/")[1:])
    wyn = {}
    for f in sorted(kat.glob("*.html")) if kat.is_dir() else []:
        if f.stat().st_size > 0 and re.fullmatch(r"\d+_\d+", f.stem):
            wyn["DU/" + f.stem.replace("_", "/")] = f
    return wyn


def pary_aktu(akt: str, meta: dict, ogl: dict, idx: dict) -> list[tuple[str, str, list[str]]]:
    """Kolejne pary (baza, t.j. oczekiwany, nowele miedzy nimi). Baza = tekst pierwotny albo wczesniejszy t.j.;
    lokalnie jest zwykle tylko tekst pierwotny + najnowszy t.j. (html_tj), wiec to jest para podstawowa."""
    zr = zrodla(akt, meta, idx)
    lancuch = sorted(zr, key=aktualnosc.pozycja)
    wej = aktualnosc.wejscia_zmian(meta)
    wyn = []
    for ta, tb in zip(lancuch, lancuch[1:]):
        db = ogl.get(tb)
        nowele = [z for z in wej if aktualnosc.pozycja(ta) < aktualnosc.pozycja(z) < aktualnosc.pozycja(tb)
                  and not (db and wej[z] and wej[z] > db)]
        nowele.sort(key=lambda z: (wej.get(z) or "", aktualnosc.pozycja(z)))
        wyn.append((ta, tb, nowele))
    return wyn


def sciezka_tj(t: str) -> Path | None:
    _, r, p = t.split("/")
    f = DANE / "html" / f"{r}_{p}.html"
    return f if f.is_file() and f.stat().st_size > 0 else None


@functools.lru_cache(maxsize=48)
def _linie_tj(plik: Path) -> str:
    """Tekst kanoniczny t.j. z pliku HTML (kazdy t.j. jest w lancuchu raz jako oczekiwany i raz jako baza, wiec parsujemy raz)."""
    return eli.do_linii(eli.wczytaj_artykuly(plik))


def zrodlo_noweli(z: str) -> tuple[Path | None, list | None, str | None]:
    """Tekst noweli: HTML ELI (pewny) > warstwa tekstowa PDF (data/pdf_tekst, born-digital) > OCR ukladu (data/ocr_uklad, niepewny).
    -> (sciezka HTML albo None, wezly z PDF/OCR albo None, rodzaj). Wybor jak w nakladka/uruchom.py (ocr_nowela.wczytaj_artykuly)."""
    p = sciezka(z)
    if p:
        return p, None, "html"
    d = ocr_nowela.sciezka(z)
    if not d:
        return None, None, None
    wez = ocr_nowela.wczytaj_artykuly(z)
    return None, wez, ("pdf_tekst" if d.is_file() else "ocr")


def para(akt: str, cel, ta: str, tb: str, nowele: list[str], zr: dict) -> dict:
    wynik = {"tj_a": ta, "tj_b": tb, "nowele": nowele}
    zrd = {z: zrodlo_noweli(z) for z in nowele}
    brak = [z for z, v in zrd.items() if v[2] is None]
    if brak:
        return {**wynik, "pominieta": "brak_tekstu_noweli", "brak": brak}
    try:
        T = Tekst(_linie_tj(zr[ta]))
        oczek = Tekst(_linie_tj(zr[tb]))
    except Exception as e:
        return {**wynik, "pominieta": "wyjatek_parsera_tj", "tekst": repr(e)[:150]}
    arty_bazy = {u.sciezka[:1] for u in T.jednostki}
    baza_slownik = N.slownik(T, True)
    bledy_op, ok = [], 0
    for z in nowele:
        try:
            r = N.nakladaj(T, zrd[z][0], cel, z, zrd[z][1])
        except Exception as e:
            bledy_op.append({"nowela": z, "powod": "wyjatek_aplikatora", "tekst": repr(e)[:150]})
            continue
        ok += r["operacje_ok"]
        bledy_op += r["bledy"]
    p = porownaj(T, oczek, arty_bazy=arty_bazy, baza=baza_slownik)
    rodzaje = sorted({v[2] for v in zrd.values() if v[2] != "html"})
    return {**wynik, **p, "operacje_ok": ok, "operacje_nieudane": dict(Counter(b["powod"] for b in bledy_op)),
            "bledy_przyklady": [{"powod": b["powod"], "nowela": b.get("nowela"), "jednostka": b.get("jednostka"),
                                 "tekst": (b.get("tekst") or b.get("szukaj") or b.get("cel") or "")[:160]} for b in bledy_op[:6]],
            "pewnosc": "niepewna_ocr" if "ocr" in rodzaje else ("pdf_tekst" if rodzaje else "pewna_html"), "zrodla_nowel_poza_html": rodzaje}


_KONTEKST: dict = {}


def kontekst() -> dict:
    if not _KONTEKST:
        listy = nowele_po_tj.wczytaj_listy()
        _KONTEKST.update(listy=listy, ogl={e: v["data"] for e, v in listy.items() if v.get("data")},
                         idx=json.loads((DANE / "tj_index.json").read_text(encoding="utf-8")) if (DANE / "tj_index.json").is_file() else {})
    return _KONTEKST


def licz_akt(akt: str) -> tuple[dict | None, list]:
    """Jeden akt -> (wynik aktu albo None, pary pominiete). Wydzielone, zeby dalo sie liczyc w kilku procesach."""
    k = kontekst()
    listy, ogl, idx = k["listy"], k["ogl"], k["idx"]
    pominiete = []
    _, r, p = akt.split("/")
    fm = DANE / "acts" / r / f"{p}.json"
    if not fm.is_file():
        return None, pominiete
    meta = json.loads(fm.read_text(encoding="utf-8"))
    zr = zrodla(akt, meta, idx)
    pary = pary_aktu(akt, meta, ogl, idx)
    if not pary:
        return None, pominiete
    cel = P.cel_z_tytulu((listy.get(akt) or {}).get("title") or meta.get("title") or "")
    liczone = []
    for ta, tb, nowele in pary:
        if cel is None and nowele:
            pominiete.append({"akt": akt, "tj_a": ta, "tj_b": tb, "pominieta": "brak_daty_tytulu_aktu"})
            continue
        x = para(akt, cel, ta, tb, nowele, zr)
        if x.get("pominieta"):
            pominiete.append({"akt": akt, **{k: v for k, v in x.items() if k in ("tj_a", "tj_b", "pominieta", "brak")}})
        else:
            liczone.append(x)
    if not liczone:
        return None, pominiete
    zg = [x["zgodnosc"] for x in liczone if x["zgodnosc"] is not None]
    return {"akt": akt, "zgodnosc": round(statistics.mean(zg), 4) if zg else None, "pary": liczone}, pominiete


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--akty", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--procesy", type=int, default=1, help="liczba procesow (max 4)")
    ap.add_argument("--wyjscie", default=str(TOOLS.parent / "results" / "weryfikacja_nakladki.json"))
    a = ap.parse_args()
    akty = a.akty.split(",") if a.akty else sorted(
        (f"DU/{r.name}/{f.stem}" for r in (DANE / "acts").iterdir() for f in r.glob("*.json")), key=aktualnosc.pozycja)
    wyniki, pominiete = [], []
    if a.procesy > 1 and not a.limit:
        import multiprocessing as mp
        with mp.Pool(min(a.procesy, 4)) as pool:
            wyn = pool.imap(licz_akt, akty, chunksize=8)
            for w, pm in wyn:
                pominiete += pm
                if w:
                    wyniki.append(w)
    else:
        for akt in akty:
            w, pm = licz_akt(akt)
            pominiete += pm
            if w:
                wyniki.append(w)
            if a.limit and len(wyniki) >= a.limit:
                break
    wyniki = [w for w in wyniki if w["zgodnosc"] is not None]
    pary_l = [x for w in wyniki for x in w["pary"]]
    klasy = Counter()
    for x in pary_l:
        klasy.update(x["klasy"])
        for k, v in x["operacje_nieudane"].items():
            klasy["operacja:" + k] += v
    zg = [w["zgodnosc"] for w in wyniki]
    pod = {"akty": len(wyniki), "pary": len(pary_l), "pary_pominiete": len(pominiete),
           "pominiete_powody": dict(Counter(x["pominieta"] for x in pominiete)),
           "zgodnosc_srednia": round(statistics.mean(zg), 4) if zg else None,
           "zgodnosc_mediana": round(statistics.median(zg), 4) if zg else None,
           "akty_100": sum(1 for z in zg if z == 1.0),
           "jednostek": sum(x["jednostek"] for x in pary_l), "zgodnych": sum(x["zgodne"] for x in pary_l),
           "pary_100": sum(1 for x in pary_l if x["zgodnosc"] == 1.0),
           "pary_wg_pewnosci": dict(Counter(x["pewnosc"] for x in pary_l)),
           "zgodnosc_par_po_normalizacji_typografii": round(statistics.mean(x["zgodnosc_typo"] for x in pary_l if x.get("zgodnosc_typo") is not None), 4) if pary_l else None,
           "szkody_jednostek": sum(x.get("szkody") or 0 for x in pary_l), "naprawione_jednostek": sum(x.get("naprawione") or 0 for x in pary_l),
           "jednostek_do_naprawy_w_tj": sum(x.get("do_naprawy_w_tj") or 0 for x in pary_l),
           "pary_ze_szkodami": sum(1 for x in pary_l if x.get("szkody")),
           "wady_zrodla_jednostek": dict(sum((Counter(x.get("wady_zrodla") or {}) for x in pary_l), Counter())),
           "zgodnosc_par_bez_art_pominietych_w_tj": round(statistics.mean(x["zgodnosc_bez_art_pominietych_w_tj"] for x in pary_l
                                                                              if x.get("zgodnosc_bez_art_pominietych_w_tj") is not None), 4) if pary_l else None}
    for rodzaj in ("pewna_html", "pdf_tekst", "niepewna_ocr"):
        z = [x["zgodnosc"] for x in pary_l if x["pewnosc"] == rodzaj and x["zgodnosc"] is not None]
        pod["zgodnosc_par_" + rodzaj] = {"pary": len(z), "srednia": round(statistics.mean(z), 4) if z else None,
                                         "pary_100": sum(1 for v in z if v == 1.0)}
    top = klasy.most_common(10)
    out = Path(a.wyjscie)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"podsumowanie": pod, "klasy_bledow": dict(klasy.most_common()), "top10_klas": top,
                               "akty": wyniki, "pominiete": pominiete}, ensure_ascii=False, indent=1) + "\n",
                   encoding="utf-8", newline="\n")
    print(json.dumps({**pod, "top10": top}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
