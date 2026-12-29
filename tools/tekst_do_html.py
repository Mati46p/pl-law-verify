# -*- coding: utf-8 -*-
r"""Tekst aktualny (data/tekst_aktualny/RRRR_POZ.txt, markdown z lawcodex/lexifina) -> HTML czytany przez parse_act.Parser (Refs #70).

Po co: build_all.py bierze jako pierwsze zrodlo tekst aktualny, a parser zna tylko HTML z jednostkami ELI
(<div class="unit unit_arti pro-text" id="arti_5-para_2">). Konwerter rozpoznaje po poczatku wiersza:
  Art. N.            -> arti_N           (naglowek "## Art. 5.", "**Art. 5.**" albo sam wiersz)
  N. / N\. / § N.   -> ustep    -para_N (pod artykulem)
  N) / N\)          -> punkt    -pint_N (pod ustepem albo artykulem)
  a) / a\)          -> litera   -lett_a (pod punktem)
  - / \-            -> tiret    -tire_K (K kolejne, pod literą, punktem, ustepem albo artykulem)
Cytaty (wiersze w cudzyslowie „...” rozpoczetym wczesniej, wiersze `> ...`) ida do <div class="pro-cite-text">,
czyli nie sa jednostkami (jak cytowany tekst w ustawach zmieniajacych w ELI). Wiersz z identyfikatorem, ktory juz
wystapil (np. przypisy "1) ..." na koncu aktu), jest ciaglym tekstem poprzedniej jednostki, nie nowa jednostka.
Tekst poza artykulami (tytul, spis tresci, naglowki) nie tworzy jednostek.
"""
import html
import re
from collections import Counter

# naglowek jednostki systematyzacyjnej (Rozdzial 2, DZIAL Xa): konczy artykul, nie jest dalszym ciagiem jego tresci
NAGLOWEK_RE = re.compile(r"^(?:#+\s*|\*\*)?(?:DZIAŁ|Dział|Rozdział|ROZDZIAŁ|Oddział|ODDZIAŁ|TYTUŁ|Tytuł|KSIĘGA|Księga|CZĘŚĆ)\s+(?:(?:[IVXLC]+|\d+)[a-zA-Z]{0,3}(?:\^\d+)?|(?:PIERWSZ|DRUG|TRZEC|CZWART|PIĄT|SZÓST|SIÓDM|ÓSM|DZIEWIĄT|DZIESIĄT|\w+NAST|WSTĘPN)(?:Y|A|I|IA))\.?(?:\*\*)?(?:\s+[A-ZĄĆĘŁŃÓŚŹŻ(„*].*)?$")
ART_RE = re.compile(r"^(?:#+\s*|\*\*)?Art\.[\s ]*(\d+[a-zł]{0,6}(?:\^\d+[a-z]{0,2})?)\s*\.(?:\*\*)?\s*(.*)$")
# przepisy wprowadzajace kodeksy (5 ustaw, Refs #114) maja artykuly rzymskie; wzorzec dziala tylko w takim akcie
ART_RZYMSKI_RE = re.compile(r"^(?:#+\s*|\*\*)?Art\.[\s\u00a0]*([IVXLC]+[a-z]?(?:\^\d+)?)\s*\.(?:\*\*)?\s*(.*)$")
NAGLOWEK_ART_RE = re.compile(r"^#+\s*Art\.[\s ]*\d")
USTEP_RE = re.compile(r"^(§\s*)?(\d+[a-z]{0,3}(?:\^\d+[a-z]{0,2})?)\s*\\?\.\s+(\S.*)$")  # "§ 2." (kodeksy) = ustep, jak w parse_act
PKT_RE = re.compile(r"^(\d+[a-z]{0,3}(?:\^\d+[a-z]{0,2})?)\s*\\?\)\s*(.*)$")
LIT_RE = re.compile(r"^([a-z]|a[a-z]|[b-z][a-e])\s*\\?\)\s*(.*)$")  # takze litery wstawione i po "z": aa), ab), za), zb)
TIRET_RE = re.compile(r"^\\?[-–]\s+(.*)$")


