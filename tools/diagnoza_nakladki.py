"""Diagnoza rozbieznosci o przyczynie "nieustalona" w mierniku nakladki (Refs #101).

Uzycie: python tools/diagnoza_nakladki.py [--akty DU/2006/546,...] [--limit N] [--procesy 4] [--probki 15]
        [--wyjscie results/diagnoza_nakladki.json] [--pomiar results/weryfikacja_nakladki.json]
Tylko odczyt danych (LEAN_PL_LAW_DATA albo C:\\Users\\mati0\\pl-law-verify\\data) i miernika `weryfikacja_nakladki` (import, bez zmian).
Dla KAZDEJ rozbieznosci, ktorej miernik nadal daje przyczyne "nieustalona", nadaje deterministycznie podprzyczyne z dowodem.
Kolejnosc regul (pierwsza pasujaca wygrywa):
  1. id_przesuniete               ta sama tresc (>= 3 slowa) istnieje w drugim tekscie pod INNYM id, a tam tez jest rozbiezna (parser/numeracja);
  2. odczyt_tj                    artefakt parsera: przypisy/etykieta, sklejone jednostki (obca etykieta w dopisanym fragmencie),
                                  tresc ucieta w polowie zdania;
  3. baza_inna_wersja             tresc t.j. docelowego jest w tej jednostce innej wersji lancucha, albo pomiedzy bazowym a poprzednim
                                  t.j. nie bylo noweli (baza zmieniona bez noweli), albo para nie ma zadnej noweli;
  4. nowela_w_parze_niezastosowana  nowe 3-gramy slow t.j. (nieobecne w bazie i wyniku) >= 80% w tekscie noweli Z PARY (+ polecenie, jesli rozpoznane);
  5. nowela_spoza_pary            to samo, ale w noweli tej ustawy spoza listy pary (z polozeniem: przed_baza / miedzy_odcieta / po_tj);
  6. brak_dowodu.
Nowe 3-gramy: slowa (\\w+, male litery) tresci t.j. minus 3-gramy wyniku w tej jednostce minus 3-gramy calej bazy pary (odsiew zwrotow ogolnych);
wymagane >= 2 takie 3-gramy. Wyjscie: {"podsumowanie", "top20_aktow", "akty", "probki", "noweli_top", "zgodnosc_z_pomiarem"}.
"""
import argparse
import hashlib
import html as _html
import json
import re
import sys
from collections import Counter, defaultdict
from concurrent.futures import ProcessPoolExecutor
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import aktualnosc  # noqa: E402
import eli  # noqa: E402
import struktura  # noqa: E402
import nakladka as N  # noqa: E402
import nowele_po_tj  # noqa: E402
import polecenia as P  # noqa: E402
import weryfikacja_nakladki as W  # noqa: E402
from jednostki import Tekst  # noqa: E402
from pobierz import sciezka  # noqa: E402

PODPRZYCZYNY = ("id_przesuniete", "baza_inna_wersja", "nowela_spoza_pary", "nowela_w_parze_niezastosowana", "odczyt_tj", "brak_dowodu")
MIN_SLOW_ID = 3
PROG_POKRYCIA = 0.8
MIN_GRAMOW = 2
ZWISAJACE = {"i", "oraz", "lub", "albo", "w", "z", "do", "na", "o", "a", "ze", "za", "od", "po", "przez", "dla", "przy", "pod", "nad",
             "że", "który", "która", "które", "których", "jest", "są", "się", "to", "tj", "np", "oraz", "bądź", "ani", "czy", "gdy", "jeżeli"}
ZNACZNIK_JEDNOSTKI = re.compile(r"(?:^|\s)(?:\d{1,3}[a-z]{0,2}\)|[a-z]\)|\d{1,3}[a-z]{0,2}\.|art\.\s*\d+[a-z]*\.)\s")
PRZYPIS = re.compile(r"(?<![\w])\d{1,3}\)")
ETYKIETA = re.compile(r"^(?:art\.\s*)?\d+[a-z]{0,2}\s*[.)]\s*")
NAWIAS_PUBL = re.compile(r"\((?:dz\.\s?u\.|m\.\s?p\.)[^)]*\)")


def slowa(t: str | None) -> list[str]:
    return re.findall(r"\w+", (t or "").lower())


def gramy(w: list[str]) -> set:
    return {hash((w[i], w[i + 1], w[i + 2])) for i in range(len(w) - 2)}


def _alnum(t: str | None) -> str:
    return re.sub(r"[\W_]+", "", (t or "").lower())


