# -*- coding: utf-8 -*-
"""Czy brakujacy artykul jest w INNYM tekscie tego samego aktu, czyli zgubil go odczyt, a nie prawodawca (Refs #123).

Zrodla w kolejnosci: pdf_u (tekst ujednolicony, urzedowy PDF) -> html_tj -> pdf_tekst -> html -> pdf -> ocr_uklad.
W kazdym zrodle liczy sie tylko lancuch naglowkow "Art. N." z poczatku wiersza o rosnacych numerach: artykul cytowany
w noweli albo artykul sasiedniego aktu z tej samej strony dziennika wypada z porzadku i niczego nie potwierdza.
Jesli akt ma czytelny tekst ujednolicony (pdf_u, html_tj), pozniejszych zrodel (brzmienie pierwotne) nie pytamy: to, czego
w nim nie ma, moglo zostac uchylone.
Brak potwierdzenia (None) nie znaczy, ze artykulu nie ma. Tylko poziom artykulu: ustepow i punktow modul nie sprawdza
(numeracja ustepow w plaskim tekscie PDF nie ma pewnego poczatku i konca, latwo o falszywe potwierdzenie).
"""
import functools
import html
import pathlib
import re

UJEDNOLICONE = ("pdf_u", "html_tj")
ZRODLA = ("pdf_u", "html_tj", "pdf_tekst", "html", "pdf", "ocr_uklad")
MAKS_SKOK = 5  # tyle numerow moze brakowac miedzy kolejnymi naglowkami (zle odczytane naglowki w skanie)

_NAGLOWEK_RE = re.compile(
    r"(?m)^[ \t\u00a0]*(?P<cytat>[„\"“])?[<\[]?[ \t]*Art\.?\s*(?P<nr>\d+)(?P<lit>[a-zł]{0,4})(?![\w])"
    r"(?:[ \t]*\^[ \t]*(?P<sup>\d+[a-z]{0,2})|[ \t](?P<sup2>\d{1,2})(?=[ \t]*\.))?"
    r"(?:[ \t]*[-–][ \t]*(?P<do>\d+)[a-zł]{0,4})?"
    r"[ \t]*(?:\.|,(?=[ \t]*(?:\d+[.,]|[A-ZĄĆĘŁŃÓŚŹŻ])))")
_USUNIETY_RE = re.compile(r"\s*(?:\d{1,3}\)\s*)?[<\[]?\((uchylon|pominięt|skreślon|utracił[ay]? moc)", re.I)
_NAZWY_USUNIETYCH = {"uchylon": "uchylony", "pominięt": "pominięty", "skreślon": "skreślony"}
# ustawa zmieniajaca: w niej artykul z litera albo indeksem to prawie zawsze cytat
_NOWELA_RE = re.compile(r"Art\.\s*1\.\s+(?:[^\n]*\n){0,6}?[^\n]*wprowadza\s+się\s+(?:następujące\s+)?zmiany")


def _ciag_dalej(n: int, nastepne: list) -> bool:
    """Duza luka (wiele pominietych artykulow) jest prawdziwa, gdy dwa kolejne naglowki ida dalej od `n`."""
    for m in nastepne:
        k = int(m["nr"])
        if not n <= k <= n + 2:
            return False
        n = int(m["do"] or k)
    return len(nastepne) == 2


def artykuly_z_tekstu(tekst: str, poz: str | None = None) -> dict[str, str]:
    """Artykuly aktu w plaskim tekscie: numer ("53", "53a", "53^1") -> "" albo "uchylony"/"pominięty"/... .
    `poz` = pozycja w Dzienniku Ustaw: jesli stoi sama w wierszu, czytanie zaczyna sie od niej (skan calej strony)."""
    tekst = tekst.replace("\r", "").replace("\u00ad", "")
    if poz and (m := re.search(rf"(?m)^[ \t]*{poz}\.?[ \t]*$", tekst)) and _NAGLOWEK_RE.search(tekst, m.end()):
        tekst = tekst[m.end():]
    nowela = bool(_NOWELA_RE.search(tekst))
    ciagi: list[dict[str, str]] = []  # nowy ciag od "Art. 1." (inny akt na tej samej stronie)
    ost, ost_sup = 0, 0  # ostatni numer artykulu i ostatni indeks gorny przy nim
    naglowki = list(_NAGLOWEK_RE.finditer(tekst))
    for i, m in enumerate(naglowki):
        if m["cytat"]:
            continue
        przed = tekst[max(0, m.start() - 60):m.start()].rstrip()
        if re.search(r"brzmieni[eu]\s*:$", przed):
            continue
        n, lit, sup = int(m["nr"]), m["lit"], m["sup"] or m["sup2"]
        if ciagi and not lit and not sup and not m["do"] and n > ost + 1:  # PDF skleja indeks gorny: "Art. 531." = art. 53^1
            cyfry = m["nr"]
            for baza in (str(ost), str(ost + 1)):
                # tylko indeks 1 albo nastepny po poprzednim, inaczej "Art. 30." po art. 3 udawaloby art. 3^0
                nast = str(ost_sup + 1 if int(baza) == ost else 1)
                if ost and cyfry == baza + nast:
                    n, sup = int(baza), nast
                    break
        if n == 1 and not lit and not sup and (not ciagi or ost > 1):
            ciagi.append({})
            ost = 0
        if not ciagi or n < ost or (n > ost + MAKS_SKOK and (nowela or not _ciag_dalej(n, naglowki[i + 1:i + 3]))) or (nowela and (lit or sup)):
            continue
        reszta = tekst[m.end():m.end() + 80]
        u = _USUNIETY_RE.match(reszta)
        stan = _NAZWY_USUNIETYCH.get(u[1].lower(), "utracił moc") if u else ""
        klucz = f"{n}{lit}" + (f"^{sup}" if sup else "")
        do = int(m["do"]) if m["do"] else n
        if n < do < n + 400:
            for k in range(n, do + 1):
                ciagi[-1].setdefault(str(k), stan)
            n = do
        else:
            ciagi[-1].setdefault(klucz, stan)
        ost_sup = int(re.match(r"\d+", sup)[0]) if sup else ost_sup if n == ost else 0
        ost = n
    # akt bez "Art. 1." na poczatku wiersza nie daje pewnosci; przy kilku ciagach bierzemy najdluzszy
    return max(ciagi, key=len) if ciagi else {}


