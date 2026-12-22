"""Jednostki strukturalne ustawy (czesc, ksiega, tytul, dzial, rozdzial, oddzial) i polecenia, ktore ich dotycza (Refs #101).

Tekst bazowy (jednostki.Tekst) zna tylko artykuly i to, co pod nimi. Przynaleznosc artykulu do rozdzialu/dzialu czytamy z id ELI
("bran_II-chpt_5-schp_5-arti_65") albo, gdy tekst nie pochodzi z ELI, z naglowkow w wierszach ("## DZIAL II", "Rozdzial 3a").
Zasada jak w aplikatorze: nie zgadujemy. Rozdzial nieznaleziony albo wskazany niejednoznacznie (ten sam numer w kilku dzialach,
a polecenie nie podaje dzialu) = blad operacji, tekst bez zmian.
"""
import re

RODZAJE = ("part", "book", "titl", "bran", "chpt", "schp")  # od najszerszej
RDZEN = (("rozdzia", "chpt"), ("oddzia", "schp"), ("dzia", "bran"), ("tytu", "titl"), ("ksi", "book"), ("częś", "part"))
PORZ = ("pierwsz", "drug", "trzec", "czwart", "piąt", "szóst", "siódm", "ósm", "dziewiąt", "dziesiąt", "jedenast", "dwunast",
        "trzynast", "czternast", "piętnast")
ID_RE = re.compile(r"(?:^|-)(" + "|".join(RODZAJE) + r")_([^-]+)")
NAGL_RE = re.compile(r"^(?:#+\s*)?(ROZDZIAŁ|Rozdział|ODDZIAŁ|Oddział|DZIAŁ|Dział|TYTUŁ|Tytuł|KSIĘGA|Księga|CZĘŚĆ|Część)\s+([\w^]+)")


def rodzaj(slowo: str) -> str | None:
    s = slowo.lower()
    return next((v for k, v in RDZEN if s.startswith(k)), None)


def _rzymska(s: str) -> int | None:
    if not re.fullmatch(r"(?=[IVXL])(?:X{0,3}|XL|L)(?:IX|IV|V?I{0,3})", s):
        return None
    w, n = {"I": 1, "V": 5, "X": 10, "L": 50}, 0
    for a, b in zip(s, s[1:] + " "):
        n += -w[a] if w.get(b, 0) > w[a] else w[a]
    return n


def kanon(et: str):
    """Etykieta w postaci porownywalnej: "IIIa" = "iiia" = "3a"; "dziesiątym" = "X"; "VI_1" = "VI^1"; slowo bez liczby = samo slowo."""
    e = et.replace("_", "^").strip().upper()
    m = re.fullmatch(r"(\d+|[IVXL]+?)([A-Z]{0,3}?)(?:\^(\d+))?", e)
    kand = []
    if m and m[1].isdigit():
        return (int(m[1]), m[2], int(m[3] or 0))
    glowa, _, ind = e.partition("^")
    for i in range(len(glowa), 0, -1):  # najdluzsza poprawna liczba rzymska, reszta to litery ("XIIIA", "IVB")
        n = _rzymska(glowa[:i])
        if n is not None and len(glowa) - i <= 2:
            kand = (n, glowa[i:], int(ind) if ind.isdigit() else 0)
            return kand
    low = e.lower()
    for i, p in enumerate(PORZ, 1):
        if low.startswith(p):
            return (i, "", 0)
    return (0, low, 0)


def sciezka_z_id(uid: str) -> tuple:
    return tuple((r, kanon(e)) for r, e in ID_RE.findall(uid.split("-arti_")[0] if "-arti_" in uid else ""))


def z_eli(arts: list[dict]) -> dict:
    """Artykuly ELI -> {etykieta artykulu: sciezka strukturalna}."""
    from eli import _etykieta_zakresu
    out = {}
    for a in arts:
        et = a["etykieta"] or _etykieta_zakresu(a)
        out.setdefault(et, sciezka_z_id(a["id"]))
    return out


def z_naglowkow(T) -> dict:
    """To samo z naglowkow w tekscie (teksty spoza ELI); bez naglowkow slownik pustych sciezek."""
    arty = {u.start: u.sciezka[0][1] for u in T.jednostki if len(u.sciezka) == 1}
    sc: tuple = ()
    out = {}
    for i, w in enumerate(T.linie):
        if i in arty:
            out[arty[i]] = sc
        elif (m := NAGL_RE.match(w.strip())):
            r = rodzaj(m[1])
            sc = tuple(p for p in sc if RODZAJE.index(p[0]) < RODZAJE.index(r)) + ((r, kanon(m[2])),)
    return out


def rozklad(T) -> list[tuple]:
    """[(jednostka artykulu, sciezka strukturalna)] w kolejnosci tekstu. Artykul dodany wczesniejsza nowela dziedziczy miejsce poprzednika."""
    if getattr(T, "struktura", None) is None:
        T.struktura = z_naglowkow(T)
    out, sc = [], ()
    for u in T.jednostki:
        if len(u.sciezka) == 1:
            sc = T.struktura.get(u.sciezka[0][1], sc)
            out.append((u, sc))
    return out


