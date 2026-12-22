"""Aplikator operacji (polecenia.py) na tekscie bazowym (jednostki.Tekst) (Refs #70).

zastosuj(tekst, op) -> None (ok) albo kod przyczyny (cel_nie_znaleziony, wyrazy_nie_znalezione, ...).
Nigdy nie zgadujemy: gdy celu albo wyrazow nie ma, tekst zostaje bez zmian dla tej operacji.
"""
import re

import odmiana
from jednostki import Tekst, klasyfikuj

UCHYLONE = {"lit": "(uchylona)", "tir": "(uchylone)"}  # rodzaj gramatyczny jak w t.j. ELI; art./ust./pkt "(uchylony)"
DOMYSLNE = {"art": "Art. {e}. ", "ust": "{e}. ", "pkt": "{e}) ", "lit": "{e}) ", "tir": "- "}
CUDZ = "".join(chr(c) for c in (0x22, 0x201e, 0x201d, 0x201c, 0xab, 0xbb))
MYSL = "-" + chr(0x2013) + chr(0x2014)
CUDZYSLOW = "[" + CUDZ + "]"
MYSLNIK = "[" + MYSL + "]"
ZNAK_CUDZ = re.compile("[" + CUDZ + "]")
ZNAK_MYSL = re.compile("[" + MYSL + "]")


def wzor_wyrazow(term: str) -> re.Pattern:
    t = term.replace("\xa0", " ").strip()
    out = []
    for c in re.split(r"\s+", t):
        e = "".join(MYSLNIK + "[ \xa0]?" if ZNAK_MYSL.match(ch) and 0 < i < len(c) - 1 else CUDZYSLOW if ZNAK_CUDZ.match(ch)
                    else MYSLNIK if ZNAK_MYSL.match(ch) else re.escape(ch) for i, ch in enumerate(c))  # zakres w bazie bywa "6- 9"
        out.append(e)
    p = r"[\s\xa0]+".join(out)
    pocz = r"(?<![\wąćęłńóśźż])" if re.match(r"\w", t) else ""
    # za slowem moze stac przypis sklejony z tekstem ("EURO137)"): nie jest to dalszy ciag wyrazu
    kon = r"(?:(?![\wąćęłńóśźż])|(?=\d{1,3}\)))" if re.search(r"\w$", t) else ""
    return re.compile(pocz + p + kon)


def etykieta_wiersza(T: Tekst, rodzaj: str, et: str | None):
    """-> (prefiks wiersza z etykieta, czy naglowek art. w osobnym wierszu)."""
    st = T.styl.get(rodzaj)
    if st:
        _, wz = st
        k = klasyfikuj(wz)
        reszta = k[2] if k else ""
        lab = wz[: len(wz) - len(reszta)] if reszta else wz
        naglowek = rodzaj == "art" and not reszta.strip()
        if rodzaj == "tir":
            return lab.rstrip() + " ", False
        if k and k[1] is not None and et is not None:
            lab = re.sub(r"(?<![\w])" + re.escape(k[1]) + r"(?![\w])", et, lab, count=1)
        if naglowek:
            return lab.rstrip(), True
        return (lab if lab.endswith(" ") else lab + " "), False
    return DOMYSLNE[rodzaj].format(e=et or ""), False


def domknij_cudzyslow(tekst: str) -> str:
    """Wstawiany tekst z otwartym „ bez zamykajacego ” (zrodlo ELI gubi zamkniecie przy zdaniu "- zwanych dalej „X”.")
    zaslepialby w Tekst.przebuduj wszystkie dalsze jednostki (wiersze po nim liczone jako cytat), wiec cel kolejnych
    polecen znika. Domykamy przed koncowa interpunkcja (jak w t.j.); zbalansowany tekst zostaje bez zmian."""
    brak = tekst.count("„") - tekst.count("”")
    if brak <= 0:
        return tekst
    m = re.search(r"[.;,:]*\s*$", tekst)
    return tekst[: m.start()] + "”" * brak + tekst[m.start():]