SUP_RE = re.compile(r"(?:<|&lt;)sup(?:>|&gt;)\s*(\w+)\s*(?:<|&lt;)/sup(?:>|&gt;)")
PRZYPIS_DEF_RE = re.compile(r"^\\?\[\\?\^\d+\\?\]\\?:")  # definicja przypisu "[^5]: Dodany przez art. 1 ..." - nie jest przepisem
PRZYPIS_ZNAK_RE = re.compile(r"\s*\\?\[\\?\^\d+\\?\]")  # znacznik przypisu "[^5]" albo "\[\^5\]"
# znacznik przypisu sklejony z numeracja jednostki: "1.26) tresc" (ustep), "30)7) tresc" (punkt), "b)3) tresc" (litera)
_NUM = r"\d+[a-z]{0,3}(?:\^\d+[a-z]{0,2})?"
NUM_PRZYPIS_RE = re.compile(rf"^({_NUM}\\?\.|{_NUM}\\?\)|[a-z]\\?\))\d{{1,3}}\\?\)(?=\s)")
# prefiks "29\) 1. tresc": numer przypisu przed ustepem
PREFIKS_PRZYPISU_RE = re.compile(rf"^\d{{1,3}}\\?\)\s+(?={_NUM}\\?\.\s+\S)")

# "... promocji Funduszu. 2.15) Wolne srodki": ustep z numerem przypisu sklejony z koncem poprzedniej jednostki. Poprzedza go koniec
# zdania albo punktu, nigdy skrot jednostki ("ust. 2.15) Ustawa" to odeslanie z przypisem)
SKLEJONY_USTEP_RE = re.compile(rf"(?<=[.;”)])(?<!\b(?:art|ust|pkt|poz|str|lit)\.)(?<!\b(?:rozdz)\.)(?<!\bzm\.)(?<!\b(?:Nr|nr|lp)\.)\s+(?={_NUM}\\?\.\d{{1,3}}\\?\)\s+[„A-ZĄĆĘŁŃÓŚŹŻ])")


# OCR: indeks gorny jako nawias kwadratowy tuz za liczba: "art. 94[6] pkt 2", "§ 1[1]", "3[1])" (Refs #73)
OCR_SUP_RE = re.compile(r"(?<![\w\[])(\d+[a-z]{0,3})\[(\d{1,2}[a-z]{0,2})\](?!\()")


def rozetnij_ustepy(w: str) -> str:
    """Kazdy ustep ma swoj numer, wiec "1.1) Opis; 1.2) Drugi" (ta sama liczba przed kropka) to wyliczenie, nie sklejone ustepy."""
    if not SKLEJONY_USTEP_RE.search(w):
        return w
    ile = Counter(re.findall(rf"(?:^|\s)({_NUM})\\?\.\d{{1,3}}\\?\)\s", w))
    return SKLEJONY_USTEP_RE.sub(lambda m: "\n" if ile[re.match(_NUM, w[m.end():])[0]] < 2 else m[0], w)


def rozetnij_artykuly(tekst: str) -> str:
    """OCR: kolejny artykul doklejony do konca poprzedniego wiersza („... zachowuja moc. Art. 3. Ustawa”, DU/2026/1656). Tylko numer
    nastepny po ostatnim i nieobecny na poczatku zadnego wiersza, wiec cytat ani odeslanie sie nie rozetnie."""
    maja = set(re.findall(r"(?m)^\W*Art\. ?(\d+)\.", tekst))
    out, ost = [], None
    for w in tekst.split("\n"):
        if m := re.match(r"Art\. ?(\d+)[a-z]*\.", w):
            ost = int(m[1])
        while ost is not None and str(ost + 1) not in maja and (m := re.search(rf"(?<=[.;)\u201d]) +(?=Art\. ?{ost + 1}\. [A-ZŁŚŻ\d])", w)):
            out.append(w[:m.start()])
            w, ost = w[m.end():], ost + 1
        out.append(w)
    return "\n".join(out)


