"""Parser polecen zmieniajacych (nowela w HTML ELI) -> lista operacji na ustawie bazowej (Refs #70).

Operacja: {typ, cel (sciezka jednostki), ...}:
  zastap_jednostke  tresc=[(rodzaj, etykieta, tekst)] (pierwszy element = zastepowana jednostka z podjednostkami)
  dodaj_po          cel = jednostka, po ktorej wstawiamy (tryb "po") albo nadrzedna (tryb "koniec"); tresc = nowe jednostki
  uchyl             jednostka zostaje jako "(uchylony)"
  zamien_wyrazy     szukaj, zamien (takze wstawienie "po"/"przed" wyrazach: zamien = szukaj + nowe)
  skresl_wyrazy     szukaj
Polecenia, ktorych nie umiemy zinterpretowac, trafiaja do `nierozpoznane` (nigdy nie zgadujemy).
"""
import re

MIESIACE = "stycznia|lutego|marca|kwietnia|maja|czerwca|lipca|sierpnia|września|października|listopada|grudnia"
RANGA = {"art": 0, "ust": 1, "pkt": 2, "lit": 3, "tir": 4}
RODZAJ_ELI = {"arti": "art", "para": "ust", "pass": "ust", "pint": "pkt", "lett": "lit", "tire": "tir"}
PORZ = {"pierwsz": "1", "drug": "2", "trzec": "3", "czwart": "4", "piąt": "5", "szóst": "6", "siódm": "7",
        "ósm": "8", "dziewiąt": "9", "dziesiąt": "10"}
WYR = r"(?:wyraz\w*|wyrażeni\w*|liczb\w*|określeni\w*|skrót\w*|nazw\w*|cyfr\w*|oznaczeni\w*|symbol\w*)"
LAB = r"(?:\d+[a-z]{0,3}(?:\^\d+)?|[a-z]\b|(?:pierwsz|drug|trzec|czwart|piąt|szóst|siódm|ósm|dziewiąt|dziesiąt)\w*)"
TOK = re.compile(r"(art\.|ust\.|§|pkt|lit\.|tiret|tir\.)\s*(" + LAB + r"(?:\s*(?:,|\bi\b|\boraz\b|-|–|\bdo\b)\s*" + LAB + r")*)")
NIEOBSL = re.compile(
    r"zdani|wprowadzeni|część wspóln|tabel|załącznik|przypis|wszędzie|w całym|w całej|odpowiednim przypadku"
    r"|\b(?:rozdział|dział|oddział|tytuł|księg)")
SLOWA_SCOPE = re.compile(r"\s*(?:,|\bw\b|\boraz\b|\bi\b)?\s*")


def nrm(s: str) -> str:
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()


PRZYPIS = re.compile(r"(?:(?<=\s)|^)\d{1,2}\)\s+(?:Niniejsz\w*\s|Zmiany\s+(?:tekstu|wymienion)\w*)")
ZMIANY_OGL = re.compile(r"^Zmian[ay]\s+(?:tekstu\s+jednolitego\s+)?wymienion\w+\s+\w+\s+zosta\w+\s+ogłoszon\w+\s+w\s+Dz\.")


def bez_przypisu_w_adresie(t: str) -> str:
    """Przypis doklejony do adresu publikacyjnego w cytowanej jednostce: "(Dz. U. ..., z pozn. zm.6)Zmiany tekstu ... poz. 492.)"."""
    t = re.sub(r"(?<=zm\.)\d+\)\s*Zmiany[^()]*?\.(?=\))", "", t)
    return re.sub(r"(?<=zm\.)\d+\)\s+\)", ")", t)


def bez_przypisow(t: str) -> str:
    """Przypisy dolne (OCR/ELI dokleja je do tekstu jednostki): "... brzmienie: 1) Niniejsza ustawa ..." -> bez ogona.
    Zdanie "Zmiany tekstu jednolitego ... zostaly ogloszone w Dz. U. ..." na poczatku jest przypisem, a po nim moze isc tekst jednostki."""
    t = nrm(t)
    t = bez_przypisu_w_adresie(t)  # przypis w nawiasie adresu publikacyjnego
    if ZMIANY_OGL.match(t):
        m = re.search(r"\.\s+(?=\d{1,2}\)\s)", t)
        t = t[m.end():] if m else ""
    m = PRZYPIS.search(t)
    if m and m.start() > 0:
        t = t[:m.start()]
    elif m and m.start() == 0 and not re.match(r"^\d{1,2}\)\s+Zmiany", t):
        t = ""
    return t.strip()


def szkielet(tekst: str):
    """Tekst polecenia -> (szkielet z Q0, Q1... w miejscu cytatow, lista cytatow)."""
    qs: list[str] = []
    tekst = bez_przypisow(tekst)

    def rep(m):
        qs.append(nrm(m.group(1)))
        return f" Q{len(qs) - 1} "
    s = nrm(tekst)
    s = re.sub(r"„([^„”]*)”", rep, s)
    s = re.sub(r'"([^"]*)"', rep, s)
    s = re.sub(r"(\d)(?=(?:ust|pkt|lit)\.)", r"\1 ", s)  # "art. 223ust. 1" (brak spacji po numerze w OCR/ELI)
    s = re.sub(r"(?<=\d[a-z])\s+(?=[-–]\d)|(?<=\d)\s+(?=[-–]\d)", "", s)  # "art. 35a -35c" -> "art. 35a-35c"
    s = re.sub("[‐-‒]", "-", s)  # lacznik/figure dash w zakresach "ust. 3‒5"
    return nrm(s), qs


def male(szk: str) -> str:
    return re.sub(r"Q(\d+)", lambda m: "\x00" + m[1], szk).lower().replace("\x00", "Q")


def etykieta(x: str) -> str:
    for k, v in PORZ.items():
        if x.startswith(k):
            return v
    return x


def rozwin_liste(txt: str) -> list[str]:
    if txt.strip() == "i":  # "lit. i" to etykieta litery, nie spojnik
        return ["i"]
    parts = re.split(r"\s*(?:,|\bi\b|\boraz\b)\s*", txt.strip())
    out = []
    for p in parts:
        m = re.fullmatch(r"(\d+)\s*(?:-|–|\bdo\b)\s*(\d+)", p)
        if m and int(m[2]) - int(m[1]) < 60:
            out += [str(i) for i in range(int(m[1]), int(m[2]) + 1)]
        elif re.search(r"(?:-|–|\bdo\b)", p):
            a, b = [q.strip() for q in re.split(r"\s*(?:-|–|\bdo\b)\s*", p, maxsplit=1)]
            if re.fullmatch(r"[a-z]", a) and re.fullmatch(r"[a-z]", b):
                out += [chr(c) for c in range(ord(a), ord(b) + 1)]
            elif (ma := re.fullmatch(r"(\d+)([a-z])", a)) and (mb := re.fullmatch(r"(\d+)([a-z])", b)) \
                    and ma[1] == mb[1] and ma[2] <= mb[2]:
                out += [ma[1] + chr(c) for c in range(ord(ma[2]), ord(mb[2]) + 1)]
            else:
                out += [etykieta(a), etykieta(b)]
        elif p:
            out.append(etykieta(p))
    return out


