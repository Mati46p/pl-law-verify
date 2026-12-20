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
import json
import os
import re
import statistics
import sys
import unicodedata
from collections import Counter
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import aktualnosc  # noqa: E402
import eli  # noqa: E402
import nakladka as N  # noqa: E402
import nowele_po_tj  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402
from pobierz import pobierz as pobierz_akt  # noqa: E402
from pobierz import sciezka  # noqa: E402

DANE = Path(os.environ.get("LEAN_PL_LAW_DATA") or r"C:\Users\mati0\pl-law-verify\data")
POZIOM = {"art": "art", "ust": "ust", "pkt": "pkt", "lit": "lit", "tir": "tiret"}


def adres(sc) -> str:
    return "/".join(f"{k}:{v}" for k, v in sc)


def poziom(sc) -> str:
    return POZIOM.get(sc[-1][0], sc[-1][0]) if sc else "?"


def _alnum(t: str) -> str:
    return re.sub(r"[\W_]+", "", (t or "").lower())


# Normalizacja TYLKO typograficzna (Refs #103): znaczniki przypisow t.j. "N)" przyklejone do slowa albo interpunkcji
# (np. "zm.)2)zmiana", "ust.2)"), indeksy gorne/ligatury (NFKC), "^" w "7^a", rozne myslniki. Slow nie rusza:
# numer przyklejony do cyfry ("17927)") zostaje, bo moze byc trescia (etykieta scalonej jednostki).
WZORCE_TYPOGRAFII = {
    "przypis_po_literze": lambda t: re.sub(r"(?<=[^\W\d_.,;:)])\d{1,3}\)(?=\s|[^\W\d_]|$)", " ", t),
    "przypis_po_interpunkcji": lambda t: re.sub(r"(?<=[.,;:)\"”])\d{1,3}\)(?=\s|[^\W\d_]|$)", " ", t),
    "nfkc_indeksy_gorne": lambda t: unicodedata.normalize("NFKC", t),
    "daszek_w_indeksie": lambda t: t.replace("^", ""),
    "myslniki": lambda t: re.sub(r"[‐-―−]", "-", t),
}


def _spacje(t: str) -> str:
    """Biale znaki wokol interpunkcji nie niosa slow (slowa nadal rozdzielone spacja)."""
    return re.sub(r"\s*([.,;:()\"”])\s*", lambda m: m.group(1), re.sub(r"\s+", " ", t)).strip()


def norm_typografia(t: str) -> str:
    for f in WZORCE_TYPOGRAFII.values():
        t = f(t)
    return _spacje(t)


def wzorzec_typografii(a: str, b: str) -> str | None:
    """Ktory wzorzec (pojedynczo) zrownuje a i b; "kombinacja" gdy dopiero razem; None gdy nie zrownuje."""
    if norm_typografia(a) != norm_typografia(b):
        return None
    for n, f in WZORCE_TYPOGRAFII.items():
        if _spacje(f(a)) == _spacje(f(b)):
            return n
    return "kombinacja"


def klasa_roznicy(a, b) -> str:
    """a = wynik nakladki, b = oczekiwany t.j. (oba znormalizowane luzno); None = jednostki brak."""
    if b is None:
        return "nadmiarowa"
    if a is None:
        return "brakujaca"
    ua, ub = uchylony(a), uchylony(b)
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


ZMIENIA_INNA_USTAWE = re.compile(r"^W (ustawie|rozporz|kodeksie|dekrecie|ustawach)\b.{0,300}?(z dnia\b|wprowadza si. nast.puj.ce zmiany)", re.I | re.S)


def zmienia_inna_ustawe(tekst: str) -> bool:
    """Artykul-nowelizacja cudzego aktu ("W ustawie z dnia ... wprowadza sie nastepujace zmiany"): t.j. go pomija bez znacznika (#101)."""
    return bool(ZMIENIA_INNA_USTAWE.match((tekst or "").strip()))


def uchylony(t: str | None) -> bool:
    """"(skreslony)" w tekscie bazowym to to samo co "(uchylony)" w t.j. (#101)."""
    return t is not None and (t.startswith("(uchylon") or t.startswith("(skre") or t == "")