def normalizuj_wiersz(w: str, ocr: bool = False) -> str:
    """Indeks gorny <sup>N</sup> -> ^N (konwencja parse_act), bez znacznikow przypisow [^N] i bez ich sklejen z numeracja."""
    w = SUP_RE.sub(lambda m: "^" + m[1], w)
    if ocr:
        w = OCR_SUP_RE.sub(lambda m: m[1] + "^" + m[2], w)
    w = PRZYPIS_ZNAK_RE.sub("", w)
    w = PREFIKS_PRZYPISU_RE.sub("", w)
    return NUM_PRZYPIS_RE.sub(lambda m: m[1], w)


def _id_num(n: str) -> str:
    return n.replace("^", "_")


def popraw_cudzyslowy_ocr(w: str) -> str:
    """OCR zwraca ASCII " zamiast „ ”: otwierajacy to " na poczatku wiersza albo po spacji/nawiasie przed znakiem nie-spacja, reszta zamykajace."""
    return re.sub(r'(^|[\s(\[])"(?=\S)|"', lambda m: (m[1] + "„") if m[0] != '"' else "”", w)


_BS = chr(92) * 2 + "?"  # opcjonalny backslash (markdown: "1\.", "a\)")
ETYKIETA_SAMA_RE = re.compile(r"^(?:(?:§\s*)?\d+[a-z]{0,3}(?:\^\d+[a-z]{0,2})?\s*" + _BS + r"\.|\d+[a-z]{0,3}(?:\^\d+[a-z]{0,2})?\s*" + _BS + r"\)|[a-z]\s*" + _BS + r"\)|" + _BS + r"[-–])$")
# naglowek artykulu ze sklejonym przypisem: "Art. 1112)W brzmieniu ustalonym..." = Art. 11 + przypis 12) (Refs #112)
ART_PRZYPIS_RE = re.compile(r"^Art\.\s*(\d+)([a-z]{0,3})(\d*)\)\s*(?=[A-ZĄĆĘŁŃÓŚŹŻ])")
NBSP_RE = re.compile(r"&nbsp;|&#160;|&#xa0;", re.I)


# cyfra 1 odczytana jako t, l, I, i ("Art. 1t.", "Art. i7.") albo numer rozbity spacja ("Art. 3 5."); "Arf." to OCR "Art."
ZEPSUTY_ART_RE = re.compile(r"(?:^(?:#+\s*|\*\*)?|(?<=[.;”)])\s+)Ar[tf]\.[\s\u00a0]*(?P<nr>\d \d|\d\d \d|\d{0,2}[tlIi]\d{0,2}|\d+)\.(?=\s*$|\s+(?:[A-ZĄĆĘŁŃÓŚŹŻ(„]|\d+\.))")


def popraw_numery_artykulow(tekst: str) -> str:
    """Numer artykulu zepsuty przez OCR. Poprawka tylko wtedy, gdy daje numer nastepny po ostatnim i nie ma go na poczatku
    zadnego wiersza (DU/2026/252, DU/1969/151, DU/1952/309)."""
    maja = {int(n) for n in re.findall(r"(?m)^(?:#+\s*|\*\*)?Art\.[\s\u00a0]*(\d+)[a-zł]{0,6}(?:\^\w+|<sup>\w+</sup>)?(?:\[\^\d+\])?\s*\.", tekst)}
    out, ost = [], None
    for w in tekst.split("\n"):
        if m := re.match(r"(?:#+\s*|\*\*)?Art\.[\s\u00a0]*(\d+)[a-hj-kmnoprsuwz]{0,3}(?:\^\w+|<sup>\w+</sup>)?\s*\.", w):
            ost = int(m[1])
        while ost is not None and ost + 1 not in maja:
            cel = str(ost + 1)
            m = next((m for m in ZEPSUTY_ART_RE.finditer(w) if re.sub(r"[tlIi]", "1", m["nr"].replace(" ", "")) == cel
                      and (m["nr"] != cel or m[0].lstrip("#* \t").startswith("Arf"))), None)
            if not m:
                break
            if w[:m.start()].strip():
                out.append(w[:m.start()])
            w, ost = f"### Art. {cel}. " + w[m.end():].strip(), ost + 1
            maja.add(ost)
        out.append(w)
    return "\n".join(out)