def wiersze(T: Tekst, elems: list[tuple]) -> list[str]:
    out: list[str] = []
    for i, (rod, et, tekst) in enumerate(elems):
        tekst = domknij_cudzyslow(tekst)
        lab, naglowek = etykieta_wiersza(T, rod, et)
        if naglowek:
            out.append(lab)
            if tekst:
                if T.puste_miedzy:
                    out.append("")
                out += tekst.split("\n")
        else:
            out.append((lab + tekst).rstrip())
        if T.puste_miedzy and i < len(elems) - 1:
            out.append("")
    return out


def przypisz_etykiety(elems: list[tuple], op_kind: str, labs: list[str]) -> list[tuple]:
    out, n = [], 0
    for rod, et, t in elems:
        if rod == op_kind and rod is not None:
            out.append((rod, et or (labs[n] if n < len(labs) else None), t))
            n += 1
        else:
            out.append((rod, et, t))
    return out


SKROTY = {"r", "poz", "art", "ust", "pkt", "lit", "nr", "np", "tj", "zm", "m.in", "tzw", "ww", "itd", "itp", "ok", "wz", "dz", "urz", "u", "ob", "s", "al", "ul"}


KONCOWKA = re.compile(r":(\s+[-–—]\s+\S.*(?<![:\s]))$")  # tylko od myslnika; tresc konczaca sie ":" to nadal wprowadzenie


def koncowka_wspolna(wprowadzenie: str) -> str:
    """Czesc wspolna po wyliczeniu, ktora odczyt ELI dokleja do wprowadzenia ("..., w ktorym okresli: - majac na wzgledzie ...")."""
    m = KONCOWKA.search(wprowadzenie)
    return m[1] if m else ""


def zdania(t: str) -> list[str]:
    """Dzieli tekst jednostki na zdania: granica = ". " przed wielka litera, bez skrotow."""
    out, start = [], 0
    for m in re.finditer(r"\.\s+(?=[A-ZĄĆĘŁŃÓŚŹŻ])", t):
        tok = re.search(r"([\w.]+)$", t[:m.start()])
        if tok and (tok[1].lower().rstrip(".") in SKROTY):
            continue
        out.append(t[start:m.end()].rstrip())
        start = m.end()
    out.append(t[start:])
    return [z for z in out if z.strip()]


def _zdanie(T: Tekst, u, op: dict):
    if u.wlasny_koniec != u.start + 1:
        return "zdanie_nieobslugiwane"
    w = T.linie[u.start]
    k = klasyfikuj(w)
    reszta = k[2] if k else w
    pref = w[: len(w) - len(reszta)] if k else ""
    zd = zdania(reszta)
    n = op["nr"]
    typ = op["typ"]
    if typ == "zdanie_dodaj":
        if n != len(zd) + 1:
            return "zdanie_nieobslugiwane"
        zd.append(op["tekst"])
    elif n > len(zd):
        return "zdanie_nie_znalezione"
    elif typ == "zdanie_zastap":
        zd[n - 1] = op["tekst"]
    elif typ == "zdanie_skresl":
        del zd[n - 1]
    else:
        wz = wzor_wyrazow(op["szukaj"])
        if not wz.search(zd[n - 1]):
            return "wyrazy_nie_znalezione"
        zd[n - 1] = wz.sub(lambda m: op["zamien"], zd[n - 1])
    T.podmien_wiersze(u.start, u.start + 1, [pref + " ".join(zd)])
    return None


def klucz_art(et: str):
    m = re.fullmatch(r"(\d+)([a-z]*)(?:\^(\d+))?", et or "")
    return (int(m[1]), m[2], int(m[3] or 0)) if m else None


def _dodaj_art_wg_numeru(T: Tekst, op: dict):
    """"dodaje sie art. 17a": wstawia po ostatnim artykule o mniejszym kluczu (numer, litery)."""
    elems = list(op["tresc"])
    if elems[0][0] is None and op["etykiety"]:
        elems[0] = ("art", op["etykiety"][0], elems[0][2])
    if any(e[0] is None for e in elems):
        return "cytat_z_tekstem_bez_etykiety"
    elems = przypisz_etykiety(elems, "art", op["etykiety"])
    nowy = klucz_art(op["etykiety"][0])
    arty = [u for u in T.jednostki if len(u.sciezka) == 1]
    if nowy is None or not arty or any(u.sciezka[0][1] == op["etykiety"][0] for u in arty):
        return "cel_nie_znaleziony"
    poprz = [u for u in arty if (klucz_art(u.sciezka[0][1]) or (10 ** 9,)) < nowy]
    if not poprz:
        return "cel_nie_znaleziony"
    u = max(poprz, key=lambda x: klucz_art(x.sciezka[0][1]))
    nowe = wiersze(T, elems)
    if T.puste_miedzy:
        nowe = [""] + nowe
    T.linie[u.koniec:u.koniec] = nowe
    T.przebuduj()
    return None


