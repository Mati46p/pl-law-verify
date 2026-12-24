"""Tekst ujednolicony Kancelarii Sejmu (ELI typ U, data/pdf_u/RRRR_POZ.pdf) -> tekst jednostek i dowod aktualnosci (Refs #70).

PDF ma staly uklad: tresc jedna czcionka (zwykle 12 pt), przypisy mniejsza na dole strony, indeksy gorne jeszcze mniejsze,
na marginesie pierwszej strony "Opracowano na podstawie: t.j. Dz. U. z 2026 r. poz. 468, 473". Odczyt idzie po
rozmiarze i polozeniu znakow (pypdfium2), nie po samym tekscie, wiec przypisy i indeksy gorne nie mieszaja sie z trescia:
  - stopka/naglowek strony i przypisy sa pomijane, znacznik przypisu "1)" w indeksie gornym znika,
  - inny indeks gorny ("4[1]", "4 1") zostaje jako "4^1" (konwencja parse_act),
  - nowy wiersz wyniku = nowa jednostka (Art., ust., par., pkt, lit., tiret) albo naglowek; reszta to ciag dalszy.
naglowek() zwraca zbior ELI z adnotacji "Opracowano na podstawie": to dowod, ktore nowele tekst obejmuje.

Uzycie: python tools/tekst_u.py DU/1964/296   (wypisuje naglowek i tekst)
        python tools/tekst_u.py --naglowki     (results/naglowki_u.json ze wszystkich PDF)
"""
import ctypes
import datetime
import hashlib
import json
import os
import re
import sys
import unicodedata
from collections import Counter
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from tekst_do_html import popraw_cudzyslowy_ocr  # noqa: E402

ZEPSUTA = "zepsuta_czcionka"
_ET = r"\d+[a-zł]{0,6}(?:\^\d+[a-z]{0,2})?"
_ZAKRES_KON = r"(?=\s*\(?(?:uchyl|pomini|skre\u015bl|utraci))"
ZAKRES = re.compile(rf"^(Art\.\s*|\u00a7\s*)?({_ET}|[a-z]{{1,2}})\s?[\u2013-]\s?({_ET}|[a-z]{{1,2}})\s?([.)]){_ZAKRES_KON}\s*(.*)$", re.S)
_ART = rf"(?:{_ET}|[IVXLC]+[a-z]?)"  # takze „Art. IV.” w przepisach wprowadzajacych kodeksy (Refs #114)
JEDNOSTKA = re.compile(rf"^(?:Art\.\s*{_ART}\s*\.|§\s*{_ET}\s*\.|{_ET}\.\s|{_ET}\)|[a-z]{{1,3}}\)|[\u2013\u2014-]\s)")
NAGLOWEK = re.compile(r"^(?:DZIAŁ|Dział|Rozdział|ROZDZIAŁ|Oddział|ODDZIAŁ|TYTUŁ|Tytuł|KSIĘGA|Księga|CZĘŚĆ|Część|Załącznik|ZAŁĄCZNIK)\s*(?:[IVXLC\d]|nr\b|WST|OG|SZCZ|PIERW|DRUG|TRZEC|CZWAR|PIĄT|SZÓST|SIÓD|$)")
ZALACZNIK = re.compile(r"^(?:Załącznik|ZAŁĄCZNIK)(?:i|I)?(?:\s+(?:nr|Nr|NR)\s*\d+[a-z]?)?(?:\s+do\s+ustawy.*)?$")
SZUM = re.compile(r"^(?:©?\s*Kancelaria Sejmu.*|s\. ?\d+\s*/\s*\d+|\d{4}-\d{2}-\d{2}|\d{2}\.\d{2}\.\d{4}(?: r\.)?|\d{2}([-/])\d{2}\1\d{2})$")  # ostatnie: data wydruku w stopce starych PDF ("04-07-19")
ART_Z_RESZTA = re.compile(rf"^(Art\.\s*{_ART}\s*\.)\s+((?:§\s*)?{_ET}\.\s.*)$", re.S)
ART_NR = re.compile(r"^(?:###\s*)?Art\.\s*(\d+)[a-zł]{0,6}(?:\^\d+[a-z]{0,2})?\s*\.")
CUDZ = "\u201e\"\u201c\u00f1\u00d1"
MARGINES_X = 480  # dopiski na marginesie ("Dodany ust. 3 wejdzie w zycie z dn. ...") stoja na prawo od tresci
MIEKKI = "\ufffe\u00ad\uffff\x02"


# Starsze PDF (ok. 1998-2005) maja zla mape znakow: "baptystûw", "ß 1", "ñgminaî" (zmierzone w tools/kontrola_u.py)
ZLE_ZNAKI = str.maketrans({"û": "ó", "ß": "§", "ñ": "\u201e", "î": "\u201d", "ì": "\u201e", "Û": "ó", "Ñ": "\u201e"})


def popraw_znaki(t: str) -> str:
    """Naprawia zla mape znakow tylko w dokumencie, ktory ja ma ("ß" przed numerem albo "û" w polskim slowie)."""
    t = t.encode("utf-16", "surrogatepass").decode("utf-16", "replace")  # pdfium oddaje znaki spoza BMP jako pary zastepcze
    t = re.sub("[\U0001d400-\U0001d7ff]", lambda m: unicodedata.normalize("NFKC", m[0]), t)  # kursywa wzorow matematycznych -> litery
    t = re.sub(r"(\^\d+)(?=[^\W\d_]{3})", r"\1 ", t)  # „art. 312^1stosuje”
    if re.search(r"ß ?\d|[a-ząćęłńóśźż][ûÛ][a-ząćęłńóśźż]", t):  # "ktÛrych", "ÑArt. 5": DU/1998/668, DU/1996/110
        t = t.translate(ZLE_ZNAKI)
    if re.search(r"[a-ząćęłńóśźż]¿[a-ząćęłńóśźż]", t):  # "zło¿enia" (DU/2005/1361)
        t = t.replace("¿", "ż")
    t = t.replace(",,", "\u201e").replace("''", "\u201d")
    return popraw_cudzyslowy_ocr(t) if '"' in t else t