_WIELKA = r"[A-ZĄĆĘŁŃÓŚŹŻ](?=[a-ząćęłńóśźż]|\s)"
USTEP_BEZ_SPACJI_RE = re.compile(rf"^(\d+)\.(?={_WIELKA})")


def rozetnij_ustepy_naglowka(w: str) -> str:
    """"### Art. 25. 1.Informacje ... 2. W przypadkach ..." -> ustepy w osobnych wierszach. Tylko ciag kolejnych numerow od 1,
    kazdy nastepny po koncu zdania i przed wielka litera, nigdy po skrocie jednostki ("w ust. 2. Przepis")."""
    m = re.match(rf"((?:#+\s*|\*\*)?Art\.[\s\u00a0]*\d+[a-z]{{0,3}}(?:\^\d+)?\s*\.(?:\*\*)?)\s*1\.\s*(?={_WIELKA})", w)
    if not m:
        return w
    wynik, reszta, n = [m[1] + " 1. "], w[m.end():], 2
    while nast := re.search(rf"(?<=[.;:”])(?<!\b(?:art|ust|pkt|poz|str|lit)\.)(?<!\bzm\.)(?<!\b(?:Nr|nr|lp)\.)\s+{n}\.\s*(?={_WIELKA})", reszta):
        wynik[-1] += reszta[:nast.start()]
        wynik.append(f"{n}. ")
        reszta, n = reszta[nast.end():], n + 1
    wynik[-1] += reszta
    return "\n".join(wynik)


def rozetnij_punkty(w: str) -> str:
    """"1)rekrutuje asystentow; 2)wyznacza koordynatora; 3)..." -> punkty w osobnych wierszach (DU/2026/1556 art. 69). Tylko
    numery kolejne od numeru, ktorym zaczyna sie wiersz, i tylko po sredniku."""
    m = re.match(r"\s*(\d+)\)", w)
    if not m or ";" not in w:
        return w
    wynik, reszta, n = [], w, int(m[1]) + 1
    while nast := re.search(rf"(?<=;)\s*(?={n}\)\s*[a-ząćęłńóśźż])", reszta):
        wynik.append(reszta[:nast.start()])
        reszta, n = reszta[nast.end():], n + 1
    return "\n".join(wynik + [reszta])


def przygotuj_tekst(tekst: str) -> str:
    """Zrodlo w stylu ISAP (np. 1920_178.txt, Refs #112): twarde spacje jako literalne "&nbsp;" (psuja "Art.&nbsp;5.") oraz
    etykieta jednostki ("2.", "1)", "a)", "-") sama w wierszu, a tresc w kolejnych. Etykieta sklejana z nastepnym niepustym wierszem."""
    if not NBSP_RE.search(tekst):
        return tekst  # markdown lawcodex/lexifina i OCR zostaja bez zmian (etykieta sama w wierszu bywa tam czyms innym)
    tekst = NBSP_RE.sub(" ", tekst)
    wiersze = tekst.split(chr(10))
    out: list[str] = []
    i = 0
    ost = 0  # numer ostatniego artykulu glownego (do rozcinania "Art. 1112)" na art. 11 + przypis 12)
    while i < len(wiersze):
        w = wiersze[i].strip()
        mp = ART_PRZYPIS_RE.match(w)
        if mp:
            cyfry, lit, ogon = mp[1], mp[2], mp[3]
            art = None
            if lit and ogon:
                art = cyfry + lit
            elif not lit:
                for k in range(1, len(cyfry + ogon)):
                    if int((cyfry + ogon)[:k]) == ost + 1:
                        art = (cyfry + ogon)[:k]
                        break
            if art:
                w = f"Art. {art}."
                wiersze[i] = w
        ma = ART_RE.match(w)
        if ma and ma[1].isdigit():
            ost = int(ma[1])
        if w and ETYKIETA_SAMA_RE.match(w):
            j = i + 1
            while j < len(wiersze) and not wiersze[j].strip():
                j += 1
            if j < len(wiersze) and wiersze[j].strip() and not ETYKIETA_SAMA_RE.match(wiersze[j].strip()):
                out.append(w + " " + wiersze[j].strip())
                i = j + 1
                continue
        out.append(wiersze[i])
        i += 1
    return chr(10).join(out)