def _w_kontekscie(sciezka: tuple, kontekst: list) -> bool:
    it = iter(sciezka)
    return all(any(p == k for p in it) for k in kontekst)


def kontenery(T, r: str, kontekst: list) -> list[tuple]:
    """Rozne kontenery rodzaju `r` w danym kontekscie (pelne sciezki, kolejnosc dokumentu)."""
    out = []
    for _, sc in rozklad(T):
        for i, p in enumerate(sc):
            if p[0] == r and _w_kontekscie(sc[:i], kontekst) and sc[:i + 1] not in out:
                out.append(sc[:i + 1])
    return out


def znajdz(T, r: str, od, do, kontekst: list):
    """-> (lista pelnych sciezek kontenerow od..do, None) albo (None, powod)."""
    k = kontenery(T, r, kontekst)
    a = [i for i, x in enumerate(k) if x[-1][1] == od]
    b = [i for i, x in enumerate(k) if x[-1][1] == do]
    if not a or not b:
        return None, "struktura_nie_znaleziona"
    if len(a) > 1 or len(b) > 1:
        return None, "struktura_niejednoznaczna"
    if a[0] > b[0] or k[a[0]][:-1] != k[b[0]][:-1]:
        return None, "struktura_nie_znaleziona"
    return [x for x in k[a[0]:b[0] + 1] if x[:-1] == k[a[0]][:-1]], None


def miejsce(T, kontekst: list) -> tuple | None:
    """Pelna sciezka rozdzialu wskazanego w poleceniu ("w rozdziale 2 dodaje sie art. 4a"); None, gdy niejednoznaczna albo nieznana."""
    k = [x for x in kontenery(T, kontekst[-1][0], kontekst[:-1]) if x[-1] == tuple(kontekst[-1])]
    return k[0] if len(k) == 1 else None


NIEOBECNY = re.compile(r"^\s*\(?\s*(?:uchylon|skreślon|pominięt|utracił)", re.I)


def zastosuj(T, op: dict):
    """uchyl_strukture | zastap_strukture | dodaj_po z polem `struktura`. Najpierw sprawdzenia, potem zmiany (wszystko albo nic)."""
    from aplikator import _dodaj_art_wg_numeru, klucz_art
    from jednostki import klasyfikuj
    kont = [tuple(k) for k in op.get("kontekst", [])]
    usuwane, rodzic = [], None
    if op["typ"] in ("uchyl_strukture", "zastap_strukture"):
        cele = []
        for r, od, do in op["struktury"]:
            k, pow_ = znajdz(T, r, od, do, kont)
            if pow_:
                return pow_
            cele += k
        rodzic = cele[0][:-1]
        usuwane = [u for u, sc in rozklad(T) if any(sc[:len(c)] == c for c in cele)]
        if op["typ"] == "uchyl_strukture":
            for u in reversed(usuwane):
                del T.linie[u.start:u.koniec]
            T.przebuduj()
            return None
    else:
        z = op["struktura"]
        k = [x for x in kontenery(T, z[0], kont) if x[-1][1] == z[1]] if z else []
        if len(k) == 1:
            rodzic = k[0][:-1]
    arty: list[dict] = []
    for a in op["artykuly"]:
        if arty and klucz_art(a["etykieta"]) is None:  # numer nieczytelny w zrodle ("Art. 32I." zamiast 32l): tresc zostaje przy poprzednim
            arty[-1] = {**arty[-1], "tresc": arty[-1]["tresc"] + a["tresc"]}
        else:
            arty.append(a)
    etyk = [a["etykieta"] for a in arty]
    if not arty or len(set(etyk)) != len(etyk) or any(klucz_art(e) is None for e in etyk):
        return "cytat_strukturalny_nieczytelny"
    zostaja = {u.sciezka[0][1]: u for u, _ in rozklad(T)}
    for u in usuwane:
        zostaja.pop(u.sciezka[0][1])
    kolizje = [zostaja[e] for e in etyk if e in zostaja]
    for u in kolizje:  # ten sam numer juz jest poza zastepowanym rozdzialem: wolno tylko, gdy to pusta adnotacja "(uchylony)"
        kl = klasyfikuj(T.linie[u.start])
        if u.koniec != u.start + 1 or not kl or not NIEOBECNY.match(kl[2]):
            return "artykul_juz_istnieje"
    if not any((klucz_art(e) or (10 ** 9,)) < min(map(klucz_art, etyk)) for e in zostaja):
        return "cel_nie_znaleziony"
    for u in sorted(usuwane + kolizje, key=lambda x: -x.start):
        del T.linie[u.start:u.koniec]
    T.przebuduj()
    for a in arty:
        pow_ = _dodaj_art_wg_numeru(T, {"tresc": a["tresc"], "etykiety": [a["etykieta"]]})
        if pow_:
            return pow_
        if rodzic is not None:
            T.struktura[a["etykieta"]] = rodzic + a["sciezka"]
    return None