def tokeny(s: str):
    """Ciag jednostek 'art. 5 ust. 2' -> ([(ranga, nazwa, [etykiety])], nieprzetworzona reszta)."""
    s = s.strip()
    s = re.sub(r"^(?:w|po|przed|do)\s+", "", s)
    pos, out = 0, []
    while True:
        m = TOK.match(s, pos)
        if not m:
            m2 = SLOWA_SCOPE.match(s, pos)
            m = TOK.match(s, m2.end() if m2 else pos)
            if not m:
                break
        nazwa = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir", "tir.": "tir"}[m[1]]
        out.append((RANGA[nazwa], nazwa, rozwin_liste(m[2])))
        pos = m.end()
    return out, s[pos:].strip(" ,:;")


def sciezki(scope: tuple, toks):
    """scope + tokeny -> lista sciezek; None, gdy rangi nie rosna."""
    if not toks:
        return [scope]
    rangi = [t[0] for t in toks]
    if any(b <= a for a, b in zip(rangi, rangi[1:])):
        return None
    out = [tuple(p for p in scope if RANGA[p[0]] < rangi[0])]
    for _, nazwa, labs in toks:
        out = [p + ((nazwa, l),) for p in out for l in labs]
    return out


# --- cytaty ---
def splaszcz(pozycje: list) -> list[tuple]:
    """Pozycje cytatu ELI -> [(rodzaj, etykieta, tekst)] (podjednostki w kolejnosci dokumentu)."""
    out = []

    def wezel(n):
        rod = RODZAJ_ELI.get(n["rodzaj"])
        if rod is None:
            out.append((None, None, n["tekst"]))
        else:
            out.append((rod, n["etykieta"] if rod != "tir" else None, bez_przypisu_w_adresie(n["tekst"])))
        for c in n["dzieci"]:
            wezel(c)
        for cyt in n["cytaty"]:
            for typ, v in cyt:
                if typ == "jednostka":
                    wezel(v)
    for typ, v in pozycje:
        if typ == "jednostka":
            wezel(v)
        else:
            out.append((None, None, v))
    return out


LAB_TEKST = re.compile(
    r"^(?:Art\.\s*(\d+[a-z]{0,3}(?:\^\d+)?)\s?\.|§\s*(\d+[a-z]{0,3}(?:\^\d+)?)\s?\.|(\d+[a-z]{0,3}(?:\^\d+)?)\.|\((\d+[a-z]{0,3}(?:\^\d+)?)\)|(\d+[a-z]{0,3}(?:\^\d+)?)\)|([a-z])\)|([-–]))\s*(.*)$",
    re.S)


def etykietuj(elem: tuple) -> tuple:
    """(None, None, 'Art. 3. Tekst') -> ('art', '3', 'Tekst'); bez etykiety w tekscie: bez zmian."""
    rod, et, t = elem
    if rod is not None:
        return elem
    m = LAB_TEKST.match(t)
    if not m:
        return elem
    g = m.groups()
    for i, r in enumerate(("art", "ust", "ust", "ust", "pkt", "lit", "tir")):
        if g[i]:
            return (r, g[i] if r != "tir" else None, g[7])
    return elem


def pozycje_cytatow(wezel):
    """Pozycje cytatu bez przypisow dolnych doklejonych przez OCR/ELI."""
    out = []
    for c in wezel["cytaty"]:
        for typ, v in c:
            if typ == "tekst":
                v = bez_przypisow(v)
                if not v:
                    continue
            out.append((typ, v))
    return out


SLOWO = re.compile(r"[\wąćęłńóśźż]+")


def _koniec_slow(reszta: str, n: int) -> int:
    """Pozycja konca n-tego slowa od poczatku `reszta`."""
    ms = list(SLOWO.finditer(reszta))
    return ms[n - 1].end() if len(ms) >= n else 0


def _zgodny_poczatek_tytulu(reszta: str, slowa: list[str]) -> int:
    """Nowela cytuje dawny tytul ustawy (data ta sama, nazwa pozniej zmieniona): cytowany tytul to poczatek
    dzisiejszego (>= 2 slowa), dzisiejszy rozszerza go spojnikiem albo "im." ("i ...", "oraz ...") i zaraz po cytowanym idzie adres publikacyjny
    "(Dz. U. ...)". Dopisek rzeczownikowy ("Kodeks karny" vs "Kodeks karny wykonawczy" to dwie ustawy z ta sama data) nie jest zmiana nazwy.
    Inny tytul z ta sama data nie konczy sie adresem po wspolnym prefiksie; wyjatek: tytuly "o zmianie ...", gdzie jeden bywa
    poczatkiem drugiego (np. "o zmianie ustawy - Kodeks cywilny" i "... oraz ustawy - Prawo dewizowe"), wiec tam tolerancji nie ma.
    -> liczba zgodnych slow albo 0."""
    ms = list(SLOWO.finditer(reszta[:600]))
    n = 0
    while n < len(slowa) and n < len(ms) and ms[n].group(0) == slowa[n]:
        n += 1
    if n < 2 or n == len(slowa) or slowa[n] not in ("i", "oraz", "im") or slowa[:2] == ["o", "zmianie"] or slowa[0].startswith("zmieniaj"):
        return 0  # ustawy zmieniajace maja czesto tytul bedacy poczatkiem tytulu innej z ta sama data: bez tolerancji
    if re.match(r"\s*\(\s*dz\.", reszta[ms[n - 1].end():]):
        return n
    return 0


def _przeredagowany_tytul(reszta: str, slowa: list[str]) -> int:
    """Nowela cytuje dawny tytul, ktory pozniej przeredagowano (zmieniony szyk, spojniki, dopisane czlony): ta sama data, cytowany tytul
    tuz przed adresem publikacyjnym "(Dz. U. ...)" dzieli z dzisiejszym te same pierwsze 2 slowa i >= 60% zbioru slow (Jaccard).
    Dwie rozne ustawy z ta sama data maja zwykle rozlaczne tytuly; tytuly "o zmianie ..." / "zmieniajace" bez tolerancji (jak wyzej).
    -> liczba slow cytowanego tytulu albo 0."""
    i = reszta.find("(dz.")
    if not 0 < i <= 260 or slowa[:2] == ["o", "zmianie"] or not slowa or slowa[0].startswith("zmieniaj"):
        return 0
    cyt = re.findall(r"[\wąćęłńóśźż]+", reszta[:i])
    if len(cyt) < 4 or len(slowa) < 4 or cyt[:2] != slowa[:2] or cyt[:2] == ["o", "zmianie"]:
        return 0
    a, b = set(cyt), set(slowa)
    return len(cyt) if len(a & b) / len(a | b) >= 0.6 else 0