def _wyrazy_w_wierszach(T: Tekst, op: dict, start: int, koniec: int):
    wz = wzor_wyrazow(op["szukaj"])
    reg = "\n".join(T.linie[start:koniec])
    if not wz.search(reg):
        # nowela dopuszcza odmiane ("w roznych przypadkach"): dopasowanie po lematach, forma docelowa odmieniona; inaczej brak
        zam = op.get("zamien") if op["typ"] == "zamien_wyrazy" else None
        nowy = odmiana.zamien_odmienione(reg, op["szukaj"], zam) if op.get("odmiana") else None
        if nowy is None:
            return "wyrazy_nie_znalezione"
        if zam is None:
            nowy = re.sub(r"[ \t]{2,}", " ", nowy)
            nowy = re.sub(r"[ \t]+([,.;:])", r"\1", nowy)
        T.podmien_wiersze(start, koniec, nowy.split("\n"))
        return None
    if op["typ"] == "zamien_wyrazy":
        nowy = wz.sub(lambda m: op["zamien"], reg)
    else:
        nowy = wz.sub("", reg)
        nowy = re.sub(r"[ \t]{2,}", " ", nowy)
        nowy = re.sub(r"[ \t]+([,.;:])", r"\1", nowy)
    T.podmien_wiersze(start, koniec, nowy.split("\n"))
    return None


