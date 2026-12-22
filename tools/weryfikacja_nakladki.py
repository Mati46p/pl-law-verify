"""Miernik poprawnosci silnika nakladki: starszy t.j. + nowele vs oficjalny nowszy t.j. (Refs #92, czesc #76 i #73).

Uzycie: python tools/weryfikacja_nakladki.py [--akty DU/2006/546,...] [--limit N] [--procesy 6] [--wyjscie results/weryfikacja_nakladki.json]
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
import html as _html
import inspect
import json
import os
import re
import statistics
import sys
import unicodedata
from collections import Counter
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
import wejscie  # noqa: E402
from bramka_danych import WYJATKI_ID_ZDUBLOWANY  # noqa: E402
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


PRZYCZYNY = ("silnik", "dane_ocr_bazy", "dane_brak_noweli", "dane_usterka_zrodla", "dane_redakcja_tj", "dane_odczyt_tj", "dane_baza_zepsuta", "nieustalona")
BLEDY_SILNIKA = ("silnik", "nieustalona")  # nieustalona liczy sie jak silnik (decyzja #115)
_DIAKRYTYKI = str.maketrans("ąćęłńóśźż", "acelnoszz")
RAW_ID = {"art": "arti", "ust": "para", "pkt": "pint", "lit": "lett", "tir": "tirt"}


def _lev(a: str, b: str) -> int:
    prev = list(range(len(b) + 1))
    for i, x in enumerate(a, 1):
        cur = [i]
        for j, y in enumerate(b, 1):
            cur.append(min(prev[j] + 1, cur[j - 1] + 1, prev[j - 1] + (x != y)))
        prev = cur
    return prev[-1]


def _kanon_ocr(w: str) -> str:
    """Zrownuje znaki mylone przez OCR: brak diakrytykow, rn/m, n/u, l/1, o/0."""
    w = w.lower().translate(_DIAKRYTYKI).replace("rn", "m")
    return w.translate(str.maketrans("u10", "nlo"))


def slowa_ocr(a: str, b: str) -> bool:
    """Para slow (a = baza, b = t.j.) rozni sie tylko znakami typowymi dla OCR i odlegloscia edycyjna <= 2 (sam brak diakrytykow: bez limitu)."""
    if a == b or _kanon_ocr(a) != _kanon_ocr(b):
        return False
    if a[:-1] == b[:-1]:
        return False  # roznica tylko na ostatniej literze to zwykle fleksja (wspolna -> wspolna z ogonkiem), nie OCR
    return _lev(a, b) <= 2 or a.translate(_DIAKRYTYKI) == b.translate(_DIAKRYTYKI)


def _tok(t: str) -> list[str]:
    return [w.strip(".,;:()\"”„") for w in t.split()]


def roznica_ocr(baza: str, tj: str, slownik_tj: set[str], max_slow: int = 3) -> str | None:
    """Dowod (tekst), gdy baza i t.j. rozni sie wylacznie bledami OCR w <= max_slow slowach: ta sama liczba slow, rozne slowa
    spelniaja `slowa_ocr`, slowo bazy NIE wystepuje w slowniku t.j. (nie-slowo), a slowo t.j. wystepuje."""
    ta, tb = _tok(baza), _tok(tj)
    if len(ta) != len(tb):
        return None
    rozne = [(x, y) for x, y in zip(ta, tb) if x != y]
    if not rozne or len(rozne) > max_slow:
        return None
    for x, y in rozne:
        if not slowa_ocr(x, y) or x in slownik_tj or y not in slownik_tj:
            return None
    return "; ".join(f"{x}->{y}" for x, y in rozne)


def _norm_redakcja(t: str) -> str:
    """Redakcja t.j. niezalezna od noweli (#101): "nie bedace" -> "niebedace" (pisownia laczna), "50 %" -> "50%"."""
    t = re.sub(r"\bnie\s+(?=b[eę]d)", "nie", t, flags=re.I)
    return re.sub(r"(?<=\d)\s+%", "%", t)


def redakcja_tj(a: str | None, b: str | None) -> str | None:
    """Dowod (tekst), gdy wynik nakladki i t.j. rozni sie WYLACZNIE ta redakcja (pisownia "nie bedacy", spacja przed %)."""
    if a is None or b is None or a == b or _norm_redakcja(a) != _norm_redakcja(b):
        return None
    ta, tb = _tok(a), _tok(b)
    roz = [f"{x}->{y}" for x, y in zip(ta, tb) if x != y]
    if len(ta) != len(tb):  # "nie bedace" (2 slowa) vs "niebedace" (1 slowo): pokaz fragment przed i po
        roz = [f"{' '.join(x for x in ta if x not in tb)[:40]}->{' '.join(y for y in tb if y not in ta)[:40]}"]
    return "t.j. redaguje inaczej niz tekst noweli: " + "; ".join(roz)[:160]


def _pod(a: str, b: str) -> bool:
    return a == b or a.startswith(b + "/") or b.startswith(a + "/")


def surowe_id(sc) -> str:
    return "-".join(f"{RAW_ID.get(k, k)}_{v}" for k, v in sc)


def przyczyna(akt, k, a, b, baza, slownik_tj, brak_nowel, cele_nieudane, niepewna_para) -> tuple[str, str]:
    """Przyczyna rozbieznosci jednostki k (a = wynik nakladki, b = t.j., baza = tekst przed nowelami). Reguly dane_* sa wasko
    deterministyczne i niosa dowod; reszta to silnik (dowod: nieudana operacja albo zmiana nakladki) albo nieustalona (#115)."""
    id_surowe = surowe_id(k)
    for (eli_, rid), opis in WYJATKI_ID_ZDUBLOWANY.items():
        if akt == eli_ and (id_surowe == rid or rid.endswith("-" + id_surowe)):
            return "dane_usterka_zrodla", f"WYJATKI_ID_ZDUBLOWANY {rid}: {opis}"
    dr = redakcja_tj(a, b)
    if dr:
        return "dane_redakcja_tj", dr
    nietknieta = baza is not None and a == baza.get(k)
    if nietknieta and a is not None and b is not None:
        d = roznica_ocr(a, b, slownik_tj)
        if d:
            return "dane_ocr_bazy", f"nakladka nie zmienila jednostki; baza vs t.j. tylko OCR: {d}"
    nieud = [c for c in cele_nieudane if _pod(adres(k), c)]
    istotna = a is None or b is None or _alnum(a) != _alnum(b)  # sama interpunkcja/spacje to nie tresc noweli
    if nietknieta and brak_nowel and not nieud and not niepewna_para and istotna:
        return "dane_brak_noweli", f"nowele bez tekstu {','.join(brak_nowel)}; jednostka nietknieta, brak nieudanej operacji na niej"
    if nieud:
        return "silnik", f"nieudana operacja na {nieud[0]}"
    if baza is not None and not nietknieta:
        return "silnik", "nakladka zmienila jednostke, wynik rozny od t.j."
    return "nieustalona", "jednostka nietknieta, brak dowodu wady danych"


class Kontekst:
    """Kontekst pary (baza ta -> t.j. tb) do doprecyzowania przyczyn "nieustalona" regulami z `diagnoza_nakladki` (#101, runda 4):
    wersje lancucha t.j. (parsowane leniwie, wspolny `cache` aktu) i teksty noweli pary."""

    def __init__(self, zr: dict, ta: str, tb: str, nowele: list[str], baza: dict, cache: dict | None = None):
        self.zr, self.ta, self.tb, self.nowele, self.baza = zr, ta, tb, nowele, baza
        self.cache = {} if cache is None else cache

    def slownik(self, t: str) -> dict | None:
        if t not in self.cache:
            try:
                self.cache[t] = N.slownik(Tekst(eli.do_linii(eli.wczytaj_artykuly(self.zr[t]))), True)
            except Exception:  # noqa: BLE001
                self.cache[t] = None
        return self.cache[t]

    def poprzedni(self) -> str | None:
        wczesniejsze = [t for t in self.zr if aktualnosc.pozycja(t) < aktualnosc.pozycja(self.ta)]
        return max(wczesniejsze, key=aktualnosc.pozycja) if wczesniejsze else None

    def gramy_bazy(self) -> set:
        if not hasattr(self, "_gb"):
            import diagnoza_nakladki as D
            self._gb = set()
            for t in self.baza.values():
                self._gb |= D.gramy(D.slowa(t))
        return self._gb

    def pokrycie(self, pozycje: list[dict]) -> None:
        """Dla kazdej pozycji ({"gramy"}) dopisuje "z": (nowela pary, udzial 3-gramow) najlepiej pokrywajaca (>= PROG_POKRYCIA)."""
        import diagnoza_nakladki as D
        for z in self.nowele:
            sc = sciezka(z)
            if not sc:
                continue
            try:
                S = D.gramy(D.slowa(D._tekst_html(sc)))
            except OSError:
                continue
            for p in pozycje:
                g = p["gramy"]
                if len(g) >= D.MIN_GRAMOW:
                    c = len(S.intersection(g)) / len(g)
                    if c >= D.PROG_POKRYCIA and c > p.get("z", (None, 0))[1]:
                        p["z"] = (z, c)


def odczyt_tj_spacje(a: str | None, b: str | None) -> str | None:
    """Dowod (tekst), gdy a i b rozni sie WYLACZNIE przypisami/adresem publ. albo spacjami i laczeniem slow ("wzycie", "nie karany",
    "m1in1"); sklejone jednostki, ucieta tresc i zmiana etykiety to nie ta regula (nie zmieniamy slow, #101)."""
    import diagnoza_nakladki as D
    dow = D.odczyt_tj(a, b)
    return dow if dow and dow.startswith(("roznica tylko w przypisach", "roznica tylko w pisowni")) else None


def baza_zepsuta(k, a: str | None, b: str | None, baza: dict, kontekst: Kontekst) -> str | None:
    """Dowod (tekst), gdy jednostki NIE MA w bazie (ani w wyniku), a jest w poprzednim t.j. (przed baza) i w nastepnym (t.j. docelowym):
    baza zgubila jednostke przy odczycie (np. DU/2016/672 gubi art:3 pkt 30-39 ustawy DU/2001/627)."""
    if a is not None or not b or uchylony(b) or baza.get(k) is not None:
        return None
    pop = kontekst.poprzedni()
    sl = kontekst.slownik(pop) if pop else None
    if not sl or not sl.get(k) or uchylony(sl[k]):
        return None
    return f"jednostki {adres(k)} brak w bazie {kontekst.ta}, jest w poprzednim t.j. {pop} i w nastepnym {kontekst.tb}"


def doprecyz_nieustalona(k, a: str | None, b: str | None, a_pelny: dict, b_pelny: dict, baza: dict, kontekst: Kontekst) -> tuple[str, str] | None:
    """Regula po regule jak w `diagnoza_nakladki` (pierwsza pasujaca wygrywa); None = zostaje "nieustalona" albo do rozstrzygniecia
    wg pokrycia 3-gramami (`rozstrzygnij_3gramy`). id_przesuniete i baza w innej wersji (poza `baza_zepsuta`) blokuja dalsze reguly."""
    import diagnoza_nakladki as D
    if D.id_przesuniete(k, a, b, a_pelny, b_pelny):
        return ("nieustalona", "tresc pod innym id (parser/numeracja)")
    dow = odczyt_tj_spacje(a, b)
    if dow:
        return ("dane_odczyt_tj", dow)
    dz = baza_zepsuta(k, a, b, baza, kontekst)
    if dz:
        return ("dane_baza_zepsuta", dz)
    lancuch = sorted(kontekst.zr, key=aktualnosc.pozycja)
    slow = {t: kontekst.slownik(t) for t in lancuch if aktualnosc.pozycja(t) <= aktualnosc.pozycja(kontekst.tb)}
    if D.baza_inna_wersja(k, a, b, slow, lancuch, kontekst.ta, kontekst.tb, kontekst.nowele, None):
        return ("nieustalona", "baza w innej wersji (zob. diagnoza_nakladki)")
    return None


def rozstrzygnij_3gramy(pozycje: list[dict], kontekst: Kontekst) -> None:
    """Pozycje z `doprecyz_nieustalona` == None: >= 2 nowe 3-gramy t.j. w >= 80% w tekscie noweli Z PARY, a nie wpadly do wyniku
    => nakladka powinna byla zastosowac nowele (`silnik`). Brak pokrycia w pary => zostaje nieustalona."""
    import diagnoza_nakladki as D
    gb = kontekst.gramy_bazy()
    for p in pozycje:
        p["gramy"] = D.nowe_gramy(p["a"], p["b"], gb)
    kontekst.pokrycie(pozycje)


def porownaj(wynik: Tekst, oczek: Tekst, limit_roznic: int = 40, baza: dict | None = None, akt: str | None = None,
             brak_nowel: list[str] | None = None, cele_nieudane: list[str] | None = None, niepewna_para: bool = False,
             kontekst: Kontekst | None = None) -> dict:
    a, b = N.slownik(wynik, True), N.slownik(oczek, True)
    slownik_tj = {w for t in b.values() for w in _tok(t)}
    przyc, ile_przyc = Counter(), Counter()
    pomin = {k[:1] for k, v in b.items() if len(k) == 1 and v.startswith("(pomini")}
    b_art = {k[:1] for k in b}
    pomin |= {k[:1] for k, v in a.items() if len(k) == 1 and k[:1] not in b_art and zmienia_inna_ustawe(v)}
    klucze = sorted((k for k in set(a) | set(b) if k[:1] not in pomin), key=lambda k: adres(k))
    roznice, klasy, poz, typo, odl = [], Counter(), Counter(), Counter(), []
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
        pr, dow = przyczyna(akt, k, a.get(k), b.get(k), baza, slownik_tj, brak_nowel or [], cele_nieudane or [], niepewna_para)
        decyzja = doprecyz_nieustalona(k, a.get(k), b.get(k), a, b, baza or {}, kontekst) if pr == "nieustalona" and kontekst and baza is not None else None
        if decyzja:
            pr, dow = decyzja
        przyc[pr] += 1
        wpis = None
        if ile_przyc[pr] < limit_roznic:
            ile_przyc[pr] += 1
            wpis = {"adres": adres(k), "klasa": kl, "przyczyna": pr, "dowod": dow, "wynik": (a.get(k) or "")[:200], "oczekiwane": (b.get(k) or "")[:200]}
            roznice.append(wpis)
        if pr == "nieustalona" and kontekst and baza is not None and not decyzja:
            odl.append({"a": a.get(k), "b": b.get(k), "wpis": wpis})
    if odl:  # brak dowodu 1-3: pokrycie nowymi 3-gramami w nowelach pary
        rozstrzygnij_3gramy(odl, kontekst)
        for p in odl:
            if p.get("z"):
                z, c = p["z"]
                przyc["nieustalona"] -= 1
                przyc["silnik"] += 1
                if p["wpis"]:
                    p["wpis"].update(przyczyna="silnik", dowod=f"nowela z pary {z} zawiera tekst: {len(p['gramy'])} nowych 3-gramow, {c:.0%} w jej tekscie; nakladka jej nie zastosowala")
    przyc = Counter({x: v for x, v in przyc.items() if v})
    n = len(klucze)
    bl = sum(przyc[x] for x in BLEDY_SILNIKA)
    return {"jednostek": n, "zgodne": n - sum(klasy.values()), "zgodnosc": round((n - sum(klasy.values())) / n, 4) if n else None,
            "bledy_silnika": bl, "zgodnosc_silnika": round(1 - bl / n, 4) if n else None, "przyczyny": dict(przyc),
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


MIESIACE_PL = {"sty": 1, "lut": 2, "mar": 3, "kwi": 4, "maj": 5, "cze": 6, "lip": 7, "sie": 8, "wrz": 9, "pa": 10, "lis": 11, "gru": 12}
CYTAT_DZU = re.compile(r"Dz\.\s?U\.(?:\s+z\s+(\d{4}))?[^)]{0,40}?poz\.\s*(\d+)")
ODCIECIE = os.environ.get("PLV_ODCIECIE", "pkt1")  # "brak" (tylko Dz.U.), "stan" (data wejscia <= dzien stanu), "pkt1" (pkt 1 obwieszczenia, potem data)


def _data_pl(d: str, m: str, r: str) -> str | None:
    n = next((v for k, v in MIESIACE_PL.items() if m.lower().startswith(k)), None)
    return f"{int(r):04d}-{n:02d}-{int(d):02d}" if n else None


@functools.lru_cache(maxsize=1024)
def obwieszczenie(sciezka: str | None) -> dict | None:
    """Z obwieszczenia o t.j. (poczatek pliku): dzien stanu prawnego ("przed dniem X") i pkt 1 ("z uwzglednieniem zmian
    wprowadzonych": numery poz. nowel). Pkt 2 "nie obejmuje" wylicza przepisy (art. wchodzace w zycie pozniej, przepisy
    przejsciowe), nie cale nowele, wiec nie odcina nowel (sprawdzone na 4235 obwieszczeniach, #101). None, gdy pliku brak
    albo nie da sie odczytac pkt 1 (wtedy odciecie wg dat)."""
    try:
        raw = Path(sciezka).read_bytes()[:250000]
    except (OSError, TypeError):
        return None
    t = _html.unescape(re.sub(r"\s+", " ", re.sub(r"<[^>]+>", " ", raw.decode("utf-8", "replace"))))
    m = re.search(r"Na podstawie art\.\s*16", t)
    if not m:
        return None
    e = re.search(r"Za.{1,3}cznik\s*\S{0,4}\s*Tekst jednolity", t[m.end():])
    tr = t[m.start(): m.end() + e.start()] if e else t[m.start(): m.start() + 20000]
    i2 = re.search(r"nie\s+obejmuje", tr)
    p1 = tr[: i2.start()] if i2 else tr
    iu = re.search(r"uwzgl.dnieniem", p1)
    if not iu:
        return None
    p1u = p1[iu.end():]
    uwzgl = {(g[0] or None, g[1]) for g in CYTAT_DZU.findall(p1u)}
    if not uwzgl:
        return None
    ms = re.search(r"przed\s+dniem\s+(\d{1,2})\s+([^\W\d_]+|\w{3,12})\W{1,3}(\d{4})", p1u)
    return {"stan": _data_pl(*ms.groups()) if ms else None, "uwzglednione": uwzgl}


def _id_z_poz(rok: str | None, poz: str, wej: dict, t: str) -> str | None:
    kand = [z for z in wej if z.endswith("/" + poz) and aktualnosc.pozycja(z) < aktualnosc.pozycja(t)
            and (rok is None or z.split("/")[1] == rok)]
    return max(kand, key=aktualnosc.pozycja) if kand else None


def w_tj(z: str, t: str, wej: dict, ogl: dict, zr: dict) -> bool:
    """Czy nowela z jest uwzgledniona w t.j. t (#101): ogloszona przed obwieszczeniem (porzadek Dz.U. i data) oraz
    - wymieniona w pkt 1 obwieszczenia ("z uwzglednieniem zmian wprowadzonych ..."), albo
    - niewymieniona, gdy data jej wejscia w zycie <= dzien stanu prawnego (z obwieszczenia, a bez niego data t.j.).
    Gdy pkt 1 nie da sie odczytac: tylko regula daty."""
    if not aktualnosc.pozycja(z) < aktualnosc.pozycja(t) or not ogloszona_przed(z, ogl.get(t), ogl):
        return False
    if ODCIECIE == "brak":
        return True
    info = obwieszczenie(str(zr[t])) if t in zr else None
    if info and ODCIECIE == "pkt1" and z in {_id_z_poz(r, p, wej, t) for r, p in info["uwzglednione"]}:
        return True
    stan = (info or {}).get("stan") or ogl.get(t)
    d = wej.get(z)
    return not (stan and d and d > stan)


def zmiany_noweli(z: str) -> tuple[dict | None, list[Path]]:
    """(cel polecen zmieniajacych nowele z, pliki ustaw, ktore ja zmieniaja, wg wejscia w zycie)."""
    _, r, p = z.split("/")
    fm = DANE / "acts" / r / f"{p}.json"
    if not fm.is_file():
        return None, []
    meta = json.loads(fm.read_text(encoding="utf-8"))
    wej = aktualnosc.wejscia_zmian(meta)
    pliki = [sciezka(y) for y in sorted(wej, key=lambda y: (wej[y] or "", aktualnosc.pozycja(y)))]
    return cel_aktu(z, meta.get("title") or ""), [Path(f) for f in pliki if f]


@functools.lru_cache(maxsize=None)
def wyjatki_noweli(z: str, ogloszenie: str | None) -> tuple:
    """Jednostki noweli z wlasna data wejscia w zycie (wejscie.wyjatki); () bez tekstu albo bez wyjatkow."""
    f = sciezka(z)
    for zmiany in (zmiany_noweli, lambda z: ()):  # nieczytelna pozniejsza zmiana przepisu: zostaje jego pierwotne brzmienie
        try:
            return tuple(wejscie.wyjatki_z_html(Path(f).read_text(encoding="utf-8", errors="replace"), ogloszenie, *zmiany(z))) if f else ()
        except Exception:  # nieczytelny tekst noweli zglasza dopiero nakladanie
            pass
    return ()


def wymienione_nowele(t: str, wej: dict, zr: dict) -> set:
    """Nowele z pkt 1 obwieszczenia t.j. `t`."""
    return {_id_z_poz(r, p, wej, t) for r, p in (obwieszczenie(str(zr[t])) or {}).get("uwzglednione", ())}


def zmiana_w_tj(z: str, data: str | None, dodanie: bool, t: str, wej: dict, ogl: dict, zr: dict,
                wymienione: dict | None = None) -> bool:
    """Czy tekst t.j. `t` zawiera przepisy noweli `z` z data wejscia `data` (None = data ogolna noweli).
    Praktyka obwieszczen (pomiar na 740 ustawach, #101):
    - nowela wymieniona w pkt 1: jest wszystko, co obowiazuje w dniu OGLOSZENIA t.j. (nowe brzmienia 92 z 95), a z przepisow
      pozniejszych tylko DODANE (513 z 535); uchylenia i nowe brzmienia czekaja w przypisie na swoja date;
    - niewymieniona: tylko gdy w dniu stanu prawnego obowiazuje cala (data ogolna); wyjatek z wczesniejsza data jej nie wprowadza."""
    if ODCIECIE != "pkt1":
        return w_tj(z, t, wej, ogl, zr)
    if not aktualnosc.pozycja(z) < aktualnosc.pozycja(t) or not ogloszona_przed(z, ogl.get(t), ogl):
        return False
    info = (obwieszczenie(str(zr[t])) if t in zr else None) or {}
    stan, d = info.get("stan") or ogl.get(t), data or wej.get(z)
    if wymienione is None:
        wymienione = {u: wymienione_nowele(u, wej, zr) for u in zr}
    if any(z in wymienione[u] for u in zr if aktualnosc.pozycja(u) <= aktualnosc.pozycja(t)):  # takze we wczesniejszym t.j.
        stan = max(filter(None, (stan, ogl.get(t))), default=None)
        return dodanie or not (stan and d and d > stan)
    return not (stan and any(x and x > stan for x in (d, wej.get(z))))


def kroki_pary(ta: str, tb: str, wej: dict, ogl: dict, zr: dict) -> list[tuple[str, str | None, frozenset]]:
    """Zmiany miedzy t.j. ta i tb: [(nowela, data wlasna przepisow | None = data ogolna, {czy dodanie})] w kolejnosci wejscia w zycie.
    Zmiana raz uwzgledniona we wczesniejszym t.j. nie wraca w nastepnych."""
    do_a = [t for t in zr if aktualnosc.pozycja(t) <= aktualnosc.pozycja(ta)]
    wym = {t: wymienione_nowele(t, wej, zr) for t in zr}  # raz na pare, nie przy kazdym pytaniu o zmiane
    wyn = []
    for z in wej:
        if not aktualnosc.pozycja(z) < aktualnosc.pozycja(tb):
            continue
        for d in [None, *sorted({d for _, d in wyjatki_noweli(z, ogl.get(z))})]:
            rodz = frozenset(r for r in (True, False) if zmiana_w_tj(z, d, r, tb, wej, ogl, zr, wym)
                             and not any(zmiana_w_tj(z, d, r, t, wej, ogl, zr, wym) for t in do_a))
            if rodz:
                wyn.append((z, d, rodz))
    # wyjatek z data wczesniejsza niz ogolna nie wyprzedza nowel, ktore ustawodawca mial juz przed soba (art. 5 pkt 3a, potem 3b)
    return sorted(wyn, key=lambda x: (max(x[1] or "", wej.get(x[0]) or ""), aktualnosc.pozycja(x[0]), x[1] or wej.get(x[0]) or ""))


def naloz_kroki(T: Tekst, kroki: list, cel, ogl: dict) -> tuple[int, list[dict]]:
    """Nanosi kroki pary na T -> (operacje_ok, bledy); nowele bez tekstu pomija (zglasza je `para`)."""
    ok, bledy, wezly = 0, [], {}
    for z, d, rodz in kroki:
        if not sciezka(z):
            continue
        try:
            if z not in wezly:
                wezly[z] = eli.wczytaj_artykuly(sciezka(z))
            r = N.nakladaj(T, None, cel, z, wezly[z], wyjatki_noweli(z, ogl.get(z)), lambda x, dod, d=d, rodz=rodz: x == d and dod in rodz)
        except Exception as e:
            bledy.append({"nowela": z, "powod": "wyjatek_aplikatora", "tekst": repr(e)[:150]})
            continue
        ok += r["operacje_ok"]
        bledy += r["bledy"]
    return ok, bledy


def pary_aktu(akt: str, meta: dict, ogl: dict, idx: dict, zr: dict | None = None) -> list[tuple[str, str, list[str]]]:
    """Kolejne pary (baza, t.j. oczekiwany, nowele miedzy nimi). Baza = tekst pierwotny albo wczesniejszy t.j.;
    nowele pary = uwzglednione w t.j. oczekiwanym MINUS uwzglednione juz w bazie (`w_tj`): nowela ogloszona przed baza, ale
    nieobjeta nia (np. wchodzaca w zycie po stanie prawnym bazy), trafia do pary nastepnej, a nie przepada (#101)."""
    zr = zrodla(akt, meta, idx) if zr is None else zr
    lancuch = sorted(zr, key=aktualnosc.pozycja)
    wej = aktualnosc.wejscia_zmian(meta)
    wyn = []
    for ta, tb in zip(lancuch, lancuch[1:]):
        nowele = list(dict.fromkeys(z for z, _, _ in kroki_pary(ta, tb, wej, ogl, zr)))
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


def para(akt: str, cel, ta: str, tb: str, nowele: list[str], zr: dict, cache: dict | None = None,
         kroki: list | None = None, ogl: dict | None = None) -> dict:
    wynik = {"tj_a": ta, "tj_b": tb, "nowele": nowele}
    brak = [z for z in nowele if not sciezka(z)]
    nowele_ok = [z for z in nowele if z not in brak]  # para z nowela bez tekstu nadal liczona (#115): rozbieznosci dostaja przyczyne
    for t in (ta, tb):
        pw = powod_pominiecia_tekstu(zr[t])
        if pw:
            return {**wynik, "pominieta": pw, "tekst_ref": t}
    try:
        arty = eli.wczytaj_artykuly(zr[ta])
        T = Tekst(eli.do_linii(arty), struktura.z_eli(arty))
        oczek = Tekst(eli.do_linii(eli.wczytaj_artykuly(zr[tb])))
    except Exception as e:
        return {**wynik, "pominieta": "wyjatek_parsera_tj", "tekst": repr(e)[:150]}
    if not T.jednostki or not oczek.jednostki:
        return {**wynik, "pominieta": "pusty_parse_tekstu", "tekst_ref": ta if not T.jednostki else tb}
    baza = N.slownik(T, True)
    ok, bledy_op = naloz_kroki(T, kroki if kroki is not None else [(z, None, frozenset((True, False))) for z in nowele], cel, ogl or {})
    cele = [b["cel"] for b in bledy_op if b.get("cel")]
    niepewna = any(not b.get("cel") for b in bledy_op)  # nieudana operacja bez celu: nie wiadomo, co dotyka
    p = porownaj(T, oczek, baza=baza, akt=akt, brak_nowel=brak, cele_nieudane=cele, niepewna_para=niepewna,
                 kontekst=Kontekst(zr, ta, tb, nowele_ok, baza, cache))
    return {**wynik, **p, **({"brak_tekstu_noweli": brak} if brak else {}), "operacje_ok": ok, "operacje_nieudane": dict(Counter(b["powod"] for b in bledy_op))}


def cel_aktu(akt: str, tytul: str):
    """`P.cel_z_tytulu` z `akt` (zmieniony tytul ustawy w cytowaniu noweli, #101); starsza sygnatura (bez `akt`) nadal dziala."""
    if "akt" in inspect.signature(P.cel_z_tytulu).parameters:
        return P.cel_z_tytulu(tytul, akt=akt)
    return P.cel_z_tytulu(tytul)


_WSP: dict = {}


def _wczytaj_wspolne(pobieraj_baze: bool = False) -> None:
    """Dane wspolne dla wszystkich aktow (raz na proces)."""
    global POBIERAJ_BAZE
    POBIERAJ_BAZE = pobieraj_baze
    listy = nowele_po_tj.wczytaj_listy()
    f = DANE / "tj_index.json"
    _WSP.update(listy=listy, ogl={e: v["data"] for e, v in listy.items() if v.get("data")},
                idx=json.loads(f.read_text(encoding="utf-8")) if f.is_file() else {})


def policz_akt(akt: str) -> tuple[dict | None, list[dict], bool]:
    """Pomiar jednego aktu: (wynik albo None, pary pominiete, czy brak tekstu bazy). Akty sa niezalezne, wiec wynik nie zalezy od --procesy."""
    listy, ogl, idx = _WSP["listy"], _WSP["ogl"], _WSP["idx"]
    _, r, p = akt.split("/")
    fm = DANE / "acts" / r / f"{p}.json"
    if not fm.is_file():
        return None, [], False
    meta = json.loads(fm.read_text(encoding="utf-8"))
    brak: list = []
    pominiete = []
    zr = zrodla(akt, meta, idx, brak)  # brak: informacyjnie; pary z lancucha t.j. nadal budowane
    pary = pary_aktu(akt, meta, ogl, idx, zr)
    wej = aktualnosc.wejscia_zmian(meta)
    if not pary:
        return None, [], bool(brak)
    cel = cel_aktu(akt, (listy.get(akt) or {}).get("title") or meta.get("title") or "")
    liczone, cache = [], {}
    for ta, tb, nowele in pary:
        if cel is None and nowele:
            pominiete.append({"akt": akt, "tj_a": ta, "tj_b": tb, "pominieta": "brak_daty_tytulu_aktu"})
            continue
        x = para(akt, cel, ta, tb, nowele, zr, cache, kroki_pary(ta, tb, wej, ogl, zr), ogl)
        if x.get("pominieta"):
            pominiete.append({"akt": akt, **{k: v for k, v in x.items() if k in ("tj_a", "tj_b", "pominieta", "brak")}})
        else:
            liczone.append(x)
    if not liczone:
        return None, pominiete, bool(brak)
    zg = [x["zgodnosc"] for x in liczone if x["zgodnosc"] is not None]
    jed = sum(x["jednostek"] for x in liczone)
    przy = Counter()
    for x in liczone:
        przy.update(x["przyczyny"])
    bl = sum(przy[x] for x in BLEDY_SILNIKA)
    return {"akt": akt, "zgodnosc": round(statistics.mean(zg), 4) if zg else None,
            "zgodnosc_silnika": round(1 - bl / jed, 4) if jed else None, "przyczyny": dict(przy), "pary": liczone,
            **({"brak_tekstu_bazy": True} if brak else {})}, pominiete, bool(brak)


def _waga(akt: str) -> int:
    """Przyblizony koszt aktu (rozmiar tekstu): ciezkie akty ida do puli pierwsze, zeby na koncu nie czekac na jeden proces."""
    _, r, p = akt.split("/")
    f = DANE / "html" / f"{r}_{p}.html"
    return f.stat().st_size if f.is_file() else 0


def policz(akty: list[str], procesy: int, pobieraj_baze: bool):
    """Wyniki w kolejnosci `akty`, niezaleznie od liczby procesow."""
    if procesy <= 1:
        _wczytaj_wspolne(pobieraj_baze)
        yield from map(policz_akt, akty)
        return
    with ProcessPoolExecutor(procesy, initializer=_wczytaj_wspolne, initargs=(pobieraj_baze,)) as pula:
        zad = {akt: pula.submit(policz_akt, akt) for akt in sorted(akty, key=_waga, reverse=True)}
        yield from (zad[akt].result() for akt in akty)


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--akty", default="")
    ap.add_argument("--limit", type=int, default=0)
    ap.add_argument("--procesy", type=int, default=1, help="liczba procesow; wynik ten sam co przy 1 (z --limit zawsze 1)")
    ap.add_argument("--wyjscie", default=str(TOOLS.parent / "results" / "weryfikacja_nakladki.json"))
    ap.add_argument("--pobieraj-baze", action="store_true", help="brakujacy tekst pierwotny pobierz z ELI")
    a = ap.parse_args()
    akty = list(dict.fromkeys(a.akty.split(","))) if a.akty else sorted(
        (f"DU/{r.name}/{f.stem}" for r in (DANE / "acts").iterdir() for f in r.glob("*.json")), key=aktualnosc.pozycja)
    wyniki, pominiete, bez_bazy = [], [], []
    for akt, (w, pom, brak) in zip(akty, policz(akty, 1 if a.limit else a.procesy, a.pobieraj_baze)):
        pominiete += pom
        if brak:
            bez_bazy.append(akt)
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
    zs = [w["zgodnosc_silnika"] for w in wyniki if w["zgodnosc_silnika"] is not None]
    przyczyny = Counter()
    for x in pary_l:
        przyczyny.update(x["przyczyny"])
    typo_sum = Counter()
    for x in pary_l:
        typo_sum.update(x["typografia_wzorce"])
    pod = {"typografia_wzorce": dict(typo_sum.most_common()), "akty": len(wyniki), "pary": len(pary_l), "pary_pominiete": len(pominiete),
           "pominiete_powody": dict(Counter(x["pominieta"] for x in pominiete)),
           "przyczyny": {p: przyczyny.get(p, 0) for p in PRZYCZYNY},
           "zgodnosc_silnika_srednia": round(statistics.mean(zs), 4) if zs else None,
           "zgodnosc_silnika_mediana": round(statistics.median(zs), 4) if zs else None,
           "akty_100_silnika": sum(1 for z in zs if z == 1.0),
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