# --- naglowek aktu ---
def usun_naglowek(s: str, cel: dict):
    """Usuwa ze szkieletu (male litery) odwolanie do ustawy bazowej; -> (reszta, znaleziono)."""
    d = re.escape(cel["data"])
    m = re.search(r"(?:w\s+|do\s+)?ustaw(?:a|y|ie|ą|ę)\s+z\s+dnia\s+" + d + r"\s*r\.?", s)
    if not m:
        return s, False
    reszta = s[m.end():]
    slowa = re.findall(r"[\wąćęłńóśźż]+", cel["ogon"].lower())[:10]
    skrocony = 0  # liczba slow tytulu cytowanego inaczej niz dzisiejszy (zmiana nazwy ustawy)
    if slowa:
        wystapienia = re.findall(r"[\wąćęłńóśźż]+", reszta[:600])[:len(slowa)]
        if wystapienia != slowa:
            skrocony = _zgodny_poczatek_tytulu(reszta, slowa) or _przeredagowany_tytul(reszta, slowa)
            if not skrocony:
                return s, False
    i = reszta.find("(dz.")
    if 0 <= i <= 260:
        j, g = i, 0
        while j < len(reszta):
            if reszta[j] == "(":
                g += 1
            elif reszta[j] == ")":
                g -= 1
                if g == 0:
                    break
            j += 1
        reszta2 = reszta[j + 1:]
    else:
        t = nrm(cel["ogon"]).lower()
        k = reszta.find(t)
        if skrocony:
            reszta2 = reszta[_koniec_slow(reszta, skrocony):]
        else:
            reszta2 = reszta[k + len(t):] if 0 <= k < 20 else reszta
    return nrm(s[:m.start()] + " " + reszta2.lstrip(" ,:;")).strip(" ,"), True


class Ctx:
    def __init__(self, cel):
        self.cel = cel
        self.ops: list[dict] = []
        self.nierozp: list[dict] = []

    def blad(self, wezel, powod, tekst=""):
        self.nierozp.append({"jednostka": wezel["id"], "powod": powod, "tekst": nrm(tekst or wezel.get("tekst", ""))[:300]})


PODZIAL = re.compile(
    r"[,;]\s*a\s+(?=(?:w|po|przed|wyraz\w*|wyrażeni\w*|liczb\w*|określeni\w*|skrót\w*|nazw\w*)\s)")
PUNKT = {"kropk": ".", "przecin": ",", "średnik": ";"}
QUAL = r"(?:użyt\w+\s+(?:dwukrotnie|trzykrotnie)\s+)?"


def podziel(s: str) -> list[str]:
    return [x for x in PODZIAL.split(s) if x.strip()]


def znak(slowo: str):
    for k, v in PUNKT.items():
        if slowo.startswith(k):
            return v
    return None


def _wyrazy(c, scope, ctx, wezel, typ, a, b):
    sc = sciezki_wiele(c, scope) if c.strip() else [scope]
    if sc is None:
        return "blad", "cel_nieczytelny"
    if not sc or not sc[0]:
        return "blad", "brak_zakresu_zmiany_wyrazow"
    for p in sc:
        op = {"typ": typ, "cel": p, "szukaj": a, "zrodlo": wezel["id"]}
        if typ == "zamien_wyrazy":
            op["zamien"] = b
        ctx.ops.append(op)
    return "ok", None


def sciezki_wiele(c: str, scope: tuple):
    """'art. 5b i art. 5c', 'ust. 1-3', 'w art. 2 pkt 1 i 3' -> lista sciezek; None, gdy nieczytelne."""
    czesci = re.split(r"(?:\s*,\s*|\s+(?:i|oraz)\s+)(?=(?:w\s+)?(?:art\.|ust\.|§|pkt|lit\.|tiret)\s)", c.strip())
    out = []
    for cz in czesci:
        toks, ost = tokeny(cz)
        sc = sciezki(scope, toks) if toks and not ost else None
        if not sc or not sc[0]:
            return None
        out += sc
    return out


def rozbij_cytat(tresc: list[tuple], sc: list[tuple]) -> list[tuple]:
    """Cytat kilku artykulow/paragrafow bywa jednym wierszem ("Art. 631. ... Art. 632. ..."): tniemy po oczekiwanych etykietach."""
    rod = sc[0][-1][0]
    if len(sc) < 2 or rod not in ("art", "ust") or any(p[-1][0] != rod for p in sc):
        return tresc
    out = []
    for e in tresc:
        if e[0] is not None:
            out.append(e)
            continue
        wz = (r"Art\.\s*" if sc[0][-1][0] == "art" else r"§\s*") + r"(?:" + "|".join(re.escape(p[-1][1]) for p in sc) + r")\s?\."
        pos = [m.start() for m in re.finditer(r"(?:(?<=\s)|^)" + wz, e[2])]
        if len(pos) < 2 or pos[0] != 0:
            out.append(e)
            continue
        out += [(None, None, e[2][a:b].strip()) for a, b in zip(pos, pos[1:] + [len(e[2])])]
    return out


def grupy(elems: list[tuple], rodzaj: str):
    """Elementy cytatu -> grupy zaczynajace sie od elementu danego rodzaju (jedna grupa = jedna jednostka z potomkami)."""
    out = []
    for e in elems:
        if e[0] == rodzaj:
            out.append([e])
        elif out:
            out[-1].append(e)
        else:
            return None
    return out


def zlacz(a: str, b: str) -> str:
    return a + ("" if re.match(r"^[,;.:)]", b) else " ") + b


WPROWADZENIE = re.compile(r"\s*(?:\bwe?\s+)?\bwprowadzeni\w+\s+do\s+wyliczenia\b")