def odczyt_tj(a: str | None, b: str | None) -> str | None:
    """Dowod (tekst), gdy a i b rozni sie wylacznie artefaktem odczytu: przypisem/adresem publ., etykieta, sklejeniem jednostek, urwaniem."""
    if a is None or b is None or not a or not b:
        return None
    ca, cb = PRZYPIS.sub("", NAWIAS_PUBL.sub("", a)), PRZYPIS.sub("", NAWIAS_PUBL.sub("", b))
    if slowa(ca) == slowa(cb):
        return "roznica tylko w przypisach/adresie publikacyjnym"
    if _alnum(ca) == _alnum(cb):
        return "roznica tylko w pisowni lacznej/rozlacznej slow (redakcja t.j. albo odczyt spacji)"
    if _alnum(ETYKIETA.sub("", a)) == _alnum(ETYKIETA.sub("", b)):
        return "roznica tylko w etykiecie jednostki"
    kr, dl, kto = (a, b, "t.j.") if _alnum(b).startswith(_alnum(a)) and len(_alnum(b)) > len(_alnum(a)) else \
        (b, a, "wynik/baza") if _alnum(a).startswith(_alnum(b)) and len(_alnum(a)) > len(_alnum(b)) else (None, None, None)
    if kr is None:
        return None
    n = len(kr)
    ogon = dl[n:] if dl.startswith(kr) else dl[len(" ".join(kr.split()[:-1])):]
    if ZNACZNIK_JEDNOSTKI.search(" " + ogon.strip()):
        return f"sklejone jednostki: dluzszy tekst ({kto}) zawiera obca etykiete w dopisanym fragmencie: ...{ogon.strip()[:80]}"
    ost = (slowa(kr) or [""])[-1]
    if ost in ZWISAJACE:
        return f"tresc ucieta w polowie zdania (konczy sie na \"{ost}\"), drugi tekst ma ciag dalszy: ...{ogon.strip()[:60]}"
    return None


def id_przesuniete(k, a, b, a_pelny: dict, b_pelny: dict) -> str | None:
    """Tresc t.j. (b) jest w wyniku pod innym id, albo (gdy b brak) tresc wyniku (a) jest w t.j. pod innym id; tam tez rozbiezna."""
    def szukaj(tekst, indeks_z, indeks_przeciw):
        if not tekst or len(slowa(tekst)) < MIN_SLOW_ID or W.uchylony(tekst):
            return None
        for k2, t2 in sorted(indeks_z.items(), key=lambda x: W.adres(x[0])):
            if k2 != k and t2 == tekst and indeks_przeciw.get(k2) != t2:
                return W.adres(k2)
        return None
    if b is not None:
        k2 = szukaj(b, a_pelny, b_pelny)
        if k2:
            return f"tresc t.j. dla {W.adres(k)} jest w wyniku pod {k2}"
    if a is not None and b is None:
        k2 = szukaj(a, b_pelny, a_pelny)
        if k2:
            return f"tresc wyniku dla {W.adres(k)} jest w t.j. pod {k2}"
    return None


def baza_inna_wersja(k, a, b, slow: dict, lancuch: list, ta: str, tb: str, nowele: list, nowele_poprz: list | None) -> str | None:
    """Dowod: tresc t.j. docelowego jest w tej jednostce innej wersji; baza != poprzedni t.j. mimo braku noweli; albo para bez noweli."""
    if b:
        for v in lancuch:  # tylko wersje wczesniejsze niz baza: pozniejsze maja ten sam tekst trywialnie (jednostka trwa)
            if aktualnosc.pozycja(v) < aktualnosc.pozycja(ta) and slow.get(v) is not None and slow[v].get(k) == b:
                return f"tresc t.j. {tb} dla {W.adres(k)} jest identyczna w wczesniejszym t.j. {v}, a baza {ta} ma inny tekst tej jednostki"
    i = lancuch.index(ta)
    if i > 0 and nowele_poprz == [] and slow.get(lancuch[i - 1]) is not None and slow[lancuch[i - 1]].get(k) != a:
        return f"baza {ta} rozni sie od poprzedniego t.j. {lancuch[i - 1]} w {W.adres(k)}, a miedzy nimi nie ma noweli"
    if not nowele:
        return f"para {ta} -> {tb} nie ma zadnej noweli, a t.j. rozni sie w {W.adres(k)}"
    return None


def _tekst_html(sc: Path) -> str:
    t = sc.read_bytes().decode("utf-8", "replace")
    t = re.sub(r"(?is)<(script|style)\b.*?</\1>", " ", t)
    return _html.unescape(re.sub(r"<[^>]+>", " ", t))