def zastosuj(T: Tekst, op: dict):
    typ = op["typ"]
    if typ == "zmiana_naglowka":
        return None  # tekst bazowy nie ma naglowkow rozdzialow/dzialow: nic do zmiany w jednostkach
    if typ == "dodaj_po" and op.get("tryb") == "sort":
        return _dodaj_art_wg_numeru(T, op)
    cel = tuple(op["cel"])
    if not cel and typ in ("zamien_wyrazy", "skresl_wyrazy"):  # "w ustawie ... wyrazy X zastepuje sie wyrazami Y": caly tekst
        return _wyrazy_w_wierszach(T, op, 0, len(T.linie))
    u = T.znajdz(cel) if cel else None
    if (typ == "dodaj_po" and op.get("nowe") == "ust" and cel and cel[-1] == ("ust", "1") and T.idx.get(cel) is None
            and T.idx.get(cel[:-1]) is not None):
        # "po ust. 1 dodaje sie ust. 1a" w art. bez ustepow: tresc artykulu staje sie ust. 1 (jak w t.j. po takiej noweli)
        if zastosuj(T, {"typ": "oznacz_tresc", "cel": cel[:-1], "nowe": "ust", "etykieta": "1"}) is None:
            u = T.znajdz(cel)
    if u is None:
        if typ == "dodaj_po" and op.get("nowe") == "art" and len(cel) == 1 and cel[0][0] == "art" and op.get("etykiety"):
            # "po art. 26a dodaje sie art. 26b", a 26a nie ma w tekscie (dodany wczesniej, poza lancuchem): miejsce wynika z numeru
            return _dodaj_art_wg_numeru(T, op)
        return "cel_nie_znaleziony"
    if typ.startswith("zdanie_"):
        return _zdanie(T, u, op)
    if typ == "zastap_jednostke":
        elems = list(op["tresc"])
        rod, et = cel[-1]
        if elems[0][0] is None:
            elems[0] = (rod, et if rod != "tir" else None, elems[0][2])
        elif elems[0][0] != rod:
            return "cytat_niezgodny_z_celem"
        if any(e[0] is None for e in elems):
            return "cytat_z_tekstem_bez_etykiety"
        if rod == "tir":
            elems[0] = (rod, None, elems[0][2])
        T.podmien_wiersze(u.start, u.koniec, wiersze(T, elems))
        return None
    if typ == "uchyl":
        rod, et = cel[-1]
        T.podmien_wiersze(u.start, u.koniec, wiersze(T, [(rod, et if rod != "tir" else None, UCHYLONE.get(rod, "(uchylony)"))]))
        return None
    if typ == "dodaj_po":
        elems = list(op["tresc"])
        if elems[0][0] is None and op["etykiety"]:
            elems[0] = (op["nowe"], op["etykiety"][0] if op["nowe"] != "tir" else None, elems[0][2])
        if any(e[0] is None for e in elems):
            return "cytat_z_tekstem_bez_etykiety"
        elems = przypisz_etykiety(elems, op["nowe"], op["etykiety"])
        if elems[0][0] != op["nowe"]:
            return "cytat_niezgodny_z_celem"
        nowe = wiersze(T, elems)
        if T.puste_miedzy:
            nowe = [""] + nowe
        T.linie[u.koniec:u.koniec] = nowe
        T.przebuduj()
        return None
    if typ == "usun":
        od = u.start - 1 if T.puste_miedzy and u.start > 0 and not T.linie[u.start - 1].strip() else u.start
        T.podmien_wiersze(od, u.koniec, [])
        return None
    if typ == "interpunkcja":
        i = u.wlasny_koniec - 1
        w = T.linie[i].rstrip()
        if op.get("z"):
            if not w.endswith(op["z"]):
                return "interpunkcja_nie_zgadza_sie"
            w = w[:-1] + op["do"]
        else:
            w = w + op["do"]
        T.podmien_wiersze(i, i + 1, [w])
        return None
    if typ == "oznacz_tresc":
        rod = cel[-1][0]
        if rod != "art" or op["nowe"] != "ust" or any(v.sciezka[-1][0] != "pkt" for v in T.dzieci(u)):
            return "oznaczenie_nieobslugiwane"  # art. z ust. nie przyjmie kolejnego "ust. 1"; same pkt wchodza pod nowy ustep
        k = klasyfikuj(T.linie[u.start])
        reszta = k[2] if k else ""
        if reszta.strip():
            glowa = T.linie[u.start][: len(T.linie[u.start]) - len(reszta)].rstrip()
            lab, _ = etykieta_wiersza(T, "ust", op["etykieta"])
            nowe = [glowa] + ([""] if T.puste_miedzy else []) + [lab + reszta] + T.linie[u.start + 1:u.wlasny_koniec]
        else:
            ciala = [j for j in range(u.start + 1, u.wlasny_koniec) if T.linie[j].strip()]
            if not ciala or T.dzieci(u):  # art. bez wstepu, tylko z pkt: nie ma tekstu, ktory dostalby etykiete ustepu
                return "oznaczenie_nieobslugiwane"
            lab, _ = etykieta_wiersza(T, "ust", op["etykieta"])
            nowe = list(T.linie[u.start:u.wlasny_koniec])
            nowe[ciala[0] - u.start] = lab + nowe[ciala[0] - u.start].lstrip()
        T.podmien_wiersze(u.start, u.wlasny_koniec, nowe)
        return None
    if typ == "zastap_wprowadzenie":
        k = klasyfikuj(T.linie[u.start])
        reszta = k[2] if k else ""
        if not reszta.strip() or not T.dzieci(u):
            return "wprowadzenie_nieobslugiwane"
        glowa = T.linie[u.start][: len(T.linie[u.start]) - len(reszta)]
        nowe = op["tekst"].rstrip()
        if nowe.endswith(":"):  # zmienia sie samo wprowadzenie; czesc wspolna zostaje (#103)
            nowe += koncowka_wspolna(reszta)
        T.podmien_wiersze(u.start, u.start + 1, [glowa + nowe])
        return None
    if typ in ("zamien_wyrazy", "skresl_wyrazy"):
        koniec = u.start + 1 if op.get("wiersz") == "pierwszy" else u.koniec
        return _wyrazy_w_wierszach(T, op, u.start, koniec)
    return "typ_nieznany"