def rzymska(n: str) -> int:
    w = [{"I": 1, "V": 5, "X": 10, "L": 50, "C": 100}[c] for c in re.match(r"[IVXLC]+", n)[0]]
    return sum(-a if a < b else a for a, b in zip(w, w[1:] + [0]))


def artykuly_rzymskie(tekst: str) -> bool:
    """Pierwszy artykul aktu to „Art. I.” (nie „Art. 1.”)."""
    for w in tekst.split(chr(10)):
        if ART_RE.match(w.strip()):
            return False
        if (m := ART_RZYMSKI_RE.match(w.strip())):
            return m[1] == "I"
    return False


NIETYPOWY_ART_RE = re.compile(
    r"(?:^(?:#+\s*)?|(?<=[.,;)”a-ząćęłńóśźż])\s+)Art[.,]?\s?(\d+)"
    r"(?:\s?(?:[\u2010-\u2015\u2212-]|\bi\b)\s?(?P<do>\d+)\.\s*(?P<opis>\((?:pomini|uchyl|skre)\w+\))?|(?P<kon>\s*[.,]?)\s+(?=[A-ZĄĆĘŁŃÓŚŹŻ]|\d+[.,]? ?[.,]? ))")


def popraw_naglowki_artykulow(tekst: str) -> str:
    """Nagłówek zapisany w druku nietypowo: "Art. 14, Umorzenie", "Art 64. Informacje", "Art. 21 W ustawie", "Art. 41−45. (pominięte)",
    "Art. 5 i 6.(uchylone)". Tylko numer następny po ostatnim artykule, którego nie ma na początku żadnego wiersza (Refs #105)."""
    maja = {int(m[1]) for m in re.finditer(r"(?m)^(?:#+\s*|\*\*)?Art\.[\s\u00a0]*(\d+)[a-zł]{0,6}(?:\^\w+|<sup>\w+</sup>)?(?:\[\^\d+\])?\s*\.(?!\s*\d+\.\s*\()", tekst)}
    out, ost = [], None
    for w in tekst.split("\n"):
        w = re.sub(r"^(\s*Art\.\s?\d+) ([a-z]\. )", r"\1\2", w)  # "Art. 1 a. 1." (DU/2008/850)
        if m := re.match(r"(?:#+\s*|\*\*)?Art\.[\s\u00a0]*(\d+)[a-zł]{0,6}(?:\^\w+|<sup>\w+</sup>)?\s*\.", w):
            ost = int(m[1])
        while ost is not None and (m := next((m for m in NIETYPOWY_ART_RE.finditer(w) if int(m[1]) == ost + 1 and int(m[1]) not in maja), None)):
            do = int(m["do"] or m[1])
            if not ost < do < ost + 400:
                break
            if w[:m.start()].strip():
                out.append(w[:m.start()])
            reszta = w[m.end():].strip()
            if m["do"]:
                out += [f"### Art. {n}. {m['opis'] or '(pominięte)'}" for n in range(ost + 1, do + 1)]
                w = reszta
            else:
                w = f"### Art. {m[1]}. " + re.sub(r"^(\d+), ", r"\1. ", reszta)
                maja.add(do)
            ost = do
        out.append(w)
    return "\n".join(out)


# przepis samej noweli, nie cytat: "Art. 3. W ustawie z dnia ...", "Art. 9. Ustawa wchodzi w zycie ..."
WLASNY_ART_RE = re.compile(r"(?:W ustawie|W dekrecie|Ustawa wchodzi|Traci moc|Tracą moc|Do spraw|Do postępowań)\b")