def przetworz_segment(seg: str, qs, scope, wezel, ctx: Ctx):
    """Polecenie dotyczace wprowadzenia do wyliczenia (tekst jednostki przed podpunktami) albo zwykle polecenie."""
    s0 = nrm(seg).rstrip(",;.:").strip()
    s0 = re.sub(r"\bw\s+zdaniu\s+wstępnym\b", "we wprowadzeniu do wyliczenia", s0)  # zdanie wstępne = wprowadzenie do wyliczenia
    s0 = re.sub(r"\bzdani\w+\s+wstępn\w+", "wprowadzenie do wyliczenia", s0)
    s0 = re.sub(r"^(?:oraz|a|i)\s+", "", s0)
    s0 = re.sub(r"^[-–]\s+", "", s0)
    if s0 and KWALIF.search(s0):  # kilka miejsc z kwalifikatorami: przed obsluga pojedynczego wprowadzenia/zdania
        w = _wielomiejscowe(bez_odmiany(s0), qs, scope, wezel, ctx)
        if w:
            return w
    if not WPROWADZENIE.search(s0):
        return _segment(seg, qs, scope, wezel, ctx)
    s2 = nrm(WPROWADZENIE.sub(" ", s0, count=1))
    m = re.match(r"^(?P<c>.*?)\s*otrzymuj\w+\s+brzmienie(?:\s+następując\w+)?$", s2)
    if m:
        if m["c"].strip():
            toks, ost = tokeny(m["c"])
            sc = sciezki(scope, toks) if toks and not ost else None
        else:
            sc = [scope]
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        elems = splaszcz(pozycje_cytatow(wezel))
        if len(elems) != 1:
            return "blad", "brak_cytatu" if not elems else "konstrukcja_nieobslugiwana"
        rod, _, tekst = etykietuj(elems[0])
        ctx.ops.append({"typ": "zastap_wprowadzenie", "cel": sc[0], "tekst": tekst, "zrodlo": wezel["id"]})
        return "ok", None
    n0 = len(ctx.ops)
    st, v = _segment(s2, qs, scope, wezel, ctx)
    if st == "ok" and all(o["typ"] in ("zamien_wyrazy", "skresl_wyrazy") for o in ctx.ops[n0:]):
        for o in ctx.ops[n0:]:
            o["wiersz"] = "pierwszy"
        return st, v
    del ctx.ops[n0:]
    return "blad", "konstrukcja_nieobslugiwana"


NUM_ZD = {"pierwsz": 1, "drug": 2, "trzec": 3, "czwart": 4, "piąt": 5}


def _nr_zdania(x: str):
    return next((v for k, v in NUM_ZD.items() if x.startswith(k)), None)


def _zdanie(s: str, qs, scope, wezel, ctx: Ctx):
    """Polecenia na poziomie zdania jednostki; -> wynik _segment albo None, gdy to nie jest polecenie o zdaniu."""
    m = re.match(r"^(?P<c>.*?)\s*zdani\w+\s+(?P<n>pierwsz\w*|drug\w*|trzec\w*|czwart\w*)\s+"
                 r"(?P<a>otrzymuje\s+brzmienie(?:\s+następując\w+)?|uchyla\s+się|skreśla\s+się)$", s)
    m2 = re.match(r"^(?P<c>.*?)\s*dodaje\s+się\s+zdani\w+\s+(?P<n>drug\w*|trzec\w*|czwart\w*|piąt\w*)(?:\s+w\s+brzmieniu)?$", s)
    m3 = re.match(r"^(?P<c>.*?)\s*w\s+zdaniu\s+(?P<n>pierwsz\w*|drug\w*|trzec\w*)\s+" + WYR + r"\s+Q(?P<a>\d+)\s+zastępuj\w+\s+się\s+(?:" + WYR + r"\s+)?Q(?P<b>\d+)$", s)
    m4 = re.match(r"^(?P<c>.*?)\s*(?P<a>uchyla\s+się|skreśla\s+się)\s+zdani\w+\s+(?P<n>pierwsz\w*|drug\w*|trzec\w*|czwart\w*)$", s)
    m = m or m4
    mm = m or m2 or m3
    if not mm:
        return None
    toks, ost = tokeny(mm["c"]) if mm["c"].strip() else ([], "")
    sc = sciezki(scope, toks) if not ost else None
    if not sc or len(sc) != 1 or not sc[0]:
        return "blad", "cel_nieczytelny"
    nr = _nr_zdania(mm["n"])
    if nr is None:
        return None
    if m3:
        ctx.ops.append({"typ": "zdanie_wyrazy", "cel": sc[0], "nr": nr, "szukaj": qs[int(m3["a"])], "zamien": qs[int(m3["b"])],
                        "zrodlo": wezel["id"]})
        return "ok", None
    if m2 or (m and m["a"].startswith("otrzymuje")):
        elems = splaszcz(pozycje_cytatow(wezel))
        if len(elems) != 1 or elems[0][0] is not None or wezel["dzieci"]:
            return "blad", "brak_cytatu" if not elems else "konstrukcja_nieobslugiwana"
        ctx.ops.append({"typ": "zdanie_dodaj" if m2 else "zdanie_zastap", "cel": sc[0], "nr": nr, "tekst": elems[0][2],
                        "zrodlo": wezel["id"]})
        return "ok", None
    ctx.ops.append({"typ": "zdanie_skresl", "cel": sc[0], "nr": nr, "zrodlo": wezel["id"]})
    return "ok", None


KWALIF = re.compile(r"\s*\b(?:(?P<wpr>we?\s+wprowadzeniu\s+do\s+wyliczenia)|w\s+zdaniu\s+(?P<zd>pierwsz\w*|drug\w*|trzec\w*|czwart\w*))\b")
PODZIAL_MIEJSC = re.compile(r"\s*(?:,|\boraz\b|\bi\b)\s*(?=w\s+(?:art\.|ust\.|§|pkt|lit\.|tiret)\s)")
GLOBALNIE = re.compile(r"^(?:w\s+całej\s+ustawie|w\s+ustawie|w\s+całym\s+akcie)\s*,?\s*(?P<r>.*)$")


def _zamiana_wyrazow(r: str, qs):
    """'wyrazy "a" zastępuje się wyrazami "b"' / 'skreśla się wyrazy "a"' / 'wyrazy "a" skreśla się' -> (typ, szukaj, zamien) albo None."""
    m = re.match(r"^" + QUAL + WYR + r"\s+Q(?P<a>\d+)\s+zastępuj\w+\s+się\s+(?:odpowiednio\s+)?(?:" + WYR + r"\s+)?Q(?P<b>\d+)$", r)
    if m:
        return "zamien_wyrazy", qs[int(m["a"])], qs[int(m["b"])]
    m = re.match(r"^(?:skreśla\s+się\s+" + WYR + r"\s+Q(?P<a>\d+)|" + WYR + r"\s+Q(?P<a2>\d+)\s+skreśla\s+się)$", r)
    if m:
        return "skresl_wyrazy", qs[int(m["a"] or m["a2"])], None
    return None