def nowe_gramy(a: str | None, b: str | None, gramy_bazy: set) -> list:
    return list(gramy(slowa(b)) - gramy(slowa(a)) - gramy_bazy) if b else []


def polozenie(z: str, ta: str, tb: str) -> str:
    if aktualnosc.pozycja(z) < aktualnosc.pozycja(ta):
        return "przed_baza"
    return "po_tj" if aktualnosc.pozycja(z) > aktualnosc.pozycja(tb) else "miedzy_odcieta"


def polecenie_dla(z: str, k, cel) -> str:
    """Opis polecenia noweli z (rozpoznanego dla jednostki k albo jej przodka), albo informacja, ze nie rozpoznano."""
    try:
        ops, nier = P.wyciagnij(eli.wczytaj_artykuly(sciezka(z)), cel)
    except Exception as e:  # noqa: BLE001
        return f"polecenia nieczytelne ({type(e).__name__})"
    ad = W.adres(k)
    for op in ops:
        c = "/".join(f"{x}:{y}" for x, y in op["cel"])
        if W._pod(ad, c):
            return f"polecenie rozpoznane: {op['typ']} {c} ({op['zrodlo']})"
    return f"polecenie dla {ad} nierozpoznane ({len(ops)} rozpoznanych, {len(nier)} nierozpoznanych polecen w noweli)"


def sklasyfikuj_reszte(pozycje: list, nowele_akt: list, cel, wynik: list) -> None:
    """Dla pozycji bez dowodu 1-3: pokrycie nowymi 3-gramami w kazdej noweli aktu (po jednej naraz, pamiec stala); uzupelnia `pozycje`."""
    for p in pozycje:
        p["kand"] = {}
    for z in nowele_akt:
        sc = sciezka(z)
        if not sc:
            continue
        try:
            S = gramy(slowa(_tekst_html(sc)))
        except OSError:
            continue
        for p in pozycje:
            g = p["gramy"]
            if len(g) >= MIN_GRAMOW:
                c = len(S.intersection(g)) / len(g)
                if c >= PROG_POKRYCIA:
                    p["kand"][z] = c
    for p in pozycje:
        w_parze = {z: c for z, c in p["kand"].items() if z in p["nowele_pary"]}
        poza = {z: c for z, c in p["kand"].items() if z not in p["nowele_pary"]}
        if w_parze:
            z = max(sorted(w_parze), key=w_parze.get)
            wynik.append((p, "nowela_w_parze_niezastosowana", f"{len(p['gramy'])} nowych 3-gramow, {w_parze[z]:.0%} w {z} (z pary); {polecenie_dla(z, p['k'], cel)}", z))
        elif any(polozenie(z, p["ta"], p["tb"]) != "po_tj" for z in poza):
            poza = {z: c for z, c in poza.items() if polozenie(z, p["ta"], p["tb"]) != "po_tj"}
            z = max(sorted(poza), key=poza.get)
            wynik.append((p, "nowela_spoza_pary", f"{len(p['gramy'])} nowych 3-gramow, {poza[z]:.0%} w {z} ({polozenie(z, p['ta'], p['tb'])})", z))
        else:
            wynik.append((p, "brak_dowodu", "brak: " + ("jednostka pusta w t.j. (kontener bez wlasnej tresci)" if p["b"] == "" else "za malo nowych 3-gramow (<2)" if len(p["gramy"]) < MIN_GRAMOW
                                     else "tresc jest tylko w noweli pozniejszej niz t.j." if p["kand"] else "zaden 3-gram z noweli aktu"), None))


def _klucz_probki(akt: str, ad: str) -> str:
    return hashlib.sha1(f"{akt}|{ad}".encode()).hexdigest()


_CAP: list | None = None
_ORYG = W.przyczyna


def _przechwyc(akt, k, a, b, baza, slownik_tj, brak_nowel, cele_nieudane, niepewna_para):
    r = _ORYG(akt, k, a, b, baza, slownik_tj, brak_nowel, cele_nieudane, niepewna_para)
    if r[0] == "nieustalona" and _CAP is not None:
        _CAP.append((k, a, b))
    return r