def cytowane_artykuly(tekst: str) -> str:
    """Nagłówek "### Art. 6db." wewnątrz domkniętego cytatu noweli ("w brzmieniu:" + „Art. 6da. ... ”) traci "### ": to artykuł
    ustawy zmienianej, a jako własna jednostka zabierał noweli jej następne punkty (DU/2023/1723 art. 5 pkt 9-26, Refs #105).
    Cytat bez pewnego końca zostaje bez zmian: nowy cytat po "w brzmieniu:" przed domknięciem poprzedniego, brak ”, albo
    w środku kolejny artykuł samej noweli."""
    w = tekst.split("\n")
    od, gleb, poprz, ost, srodek = None, 0, "", 0, []
    for i, s in enumerate(x.strip() for x in w):
        if not s:
            continue
        # "o następującej treści: „Oświadczam ..." to cytat w cytacie, nie następny cytat noweli
        if s[0] in "„\"“" and (poprz.endswith(":") if od is None else re.search(r"brzmieni[eu]\s*:$", poprz)):
            od, gleb, srodek = i, 0, []
        m = ART_RE.match(SUP_RE.sub(r"^\1", s)) if NAGLOWEK_ART_RE.match(s) else None
        if m and od is None and m[1].isdigit():
            ost = int(m[1])
        elif m and od is not None:
            tresc = m[2] or next((x.strip() for x in w[i + 1:i + 4] if x.strip()), "")
            if m[1] == str(ost + 1) and WLASNY_ART_RE.match(tresc):
                od, ost = None, ost + 1
            else:
                srodek.append(i)
        if od is not None:
            gleb += s.count("„") - s.count("”")
            if gleb <= 0:
                for j in srodek:
                    w[j] = w[j].strip().lstrip("# ")
                od = None
        poprz = s
    return "\n".join(w)


def rozetnij_ustepy_wyliczenia(tekst: str) -> str:
    """"3) dzialan ...zatrudnienia. 2. Pracodawca ... 3. Pracodawca ...": kolejne ustepy doklejone do punktu albo litery
    (DU/2006/550 art. 13, DU/2002/1800 art. 47). Tylko numer nastepny po biezacym ustepie, po koncu zdania i przed wielka
    litera, gdy zaden wiersz tego artykulu nie zaczyna sie od tego numeru (Refs #123)."""
    wiersze = tekst.split("\n")
    granice = [i for i, w in enumerate(wiersze) if ART_RE.match(w.strip())] + [len(wiersze)]
    for od, do in zip(granice, granice[1:]):
        wlasne = {m[2] for w in wiersze[od:do] if (m := USTEP_RE.match(w.strip()))}
        ust = None
        for i in range(od, do):
            w = wiersze[i].strip()
            if i == od:
                w = ART_RE.match(w)[2]
            if (m := USTEP_RE.match(w)):
                ust = int(m[2]) if m[2].isdigit() and not m[1] else None
                continue
            if ust is None or not (PKT_RE.match(w) or LIT_RE.match(w)):
                continue
            czesci, reszta = [], wiersze[i]
            while str(ust + 1) not in wlasne and (m := re.search(
                    rf"(?<=[.;:”])(?<!\b(?:art|ust|pkt|poz|str|lit)\.)(?<!\bzm\.)(?<!\b(?:Nr|nr|lp)\.)(?<!\b(?:tab|zał|rys|por)\.)(?<!\bppkt\.)\s+(?={ust + 1}\.\s*{_WIELKA})", reszta)):
                if reszta[:m.start()].count("„") != reszta[:m.start()].count("”"):
                    break
                czesci.append(reszta[:m.start()])
                reszta, ust = reszta[m.end():], ust + 1
            wiersze[i] = "\n".join(czesci + [reszta])
    return "\n".join(wiersze)


# definicja z niedomknietym cudzyslowem ("zwanym dalej „rozporzadzeniem nr 1272/2008;") nie jest poczatkiem cytatu
OTWARTA_DEFINICJA_RE = re.compile(r"(zwan\w+\s+dalej\s+)„(?=[^„”]*[;.]$)")
ART_UCHYLONY_RE = re.compile(r"^Art\.\s*\S+\s*\(\s*(?:uchylon[aey]|utracił[ao]?\s+moc)\s*\)\s*\.?$")