def _z_html(s: str) -> str:
    s = re.sub(r"(?is)<(script|style)\b.*?</\1>", " ", s)
    s = re.sub(r"(?i)<sup[^>]*>\s*(\w+)\s*</sup>", r"^\1", s)
    s = re.sub(r"(?i)</?(?:div|p|h\d|li|ul|ol|br|tr|table)\b[^>]*>", "\n", s)
    return html.unescape(re.sub(r"<[^>]+>", "", s)).replace("\u00a0", " ")


def _z_pdf(plik: pathlib.Path) -> str:
    import pypdfium2
    pdf = pypdfium2.PdfDocument(str(plik))
    try:
        strony = []
        for i in range(len(pdf)):
            strona = pdf[i]
            tp = strona.get_textpage()
            strony.append(tp.get_text_range())
            tp.close()
            strona.close()
        return "\n".join(strony)
    finally:
        pdf.close()


def _tekst_zrodla(stem: str, zrodlo: str, dane: pathlib.Path) -> str | None:
    kat = dane / zrodlo
    if zrodlo == "ocr_uklad":
        strony = sorted((kat / stem).glob("p-*.txt"), key=lambda p: int(re.search(r"\d+", p.stem)[0]))
        return "\n".join(p.read_text(encoding="utf-8", errors="replace") for p in strony) or None
    plik = kat / f"{stem}.{'pdf' if zrodlo in ('pdf', 'pdf_u') else 'txt' if zrodlo == 'pdf_tekst' else 'html'}"
    if not plik.is_file():
        return None
    try:
        if plik.suffix == ".pdf":
            return _z_pdf(plik)
        t = plik.read_text(encoding="utf-8", errors="replace")
        return _z_html(t) if plik.suffix == ".html" else t
    except Exception as e:  # uszkodzony PDF: zrodlo niczego nie potwierdza
        print(f"cel_w_zrodle: {plik.name}: {e}")
        return None


@functools.lru_cache(maxsize=4096)
def _artykuly_zrodla(stem: str, zrodlo: str, dane: pathlib.Path) -> dict[str, str]:
    tekst = _tekst_zrodla(stem, zrodlo, dane)
    return artykuly_z_tekstu(tekst, stem.split("_", 1)[-1]) if tekst else {}


def artykul_w_zrodle(stem: str, art: str, dane: pathlib.Path, pomin: tuple[str, ...] = ()) -> str | None:
    """Nazwa zrodla ("pdf_u", albo "pdf_u:uchylony"), w ktorym akt `stem` (RRRR_POZ) ma artykul `art` ("53c", "53^1",
    "53_1"), inaczej None. `pomin` = zrodla uzyte do odczytu, ktorych nie warto pytac drugi raz."""
    art = art.replace("_", "^")
    ujednolicony = False
    for zrodlo in ZRODLA:
        if ujednolicony and zrodlo not in UJEDNOLICONE:
            break
        if zrodlo in pomin:
            continue
        artykuly = _artykuly_zrodla(stem, zrodlo, pathlib.Path(dane))
        ujednolicony = ujednolicony or (zrodlo in UJEDNOLICONE and bool(artykuly))
        stan = artykuly.get(art)
        if stan is not None:
            return f"{zrodlo}:{stan}" if stan else zrodlo
    return None


ZAKRES_RE = re.compile(r"\d[a-z]?\s?[–—-]\s?\d")
JEDNOSTKA_RE = re.compile(r"(?:\bart\.|\bust\.|\bpkt\b|§)\s*\d")


def bez_kresek(tekst: str) -> bool:
    """Czy odczyt zgubil polpauzy w calym akcie ("pkt 26" zamiast "pkt 2–6", DU/2026/1556): setki odeslan, prawie zadnego zakresu."""
    n = len(JEDNOSTKA_RE.findall(tekst))
    return n >= 50 and len(ZAKRES_RE.findall(tekst)) * 50 < n


def rozbij_zakres(liczba: str, istniejace: set[str], min_cyfr: int = 3) -> tuple[str, str] | None:
    """"ust. 1113" ze zgubiona kreska -> ("11", "13"). Tylko gdy liczba ma >= 3 cyfry, takiej jednostki nie ma w `istniejace`
    (numery ustepow albo punktow wskazanego artykulu), a < b, oba konce istnieja i podzial jest jeden."""
    if not liczba.isdigit() or len(liczba) < min_cyfr or liczba in istniejace:
        return None
    podzialy = [(a, b) for i in range(1, len(liczba))
                for a, b in [(liczba[:i], liczba[i:])]
                if a in istniejace and b in istniejace and int(a) < int(b)]
    return podzialy[0] if len(podzialy) == 1 else None