def porownaj(wynik: Tekst, oczek: Tekst, limit_roznic: int = 40) -> dict:
    a, b = N.slownik(wynik, True), N.slownik(oczek, True)
    pomin = {k[:1] for k, v in b.items() if len(k) == 1 and v.startswith("(pomini")}
    b_art = {k[:1] for k in b}
    pomin |= {k[:1] for k, v in a.items() if len(k) == 1 and k[:1] not in b_art and zmienia_inna_ustawe(v)}
    klucze = sorted((k for k in set(a) | set(b) if k[:1] not in pomin), key=lambda k: adres(k))
    roznice, klasy, poz, typo = [], Counter(), Counter(), Counter()
    for k in klucze:
        if a.get(k) == b.get(k):
            continue
        if a.get(k) is not None and b.get(k) is not None:
            if uchylony(a[k]) and uchylony(b[k]):  # "(skreslony)" == "(uchylony)" (#101)
                typo["skreslony_jako_uchylony"] += 1
                continue
            w = wzorzec_typografii(a[k], b[k])
            if w:  # roznica czysto typograficzna: liczymy jako zgodna, wzorzec do raportu
                typo[w] += 1
                continue
        kl = klasa_roznicy(a.get(k), b.get(k))
        klasy[kl] += 1
        poz[poziom(k)] += 1
        if len(roznice) < limit_roznic:
            roznice.append({"adres": adres(k), "klasa": kl, "wynik": (a.get(k) or "")[:200], "oczekiwane": (b.get(k) or "")[:200]})
    n = len(klucze)
    return {"jednostek": n, "zgodne": n - sum(klasy.values()), "zgodnosc": round((n - sum(klasy.values())) / n, 4) if n else None,
            "klasy": dict(klasy), "typografia_wzorce": dict(typo), "poziomy_bledow": dict(poz), "roznice": roznice}


def zrodla(akt: str, meta: dict, idx: dict, brak: list | None = None) -> dict[str, Path]:
    """ELI -> plik HTML dostepny lokalnie: tekst pierwotny aktu, t.j. z data/html, a najnowszy t.j. z data/html_tj/<akt>.
    Brak tekstu pierwotnego (takze po probie pobrania) dopisuje akt do `brak` (powod brak_tekstu_bazy)."""
    wyn = {}
    f = sciezka_baza(akt)
    if f:
        wyn[akt] = f
    elif brak is not None:
        brak.append(akt)
    tj = [t for t in aktualnosc.wpisy(meta.get("references"), aktualnosc.PREFIKS_TJ)]
    for t in tj:
        p = sciezka_tj(t)
        if p:
            wyn[t] = p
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


def ogloszona_przed(z: str, db: str | None, ogl: dict) -> bool:
    """Nowela wchodzi do t.j., gdy ogloszona (data ogloszenia) nie pozniej niz obwieszczenie t.j. (#101). Data WEJSCIA w zycie
    nie odcina: t.j. uwzglednia tez nowele wchodzace w zycie po obwieszczeniu. Brak dat = porzadek Dz.U. (juz sprawdzony wyzej)."""
    dz = ogl.get(z)
    return not (db and dz and dz > db)


def pary_aktu(akt: str, meta: dict, ogl: dict, idx: dict, zr: dict | None = None) -> list[tuple[str, str, list[str]]]:
    """Kolejne pary (baza, t.j. oczekiwany, nowele miedzy nimi). Baza = tekst pierwotny albo wczesniejszy t.j.;
    lokalnie jest zwykle tylko tekst pierwotny + najnowszy t.j. (html_tj), wiec to jest para podstawowa."""
    zr = zrodla(akt, meta, idx) if zr is None else zr
    lancuch = sorted(zr, key=aktualnosc.pozycja)
    wej = aktualnosc.wejscia_zmian(meta)
    wyn = []
    for ta, tb in zip(lancuch, lancuch[1:]):
        db = ogl.get(tb)
        nowele = [z for z in wej if aktualnosc.pozycja(ta) < aktualnosc.pozycja(z) < aktualnosc.pozycja(tb)
                  and ogloszona_przed(z, db, ogl)]
        nowele.sort(key=lambda z: (wej.get(z) or "", aktualnosc.pozycja(z)))
        wyn.append((ta, tb, nowele))
    return wyn


def sciezka_tj(t: str) -> Path | None:
    """Plik HTML t.j. z data/html, tylko lokalnie (brak/pusty = None, bez sieci)."""
    _, r, p = t.split("/")
    f = DANE / "html" / f"{r}_{p}.html"
    return f if f.is_file() and f.stat().st_size > 0 else None


POBIERAJ_BAZE = False  # --pobieraj-baze; domyslnie bez sieci, bo pelny pomiar obejmuje tysiace aktow bez bazy


def sciezka_baza(t: str) -> Path | None:
    """Tekst bazowy aktu: lokalnie, a gdy brak/pusty i --pobieraj-baze - pobranie z ELI (jak dla nowel)."""
    return sciezka_tj(t) or (pobierz_akt(t) if POBIERAJ_BAZE else None)


def powod_pominiecia_tekstu(f: Path) -> str | None:
    """Wyrok TK / pusty parse zamiast ustawy: para nie jest miara silnika, wiec idzie do `pominiete` z powodem (#101)."""
    try:
        h = f.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return "brak_pliku_tekstu"
    if re.search(r"\btree\s*=\s*\[?\s*\]", h):
        return "pusty_parse_bazy"
    m = re.search(r'class="head-type">\s*([^<]*)', h)
    if m and re.match(r"(wyrok|postanowienie|uchwa)", m.group(1).strip(), re.I):
        return "wyrok_tk_bez_artykulow"
    return None