def konwertuj(tekst: str, ocr: bool = False) -> str:
    """ocr=True: tekst z OCR (data/ocr_uklad): ASCII cudzyslowy -> „ ” oraz reset cytatu na artykule o kolejnym numerze."""
    tekst = przygotuj_tekst(tekst).replace("\u02ee", "”")  # ˮ zamiast ” (DU/2022/1265)
    if ocr:
        tekst = rozetnij_artykuly(tekst)
    else:
        tekst = cytowane_artykuly(popraw_numery_artykulow(popraw_naglowki_artykulow(tekst)))
    tekst = "\n".join(rozetnij_ustepy_naglowka(w) for w in tekst.split("\n"))
    tekst = "\n".join(rozetnij_ustepy(w) for w in tekst.split("\n"))
    tekst = "\n".join(rozetnij_punkty(w) for w in tekst.split("\n"))
    tekst = rozetnij_ustepy_wyliczenia(tekst)
    rzym = artykuly_rzymskie(tekst)
    wzor_art = ART_RZYMSKI_RE if rzym else ART_RE
    out: list[str] = []
    widziane: set[str] = set()
    art = ust = pkt = lit = None
    tir = 0
    gleb = 0  # glebokosc cudzyslowu „ ” (cytat)
    otwarta: list | None = None  # [id, rodzaj, [fragmenty html]] - jednostka zbiera tekst do nastepnej jednostki

    uchylone_art: dict[str, int] = {}  # id artykulu bedacego sama adnotacja "(uchylony)" -> pozycja w out

    def zamknij() -> None:
        nonlocal otwarta
        if otwarta:
            if otwarta[1] == "arti" and ART_UCHYLONY_RE.match(" ".join(otwarta[2])):
                uchylone_art[otwarta[0]] = len(out)
            out.append(f'<div class="unit unit_{otwarta[1]} pro-text" id="{otwarta[0]}">' + " ".join(otwarta[2]) + "</div>")
        otwarta = None

    def dopisz(fragment: str) -> None:
        if otwarta is not None:
            otwarta[2].append(fragment)
        else:
            out.append(f"<p>{fragment}</p>")

    def jednostka(jid: str, rodzaj: str, prefiks: str, tresc: str) -> bool:
        nonlocal otwarta
        if jid in widziane:
            return False
        zamknij()
        widziane.add(jid)
        otwarta = [jid, rodzaj, [html.escape((prefiks + tresc).strip())]]
        return True

    ost_art = 0  # ocr: numer ostatniego artykulu glownego (brak domkniecia cytatu po bledzie OCR cudzyslowu)
    for surowy in tekst.split(chr(10)):
        w = surowy.strip()
        if not w or PRZYPIS_DEF_RE.match(w):
            continue
        w = normalizuj_wiersz(w, ocr).strip()
        if not w:
            continue
        if ocr:
            w = popraw_cudzyslowy_ocr(w)
            ma = ART_RE.match(w)
            if gleb > 0 and ma and ma[1] == str(ost_art + 1) and w[0] not in "„\"“":
                gleb = 0
        if rzym and gleb > 0 and (ma := ART_RZYMSKI_RE.match(w)) and rzymska(ma[1]) == ost_art + 1:
            gleb = 0  # cytowany kodeks ma artykuly arabskie, wiec kolejny rzymski konczy niedomkniety cytat
        if NAGLOWEK_ART_RE.match(w) and gleb > 0:
            # naglowek markdown "### Art. N." to struktura lawcodex; niedomkniety cudzyslow nie moze go polknac. Ale cytat
            # nowelizacji tez bywa z wewnetrznym "### Art. 5": reset tylko dla kolejnego numeru (N = ost+1) albo artykulu z litera
            # o numerze <= ost+1 (57a, 63c: ISAP wstawia je po wyzszych numerach, DU/2024/858 ma 63c po 68) albo gdy nie bylo jeszcze artykulu (pierwszy naglowek po wstepie).
            mh = ART_RE.match(w)
            if mh:
                baza = re.match(r"\d+", mh[1])
                n = int(baza[0]) if baza else -1
                if ost_art == 0 or n == ost_art + 1 or (mh[1] != baza[0] and n <= ost_art + 1):
                    gleb = 0
        if w.startswith(">"):
            dopisz(f'<div class="pro-cite-text">{html.escape(w.lstrip("> ").strip())}</div>')
            continue
        w_cyt = gleb > 0 or w[0] in "„\"“"
        bilans = OTWARTA_DEFINICJA_RE.sub(r"\1", w) if not w_cyt else w
        gleb = max(0, gleb + bilans.count("„") - bilans.count("”"))
        if w_cyt:
            dopisz(f'<div class="pro-cite-text">{html.escape(w)}</div>')
            continue
        if NAGLOWEK_RE.match(w):
            zamknij()
            out.append(f"<p>{html.escape(w.lstrip('#* ').rstrip('* '))}</p>")
            continue
        m = wzor_art.match(w)
        if m:
            nowy = _id_num(m[1])
            # "Art. 31a. (uchylony)", a zaraz po nim (po naglowku rozdzialu) nowy "Art. 31a." (DU/1997/24): obowiazuje nowy
            aid = f"arti_{nowy}"
            pusty = aid in uchylone_art or (otwarta and otwarta[0] == aid and ART_UCHYLONY_RE.match(" ".join(otwarta[2])))
            if art == nowy and aid in widziane and pusty and "(uchyl" not in m[2]:
                zamknij()
                if (i := uchylone_art.pop(f"arti_{nowy}", None)) is not None:
                    out[i] = ""
                    widziane.discard(f"arti_{nowy}")
            # kodeksy: "Art. 64. § 1. Tresc" - paragraf w tym samym wierszu co artykul jest osobna jednostka (ustepem)
            par = m[2] if (m[2].startswith("§") or re.match(r"\d", m[2])) and USTEP_RE.match(m[2]) else None
            if jednostka(f"arti_{nowy}", "arti", f"Art. {m[1]}. ", "" if par else m[2]):
                ost_art = rzymska(m[1]) if rzym else int(m[1]) if m[1].isdigit() else ost_art
                art, ust, pkt, lit, tir = nowy, None, None, None, 0
            else:
                dopisz(html.escape(w))
                continue
            if par is None:
                continue
            w = par
        if art is None:
            continue
        nowa = None
        # "2.Tekst" bez spacji: tylko ustep kolejny po biezacym
        if (m := USTEP_BEZ_SPACJI_RE.match(w)) and int(m[1]) == (int(re.match(r"\d+", ust)[0]) + 1 if ust else 1):
            w = f"{m[1]}. {w[m.end():]}"
        if (m := USTEP_RE.match(w)):
            nowa = (f"arti_{art}-para_{_id_num(m[2])}", "para", f"{'§ ' if m[1] else ''}{m[2]}. ", m[3])
            nast = (_id_num(m[2]), None, None, 0)
        elif (m := PKT_RE.match(w)):
            baza = f"arti_{art}" + (f"-para_{ust}" if ust else "")
            nowa = (f"{baza}-pint_{_id_num(m[1])}", "pint", f"{m[1]}) ", m[2])
            nast = (ust, _id_num(m[1]), None, 0)
        elif (m := LIT_RE.match(w)) and (pkt or (lit and len(m[1]) == 1 and ord(m[1]) == ord(lit[0]) + 1)
                                         or (m[1] == "a" and otwarta and otwarta[2][-1].rstrip().endswith(":"))):
            baza = f"arti_{art}" + (f"-para_{ust}" if ust else "") + (f"-pint_{pkt}" if pkt else "")
            nowa = (f"{baza}-lett_{m[1]}", "lett", f"{m[1]}) ", m[2])
            nast = (ust, pkt, m[1], 0)
        elif (m := TIRET_RE.match(w)):
            baza = f"arti_{art}" + (f"-para_{ust}" if ust else "") + (f"-pint_{pkt}" if pkt else "")                 + (f"-lett_{lit}" if lit else "")
            nowa = (f"{baza}-tire_{tir + 1}", "tire", "– ", m[1])
            nast = (ust, pkt, lit, tir + 1)
        if nowa and jednostka(*nowa):
            ust, pkt, lit, tir = nast
            continue
        dopisz(html.escape(w))  # ciag dalszy tekstu poprzedniej jednostki albo tekst poza jednostkami
    zamknij()
    return "<html><body>" + chr(10) + chr(10).join(out) + chr(10) + "</body></html>" + chr(10)


if __name__ == "__main__":
    import sys
    print(konwertuj(open(sys.argv[1], encoding="utf-8").read()))