def _wielomiejscowe(s: str, qs, scope, wezel, ctx: Ctx):
    """Zamiana/skreslenie wyrazow (a) w calej ustawie ("w ustawie ... wyrazy X zastepuje sie wyrazami Y"; cel pusty = caly tekst)
    albo (b) w wielu miejscach z kwalifikatorami "we wprowadzeniu do wyliczenia" / "w zdaniu drugim": kazde miejsce osobno.
    -> wynik _segment albo None, gdy to nie ta konstrukcja."""
    g = re.sub(r"\buży\w+\s+w\s+tych\s+samych\s+(?:przypadk\w+|liczb\w+)(?:\s+i\s+(?:tej\s+samej\s+)?(?:przypadk\w+|liczb\w+))?", " ", s)
    g = nrm(re.sub(r"\bużyt\w+\s+", "", g))
    g = re.sub(r"^(skreśla\s+się)\s+(w\s+(?:całej\s+)?ustawie)\b", r"\2 \1", g)
    mg = GLOBALNIE.match(g)
    if mg:
        z = _zamiana_wyrazow(re.sub(r"^,\s*", "", mg["r"]), qs)
        if z:
            op = {"typ": z[0], "cel": (), "szukaj": z[1], "zrodlo": wezel["id"]}
            if z[0] == "zamien_wyrazy":
                op["zamien"] = z[2]
            ctx.ops.append(op)
            return "ok", None
    if not KWALIF.search(s):
        return None
    m = re.match(r"^(?P<l>.+?)\s+(?P<z>" + QUAL + WYR + r"\s+Q\d+\s+zastępuj\w+\s+się\s+(?:" + WYR + r"\s+)?Q\d+|"
                 r"skreśla\s+się\s+" + WYR + r"\s+Q\d+|" + WYR + r"\s+Q\d+\s+skreśla\s+się)$", s)
    z = _zamiana_wyrazow(re.sub(r"^" + QUAL, "", m["z"]), qs) if m else None
    if not z:
        return None
    ops, prev = [], None
    kawalki = PODZIAL_MIEJSC.split(m["l"])
    if len(kawalki) < 2:
        return None  # jedno miejsce: obsluga istniejaca (wprowadzenie / zdanie)
    for piece in kawalki:
        mk = KWALIF.search(piece)
        czyste = nrm(KWALIF.sub(" ", piece)).strip(" ,")
        toks, ost = tokeny(czyste)
        if not toks or ost:
            return "blad", "konstrukcja_nieobslugiwana"
        r0 = RANGA[toks[0][1]]
        base = scope if prev is None or toks[0][1] == "art" else tuple(e for e in prev if RANGA[e[0]] < r0)
        sc = sciezki(base, toks)
        if not sc or any(not p for p in sc):
            return "blad", "cel_nieczytelny"
        prev = sc[-1]
        for p in sc:
            op = {"typ": z[0], "cel": p, "szukaj": z[1], "zrodlo": wezel["id"]}
            if z[0] == "zamien_wyrazy":
                op["zamien"] = z[2]
            if mk and mk["zd"]:
                nr = _nr_zdania(mk["zd"])
                if nr is None:
                    return "blad", "konstrukcja_nieobslugiwana"
                op = {"typ": "zdanie_wyrazy", "cel": p, "nr": nr, "szukaj": z[1], "zamien": z[2] if z[2] is not None else "", "zrodlo": wezel["id"]}
            elif mk:
                op["wiersz"] = "pierwszy"
            ops.append(op)
    ctx.ops.extend(ops)
    return "ok", None


STRUKT = r"(?:rozdział|dział|oddział|tytuł|księga|część)"
STRUKT_DOP = r"(?:rozdziale|dziale|oddziale|tytule|księdze|części)"
STRUKT_DOP2 = r"(?:rozdziału|działu|oddziału|księgi|części)"
NAZWA_RANGI = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir"}