def para(akt: str, cel, ta: str, tb: str, nowele: list[str], zr: dict) -> dict:
    wynik = {"tj_a": ta, "tj_b": tb, "nowele": nowele}
    brak = [z for z in nowele if not sciezka(z)]
    if brak:
        return {**wynik, "pominieta": "brak_tekstu_noweli", "brak": brak}
    for t in (ta, tb):
        pw = powod_pominiecia_tekstu(zr[t])
        if pw:
            return {**wynik, "pominieta": pw, "tekst_ref": t}
    try:
        T = Tekst(eli.do_linii(eli.wczytaj_artykuly(zr[ta])))
        oczek = Tekst(eli.do_linii(eli.wczytaj_artykuly(zr[tb])))
    except Exception as e:
        return {**wynik, "pominieta": "wyjatek_parsera_tj", "tekst": repr(e)[:150]}
    if not T.jednostki or not oczek.jednostki:
        return {**wynik, "pominieta": "pusty_parse_tekstu", "tekst_ref": ta if not T.jednostki else tb}
    bledy_op, ok = [], 0
    for z in nowele:
        try:
            r = N.nakladaj(T, sciezka(z), cel, z)
        except Exception as e:
            bledy_op.append({"nowela": z, "powod": "wyjatek_aplikatora", "tekst": repr(e)[:150]})
            continue
        ok += r["operacje_ok"]
        bledy_op += r["bledy"]
    p = porownaj(T, oczek)
    return {**wynik, **p, "operacje_ok": ok, "operacje_nieudane": dict(Counter(b["powod"] for b in bledy_op))}


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--akty", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--wyjscie", default=str(TOOLS.parent / "results" / "weryfikacja_nakladki.json"))
    ap.add_argument("--pobieraj-baze", action="store_true", help="brakujacy tekst pierwotny pobierz z ELI")
    a = ap.parse_args()
    global POBIERAJ_BAZE
    POBIERAJ_BAZE = a.pobieraj_baze
    listy = nowele_po_tj.wczytaj_listy()
    ogl = {e: v["data"] for e, v in listy.items() if v.get("data")}
    akty = a.akty.split(",") if a.akty else sorted(
        (f"DU/{r.name}/{f.stem}" for r in (DANE / "acts").iterdir() for f in r.glob("*.json")), key=aktualnosc.pozycja)
    idx = json.loads((DANE / "tj_index.json").read_text(encoding="utf-8")) if (DANE / "tj_index.json").is_file() else {}
    wyniki, pominiete, bez_bazy = [], [], []
    for akt in akty:
        _, r, p = akt.split("/")
        fm = DANE / "acts" / r / f"{p}.json"
        if not fm.is_file():
            continue
        meta = json.loads(fm.read_text(encoding="utf-8"))
        brak = []
        zr = zrodla(akt, meta, idx, brak)
        if brak:
            bez_bazy.append(akt)  # informacyjnie; pary z lancucha t.j. nadal budowane
        pary = pary_aktu(akt, meta, ogl, idx, zr)
        if not pary:
            continue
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
        if liczone:
            zg = [x["zgodnosc"] for x in liczone if x["zgodnosc"] is not None]
            wyniki.append({"akt": akt, "zgodnosc": round(statistics.mean(zg), 4) if zg else None, "pary": liczone, **({"brak_tekstu_bazy": True} if brak else {})})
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
    typo_sum = Counter()
    for x in pary_l:
        typo_sum.update(x["typografia_wzorce"])
    pod = {"typografia_wzorce": dict(typo_sum.most_common()), "akty": len(wyniki), "pary": len(pary_l), "pary_pominiete": len(pominiete),
           "pominiete_powody": dict(Counter(x["pominieta"] for x in pominiete)),
           "zgodnosc_srednia": round(statistics.mean(zg), 4) if zg else None,
           "zgodnosc_mediana": round(statistics.median(zg), 4) if zg else None,
           "akty_100": sum(1 for z in zg if z == 1.0),
           "jednostek": sum(x["jednostek"] for x in pary_l), "zgodnych": sum(x["zgodne"] for x in pary_l),
           "pary_100": sum(1 for x in pary_l if x["zgodnosc"] == 1.0)}
    top = klasy.most_common(10)
    out = Path(a.wyjscie)
    out.parent.mkdir(parents=True, exist_ok=True)
    out.write_text(json.dumps({"podsumowanie": pod, "klasy_bledow": dict(klasy.most_common()), "top10_klas": top,
                               "akty": wyniki, "pominiete": pominiete, "brak_tekstu_bazy": bez_bazy}, ensure_ascii=False, indent=1) + "\n",
                   encoding="utf-8", newline="\n")
    print(json.dumps({**pod, "top10": top}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