def _segmenty(strona) -> list[list]:
    """Segmenty strony (wiersze wg pdfium): znaki (znak, rozmiar, x, y)."""
    import pypdfium2.raw as R
    tp = strona.get_textpage()
    x, y, m = ctypes.c_double(), ctypes.c_double(), R.FS_MATRIX()
    out, cur = [], []
    for i in range(tp.count_chars()):
        u = R.FPDFText_GetUnicode(tp.raw, i)
        if u in (10, 13):
            if cur:
                out.append(cur)
                cur = []
            continue
        R.FPDFText_GetCharOrigin(tp.raw, i, x, y)
        roz = R.FPDFText_GetFontSize(tp.raw, i)
        if roz <= 2 and R.FPDFText_GetMatrix(tp.raw, i, m):  # czcionka "1" powiekszona macierza: inaczej uwagi z marginesu wygladaja jak tresc
            roz *= (m.c ** 2 + m.d ** 2) ** 0.5
        cur.append((chr(u) if u else MIEKKI[0], roz, x.value, y.value))
    if cur:
        out.append(cur)
    return [c for c in out if any(q[0].strip() for q in c)]


def _szerokosci(segmenty: list[list]) -> dict[str, float]:
    """Szerokosc znaku w jednostkach rozmiaru czcionki: mediana odleglosci do nastepnego znaku na tej stronie."""
    odl: dict[str, list[float]] = {}
    for s in segmenty:
        for a, b in zip(s, s[1:]):
            if a[0].strip() and b[0].strip() and a[1] == b[1] and abs(a[3] - b[3]) < 0.1 and 0 < b[2] - a[2] < 1.2 * a[1]:
                odl.setdefault(a[0], []).append((b[2] - a[2]) / a[1])
    return {c: sorted(v)[len(v) // 2] for c, v in odl.items()}


def _wiersze(segmenty: list[list]) -> list[dict]:
    """Wiersze wizualne: segmenty tej samej linii (np. "Art. 4" + "[1]" + ". Z ...") sklejone. Przerwa miedzy segmentami szersza niz
    ostatni znak to spacja, ktorej pdfium nie oddaje: "art. 47" + "i art. 50" (DU/2021/2490 art. 52)."""
    out: list[dict] = []
    szer = _szerokosci(segmenty)
    for s in segmenty:
        zn = [q for q in s if q[0].strip()]
        roz = Counter(round(q[1], 1) for q in zn).most_common(1)[0][0]
        y = Counter(round(q[3], 1) for q in zn if round(q[1], 1) == roz).most_common(1)[0][0]
        x, x1 = zn[0][2], zn[-1][2]
        p = out[-1] if out else None
        dopisek = x > MARGINES_X and p and 0.8 * p["roz"] < roz < p["roz"]  # uwaga z marginesu tuz za koncem wiersza tresci
        if p and not dopisek and abs(y - p["y"]) <= 7 and p["x1"] <= x < p["x1"] + 40:
            kon = [q for q in p["z"] if q[0].strip()][-1]
            if p["z"][-1][0].strip() and s[0][0].strip() and x - kon[2] > (szer.get(kon[0], 0.5) + 0.12) * kon[1]:
                p["z"].append((" ", kon[1], kon[2], kon[3]))
            p["z"] += s
            p["x1"] = x1
            continue
        out.append({"z": list(s), "roz": roz, "y": y, "x": x, "x1": x1, "zn0": zn[0][1]})
    for w in out:  # "56" + indeks "25)": znakow indeksu jest wiecej niz tresci, a trescia jest wiekszy znak na poczatku (DU/2006/1119 art. 81)
        pierwszy = next(q for q in w["z"] if q[0].strip())
        if pierwszy[1] > 1.25 * w["roz"] and w["y"] > pierwszy[3] + 1:  # nizej: indeks dolny wzoru (DU/2015/478 zal.)
            w["roz"], w["y"] = round(pierwszy[1], 1), round(pierwszy[3], 1)
    return out


def _tekst_wiersza(w: dict, tresc: float) -> str:
    """Znaki wiersza -> tekst; indeks gorny: znacznik przypisu znika, inny indeks -> ^N."""
    out, i, z = [], 0, w["z"]

    def gorny(q):
        return q[1] <= 0.8 * tresc and q[3] > w["y"] + 1
    while i < len(z):
        c = z[i]
        if c[0].strip() and gorny(c):
            j, ind = i, ""
            while j < len(z) and (not z[j][0].strip() or gorny(z[j])):
                ind += z[j][0]
                j += 1
            goly = re.sub(r"\s+", "", ind)
            odstep = " " if ind[-1:].isspace() else ""
            if re.fullmatch(r"(?:\d{1,3}\)[,;]?)+", goly):
                out.append(odstep)
            elif m := re.fullmatch(r"\[?(\d{1,3}[a-z]{0,2})\]?((?:\d{1,3}\))*)", goly):
                out.append("^" + m[1] + odstep)
            else:
                out.append(ind)
            i = j
            continue
        out.append(c[0])
        i += 1
    return re.sub(r"[ \t\xa0]+", " ", "".join(out)).strip()


def _przypisy(wiersze: list[dict], tresc: float, dalszy: bool = False) -> set[int]:
    """Numery wierszy przypisow: blok mniejsza czcionka od "N)" (numer w indeksie) do konca strony albo do wiersza trescia.
    `dalszy`: poprzednia strona konczy sie przypisem, wiec mala czcionka pod ostatnim wierszem tresci to jego dalszy ciag."""
    wyn, w_bloku = set(), False
    if dalszy:
        ost = max((i for i, w in enumerate(wiersze) if w["roz"] > tresc - 1), default=-1)
        wyn = {i for i, w in enumerate(wiersze) if i > ost and w["x"] < MARGINES_X and w["roz"] > 9.2}
    for i, w in enumerate(wiersze):
        maly = w["roz"] <= tresc - 1
        if maly and w["zn0"] < w["roz"] and re.match(r"^\d{1,3}\)", "".join(q[0] for q in w["z"]).strip()):
            w_bloku = True
        elif not maly:
            w_bloku = False
        if w_bloku:
            wyn.add(i)
    return wyn


def _adnotacja(wiersze: list[dict], tresc: float) -> str:
    """Adnotacja "Opracowano na podstawie" z marginesu; jej wiersze dostaja znacznik `margines`."""
    for i, w in enumerate(wiersze):
        if not _tekst_wiersza(w, tresc).startswith("Opracowano"):
            continue
        cz = []
        for v in wiersze[i:]:
            if abs(v["x"] - w["x"]) > 12:
                break
            v["margines"] = True
            cz.append(_tekst_wiersza(v, tresc))
        return re.sub(r"\s+", " ", re.sub(f"[{MIEKKI}] ?|(?<=[a-z])- (?=[a-z])", "", " ".join(cz))).strip()
    return ""


_LICZBA = re.compile(r"^(\d+)([a-zł]{0,6}(?:\^\d+[a-z]{0,2})?)([.)])")
_SKROT = re.compile(r"(?:\b(?:poz|str|t|rozdz|art|ust|pkt|nr|lit|r|zm|Dz|U|tj|i|oraz|lub|albo|do|z|w|o|od|a|na)\.?|,|§|[-\u2013])$", re.I)


DATA_WEJSCIA = re.compile(r"(?:z\s*dn(?:iem|\.)?|życie)\s*(\d{1,2})\.\s?(\d{2})\.\s?(\d{4})(?!\s*r\.\s*(?:o|[-\u2013])\s)")  # nie data ustawy: "ustawy z dn. 21.11.2025 r. o zmianie"
_ART_DOPISKU = re.compile(r"\bart\.\s*(\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?)(?:\s*[-\u2013]\s*(\d+[a-z]{0,3}\b))?((?:\s*(?:,|i|oraz)\s*\d+[a-z]{0,6}(?:\^\d+)?)*)")


def _zlacz(dopiski: list[str]) -> str:
    """Uwagi jako jeden tekst; miekki lacznik miedzy numerami to polpauza zakresu ("art. 92b\ufffe92d"), a w slowie znika."""
    t = re.sub(rf"(\d[a-z]{{0,3}})[{MIEKKI}] ?(?=\d)", "\\1\u2013", " ".join(dopiski))
    return re.sub(r"\s+", " ", re.sub(f"[{MIEKKI}] ?", "", t))


_LITERY = ["", *"abcdefghijklmnopqrstuvwxyz", *("z" + c for c in "abcdefghijklmnopqrstuvwxyz")]


def zakres_artykulow(od: str, do: str) -> set[str]:
    """"83t", "83zg" -> {83t, ..., 83z, 83za, ..., 83zg}; "93", "93b" -> {93, 93a, 93b}; "5", "8" -> {5, 6, 7, 8} z artykulami
    literowanymi pomiedzy ("5a"). Koniec przed poczatkiem albo ponad 200 numerow = sam poczatek."""
    def k(n):
        m = re.fullmatch(r"(\d+)([a-z]*)", n)
        return (int(m[1]), _LITERY.index(m[2])) if m and m[2] in _LITERY else None
    a, b = k(od), k(do)
    if not a or not b or b < a or b[0] - a[0] > 200:
        return {od}
    return {f"{n}{lit}" for n in range(a[0], b[0] + 1) for i, lit in enumerate(_LITERY) if a <= (n, i) <= b}


def daty_dopiskow(dopiski: list[str]) -> list[tuple[set[str], str]]:
    """Uwagi z marginesu ("Nowe brzmienie ust. 2 w art. 36 wejdzie w zycie z dn. 30.03.2027 r.") -> [(numery art., data ISO)]."""
    t = _zlacz(dopiski)
    wyn, od = [], 0
    for m in DATA_WEJSCIA.finditer(t):
        # adres Dz.U. konczy poprzednia uwage: "(Dz. U. z 2026 r. poz. 1273)."
        kon = max((x.end() for x in re.finditer(r"poz\. [^()]*\)\.?", t[od:m.start()])), default=0)
        arty = set()
        for a in _ART_DOPISKU.finditer(t[od + kon:m.start()]):
            arty.add(a[1])
            if a[2]:
                arty |= zakres_artykulow(a[1], a[2])
            arty |= set(re.findall(r"\d+[a-z]{0,6}(?:\^\d+)?", a[3] or ""))
        wyn.append((arty, f"{m[3]}-{m[2]}-{int(m[1]):02d}"))
        od = m.end()
    return wyn


# "<" i ">" jako znaki wersji, nie nierownosci ("< 0,2 t/m^3") z tabel zalacznikow
# (nowe brzmienie moze zaczynac sie liczba: "[60 dni] <120 dni>", "[1 lipca 2026 r.]<1 wrzesnia 2026 r.>")
# nawias wzoru "[(P - Po) - (K - Am)] × 30 %" zostaje w tekscie (CIT art. 15c i 24ca)
# ". >" na koncu wiersza (PRD art. 100ah ust. 2a) to tez koniec nowego brzmienia
_NAWIAS = re.compile(r"<(?=\s[A-ZŁŚŻŹĆ]\w{3})|(?<=\])<(?=\d)|(?<=\] )<(?=\d)|<(?=\d[^<>]{0,40}>(?!\s*\d))|<(?=[^\s\d=]|\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?\s?[.)])|(?:(?<=\S)|^)>(?!\s*\d+,\d)|(?<=[.;,)] )>(?=\s*(?:\n|$))|(?<!=\s)\[(?!\d{1,3}[a-z]?\]|(?:t|g|kg|[MG]J|[kM]Wh?)\]|\([^\[\]]*\)\]\s*[\u00d7\u00b7])|(?<!\[[\dtg])(?<!\[\d\d)(?<!\[(?:kg|MJ|GJ|kW|MW))(?<!\[[kM]Wh)\](?!\s*[\u00d7\u00b7])")


def rozwin_zakres(t: str) -> list[str]:
    """"Art. 94\u2013130. (pominiete)" -> osobna jednostka dla kazdego numeru; przy numerach z litera (12\u201318c) tylko konce zakresu."""
    m = ZAKRES.match(t)
    if not m:
        return [t]
    pre, a, b, kon, reszta = (m[1] or ""), m[2], m[3], m[4], m[5]
    if a.isdigit() and b.isdigit() and 0 < int(b) - int(a) < 400:
        nry = [str(n) for n in range(int(a), int(b) + 1)]
    elif len(a) == len(b) == 1 and a.isalpha() and b.isalpha() and a < b:
        nry = [chr(n) for n in range(ord(a), ord(b) + 1)]
    else:
        nry = [a, b]
    return [f"{pre}{n}{kon} {reszta}" for n in nry]


def _rodzaj(t: str) -> str:
    """Rodzaj jednostki na poczatku wiersza: "Art", "\u00a7", "1." -> ".", "1)" -> "1)", "a)" -> "a)", tiret "-", "" = ciag dalszy."""
    if not JEDNOSTKA.match(t):
        return ""
    if t.startswith(("Art", "\u00a7")):
        return t[:1]
    m = _LICZBA.match(t)
    return m[3] if m else "a)" if t[0].isalpha() else "-"


_WEWN = str.maketrans("[]", "\ue001\ue002")
_WEWN_WROC = str.maketrans("\ue001\ue002", "[]")


def wewnetrzne_nawiasy(wiersze: list[tuple[str, float]]) -> list[tuple[str, float]]:
    """"[...]" w srodku "<...>" (wzor, jednostka miary) nie jest znakiem wersji. Jego "]" konczylo przyszly przepis i reszta wychodzila
    jako obowiazujaca (DU/2015/478 art. 83u-83zg od 17.02.2027). "]" przed "<" to para [dawne] <nowe> po zgubionym ">",
    a "[Art. 29. ...]" to uchylany przepis (DU/2008/1505)."""
    znaki = [(i, m[0], m.start()) for i, (t, _) in enumerate(wiersze) for m in _NAWIAS.finditer(t)]
    zamien: dict[int, list[int]] = {}
    otwarty, k = False, 0
    while k < len(znaki):
        z = znaki[k][1]
        if z == "[" and otwarty and not _POCZATEK_JEDNOSTKI.match(wiersze[znaki[k][0]][0], znaki[k][2] + 1):
            g, j = 0, k
            while j < len(znaki) and znaki[j][1] in "[]":
                g += 1 if znaki[j][1] == "[" else -1
                j += 1
                if not g:
                    break
            if not g and j < len(znaki) and znaki[j][1] in ">[":
                for i, _, poz in znaki[k:j]:
                    zamien.setdefault(i, []).append(poz)
                k = j
                continue
        otwarty = z == "<" or otwarty and z not in ">["
        k += 1
    return [("".join(c.translate(_WEWN) if n in zamien[i] else c for n, c in enumerate(t)), x) if i in zamien else (t, x)
            for i, (t, x) in enumerate(wiersze)]


def domknij_nawiasy(wiersze: list[tuple[str, float]]) -> tuple[list[tuple[str, float]], list[str]]:
    """Zgubiony ">" albo "]" (literowka zrodla, np. KPC art. 477^14 par. 4): nawias, po ktorym nastepnym znakiem wersji nie jest jego
    zamkniecie, konczy sie przed najblizsza jednostka tego samego rodzaju. Zwraca tez miejsca napraw."""
    wiersze, naprawy = list(wiersze), []
    znaki = [(i, m[0], m.end()) for i, (t, _) in enumerate(wiersze) for m in _NAWIAS.finditer(t)]
    if not any(z == "<" for _, z, _ in znaki):
        return wiersze, naprawy
    for k, (i, z, kon) in enumerate(znaki):
        if z not in "<[" or k + 1 < len(znaki) and znaki[k + 1][1] == {"<": ">", "[": "]"}[z]:
            continue
        rodz = _rodzaj(wiersze[i][0][kon:]) if kon == 1 else ""
        do = znaki[k + 1][0] if k + 1 < len(znaki) else len(wiersze)
        j = next((j for j in range(i + 1, do) if (r := _rodzaj(wiersze[j][0])) and r in (rodz, "A")), do)
        wiersze[j - 1] = (wiersze[j - 1][0] + {"<": ">", "[": "]"}[z], wiersze[j - 1][1])
        naprawy.append(wiersze[i][0][:60])
    return wiersze, naprawy


_POCZATEK_JEDNOSTKI = re.compile(r"\W*(?:Art\.|§|\d+[a-z]{0,3}(?:\^\d+)?[.)](?!\d)|[a-z]{1,2}\)|[-\u2013]\s|(?:uchyla|skreśla) się)")


# "[zl/MWh]", "[gCO2eq/MJ]", "[%]" przy opisie wzoru: jednostka miary, nie skreslony przepis (chyba ze zaraz za nia stoi "<nowe>")
_JEDNOSTKA_MIARY = re.compile(r"\s*(?:w\s+)?(?:%|zł|euro|t|h|lat[a]?|szt\.?|m\^?[23]?|[kMGT]?(?:W|Wh|J|VA|Nm\^?3|m\^?3)|(?:zł|euro|g\w*|kg|t|Mg|m\^?[23]?|[kMGT]?(?:W|Wh|J))\s?/\s?[\w^³²]+)\s*")


_BEZ_DATY = re.compile(r"(?:wejd\w*|wchodz\w*)\s+w\s+życie(?!\s*(?:z\s*dn(?:iem|\.)?\s*)?\d)")


def _arty(t: str) -> set[str]:
    return {n for a in _ART_DOPISKU.finditer(t)
            for n in [a[1], *(zakres_artykulow(a[1], a[2]) if a[2] else ()), *re.findall(r"\d+[a-z]{0,6}(?:\^\d+)?", a[3] or "")]}


def arty_zdarzen(t: str) -> set[str]:
    """Artykuly z uwag bez daty ("wejdzie w zycie z dniem okreslonym w komunikacie"), takze gdy ten sam artykul ma inna uwage z data."""
    wyn, od = set(), 0
    for m in re.finditer(r"(?:wejd\w*|wchodz\w*)\s+w\s+życie", t):
        if _BEZ_DATY.match(t, m.start()):
            kon = max((x.end() for x in re.finditer(r"poz\. [^()]*\)\.?", t[od:m.start()])), default=0)
            wyn |= _arty(t[od + kon:m.start()])
        od = m.end()
    return wyn


def slad(znaki: list[str]) -> str:
    """Odcisk wszystkich kawalkow ze znakami wersji w artykule: reczne rozstrzygniecie dotyczy tylko tekstu, ktory przeczytano."""
    return hashlib.sha256("|".join(znaki).encode("utf-8")).hexdigest()[:12]


def _wzor(t: str) -> bool:
    """Czy nawias to kawalek wzoru ("[(CC - CW)"): same symbole i dzialania, bez malych slow i bez etykiety jednostki. "[30 dni]",
    "[art. 7 ust. 2]" i "[5. W" to moze byc uchylony przepis, wiec nie sa wzorem (Refs #105)."""
    return bool(re.search(r"[-+*/=×÷·−–]", t)) and not re.search(r"[a-ząćęłńóśźż]{3}|\b(?:art|ust|pkt|lit|od|do|zł|r)\b", t) \
        and not re.match(r"\s*(?:§|\d+[a-z]*\s*[.)]|[a-z]{1,2}\)|[-–]\s)", t)


class _Brzmienia:
    """Kancelaria Sejmu zapisuje obok siebie [brzmienie dotychczasowe] <brzmienie nowe>, a date wejscia nowego na marginesie
    ("Nowe brzmienie ust. 2 w art. 36 wejdzie w zycie z dn. 30.03.2027 r."). Znaki te oznaczaja zmiany przyszle, wiec na `na_dzien`
    obowiazuje [ ], chyba ze ktoras data z marginesu juz minela: wtedy rozstrzyga data przy artykule, a artykul bez jednoznacznej
    daty trafia do `nierozstrzygniete`. Zmiana zalezna od zdarzenia ("z dniem uruchomienia systemu") nie ma daty = przyszla."""

    def __init__(self, caly: str, dopiski: list[str], na_dzien: str, rozstrzygniete: list[dict] | None = None) -> None:
        self.reczne = rozstrzygniete or []  # BRZMIENIA[akt]: [{art, poczatek, wersja: nowe|stare|nawias}]
        znaki = [m[0] for m in _NAWIAS.finditer(caly)]
        self.czynne = "<" in znaki
        self.kwadrat = "[" in znaki or self.czynne
        self.daty = daty_dopiskow(dopiski)
        self.minela = any(d <= na_dzien for _, d in self.daty)
        self.na_dzien, self.tryb, self.art = na_dzien, "", None
        self.wybor: bool | None = None
        self.zwykly = False
        self.otwarty = False  # w tekscie zostal "[" wzoru ("= [0,97]"), ktory czeka na swoj "]"
        self.uchylony = False  # biezacy "[przepis]" bez pary "< >" jest juz uchylony wg recznego rozstrzygniecia
        self.nierozstrzygniete: set[str] = set()
        self.bez_daty: set[str] = set()  # artykuly ze znakami wersji, ktorych nie wymienia zadna uwaga z marginesu
        self.zdarzenie: set[str] = set()  # artykuly z uwaga, ktora zamiast daty wskazuje zdarzenie
        t = _zlacz(dopiski)
        self.wymienione = _arty(t) | {n for a, _ in self.daty for n in a}
        self.bez_dnia = arty_zdarzen(t)
        self.slady: dict[str, list[str]] = {}  # artykul -> kawalki ze znakami wersji (do `slad`)

    def reczna(self, cz: str) -> dict | None:
        """Reczne rozstrzygniecie dla kawalka w nawiasie: `poczatek` to jego pierwsze znaki, "" = caly artykul."""
        moje = [r for r in self.reczne if r["art"] == self.art]
        t = re.sub(r"\W+", "", cz)
        return next((r for r in moje if r["poczatek"] and t.startswith(re.sub(r"\W+", "", r["poczatek"]))),
                    next((r for r in moje if not r["poczatek"]), None))

    def nowe(self) -> bool:
        """Czy w biezacym artykule obowiazuje juz brzmienie z < >."""
        if not self.minela:
            return False
        moje = {d <= self.na_dzien for a, d in self.daty if self.art in a}
        if not moje and all(a for a, d in self.daty if d <= self.na_dzien):
            return False  # zadna miniona data nie dotyczy tego artykulu (uwagi wymieniaja artykul), wiec zmiana jest przyszla
        if len(moje) == 1:
            return moje.pop()
        self.nierozstrzygniete.add(f"art. {self.art}")
        return False

    def __call__(self, t: str) -> str:
        if not self.kwadrat:
            return t
        out = []
        czesci = re.split(f"({_NAWIAS.pattern})", t)
        for i, cz in enumerate(czesci):
            if cz in ("<", "["):
                self.tryb = cz
                nowy = re.match(r"\s*Art\.\s*(\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?)\s*\.", czesci[i + 1] if i + 1 < len(czesci) else "")
                a = nowy[1] if nowy else self.art  # "<Art. 61a. ...>": znak wersji stoi przed numerem nowego artykulu
                if cz == "[" and not self.czynne:  # sam "[przepis]" = uchylony od daty z uwagi (na marginesie albo, przed 2012 r., w tekscie)
                    kawalek = czesci[i + 1] if i + 1 < len(czesci) else ""
                    skrot = re.sub(r"\W+", "", kawalek)
                    r = next((r for r in self.reczne if r["poczatek"] and skrot.startswith(re.sub(r"\W+", "", r["poczatek"]))),
                             next((r for r in self.reczne if not r["poczatek"] and r["wersja"] == "nawias" and r["art"] == self.art), None))
                    self.uchylony = bool(r) and r["wersja"] == "nowe"
                    miara = all(_JEDNOSTKA_MIARY.fullmatch(k) for k in re.split(r"\blub\b", kawalek)) or _wzor(kawalek)  # "[zl/MWh]", "[(CC - CW)"
                    self.zwykly = r["wersja"] == "nawias" if r else miara
                    if self.zwykly:
                        out.append(cz)
                    # numer artykulu bywa z cytatu noweli, wiec liczy sie kazda miniona data; braku uwagi tez nie zgadujemy
                    elif r is None and (self.minela or a not in self.wymienione or a in self.bez_dnia):
                        self.nierozstrzygniete.add(f"[{skrot[:40]}]")
                if cz == "[" and self.czynne and "".join(czesci[i + 2:i + 3]) == "]" and _JEDNOSTKA_MIARY.fullmatch(czesci[i + 1]) \
                        and not "".join(czesci[i + 3:]).lstrip().startswith("<"):
                    self.zwykly, self.tryb = True, ""
                    out.append(cz)
                    continue
                if self.czynne and a and a not in self.wymienione:
                    self.bez_daty.add(a)
                elif self.czynne and a and (a in self.bez_dnia or not any(a in x for x, _ in self.daty)):
                    self.zdarzenie.add(a)  # uwaga bez daty: "z dniem okreslonym w komunikacie"
            elif cz in (">", "]"):
                if self.zwykly or cz == "]" and self.otwarty and not self.tryb:  # "= [0,97] ∗": poczatek wzoru nie jest znakiem, wiec koniec tez nie
                    out.append(cz)
                self.tryb, self.zwykly, self.otwarty = "", False, False
            elif cz:
                if "[" in cz or "]" in cz:
                    self.otwarty = cz.rfind("[") > cz.rfind("]")
                if m := re.match(r"\s*Art\.\s*(\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?)\s*\.", cz):
                    self.art = m[1]
                if self.tryb:  # sam "[ ]" nie ma pewnego numeru artykulu, wiec odcisk "*" obejmuje caly tekst
                    self.slady.setdefault((self.art or "") if self.czynne else "*", []).append(self.tryb + re.sub(r"\W+", "", cz))
                if self.tryb and self.czynne and czesci[i - 1] in ("<", "["):
                    r = self.reczna(cz)
                    self.zwykly = bool(r) and r["wersja"] == "nawias"  # formularz albo jednostka miary: "[zl/GJ]"
                    self.wybor = r["wersja"] == "nowe" if r else None
                    if self.zwykly:
                        out.append(self.tryb)
                if self.tryb == "[" and not self.czynne and self.uchylony:
                    continue
                if not self.tryb or not self.czynne or self.zwykly or (self.tryb == "<") == (self.nowe() if self.wybor is None else self.wybor):
                    out.append(cz)
        return re.sub(r"\s+", " ", "".join(out)).strip()


class _Podzial:
    """Czy wiersz zaczyna jednostke. Sam wzorzec etykiety nie wystarcza: zlamany wiersz "... poz. / 769) stosuje sie" to ciag
    dalszy, a "\u2013 uwzgledniajac ..." po ostatnim punkcie to czesc wspolna wyliczenia, nie tiret."""

    def __init__(self) -> None:
        self.ost: dict[str, tuple[int, str]] = {}
        self.tiret_x: float | None = None
        self.cytat: tuple[dict, int] | None = None  # numeracja sprzed cytatu noweli („2. ...”) i glebokosc cudzyslowu
        self.cudz_pominiety = 0
        self.pominieta: dict[str, tuple[int, str]] = {}  # ostatni numer z brzmienia, ktore nie obowiazuje („<1) ...>” przed „2)”)
        self.zalacznik = False  # za ustawa: tabele i numeracja zalacznika nie sa ustepami ostatniego artykulu
        self.art: int | None = None  # ostatni artykul samej ustawy (poza cytatem i zalacznikiem)

    def nowa(self, t: str, x: float, poprz: str) -> bool:
        """Cytowane brzmienie ma wlasna numeracje; po jego zamknieciu wraca numeracja sprzed cytatu."""
        if self.cytat is None and t[0] in CUDZ and poprz.rstrip().endswith(":"):
            self.cytat, self.ost, self.tiret_x = (self.ost, 0), {}, None
            if m := _LICZBA.match(t[1:].lstrip("§ ")):
                self.ost["ust" if m[3] == "." else "pkt"] = (int(m[1]), m[2])
            elif re.match(r"[a-z]\)", t[1:]):
                self.ost["lit"] = (ord(t[1]) - 96, "")
            w = True
        else:
            w = self._nowa(t, x, poprz)
        if self.cytat is not None:
            g = self.cytat[1] + sum(t.count(c) for c in "\u201e\u00f1\u00d1") - sum(t.count(c) for c in "\u201d\u00ee")
            self.cytat = (self.cytat[0], g)
            if g <= 0:
                self.ost, self.cytat, self.tiret_x = self.cytat[0], None, None
        return w

    def opuszczona(self, t: str) -> None:
        """Wiersz wycietego brzmienia: numer nie zmienia numeracji, ale pozwala uznac nastepny numer za kolejny."""
        w_cytacie = self.cudz_pominiety > 0  # numery z brzmienia cytowanego w wycietym przepisie nie licza sie (DU/2015/357 art. 9)
        self.cudz_pominiety = max(0, self.cudz_pominiety + t.count("\u201e") - t.count("\u201d"))
        if not w_cytacie and (m := _LICZBA.match(t.lstrip("<[ §"))):
            self.pominieta["ust" if m[3] == "." else "pkt"] = (int(m[1]), m[2])

    def _nowa(self, t: str, x: float, poprz: str) -> bool:
        poprz = poprz.rstrip()
        if (m := ART_NR.match(t)) and (self.zalacznik or self.cytat is None):
            if self.zalacznik and self.art is not None and int(m[1]) == self.art + 1:
                self.zalacznik = False  # zalacznik byl czescia cytowanego brzmienia, ustawa biegnie dalej (DU/2004/885 art. 6-13)
                self.cytat = None
            if not self.zalacznik:
                self.art = int(m[1])
        if t[0] == "§" and re.search(r"\bart\.\s*\d+[a-z]{0,6}(?:\^\d+)?$", poprz):
            return False  # odeslanie „art. 312 / § 7.” zlamane na koncu wiersza
        if ZALACZNIK.match(t) and poprz[-1:] in ".;)\u201d":
            self.zalacznik = True
        if self.zalacznik or NAGLOWEK.match(t):
            self.tiret_x = None
            return True
        if t[0] in CUDZ and poprz.endswith(":"):
            return True
        if m := ZAKRES.match(t):
            self.tiret_x = None
            if m[1] and m[1].startswith("Art"):
                self.ost = {}
            elif m[3].isalpha():
                self.ost["lit"] = (ord(m[3][0]) - 96, "")
            elif k := _LICZBA.match(m[3] + m[4]):
                self.ost["ust" if m[4] == "." else "pkt"] = (int(k[1]), k[2])
            return True
        if not JEDNOSTKA.match(t):
            return False
        if t[0] in "-\u2013\u2014":
            if poprz.endswith(":") or (self.tiret_x is not None and abs(x - self.tiret_x) < 6):
                self.tiret_x = x
                return True
            self.tiret_x = None
            return False
        m = _LICZBA.match(t)
        if m:
            rodz, num = ("ust" if m[3] == "." else "pkt"), (int(m[1]), m[2])
            ost = self.ost.get(rodz)
            pom = self.pominieta.pop(rodz, None)
            kolejna = num[0] == 1 or pom is not None and num[0] == pom[0] + 1 and not num[1] or ost is not None and (num[0] == ost[0] + 1 and not num[1] or num[0] == ost[0] and num != ost)
            if not kolejna and (_SKROT.search(poprz) or poprz[-1:] not in ".;:)\u201d" or ost is None or num[0] <= ost[0]):
                return False
            self.ost[rodz] = num
            if rodz == "ust":
                self.ost.pop("pkt", None)
        elif t.startswith("Art"):
            self.ost = {}
            if (r := ART_Z_RESZTA.match(t)) and (m := _LICZBA.match(r[2].lstrip("§ "))):
                self.ost["ust"] = (int(m[1]), m[2])
        elif re.match(r"[a-z]\)", t):
            n = (ord(t[0]) - 96, "")
            if n[0] != 1 and n[0] != self.ost.get("lit", (0, ""))[0] + 1 and _SKROT.search(poprz) and not poprz.endswith(","):
                return False
            self.ost["lit"] = n
        self.tiret_x = None
        return True


def bez_cyfr_przypisu(wiersze: list[tuple[str, float]]) -> list[tuple[str, float]]:
    """Cyfra przed "Art. N." po koncu przepisu to znacznik przypisu; doklejona zlewala oba artykuly (DU/1996/496 art. 73-82).
    Stoi w tym samym wierszu ("1Art. 73.") albo w osobnym."""
    art = re.compile(rf"[<\[]?Art\.\s*{_ART}\s*\.")
    out: list[tuple[str, float]] = []
    for i, (t, x) in enumerate(wiersze):
        if i and wiersze[i - 1][0].rstrip()[-1:] in ".;)\u201d\"":
            if re.fullmatch(r"\^?\d{1,2}\)?", t.strip()) and i + 1 < len(wiersze) and art.match(wiersze[i + 1][0]):
                continue
            if (m := re.match(r"\^?\d{1,2}\)?\s*", t)) and art.match(t[m.end():]):
                t = t[m.end():]
        out.append((t, x))
    return out


def adnotacja_pdf(pdf: Path) -> str:
    """Sama adnotacja "Opracowano na podstawie" (strony 1-2), bez czytania calego PDF."""
    import pypdfium2 as pdfium
    d = pdfium.PdfDocument(str(pdf))
    try:
        return next((a for i in range(min(2, len(d))) if (a := _adnotacja(_wiersze(_segmenty(d[i])), 12.0))), "")
    finally:
        d.close()


def strony_pdf(pdf: Path) -> list[list[list]]:
    """Segmenty znakow kazdej strony (najwolniejsza czesc odczytu; kontrola_u.py zapisuje je w cache)."""
    import pypdfium2 as pdfium
    d = pdfium.PdfDocument(str(pdf))
    try:
        return [_segmenty(d[i]) for i in range(len(d))]
    finally:
        d.close()


def wydanie(strony: list, tresc: float) -> str | None:
    """Data wydania PDF ze stopki strony; znaki < > oznaczaja zmiany, ktore tego dnia jeszcze nie obowiazywaly."""
    for s in strony:
        for w in s:
            if m := re.fullmatch(r"(\d{4}-\d{2}-\d{2})|(\d{2})\.(\d{2})\.(\d{4})(?: r\.)?", _tekst_wiersza(w, tresc).strip(MIEKKI + " ")):
                return m[1] or f"{m[4]}-{m[3]}-{m[2]}"
    return None


BRZMIENIA = Path(__file__).resolve().parent.parent / "data" / "brzmienia_u.json"


def wstaw_czesci(wiersze: list[str], rozstrzygniete: list[dict]) -> list[str]:
    """Czesc brzmienia przyszlego, ktora juz obowiazuje (pole `wstaw`, np. sam art. 56a ust. 1 z dodawanego rozdzialu): wiersze
    trafiaja przed jedyny wiersz zaczynajacy sie od `wstaw_przed`."""
    for r in rozstrzygniete:
        if r.get("wstaw"):
            gdzie = [i for i, w in enumerate(wiersze) if w.startswith(r["wstaw_przed"])]
            if len(gdzie) != 1:
                raise ValueError(f"miejsce wstawki art. {r['art']}: {len(gdzie)}")
            wiersze = wiersze[:gdzie[0]] + r["wstaw"] + wiersze[gdzie[0]:]
    return wiersze


def _dawne_dodane(wiersze: list[tuple[str, float]]) -> list[tuple[str, float]]:
    """"[<" -> "[", gdy nawias "<" nie jest domkniety przed "]"; przy "[<a> dalej]" znaki zostaja (inaczej "dalej" byloby obowiazujace)."""
    out = []
    for i, (t, x) in enumerate(wiersze):
        for m in reversed(list(re.finditer(r"\[\s*<", t))):
            dalej = re.search(r"[>\]]", t[m.end():] + "".join(w for w, _ in wiersze[i + 1:i + 200]))
            if dalej and dalej[0] == "]":
                t = t[:m.start()] + "[" + t[m.end():]
        out.append((t, x))
    return out


def odczytaj(pdf: Path, na_dzien: str | None = None, rozstrzygniete: list[dict] | None = None) -> dict:
    """-> {tekst, adnotacja, nierozstrzygniete, domkniete_nawiasy, bez_daty, daty_przyszle}: tekst jednostek wg stanu na `na_dzien` (domyslnie dzis),
    adnotacja "Opracowano na podstawie ...", artykuly z niejasna wersja, daty przyszlych zmian z marginesu.
    Artykul ze znakami wersji bez uwagi na marginesie albo z uwaga bez daty jest zawsze nierozstrzygniety: DU/2023/1688 art. 14 mial
    tak stare "60 dni" zamiast 120 (Refs #105). Rozstrzygniecie dziala tylko, gdy jego `znaki` (odcisk kawalkow ze znakami wersji
    w artykule) zgadzaja sie z tekstem: nowe wydanie z inna zmiana wraca do przeczytania.
    `rozstrzygniete`: wpisy BRZMIENIA dla aktu (przeczytany przepis koncowy noweli). ValueError(ZEPSUTA), gdy czcionka nie ma mapy znakow."""
    na_dzien = na_dzien or datetime.date.today().isoformat()
    # "stare" wygasa w dniu zmiany, "nowe" dziala od swojej daty; poza tym okresem przepis trzeba rozstrzygnac od nowa
    rozstrzygniete = [r for r in rozstrzygniete or [] if not r.get("data") or (r["data"] <= na_dzien) != (r["wersja"] == "stare")]
    strony = [_wiersze(s) for s in strony_pdf(pdf)]
    licz: Counter = Counter()
    zle = razem = 0
    for w in (w for s in strony for w in s):
        for q in w["z"]:
            if q[0].strip():
                licz[round(q[1], 1)] += 1
                razem += 1
                zle += (ord(q[0]) < 32 and q[0] not in MIEKKI) or 0xE000 <= ord(q[0]) < 0xF900
    if not razem or zle / razem > 0.005:
        raise ValueError(ZEPSUTA)
    tresc = licz.most_common(1)[0][0]
    adnotacja = next((a for s in strony[:2] if (a := _adnotacja(s, tresc))), "")
    dopiski, wiersze = [], []
    dalszy = False
    for s in strony:
        przyp = _przypisy(s, tresc, dalszy)
        tekstowe = [i for i, w in enumerate(s) if w["x"] < MARGINES_X and not SZUM.match(_tekst_wiersza(w, tresc).strip(MIEKKI))]
        dalszy = bool(tekstowe) and tekstowe[-1] in przyp
        for i, w in enumerate(s):
            uwaga = w["x"] > MARGINES_X and w["roz"] <= tresc - 1  # takze pod przypisem dolnym (DU/2007/343 art. 21c, DU/2012/637)
            if w.get("margines") or i in przyp and not uwaga:
                continue
            t = _tekst_wiersza(w, tresc)
            if uwaga:
                dopiski.append(t)
            elif t and not SZUM.match(t.strip(MIEKKI)):
                wiersze.append((t, w["x"]))
    # "[<6a. ...]": brzmienie dodane wczesniejsza nowela i juz zastapione nastepna (DU/2021/2328 art. 17) = dawne
    wiersze = _dawne_dodane(bez_cyfr_przypisu(wiersze))
    wiersze, naprawy = domknij_nawiasy(wewnetrzne_nawiasy(wiersze))
    out: list[str] = []
    podzial = _Podzial()
    brzmienie = _Brzmienia("\n".join(t for t, _ in wiersze), dopiski, na_dzien, rozstrzygniete)
    w_zalaczniku: set[int] = set()
    for t, x in wiersze:
        surowy = t
        t = re.sub(r"^(\d+[a-z]{0,3}|[a-z]{1,2}) ?([.)]) ?(?=[^\s\d.,)])", r"\1\2 ", brzmienie(t))
        t = re.sub(rf"^((?:Art\.\s*{_ET}\s*\.\s+)?§\s*{_ET}\.)(?=[^\W\d_])", r"\1 ", t)  # „§ 1.Jezeli”
        t = re.sub(r"^(\d+[a-z]{0,3}\)|[a-z]{1,2}\)|\d+[a-z]{0,3}\.) ?\d{1,3}\) ?(?=[^\W\d_])", r"\1 ", t)  # "8)26)przez": przypis przy etykiecie
        if not t:
            podzial.opuszczona(surowy)
            continue
        if out and (m := re.fullmatch(rf"(Art\.\s*{_ET}\s*\.) ({_ET}\.)", out[-1])) and t.startswith(m[2] + " "):
            out[-1] = m[1]  # "Art. 10e. 1. [stare]" + "<1. nowe>": numer ustepu zostaje z obowiazujacego brzmienia
        if out and not podzial.nowa(t, x, out[-1]):
            p = out[-1]
            if p[-1] in MIEKKI:
                out[-1] = p[:-1] + t
            elif p.endswith("-") and p[-2:-1].isalpha():
                out[-1] = p + t
            else:
                out[-1] = p + " " + t
        else:
            if podzial.zalacznik:
                w_zalaczniku.add(len(out))
            out.append(t)
    gotowe: list[str] = []
    for nr, a in ((i, c) for i, b in enumerate(out) for c in rozwin_zakres(re.sub(f"[{MIEKKI}]", "", b))):
        if nr in w_zalaczniku:
            gotowe.append("> " + a)
            continue
        m = ART_Z_RESZTA.match(a)
        # "### Art." jak w LawCodex: konwerter wznawia podzial po niedomknietym cudzyslowie na naglowku artykulu
        gotowe += ["### " + m[1], m[2]] if m else ["### " + a if a.startswith("Art.") else a]
    gotowe = wstaw_czesci(gotowe, rozstrzygniete or [])
    wyd = wydanie(strony, tresc) or ""
    # kazda przyszla zmiana ma uwage, wiec znaki wersji bez uwagi to brzmienie sprzed zmiany, ktora juz obowiazuje
    # (DU/1991/259: nowy art. 1 od 2.12.2008, wydanie z 9.12.2008), albo wyrok TK; nie zgadujemy
    brzmienie.nierozstrzygniete |= {f"art. {a}" for a in brzmienie.bez_daty}
    # komunikat albo decyzja KE mogly juz wyznaczyc date, a U nadal pokazuje zmiane jako przyszla (wydanie z 22.12.2026: DU/2025/1794
    # od 27.04.2026, DU/2024/1688 od 12.10.2025), wiec kazda taka zmiana wymaga przeczytania
    brzmienie.nierozstrzygniete |= {f"art. {a}" for a in brzmienie.zdarzenie}
    slady = {a: slad(z) for a, z in brzmienie.slady.items()}
    brzmienie.nierozstrzygniete -= {f"art. {r['art']}" for r in rozstrzygniete or []}
    # wpis dotyczy innych znakow niz te w tekscie = nikt ich nie przeczytal
    brzmienie.nierozstrzygniete |= {f"art. {r['art']}" for r in rozstrzygniete or [] if r["art"] in slady and r.get("znaki") != slady[r["art"]]}
    if "*" in slady and any(r.get("znaki") != slady["*"] for r in rozstrzygniete):
        brzmienie.nierozstrzygniete.add("[nieaktualny odcisk]")
    return {"tekst": popraw_znaki("\n".join(gotowe).translate(_WEWN_WROC) + "\n"), "adnotacja": adnotacja,
            "nierozstrzygniete": sorted(brzmienie.nierozstrzygniete), "domkniete_nawiasy": naprawy, "bez_daty": sorted(brzmienie.bez_daty),
            "slady": slady, "daty_uwag": sorted({d for _, d in brzmienie.daty}), "wydanie": wyd or None,
            "daty_przyszle": sorted({d for _, d in brzmienie.daty if d > na_dzien})}


def naglowek(adnotacja: str) -> set[str]:
    """"t.j. Dz. U. z 2017 r. poz. 2278, z 2026 r. Nr 5, poz. 10 i 11" -> {"DU/2017/2278", "DU/2026/10", "DU/2026/11"}."""
    wyn, rok, tryb = set(), None, None
    for m in re.finditer(r"((?:19|20)\d{2})\s*(?:r\b|(?=Nr\b|poz\b))|\b(Nr)\b|\b(poz)\b|(\d+)", adnotacja):
        if m[1]:
            rok, tryb = m[1], None
        elif m[2]:
            tryb = "nr"
        elif m[3]:
            tryb = "poz"
        elif tryb == "poz" and rok:
            wyn.add(f"DU/{rok}/{int(m[4])}")
    return wyn


def _naglowek_pliku(x: tuple[str, str]) -> tuple[str, dict]:
    adn = adnotacja_pdf(Path(x[1]))
    return x[0], {"adnotacja": adn, "akty": sorted(naglowek(adn))}


def zapisz_naglowki(dane: Path, out: Path, procesy: int = 3) -> dict:
    """Naglowki wszystkich PDF ujednoliconych -> results/naglowki_u.json: {akt: {adnotacja, akty}} (dowod aktualnosci)."""
    from concurrent.futures import ProcessPoolExecutor
    idx = json.loads((dane / "pdf_u" / "index.json").read_text(encoding="utf-8"))
    pliki = [(a, str(dane / "pdf_u" / w["plik"])) for a, w in sorted(idx.items()) if w["ma_u"]]
    with ProcessPoolExecutor(procesy) as ex:
        wyn = dict(ex.map(_naglowek_pliku, pliki, chunksize=16))
    out.write_text(json.dumps(wyn, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    return wyn


def main() -> None:
    dane = Path(os.environ.get("LEAN_PL_LAW_DATA") or r"C:\Users\mati0\pl-law-verify\data")
    if sys.argv[1:] == ["--naglowki"]:
        w = zapisz_naglowki(dane, Path(__file__).resolve().parent.parent / "results" / "naglowki_u.json")
        print(f"naglowki: {len(w)}, bez odczytanych pozycji: {sum(not v['akty'] for v in w.values())}")
        return
    for e in sys.argv[1:]:
        _, r, p = e.split("/")
        w = odczytaj(dane / "pdf_u" / f"{r}_{int(p)}.pdf")
        print(w["adnotacja"], sorted(naglowek(w["adnotacja"])), w["nierozstrzygniete"], w["daty_przyszle"], w["tekst"], sep="\n")


if __name__ == "__main__":
    main()