def _strukturalne(s: str, qs, scope, wezel, ctx: Ctx):
    """Rozdzialy, dzialy, tytuly: tekst bazowy (jednostki.Tekst) nie ma naglowkow strukturalnych, wiec
    - "tytul rozdzialu N otrzymuje brzmienie" nie zmienia jednostek (op zmiana_naglowka, bez skutku w tekscie),
    - "po rozdziale X dodaje sie rozdzial Xa w brzmieniu" wstawia jego artykuly wg numerow (jak "dodaje sie art. 17a"),
    - "po art. 2a skresla sie wyrazy "Rozdzial 2 ..." i dodaje sie art. 2b" skresla tylko naglowek (bez skutku), reszta jak zwykle.
    -> None, gdy to nie jest taka konstrukcja."""
    if re.match(r"^(?:tytuł|nazwa)\s+" + STRUKT_DOP2 + r"\s+\S+\s+otrzymuje\s+brzmienie:?(?:\s+(?:następując\w+|Q\d+))?$", s):
        ctx.ops.append({"typ": "zmiana_naglowka", "cel": (), "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<pre>(?:po|przed)\s+art\.\s*\S+)\s+skreśla\s+się\s+wyraz\w*\s+Q(?P<q>\d+)\s+(?:oraz|i)\s+(?P<r>dodaje\s+się\s+.*)$", s)
    if m and re.match(r"[„\"“]?\s*(?:rozdział|dział|oddział|tytuł|księga|część)", qs[int(m["q"])], re.I):
        ctx.ops.append({"typ": "zmiana_naglowka", "cel": (), "zrodlo": wezel["id"]})
        return _segment(m["pre"] + " " + m["r"], qs, scope, wezel, ctx)
    if re.match(r"^(?:(?:po|przed)\s+(?:" + STRUKT_DOP + r"\s+\S+|art\.\s*\S+)\s+)?dodaje\s+się\s+(?:nowy\s+|nowa\s+|nowe\s+)?"
                + STRUKT + r"\s+\S+\s+(?:w|o)\s+brzmieniu(?:\s+następując\w+)?$", s):
        elems = [etykietuj(e) for e in splaszcz(pozycje_cytatow(wezel)) if e[0] is not None or e[2].strip()]
        if not elems:
            return "blad", "brak_cytatu"
        if elems[0][0] != "art" or any(e[0] is None for e in elems):
            return "blad", "konstrukcja_nieobslugiwana"
        ctx.ops.append({"typ": "dodaj_po", "cel": (), "tryb": "sort", "nowe": "art", "etykiety": [elems[0][1]], "tresc": elems,
                        "zrodlo": wezel["id"]})
        return "ok", None
    return None


ODMIANA = re.compile(r"\s+w\s+różn\w+\s+(?:przypadk\w+|liczb\w+)(?:\s+i\s+(?:różn\w+\s+)?(?:przypadk\w+|liczb\w+))?"
                     r"|\bużyt\w+\s+w\s+odpowiedni\w+\s+(?:przypadk\w+|liczb\w+)(?:\s+i\s+(?:liczb\w+|przypadk\w+))?\s+"
                     r"|\bużyt\w+(?=\s+w\s+(?:art\.|ust\.|§|pkt|lit\.|tiret|różn\w+)|\s+(?:art\.|ust\.|§|pkt|lit\.|tiret)\s)")


def bez_odmiany(s: str) -> str:
    """"użyte w art. 3 w ust. 2 ... w różnych przypadkach wyrazy "A" zastępuje się użytymi w odpowiednich przypadkach wyrazami "B"":
    kwalifikatory odmiany i słowo "użyte" nie zmieniają zakresu; zamieniamy dokładnie podany ciąg (inne formy zostają, aplikator
    zgłosi brak, gdy cel nie ma dokładnej formy)."""
    s = ODMIANA.sub(" ", s)
    s = re.sub(r"\bwbrzmieniu\b", "w brzmieniu", s)  # sklejone/brakujace "w" w ELI: "dodaje się art. 8a-8e wbrzmieniu", "art. 34b brzmieniu"
    s = re.sub(r"(?<!\bw)(?<!\bo)\s+brzmieniu\b(?!\s+następując)", " w brzmieniu", s)
    if "lit." in s:  # "uchyla się lit. a) i b)": etykiety liter z nawiasem
        s = re.sub(r"(?<![\w(])([a-z])\)(?=[\s,;.]|$)", r"\1", s)
    return nrm(re.sub(r"(?<=\bpkt )(\d+[a-z]?)\)(?=[\s,;.]|$)", r"\1", s))


DOPUSZCZA_ODMIANE = re.compile(r"\bw\s+(?:różn|odpowiedni)\w+\s+(?:przypadk|liczb)\w+")


def _segment(seg: str, qs, scope, wezel, ctx: Ctx):
    """-> ("scope", nowy_scope) | ("ok", None) | ("blad", powod). Polecenie wprost dopuszczajace odmiane znakuje operacje
    na wyrazach `odmiana` (aplikator dopasuje wtedy po lematach, gdy dokladna forma zawiedzie)."""
    n0 = len(ctx.ops)
    wynik = _segment_podst(seg, qs, scope, wezel, ctx)
    if DOPUSZCZA_ODMIANE.search(seg):
        for op in ctx.ops[n0:]:
            if op["typ"] in ("zamien_wyrazy", "skresl_wyrazy"):
                op["odmiana"] = True
    return wynik


def _segment_podst(seg: str, qs, scope, wezel, ctx: Ctx):
    s = seg.strip().rstrip(",;.:").strip()
    s = re.sub(r"^(?:oraz|a|i)\s+", "", s)
    s = re.sub(r"^[-–]\s+", "", s)  # tiret otwierajacy polecenie podpunktu
    if not s:
        return "scope", scope
    s = bez_odmiany(s)
    s = re.sub(r"^(?:w\s+(?:dziale|rozdziale|oddziale|tytule|księdze|części)\s+\S+\s+)+(?=(?:po|przed)\s+art\.|dodaje\s+się\s+art\.|art\.)", "", s)
    w = _wielomiejscowe(s, qs, scope, wezel, ctx)
    if w:
        return w
    w = _zdanie(s, qs, scope, wezel, ctx)
    if w:
        return w
    w = _strukturalne(s, qs, scope, wezel, ctx)
    if w:
        return w
    if NIEOBSL.search(s) and not s.startswith("uchyla"):
        return "blad", "konstrukcja_nieobslugiwana"
    m = re.match(r"^(?P<c>.*?)\s*otrzymuj\w+\s+brzmienie(?:\s+następując\w+)?$", s)
    if m:
        sc = sciezki_wiele(m["c"], scope)
        if not sc:
            return "blad", "cel_nieczytelny"
        tresc = splaszcz(pozycje_cytatow(wezel))
        if not tresc:
            return "blad", "brak_cytatu"
        if len(sc) == 1:
            tresc = [etykietuj(e) for e in tresc]
            ctx.ops.append({"typ": "zastap_jednostke", "cel": sc[0], "tresc": tresc, "zrodlo": wezel["id"]})
            return "ok", None
        tresc = [etykietuj(e) for e in rozbij_cytat(tresc, sc)]
        gr = grupy(tresc, sc[0][-1][0])
        if not gr or len(gr) != len(sc):
            return "blad", "wiele_celow_niezgodne_z_cytatem"
        for p, g in zip(sc, gr):
            ctx.ops.append({"typ": "zastap_jednostke", "cel": p, "tresc": g, "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*otrzymuj\w+\s+brzmienie:?\s+Q(?P<q>\d+)$", s)
    if m:
        toks, ost = tokeny(m["c"])
        sc = sciezki(scope, toks) if toks and not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "zastap_jednostke", "cel": sc[0], "tresc": [etykietuj((None, None, qs[int(m["q"])]))],
                        "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+)?skreśla\s+się\s+(?P<z>przecin\w+|średnik\w*|kropk\w+)"
                 r"(?:\s+(?:i|oraz)\s+(?P<reszta>(?:uchyla|skreśla)\s+się\s+.*|wyraz\w*\s+Q(?P<q>\d+)))?$", s)
    if m:  # "w pkt 4 w lit. d skreśla się przecinek i uchyla się lit. e" / "... przecinek i wyrazy „X”"
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        if m["q"] is not None:
            ctx.ops.append({"typ": "skresl_wyrazy", "cel": sc[0], "szukaj": znak(m["z"]) + " " + qs[int(m["q"])], "zrodlo": wezel["id"]})
            return "ok", None
        ctx.ops.append({"typ": "interpunkcja", "cel": sc[0], "z": znak(m["z"]), "do": "", "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(m["reszta"], qs, _scope_rodzenstwa(sc[0], m["reszta"]), wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<c1>.*?)\s*(?P<k>uchyla|skreśla)\s+się(?:\s+(?P<c2>.+))?$", s)
    if m and not re.search(r"wyraz|Q\d|zastępuj", s):
        c1, c2 = m["c1"].strip(), (m["c2"] or "").strip()
        if c1 and c2:  # "w art. 79 uchyla się ust. 1": c1 ustawia zakres, c2 jest celem
            toks, ost = tokeny(c1)
            sc0 = sciezki(scope, toks) if toks and not ost else None
            if not sc0 or len(sc0) != 1 or not sc0[0]:
                return "blad", "cel_nieczytelny"
            sc = sciezki_wiele(c2, sc0[0])
        else:
            sc = sciezki_wiele(c1 or c2, scope) if (c1 or c2) else None
        if not sc:
            return "blad", "cel_nieczytelny"
        typ = "uchyl" if m["k"] == "uchyla" else "usun"
        for p in sc:
            ctx.ops.append({"typ": typ, "cel": p, "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*dotychczasow\w+\s+treść(?P<c2>(?:\s+(?:art\.|ust\.|§|pkt|lit\.)\s*\w+)*)\s+(?:otrzymuje\s+oznaczenie|oznacza\s+się\s+jako)\s+"
                 r"(?P<n>(?:ust\.|pkt|§)\s*\w+)(?:\s*,?\s*(?:oraz|i)\s+(?P<reszta>\S.*))?$", s)
    if m:
        cc = (m["c"] + " " + m["c2"]).strip()
        toks, ost = tokeny(cc) if cc else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        nowe, o2 = tokeny(m["n"])
        if not sc or len(sc) != 1 or not sc[0] or o2 or len(nowe) != 1 or len(nowe[0][2]) != 1:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "oznacz_tresc", "cel": sc[0], "nowe": nowe[0][1], "etykieta": nowe[0][2][0],
                        "zrodlo": wezel["id"]})
        if m["reszta"]:
            nowa = sc[0] + ((nowe[0][1], nowe[0][2][0]),)
            r = m["reszta"]
            mt = re.match(r"^w\s+(?:ustępie|punkcie|paragrafie)\s+tym\s+(?P<r>\S.*)$", r)
            if mt:
                sc_r, r = nowa, mt["r"]
            else:
                mu = re.match(r"^(?:(?:po|przed|w)\s+)?(?:dodaje(?:\s+się)?\s+)?(?:nowy\s+|nowe\s+)?(art\.|ust\.|§|pkt|lit\.|tiret)", r)
                # po oznaczeniu tresci jako ust. 1 jednostki nizszej rangi (pkt, lit.) leza juz w tym ustepie
                sc_r = nowa if mu and RANGA[NAZWA_RANGI[mu[1]]] > RANGA[nowe[0][1]] else sc[0]
            return przetworz_segment(r, qs, sc_r, wezel, ctx)
        return "ok", None
    s = re.sub(r"\bpo\s+((?:art\.|ust\.|§|pkt|lit\.|tiret)\s*\S+)(?=\s+(?:na\s+końcu\s+)?(?:kropk\w+|przecin\w+|średnik\w*)\s+zastępuj)", r"w \1", s)
    m = re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+)?(?P<z>kropk\w+|przecin\w+|średnik\w*)\s+(?:na\s+końcu\s+)?zastępuj\w+\s+się\s+"
                 r"(?P<do>kropk\w+|przecin\w+|średnik\w*)(?:\s+(?:oraz|i)\s+(?P<reszta>(?:dodaje(?:\s+się)?|uchyla\s+się|skreśla\s+się)\s+.*))?$", s)
    if m and "po wyraz" not in s:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "interpunkcja", "cel": sc[0], "z": znak(m["z"]), "do": znak(m["do"]), "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(_z_czasownikiem(m["reszta"]), qs, _scope_rodzenstwa(sc[0], m["reszta"]), wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+)?dodaje\s+się\s+(?P<p>średnik\w*|przecin\w+|kropk\w+)(?:\s+(?:oraz|i)\s+(?P<reszta>(?:dodaje(?:\s+się)?\s+)?(?:art\.|ust\.|§|pkt|lit\.|tiret)\s.*))?$", s)
    if m:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "interpunkcja", "cel": sc[0], "z": None, "do": znak(m["p"]), "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(_z_czasownikiem(m["reszta"]), qs, _scope_rodzenstwa(sc[0], m["reszta"]), wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<pre>.*?)\s*dodaje(?:\s+się)?\s+(?:nowy\s+|nowe\s+|nową\s+)?"
                 r"(?P<n>(?:art\.|ust\.|§|pkt|lit\.|tiret)\s*[^Q]*?)(?:\s+(?:w|o)\s+brzmieniu(?:\s+następując\w+)?)?$", s)
    if m:
        nowe, ost = tokeny(m["n"])
        if nowe and len({t[1] for t in nowe}) == 1:  # "art. 2a i art. 2b"
            nowe = [(nowe[0][0], nowe[0][1], [l for t in nowe for l in t[2]])]
        if ost or len(nowe) != 1:
            return "blad", "nowy_cel_nieczytelny"
        _, nazwa, labs = nowe[0]
        pre = m["pre"].strip()
        mp = re.match(r"^(?P<w>.*?)(?:^|\s)po\s+(?P<c>(?:art|ust|§|pkt|lit|tiret).*)$", pre)
        if mp:
            toks, o1 = tokeny(mp["w"]) if mp["w"].strip() else ([], "")
            sc0 = sciezki(scope, toks) if not o1 else None
            toks2, o2 = tokeny(mp["c"])
            sc = sciezki(sc0[0], toks2) if sc0 and toks2 and not o2 else None
            tryb = "po"
        else:
            toks, o1 = tokeny(pre) if pre else ([], "")
            sc = sciezki(scope, toks) if not o1 else None
            tryb = "koniec"
        if sc and len(sc) == 1 and not sc[0] and tryb == "koniec" and nazwa == "art" and not pre:
            tryb = "sort"  # "dodaje się art. 17a": miejsce wynika z kolejnosci numerow artykulow
        elif not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        elems = [etykietuj(e) for e in splaszcz(pozycje_cytatow(wezel))]
        if not elems:
            return "blad", "brak_cytatu"
        ctx.ops.append({"typ": "dodaj_po", "cel": sc[0], "tryb": tryb, "nowe": nazwa, "etykiety": labs, "tresc": elems,
                        "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*" + QUAL + WYR + r"\s+Q(?P<a>\d+)\s+zastępuj\w+\s+się\s+(?:" + WYR + r"\s+)?Q(?P<b>\d+)$", s)
    if m:
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", qs[int(m["a"])], qs[int(m["b"])])
    m = re.match(r"^(?P<c>.*?)\s*po\s+" + WYR + r"\s+Q(?P<a>\d+)\s+skreśla\s+się\s+" + WYR + r"\s+Q(?P<b>\d+)$", s)
    if m:  # "po wyrazie "a" skreśla się wyrazy "b"": ciag "a b" -> "a"
        a, b = qs[int(m["a"])], qs[int(m["b"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", zlacz(a, b), a)
    m = re.match(r"^(?P<c>.*?)\s*(?:" + QUAL + WYR + r"\s+Q(?P<a>\d+)\s+skreśla\s+się|skreśla\s+się\s+" + WYR + r"\s+Q(?P<a2>\d+))$", s)
    if m:
        return _wyrazy(m["c"], scope, ctx, wezel, "skresl_wyrazy", qs[int(m["a"] or m["a2"])], None)
    m = re.match(r"^(?P<c>.*?)\s*po\s+" + WYR + r"\s+Q(?P<a>\d+)\s+dodaje\s+się\s+przecin\w+\s+(?:oraz|i)\s+(?:dodaje\s+się\s+)?" + WYR + r"\s+Q(?P<b>\d+)$", s)
    if m:  # "po wyrazach "art. 64" dodaje się przecinek oraz wyrazy "art. 64a"": "art. 64" -> "art. 64, art. 64a"
        a, b = qs[int(m["a"])], qs[int(m["b"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", a, a + ", " + b)
    m = re.match(r"^(?P<c>.*?)\s*(?P<k>po|przed)\s+" + WYR + r"\s+Q(?P<a>\d+)\s+dodaje\s+się\s+" + WYR + r"\s+Q(?P<b>\d+)$", s)
    if m:
        a, b = qs[int(m["a"])], qs[int(m["b"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", a, zlacz(a, b) if m["k"] == "po" else zlacz(b, a))
    toks, ost = tokeny(s)
    if toks and not ost:
        sc = sciezki(scope, toks)
        if sc and len(sc) == 1:
            return "scope", sc[0]
    return "blad", "polecenie_nierozpoznane"


def _z_czasownikiem(reszta: str) -> str:
    """"pkt 5 w brzmieniu" (po "przecinek i") -> "dodaje się pkt 5 w brzmieniu"."""
    return reszta if re.match(r"(?:dodaje|uchyla|skreśla)", reszta) else "dodaje się " + reszta


def _scope_rodzenstwa(cel: tuple, reszta: str) -> tuple:
    """'dodaje się pkt 4' po zmianie interpunkcji w pkt 3: nowa jednostka tego samego rzedu trafia do rodzica."""
    m = re.search(r"(?:dodaje(?:\s+się)?|uchyla\s+się|skreśla\s+się)\s+(?:nowy\s+|nowe\s+|nową\s+)?(art\.|ust\.|§|pkt|lit\.|tiret)", reszta)
    nazwa = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir"}.get(m[1]) if m else None
    if nazwa and cel and RANGA[nazwa] <= RANGA[cel[-1][0]]:
        return cel[:-1]
    return cel


def przetworz_szkielet(wezel, low: str, qs, scope, ctx: Ctx, naglowek: bool = False):
    biez = scope
    ostatni_scope = None
    if not low.strip():  # sam przypis dolny ("Zmiany tekstu jednolitego ... ogloszone w Dz. U."): nie jest poleceniem
        return
    for seg in podziel(low):
        n0 = len(ctx.ops)
        st, v = przetworz_segment(seg, qs, biez, wezel, ctx)
        if st == "blad":
            ctx.blad(wezel, v, wezel["tekst"])
            return
        ostatni_scope = v if st == "scope" else None
        if st == "scope":
            biez = v
        elif len(ctx.ops) > n0:
            biez = ctx.ops[-1]["cel"]
    if wezel["dzieci"]:
        if ostatni_scope is None and not naglowek:
            ctx.blad(wezel, "dzieci_przy_poleceniu", wezel["tekst"])
            return
        for d in wezel["dzieci"]:
            przetworz(d, ostatni_scope if ostatni_scope is not None else scope, ctx)


def przetworz(wezel, scope, ctx: Ctx):
    szk, qs = szkielet(wezel["tekst"])
    przetworz_szkielet(wezel, male(szk), qs, scope, ctx)


NAGLOWEK_ZMIAN = re.compile(r"(?:wprowadza\s+się\s+(?:następując\w+\s+zmian\w*|zmian\w+\s+następując\w+)|zmienia\s+się\s+następująco"
                            r"|w\s+następującym\s+zakresie)")
CZASOWNIK = re.compile(r"otrzymuj|dodaje\s+się|uchyla\s+się|zastępuj|skreśla\s+się|wprowadza\s+się|oznacza\s+się|oznaczenie")


def znajdz_bloki(wezly: list[dict], cel: dict, ctx: Ctx) -> None:
    def idz(w):
        szk, qs = szkielet(w["tekst"])
        low = male(szk)
        reszta, znal = usun_naglowek(low, cel)
        if znal:
            r = reszta.strip(" ,:;")
            r2 = re.sub(r"^w\s+", "", r)
            if r == "" or NAGLOWEK_ZMIAN.fullmatch(r2):
                if not w["dzieci"]:
                    ctx.blad(w, "naglowek_bez_polecen", w["tekst"])
                for d in w["dzieci"]:
                    przetworz(d, (), ctx)
                return
            mz = re.match(r"^(?P<z>.+?)\s+wprowadza\s+się\s+następując\w+\s+zmian\w*$", r)
            if mz and w["dzieci"]:  # "W ustawie ... w art. 12 wprowadza się następujące zmiany:"
                toks, ost = tokeny(mz["z"])
                sc = sciezki((), toks) if toks and not ost else None
                if sc and len(sc) == 1 and sc[0]:
                    for d in w["dzieci"]:
                        przetworz(d, sc[0], ctx)
                    return
            if w["dzieci"] and not CZASOWNIK.search(r):  # "W ustawie z dnia ... w art. 4a:" - sam zakres, polecenia w podpunktach
                toks, ost = tokeny(r)
                if toks and not ost:
                    przetworz_szkielet(w, r, qs, (), ctx, naglowek=True)
                    return
            if CZASOWNIK.search(r) and not re.match(r"^(?:do czasu|upoważnia|minister|rada ministrów)", r):
                przetworz_szkielet(w, r, qs, (), ctx, naglowek=True)
                return
            # wzmianka o ustawie bez polecenia zmiany (przepis przejsciowy, upowaznienie do t.j. itp.): nie jest zmiana
        for d in w["dzieci"]:
            idz(d)
    for w in wezly:
        idz(w)


def wyciagnij(wezly: list[dict], cel: dict):
    """cel = {data: '29 stycznia 2004', ogon: 'o Inspekcji Weterynaryjnej'} -> (ops, nierozpoznane)."""
    ctx = Ctx(cel)
    znajdz_bloki(wezly, cel, ctx)
    return ctx.ops, ctx.nierozp


def cel_z_tytulu(tytul: str):
    m = re.search(r"z\s+dnia\s+(\d{1,2}\s+(?:" + MIESIACE + r")\s+\d{4})\s*r\.?\s*(.*)$", nrm(tytul), re.I)
    if not m:
        return None
    return {"data": m[1].lower(), "ogon": m[2].strip(" " + chr(0x2013) + "-")}