def diagnozuj_akt(akt: str, listy: dict, ogl: dict, idx: dict, probki: int = 15) -> dict | None:
    """Podprzyczyny wszystkich rozbieznosci "nieustalona" jednego aktu. None, gdy akt nie ma par."""
    global _CAP
    _, r, p = akt.split("/")
    fm = W.DANE / "acts" / r / f"{p}.json"
    if not fm.is_file():
        return None
    import json as _j
    meta = _j.loads(fm.read_text(encoding="utf-8"))
    zr = W.zrodla(akt, meta, idx, [])
    pary = W.pary_aktu(akt, meta, ogl, idx, zr)
    if not pary:
        return None
    cel = W.cel_aktu(akt, (listy.get(akt) or {}).get("title") or meta.get("title") or "")
    lancuch = sorted(zr, key=aktualnosc.pozycja)
    slow, nowele_pary_poprz = {}, {}
    for t in lancuch:
        try:
            slow[t] = N.slownik(Tekst(eli.do_linii(eli.wczytaj_artykuly(zr[t]))), True)
        except Exception:  # noqa: BLE001
            slow[t] = None
    for ta, tb, nw in pary:
        nowele_pary_poprz[tb] = nw
    W.przyczyna = _przechwyc
    wyniki, pozycje, mierniku = [], [], 0
    try:
        for ta, tb, nowele in pary:
            if cel is None and nowele:
                continue
            if any(W.powod_pominiecia_tekstu(zr[t]) for t in (ta, tb)) or slow.get(ta) is None or slow.get(tb) is None or not slow[ta] or not slow[tb]:
                continue
            arty = eli.wczytaj_artykuly(zr[ta])
            T = Tekst(eli.do_linii(arty), struktura.z_eli(arty))
            oczek = Tekst(eli.do_linii(eli.wczytaj_artykuly(zr[tb])))
            baza = N.slownik(T, True)
            brak = [z for z in nowele if not sciezka(z)]
            bledy_op = []
            for z in [z for z in nowele if z not in brak]:
                try:
                    bledy_op += N.nakladaj(T, sciezka(z), cel, z)["bledy"]
                except Exception:  # noqa: BLE001
                    bledy_op.append({"nowela": z, "powod": "wyjatek_aplikatora"})
            cele = [x["cel"] for x in bledy_op if x.get("cel")]
            niepewna = any(not x.get("cel") for x in bledy_op)
            _CAP = []
            W.porownaj(T, oczek, limit_roznic=0, baza=baza, akt=akt, brak_nowel=brak, cele_nieudane=cele, niepewna_para=niepewna)
            cap, _CAP = _CAP, None
            if not cap:
                continue
            mierniku += len(cap)
            a_pelny, b_pelny = N.slownik(T, True), slow[tb]
            gb = None
            for k, a, b in cap:
                dow = id_przesuniete(k, a, b, a_pelny, b_pelny)
                if dow:
                    wyniki.append(({"k": k, "a": a, "b": b, "ta": ta, "tb": tb}, "id_przesuniete", dow, None))
                    continue
                dow = odczyt_tj(a, b)
                if dow:
                    wyniki.append(({"k": k, "a": a, "b": b, "ta": ta, "tb": tb}, "odczyt_tj", dow, None))
                    continue
                dow = baza_inna_wersja(k, a, b, slow, lancuch, ta, tb, nowele, nowele_pary_poprz.get(ta))
                if dow:
                    wyniki.append(({"k": k, "a": a, "b": b, "ta": ta, "tb": tb}, "baza_inna_wersja", dow, None))
                    continue
                if gb is None:
                    gb = set()
                    for t in baza.values():
                        gb |= gramy(slowa(t))
                pozycje.append({"k": k, "a": a, "b": b, "ta": ta, "tb": tb, "gramy": nowe_gramy(a, b, gb), "nowele_pary": set(nowele)})
    finally:
        W.przyczyna = _ORYG
        _CAP = None
    if pozycje:
        sklasyfikuj_reszte(pozycje, [z for z in aktualnosc.wejscia_zmian(meta) if sciezka(z)], cel, wyniki)
    licz, noweli, kandydaci = Counter(), Counter(), []
    for pz, pod, dow, z in wyniki:
        licz[pod] += 1
        if z:
            noweli[(pod, z)] += 1
        kandydaci.append((_klucz_probki(akt, W.adres(pz["k"])), {"akt": akt, "adres": W.adres(pz["k"]), "podprzyczyna": pod, "dowod": dow,
                                                                 "para": [pz["ta"], pz["tb"]], "wynik": (pz["a"] or "")[:300], "tj": (pz["b"] or "")[:300]}))
    kandydaci.sort(key=lambda x: x[0])
    pr = {}
    for kl, o in kandydaci:
        pr.setdefault(o["podprzyczyna"], [])
        if len(pr[o["podprzyczyna"]]) < probki:
            pr[o["podprzyczyna"]].append((kl, o))
    return {"akt": akt, "razem": sum(licz.values()), "miernik_nieustalona": mierniku, "podprzyczyny": dict(licz),
            "noweli": [[pod, z, n] for (pod, z), n in noweli.items()], "probki": pr}


_G: dict = {}


def _init():
    listy = nowele_po_tj.wczytaj_listy()
    _G["listy"] = listy
    _G["ogl"] = {e: v["data"] for e, v in listy.items() if v.get("data")}
    f = W.DANE / "tj_index.json"
    _G["idx"] = json.loads(f.read_text(encoding="utf-8")) if f.is_file() else {}


def _praca(args):
    akt, probki = args
    try:
        return diagnozuj_akt(akt, _G["listy"], _G["ogl"], _G["idx"], probki)
    except Exception as e:  # noqa: BLE001
        return {"akt": akt, "blad": repr(e)[:200]}


def zbierz(wyniki: list[dict], probki: int, pomiar: dict | None) -> dict:
    ok = [w for w in wyniki if w and "blad" not in w]
    glob = Counter()
    for w in ok:
        glob.update(w["podprzyczyny"])
    razem = sum(glob.values())
    top = sorted((w for w in ok if w["razem"]), key=lambda w: (-w["razem"], w["akt"]))[:20]
    pr = defaultdict(list)
    for w in ok:
        for pod, lst in w["probki"].items():
            pr[pod] += lst
    sam = {pod: [o for _, o in sorted(l, key=lambda x: x[0])[:probki]] for pod, l in pr.items()}
    nw = Counter()
    for w in ok:
        for pod, z, n in w["noweli"]:
            nw[(pod, z)] += n
    zg = None
    if pomiar:
        per_akt = {x["akt"]: x["przyczyny"].get("nieustalona", 0) for x in pomiar["akty"]}
        zg = {"nieustalona_pomiar": sum(per_akt.get(w["akt"], 0) for w in ok), "nieustalona_diagnoza": sum(w["miernik_nieustalona"] for w in ok),
              "akty_z_roznica": [w["akt"] for w in ok if per_akt.get(w["akt"], 0) != w["miernik_nieustalona"]][:30]}
    return {"podsumowanie": {"akty": len(ok), "bledy_aktow": [w for w in wyniki if w and "blad" in w][:20], "rozbieznosci_nieustalona": razem,
                             "podprzyczyny": {p: {"liczba": glob.get(p, 0), "udzial": round(glob.get(p, 0) / razem, 4) if razem else None} for p in PODPRZYCZYNY}},
            "top20_aktow": [{"akt": w["akt"], "razem": w["razem"], "podprzyczyny": w["podprzyczyny"]} for w in top],
            "akty": [{"akt": w["akt"], "razem": w["razem"], "podprzyczyny": w["podprzyczyny"]} for w in sorted(ok, key=lambda w: w["akt"]) if w["razem"]],
            "noweli_top": [{"podprzyczyna": p, "nowela": z, "liczba": n} for (p, z), n in nw.most_common(40)],
            "probki": sam, "zgodnosc_z_pomiarem": zg}


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--akty", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--procesy", type=int, default=4)
    ap.add_argument("--probki", type=int, default=15)
    ap.add_argument("--wyjscie", default=str(TOOLS.parent / "results" / "diagnoza_nakladki.json"))
    ap.add_argument("--pomiar", default=str(TOOLS.parent / "results" / "weryfikacja_nakladki.json"))
    a = ap.parse_args()
    pf = Path(a.pomiar)
    pomiar = json.loads(pf.read_text(encoding="utf-8")) if pf.is_file() else None
    if a.akty:
        akty = a.akty.split(",")
    elif pomiar:
        akty = [x["akt"] for x in pomiar["akty"] if x["przyczyny"].get("nieustalona")]
    else:
        akty = sorted((f"DU/{r.name}/{f.stem}" for r in (W.DANE / "acts").iterdir() for f in r.glob("*.json")), key=aktualnosc.pozycja)
    if a.limit:
        akty = akty[:a.limit]
    zad = [(x, a.probki) for x in akty]
    if a.procesy > 1:
        with ProcessPoolExecutor(a.procesy, initializer=_init) as ex:
            wyniki = list(ex.map(_praca, zad, chunksize=1))
    else:
        _init()
        wyniki = [_praca(z) for z in zad]
    out = zbierz(wyniki, a.probki, pomiar)
    Path(a.wyjscie).parent.mkdir(parents=True, exist_ok=True)
    Path(a.wyjscie).write_text(json.dumps(out, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(json.dumps({"podsumowanie": out["podsumowanie"], "zgodnosc_z_pomiarem": out["zgodnosc_z_pomiarem"]}, ensure_ascii=False, indent=1))


if __name__ == "__main__":
    main()
