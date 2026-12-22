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

import struktura

MIESIACE = "stycznia|lutego|marca|kwietnia|maja|czerwca|lipca|sierpnia|września|października|listopada|grudnia"
RANGA = {"art": 0, "ust": 1, "pkt": 2, "lit": 3, "tir": 4}
RODZAJ_ELI = {"arti": "art", "para": "ust", "pass": "ust", "pint": "pkt", "lett": "lit", "tire": "tir"}
PORZ = {"pierwsz": "1", "drug": "2", "trzec": "3", "czwart": "4", "piąt": "5", "szóst": "6", "siódm": "7",
        "ósm": "8", "dziewiąt": "9", "dziesiąt": "10"}
WYR = r"(?:powołani\w*|kwot\w*|wyraz\w*|wyrażeni\w*|liczb\w*|określeni\w*|skrót\w*|nazw\w*|cyfr\w*|oznaczeni\w*|symbol\w*)"
# etykieta litery ("a", "zd", "ba"); nie spojnik ani przyimek zaczynajacy dalszy ciag polecenia ("lit. a i w pkt 2", "lit. b na koncu")
LIT = (r"(?!(?:do|po|we|od|ze|art|ust|pkt|lit|nr)\b|na\s+(?:końcu|początku)|w\s+(?:art\.|ust\.|§|pkt|lit\.|tiret|brzm|zdan|częś|różn|obu|każd|tym|tej))[a-z]{1,3}\b")
LAB = r"(?:\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?|" + LIT + r"|(?:pierwsz|drug|trzec|czwart|piąt|szóst|siódm|ósm|dziewiąt|dziesiąt)\w*)"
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


def _cytaty_zewnetrzne(s: str, rep) -> str:
    """„... „X” ...” z cytatem w srodku to jeden cytat. Niezbilansowane cudzyslowy: bez zmian (dziala prosty wzorzec)."""
    gleb, od, zakresy = 0, 0, []
    for i, c in enumerate(s):
        if c == "„":
            od = i if gleb == 0 else od
            gleb += 1
        elif c == "”":
            gleb -= 1
            if gleb < 0:
                return s
            if gleb == 0:
                zakresy.append((od, i + 1))
    if gleb or not any(s.count("„", a, b) > 1 for a, b in zakresy):
        return s
    out, poz = "", 0
    for a, b in zakresy:
        out += s[poz:a] + re.sub(r"^„(.*)”$", rep, s[a:b], flags=re.S)
        poz = b
    return out + s[poz:]


def szkielet(tekst: str):
    """Tekst polecenia -> (szkielet z Q0, Q1... w miejscu cytatow, lista cytatow)."""
    qs: list[str] = []
    tekst = bez_przypisow(tekst)

    def rep(m):
        qs.append(nrm(m.group(1)))
        return f" Q{len(qs) - 1} "
    s = nrm(tekst)
    s = re.sub(r"”\s*„(?=\s*(?:[,;.]|$|(?:zastępuj|skreśla|dodaje)\w*\s))", "””", s)  # zamkniecie cytatu z cytatem w srodku: '„... „X” „ zastepuje sie'
    s = _cytaty_zewnetrzne(s, rep)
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


def _zakres(a: str, b: str) -> list[str] | None:
    """Zakres etykiet, ktorego srodek wynika z samych etykiet: 3a-3d, 44zx-44zz, 6-6b (= 6, 6a, 6b), 36^4-36^9; inaczej None ("3a-5")."""
    ma, mb = (re.fullmatch(r"(\d*)([a-z]*)(?:\^(\d+))?", x) for x in (a, b))
    if not ma or not mb or ma[1] != mb[1]:
        return None
    sa, sb = ma[2], mb[2]
    if ma[3] or mb[3]:
        if sa != sb or not mb[3] or not 0 < int(mb[3]) - int(ma[3] or 0) < 60:
            return None
        return ([a] if not ma[3] else []) + [f"{ma[1]}{sa}^{i}" for i in range(int(ma[3] or 0) + (0 if ma[3] else 1), int(mb[3]) + 1)]
    if sa and len(sa) == len(sb) and sa[:-1] == sb[:-1] and sa[-1] <= sb[-1]:
        return [ma[1] + sa[:-1] + chr(c) for c in range(ord(sa[-1]), ord(sb[-1]) + 1)]
    if len(sb) == len(sa) + 1 and sb.startswith(sa) and (sa or ma[1]):
        return [a] + [ma[1] + sa + chr(c) for c in range(ord("a"), ord(sb[-1]) + 1)]
    return None


LITERA_I = re.compile(r"(^|[,–-]\s*|\b(?:oraz|i)\s+)i(?=\s*(?:$|,|-|–|\boraz\b|\bi\b))")


def rozwin_liste(txt: str) -> list[str]:
    return [x.replace("ı", "i") for x in _rozwin(LITERA_I.sub("\\1ı", txt.strip()))]  # "lit. h, i oraz j": i to litera, nie spojnik


def _rozwin(txt: str) -> list[str]:
    parts = re.split(r"\s*(?:,|\bi\b|\boraz\b)\s*", txt.strip())
    out = []
    for p in parts:
        m = re.fullmatch(r"(\d+)\s*(?:-|–|\bdo\b)\s*(\d+)", p)
        if m and int(m[2]) - int(m[1]) < 60:
            out += [str(i) for i in range(int(m[1]), int(m[2]) + 1)]
        elif re.search(r"(?:-|–|\bdo\b)", p):
            a, b = [q.strip() for q in re.split(r"\s*(?:-|–|\bdo\b)\s*", p, maxsplit=1)]
            z = _zakres(a.replace("ı", "i"), b.replace("ı", "i"))
            out += z if z else [etykieta(a), etykieta(b)]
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
            if n["rodzaj"] not in struktura.RODZAJE or (n["tekst"] and not n["dzieci"]):  # rozdzial wsrod artykulow cytatu: sam naglowek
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
    r"^(?:Art\.\s*(#)\s?\.|§\s*(#)\s?\.|(#)\.|\((#)\)|(#)\)|([a-z]{1,3})\)|([-–]))\s*(.*)$".replace("#", r"\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?"),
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
        self.kontekst: list = []  # rozdzialy/dzialy z polecen nadrzednych ("w dziale III:")
        self.ops: list[dict] = []
        self.nierozp: list[dict] = []

    def blad(self, wezel, powod, tekst=""):
        self.nierozp.append({"jednostka": wezel["id"], "powod": powod, "tekst": nrm(tekst or wezel.get("tekst", ""))[:300]})


PODZIAL = re.compile(
    r"(?<!lit\.)\s*(?:,\s*|(?<!lit\.)\s)(?:oraz|i|zaś)\s+(?=(?:(?:po\s+)?(?:wyraz\w*|wyrażeni\w*)\s+Q\d+\s+(?:zastępuj|skreśla|dodaje|przecin|kropk)|skreśla\s+się\s+wyraz))|"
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


def bez_rodzica(tresc: list[tuple], cel: tuple) -> list[tuple]:
    """Cytat "Art. 75. 1. ... 2. ..." przy celu "art. 75 ust. 1 i 2": puste oznaczenie jednostki nadrzednej nie jest trescia zmiany."""
    while len(tresc) > 1 and len(cel) > 1 and tresc[0][0] is not None and not tresc[0][2].strip() and (tresc[0][0], tresc[0][1]) in cel[:-1]:
        tresc = tresc[1:]
    return tresc


def rozdziel_scalone(elems: list[tuple]) -> list[tuple]:
    """"3) a; 4) b" w jednym elemencie cytatu -> dwa elementy (te same reguly, ktorymi dzielony jest tekst bazowy)."""
    from jednostki import klasyfikuj, podziel_scalone
    wz = {"ust": "{}. {}", "pkt": "{}) {}", "lit": "{}) {}"}
    out = []
    for rod, et, t in elems:
        cz = podziel_scalone(wz[rod].format(et, t)) if rod in wz and et else []
        if len(cz) < 2:
            out.append((rod, et, t))
        else:
            out += [klasyfikuj(x) for x in cz]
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
        n0 = len(ctx.ops)
        w = _wielomiejscowe(bez_odmiany(s0), qs, scope, wezel, ctx)
        if w:
            _znakuj_odmiane(ctx.ops[n0:], s0)
            return w
    s0 = re.sub(r"\bzdani(?:e|a|u|em)\s+końcow\w+", "część wspólna", s0)
    if CZ_WSPOLNA.search(s0):
        return _czesc_wspolna(s0, qs, scope, wezel, ctx)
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


CZ_WSPOLNA = re.compile(r"\s*(?:\bw\s+)?\bczęś(?:ć|ci)\s+wspóln\w+(?:\s+(?:do\s+)?wyliczeni\w+|\s+po\s+(?:pkt|lit\.|tiret)\s+\S+)?")


def _czesc_wspolna(s0: str, qs, scope, wezel, ctx: Ctx):
    """Czesc wspolna wyliczenia ("- w drodze rozporzadzenia, ..."): nowe brzmienie, dodanie, uchylenie i zmiana wyrazow."""
    if len(CZ_WSPOLNA.findall(s0)) != 1:
        return "blad", "konstrukcja_nieobslugiwana"
    s2 = bez_odmiany(nrm(CZ_WSPOLNA.sub(" ", s0)))
    m = re.match(r"^(?P<c>.*?)\s*(?P<a>otrzymuj\w+\s+brzmienie|dodaje\s+się|(?:uchyla|skreśla)\s+się)(?:\s+(?:w\s+brzmieniu|następując\w+))*$", s2)
    if m:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        op = {"typ": "koncowka_uchyl", "cel": sc[0], "zrodlo": wezel["id"]}
        if not re.match("uchyla|skreśla", m["a"]):
            elems = splaszcz(pozycje_cytatow(wezel))
            if len(elems) != 1 or elems[0][0] not in (None, "tir"):
                return "blad", "brak_cytatu" if not elems else "konstrukcja_nieobslugiwana"
            op.update(typ="koncowka_dodaj" if m["a"].startswith("dodaje") else "koncowka_zastap", tekst=re.sub(r"^[-–]\s*", "", elems[0][2]))
        ctx.ops.append(op)
        return "ok", None
    n0 = len(ctx.ops)
    st, v = _segment(s2, qs, scope, wezel, ctx)
    if st == "ok" and ctx.ops[n0:] and all(o["typ"] in ("zamien_wyrazy", "skresl_wyrazy") and o["cel"] == ctx.ops[n0]["cel"] for o in ctx.ops[n0:]):
        for o in ctx.ops[n0:]:
            o["wiersz"] = "koncowka"
        return st, v
    del ctx.ops[n0:]
    return "blad", "konstrukcja_nieobslugiwana"


NUM_ZD = {"pierwsz": 1, "drug": 2, "trzec": 3, "czwart": 4, "piąt": 5}


def _nr_zdania(x: str):
    return next((v for k, v in NUM_ZD.items() if x.startswith(k)), None)


def _zdania_inne(s: str, qs, scope, wezel, ctx: Ctx):
    """Kilka zdan naraz, zdanie bez numeru na koncu jednostki, zdanie po wskazanym zdaniu, zmiana wyrazow w jednym zdaniu."""
    lista = r"(?P<n>(?:pierwsz|drug|trzec|czwart)\w*)\s+(?:i|oraz)\s+(?P<n2>(?:drug|trzec|czwart|piąt)\w*)"
    brzm = r"(?:\s+(?:w\s+brzmieniu|o\s+(?:treści|brzmieniu)))?(?:\s+następując\w+)?(?:\s*:?\s+Q(?P<q>\d+))?"
    wz = [("zdanie_zastap", r"^(?P<c>.*?)\s*zdani\w+\s+" + lista + r"\s+otrzymuj\w+\s+brzmienie$"),
          ("zdanie_skresl", r"^(?P<c>.*?)\s*(?:uchyla|skreśla)\s+się\s+zdani\w+\s+" + lista + r"$"),
          ("zdanie_dodaj", r"^(?P<c>.*?)\s*dodaje\s+się\s+zdani\w+\s+" + lista + brzm + r"$"),
          ("po", r"^(?P<c>.*?)\s*po\s+zdaniu\s+(?P<n>\w+)\s+dodaje\s+się\s+(?:nowe\s+)?zdanie(?:\s+(?:drug|trzec|czwart)\w*)?" + brzm + r"$"),
          ("koniec", r"^(?P<c>.*?)\s*(?:na\s+końcu\s+dodaje\s+się|dodaje\s+się\s+na\s+końcu|dodaje\s+się)\s+(?:nowe\s+)?zdanie" + brzm + r"$")]
    for typ, w in wz:
        m = re.match(w, s)
        if not m:
            continue
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        g = m.groupdict()
        nr = _nr_zdania(g["n"]) if g.get("n") else None
        op = {"typ": "zdanie_dodaj" if typ in ("po", "koniec") else typ, "cel": sc[0], "nr": nr, "zrodlo": wezel["id"]}
        if g.get("n") and nr is None:
            return "blad", "konstrukcja_nieobslugiwana"
        if g.get("n2"):
            if _nr_zdania(g["n2"]) != nr + 1:
                return "blad", "konstrukcja_nieobslugiwana"
            op["ile"] = 2
        if typ == "po":
            op["po"] = True
        if typ != "zdanie_skresl":
            elems = splaszcz(pozycje_cytatow(wezel))
            if g.get("q"):
                op["tekst"] = qs[int(g["q"])]
            elif elems and all(e[0] is None for e in elems) and not wezel["dzieci"]:
                op["tekst"] = " ".join(e[2] for e in elems)
            else:
                return "blad", "brak_cytatu" if not elems else "konstrukcja_nieobslugiwana"
        ctx.ops.append(op)
        return "ok", None
    if len(KWALIF.findall(s)) == 1 and (mk := KWALIF.search(s)) and mk["zd"] and _nr_zdania(mk["zd"]):
        n0 = len(ctx.ops)
        st, v = _segment(nrm(KWALIF.sub(" ", s)), qs, scope, wezel, ctx)
        if st == "ok" and ctx.ops[n0:] and all(o["typ"] in ("zamien_wyrazy", "skresl_wyrazy") for o in ctx.ops[n0:]):
            for o in ctx.ops[n0:]:
                o.update(typ="zdanie_wyrazy", nr=_nr_zdania(mk["zd"]), zamien=o.get("zamien") or "")
            return st, v
        del ctx.ops[n0:]
        return "blad", "konstrukcja_nieobslugiwana"
    return None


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
        return _zdania_inne(s, qs, scope, wezel, ctx)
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
        if len(elems) != 1 or wezel["dzieci"]:  # etykieta ustepu przy samym zdaniu ("1. Zdanie ...") nie jest trescia
            return "blad", "brak_cytatu" if not elems else "konstrukcja_nieobslugiwana"
        ctx.ops.append({"typ": "zdanie_dodaj" if m2 else "zdanie_zastap", "cel": sc[0], "nr": nr, "tekst": etykietuj(elems[0])[2],
                        "zrodlo": wezel["id"]})
        return "ok", None
    ctx.ops.append({"typ": "zdanie_skresl", "cel": sc[0], "nr": nr, "zrodlo": wezel["id"]})
    return "ok", None


KWALIF = re.compile(r"\s*\b(?:(?P<wpr>we?\s+wprowadzeniu\s+do\s+wyliczenia)|(?P<wsp>w\s+części\s+wspólnej)|w\s+zdaniu\s+(?P<zd>pierwsz\w*|drug\w*|trzec\w*|czwart\w*))\b")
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
                op["wiersz"] = "koncowka" if mk["wsp"] else "pierwszy"
            ops.append(op)
    ctx.ops.extend(ops)
    return "ok", None


STRUKT = r"(?:rozdział|dział|oddział|tytuł|księga|część)"
STRUKT_DOP = r"(?:rozdziale|dziale|oddziale|tytule|księdze|części)"
STRUKT_DOP2 = r"(?:rozdziału|działu|oddziału|księgi|części)"
NAZWA_RANGI = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir"}


KOLEJNA = r"(?:\s*(?:,|-|–|\bi\b|\boraz\b)\s*)"
ET_STR = r"(?:[ivxl]+[a-z]{0,2}(?:\^\d+)?|\d+[a-z]{0,3}(?:\^\d+)?|(?:" + "|".join(struktura.PORZ) + r")\w*)"
SL_STR = r"(?:rozdzia[łl]\w*|dzia[łl]\w*|oddzia[łl]\w*|tytu[łl]\w*|ksi[ęą](?:g|dz)\w*|częś(?:ć|ci)\w*)"
KONT_STR = re.compile(r"^w\s+(" + SL_STR + r")\s+(" + ET_STR + r")(?=[\s,:]|$)\s*,?\s*")
LISTA_STR = SL_STR + r"\s+" + ET_STR + r"(?:" + KOLEJNA + r"(?:" + SL_STR + r"\s+)?" + ET_STR + r")*"
NAGL_STR = r"(?:oznaczeni\w*(?:\s+(?:i|oraz)\s+(?:tytuł\w*|nazw\w*))?|tytuł\w*|nazw\w*)\s+(?:" + STRUKT_DOP2 + r"|tytułu)"


def _bez_obcych_artykulow(elems: list[tuple], jeden: bool, wezel, ctx: Ctx) -> list[tuple]:
    """ELI bywa wlewa do cytatu dalsze polecenia ("art. 63 otrzymuje brzmienie" z art. 694^1 w srodku, DU/2000/1193). Zostaje artykul
    wskazany w poleceniu (`jeden`) albo rosnacy ciag nowych artykulow; reszta to osobny blad, nie tresc tej zmiany."""
    from aplikator import klucz_art
    poprz = None
    for i, e in enumerate(elems):
        if e[0] != "art":
            continue
        k = klucz_art(e[1]) if e[1] else None
        if poprz is not None and (jeden or (k is not None and k[0] < poprz[0])):
            ctx.blad(wezel, "obcy_artykul_w_cytacie", f"Art. {e[1]}. {e[2]}")
            return elems[:i]
        poprz = k or poprz or (0,)
    return elems


JEDNOSTKA = re.compile(r"\bart\.|\bust\.|§|\bpkt\b|\blit\.")


def _lista_strukturalna(txt: str) -> list[tuple]:
    """"rozdziały 1a-1c i 3" -> [(rodzaj, od, do)]. Spojnik "i" to nie rozdzial I: "rozdziały 3a i 3b", ale "dział I i II"."""
    out = []
    for m in re.finditer(r"(" + SL_STR + r")\s+(.*?)(?=(?:,|\bi\b|\boraz\b)\s*" + SL_STR + r"\s|$)", txt):
        for cz in re.split(r"\s*(?:,|\bi\b|\boraz\b)\s*", LITERA_I.sub("\\1ı", m[2].strip(" ,"))):
            if cz:
                kr = [struktura.kanon(x.strip().replace("ı", "i")) for x in re.split(r"[-–]", cz)]
                out.append((struktura.rodzaj(m[1]), kr[0], kr[-1]))
    return out


def _artykuly_cytatu(wezel) -> list[dict] | None:
    """Cytat z rozdzialami -> [{etykieta, sciezka (rozdzialy cytatu), tresc}]; None, gdy jest w nim tekst, ktorego nie umiemy przypisac."""
    out: list[dict] = []
    nagl = [False]  # poprzedni tekst byl oznaczeniem rozdzialu: nastepny to jego tytul
    biez: list[tuple] = [()]

    def tekst(e):
        e = etykietuj(e)
        m = struktura.NAGL_RE.match(e[2]) if e[0] is None else None
        if m:
            r = struktura.rodzaj(m[1])
            wyzej = tuple(p for p in biez[0] if struktura.RODZAJE.index(p[0]) < struktura.RODZAJE.index(r))
            biez[0] = wyzej + ((r, struktura.kanon(m[2])),)
            nagl[0] = True
            return True
        if e[0] == "art" and out and e[2].lstrip().startswith(","):  # "stosuje sie art. 20g § 3, | art. 120, art. 123": zawiniete odeslanie
            p = out[-1]["tresc"][-1]
            out[-1]["tresc"][-1] = (p[0], p[1], f"{p[2].rstrip()} art. {e[1]}{e[2].lstrip()}")
        elif e[0] == "art":
            out.append({"etykieta": e[1], "sciezka": biez[0], "tresc": [e]})
        elif e[0] is not None and out:
            out[-1]["tresc"].append(e)
        elif e[0] is None and (nagl[0] or not out):
            nagl[0] = False
        else:
            return not e[2].strip()
        return True

    def idz(n, sc):
        if n["rodzaj"] in struktura.RODZAJE:
            sc2 = sc + ((n["rodzaj"], struktura.kanon(n["etykieta"])),)
            return all([idz(d, sc2) for d in n["dzieci"]])
        biez[0] = sc
        return all([tekst(e) for e in splaszcz([("jednostka", n)])])
    for typ, v in pozycje_cytatow(wezel):
        if not (idz(v, biez[0] if v["rodzaj"] not in struktura.RODZAJE else ()) if typ == "jednostka" else tekst((None, None, v))):
            return None
    return out if out and all(a["etykieta"] for a in out) else None


def _strukturalne(s: str, qs, scope, wezel, ctx: Ctx):
    """Rozdzialy, dzialy, tytuly, oddzialy. Tekst bazowy nie ma ich naglowkow, wiec zmiana samego tytulu nie zmienia jednostek
    (op zmiana_naglowka), a polecenia na calych rozdzialach dzialaja na ich artykulach (struktura.py): uchylenie, nowe brzmienie, dodanie.
    -> None, gdy to nie jest taka konstrukcja."""
    kont = list(ctx.kontekst)
    r = s
    m = re.match(r"^((?:po|przed)\s+art\.\s*\S+)\s+w\s+(" + SL_STR + r")\s+(" + ET_STR + r")(?=\s+dodaje\s+się\s+art\.)", s)
    if m:
        kont.append((struktura.rodzaj(m[2]), struktura.kanon(m[3])))
        r = m[1] + s[m.end():]
    while (m := KONT_STR.match(r)):
        kont.append((struktura.rodzaj(m[1]), struktura.kanon(m[2])))
        r = r[m.end():]
    if not r:  # "w dziale III:" - kontekst polecen w podpunktach
        ctx.kontekst = kont
        return "scope", scope

    def naglowek():
        ctx.ops.append({"typ": "zmiana_naglowka", "cel": (), "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?:" + NAGL_STR + r"\s+" + ET_STR + r"\s+otrzymuj\w+\s+brzmienie|(?:odnośnik\s+(?:nr\s+)?\S+\s+do\s+)?tytułu?\s+ustawy\s+otrzymuje\s+brzmienie"
                r"|(?:w|do)\s+tytule?u?\s+ustawy\s+dodaje\s+się\s+odnośnik"
                r"|(?:(?:po|przed)\s+art\.\s*\S+\s+)?dodaje\s+się\s+" + NAGL_STR + r")", r)
    if m:  # "dodaje sie tytul rozdzialu 3 i art. 5a": druga czesc zmienia jednostki, wiec nie wolno jej pominac
        return ("blad", "konstrukcja_nieobslugiwana") if JEDNOSTKA.search(r[m.end():]) else naglowek()
    m = re.match(r"^(?P<pre>(?:po|przed)\s+art\.\s*\S+)\s+skreśla\s+się\s+wyraz\w*\s+Q(?P<q>\d+)\s+(?:oraz|i)\s+(?P<r>dodaje\s+się\s+.*)$", r)
    if m and re.match(r"[„\"“]?\s*(?:rozdział|dział|oddział|tytuł|księga|część)", qs[int(m["q"])], re.I):
        naglowek()
        return _segment(m["pre"] + " " + m["r"], qs, scope, wezel, ctx)
    baza = {"cel": (), "kontekst": kont, "zrodlo": wezel["id"]}
    m = re.match(r"^(?:(?:uchyla|skreśla)\s+się\s+(" + LISTA_STR + r")|(" + LISTA_STR + r")\s+(?:uchyla|skreśla)\s+się)$", r)
    if m:
        ctx.ops.append({"typ": "uchyl_strukture", "struktury": _lista_strukturalna(m[1] or m[2]), **baza})
        return "ok", None
    m = re.match(r"^(" + LISTA_STR + r")\s+otrzymuj\w+\s+brzmienie(?:\s+następując\w+)?$", r)
    md = re.match(r"^(?:(?:po|przed)\s+(?:(?P<k>" + SL_STR + r")\s+(?P<e>" + ET_STR + r")|art\.\s*\S+)\s+)?dodaje\s+się\s+(?:now\w+\s+)?"
                  + LISTA_STR + r"(?:\s+(?:w|o)\s+brzmieniu(?:\s+następując\w+)?)?$", r)
    if m or md:
        arty = _artykuly_cytatu(wezel)
        if not arty:
            return "blad", "brak_cytatu" if not pozycje_cytatow(wezel) else "konstrukcja_nieobslugiwana"
        if m:
            ctx.ops.append({"typ": "zastap_strukture", "struktury": _lista_strukturalna(m[1]), "artykuly": arty, **baza})
        else:
            ctx.ops.append({"typ": "dodaj_po", "tryb": "sort", "nowe": "art", "etykiety": [a["etykieta"] for a in arty],
                            "tresc": [e for a in arty for e in a["tresc"]], "artykuly": arty,
                            "struktura": (struktura.rodzaj(md["k"]), struktura.kanon(md["e"])) if md["k"] else None, **baza})
        return "ok", None
    if r != s and re.match(r"^(?:w\s+)?art\.|^(?:po|przed)\s+art\.|^(?:dodaje|uchyla|skreśla)\s+się\s+art\.", r):
        n0 = len(ctx.ops)
        wynik = _segment(r, qs, scope, wezel, ctx)  # numer artykulu jest jednoznaczny bez rozdzialu
        for op in ctx.ops[n0:]:
            if op["typ"] == "dodaj_po" and op["nowe"] == "art":
                op["miejsce"] = kont  # ale nowy artykul nalezy do wskazanego rozdzialu, nie do rozdzialu poprzednika
        return wynik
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
    s = re.sub(r"\b(" + WYR + r"):\s*(?=Q\d)", r"\1 ", s)  # 'wyraz: „żony”'
    s = re.sub(r"\bpkt\.\s*", "pkt ", s)
    s = re.sub(r"\bust\s+(?=\d)", "ust. ", s)
    s = re.sub(r"\bw(?=(?:ust\.|art\.|zdaniu\b|pkt\b))", "w ", s)
    s = re.sub(r"\b(\d+[a-z]{1,6})(\d{1,2})(?=\b|iart\.|i\d|dodaje|wbrzm)", r"\1^\2", s)  # "art. 15zzf1" = 15zzf^1
    s = re.sub(r"(?<=\d)(?=dodaje\b|wbrzmieniu\b|iart\.)", " ", s)
    s = re.sub(r"\bwbrzmieniu\b", "w brzmieniu", s)
    s = re.sub(r"\bskreśla\s+się\s+na\s+końcu\b", "na końcu skreśla się", s)
    s = re.sub(r"\bi(?=(?:art\.|ust\.|pkt\b|§|\d))", "i ", s)  # "16^1 i16^2", "iart. 756^4"
    s = re.sub(r"(art\.|ust\.|§|pkt|lit\.)\s*(\S+?)\s*([-–])\s*\1\s*", r"\1 \2\3", s)  # "art. 37a-art. 37e"
    s = re.sub(r"((?:art\.|ust\.|§|pkt)\s*(?:\d+[a-z]*\s*(?:-|–|,|\bi\b)\s*)?\d+)\s([a-hj-np-vxy])(?=\s+(?:i\s+\d|w\s+brzmieniu|otrzymuj|dodaje)|\s*[-–]\s*\d)",
               r"\1\2", s)  # "§ 1 a i 1 b"
    s = re.sub(r"(?<=\d[a-z])\s+i\s+(\d+)\s([a-hj-np-vxy])(?=\s+(?:w\s+brzmieniu|otrzymuj))", r" i \1\2", s)
    s = re.sub(r"(\d+[a-z]*-\d+)\s([a-z])(?=\s+(?:w\s+brzmieniu|otrzymuj))", r"\1\2", s)  # "art. 29a-29 i"
    s = re.sub(r"\b((?:pierwsz|drug|trzec|czwart|piąt)\w*)\s+(zdani\w+)", r"\2 \1", s)
    if "lit." in s:  # "uchyla się lit. a) i b)": etykiety liter z nawiasem
        s = re.sub(r"(?<![\w(])([a-z])\)(?=[\s,;.]|$)", r"\1", s)
    if (m := UZYTE.match(nrm(s))):  # "skreśla się użyte w art. 5 wyrazy X"
        s = f"{m[2]} {m[1]} {m[3]}"
    return nrm(re.sub(r"(?<=\bpkt )(\d+[a-z]?)\)(?=[\s,;.]|$)", r"\1", s))


DOPUSZCZA_ODMIANE = re.compile(r"\bw\s+(?:różn|odpowiedni)\w+\s+(?:przypadk|liczb)\w+")


def _segment(seg: str, qs, scope, wezel, ctx: Ctx):
    """-> ("scope", nowy_scope) | ("ok", None) | ("blad", powod). Polecenie wprost dopuszczajace odmiane znakuje operacje
    na wyrazach `odmiana` (aplikator dopasuje wtedy po lematach, gdy dokladna forma zawiedzie)."""
    n0 = len(ctx.ops)
    wynik = _segment_podst(seg, qs, scope, wezel, ctx)
    _znakuj_odmiane(ctx.ops[n0:], seg)
    return wynik


def _znakuj_odmiane(ops: list[dict], seg: str) -> None:
    if DOPUSZCZA_ODMIANE.search(seg):
        for op in ops:
            if op["typ"] in ("zamien_wyrazy", "skresl_wyrazy"):
                op["odmiana"] = True


OZNACZENIE = re.compile(r"\s*(?:,|\boraz\b|\bi\b)?\s*\boznaczeni[ea]\s+(ust\.|§)\s*(\d+)\b")
UZYTE = re.compile(r"^(skreśla\s+się)\s+(w\s+(?:art\.|ust\.|§|pkt|lit\.)[^Q]*?),?\s+(" + WYR + r"\s+Q\d+)$")


def _bez_oznaczenia(s: str, m, qs, scope, wezel, ctx: Ctx):
    """"skreśla się ust. 2 oraz oznaczenie ust. 1": ustepy znikaja, a tresc ust. 1 wraca wprost do artykulu."""
    r = nrm(s[:m.start()] + " " + s[m.end():])
    r = re.sub(r"\b(?:uchyla|skreśla)\s+się\s*(?:(?:,|oraz|i)\s+(?=ust\.|§)|(?:,|oraz|i|a)\s+(?=(?:uchyla|skreśla)\s+się))?", "skreśla się ", r)
    r = nrm(re.sub(r"(?:skreśla\s+się\s+){2,}", "skreśla się ", r)).strip(" ,")
    mc = re.match(r"^(?P<c>.*?)\s*skreśla\s+się\s*(?P<co>(?:ust\.|§).*)?$", r)
    if not mc:
        return "blad", "cel_nieczytelny"
    toks, ost = tokeny(mc["c"]) if mc["c"].strip() else ([], "")
    sc = sciezki(scope, toks) if not ost else None
    if not sc or len(sc) != 1 or len(sc[0]) != 1:
        return "blad", "cel_nieczytelny"
    if mc["co"]:
        cele = sciezki_wiele(mc["co"], sc[0])
        if not cele:
            return "blad", "cel_nieczytelny"
        ctx.ops += [{"typ": "usun", "cel": p, "zrodlo": wezel["id"]} for p in cele]
    ctx.ops.append({"typ": "zdejmij_oznaczenie", "cel": sc[0] + (("ust", m[2]),), "zrodlo": wezel["id"]})
    return "ok", None


ZN = r"(?:kropk\w+|przecin\w+|średnik\w*)"
SIE = r"(?:dodaje|stawia)(?:\s+się)?"
KW = r"(?:\s+każdorazowo)?"


def _dopisek(s: str, qs, scope, wezel, ctx: Ctx):
    """Wyrazy dopisywane na koncu jednostki, znak po wskazanych wyrazach i kilka cytatow w jednym poleceniu; None, gdy to nie to."""
    m = (re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+)?(?P<z>" + ZN + r")\s+(?:na\s+końcu\s+)?zastępuj\w+\s+się\s+(?P<do>" + ZN + r")\s+(?:i|oraz)\s+"
                  + SIE + r"\s+" + WYR + r"\s+Q(?P<q>\d+)$", s)
         or re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+" + SIE + r"|" + SIE + r"\s+na\s+końcu|" + SIE + r")\s+(?:(?P<do>przecin\w+)\s+(?:i|oraz)\s+(?:"
                     + SIE + r"\s+)?)?" + WYR + r"\s+Q(?P<q>\d+)$", s))
    if m and not re.search(r"\bQ\d|" + WYR + r"|zdani|wspóln|wprowadzeni|\b(?:po|przed)\s", m["c"]):  # "przed art. 5 dodaje sie wyrazy": nie koniec art. 5
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or any(not p for p in sc):
            return "blad", "cel_nieczytelny"
        for p in sc:
            ctx.ops.append({"typ": "dopisz_koniec", "cel": p, "z": znak(m["z"]) if "z" in m.groupdict() else None,
                            "do": znak(m["do"]) if m["do"] else None, "tekst": qs[int(m["q"])], "zrodlo": wezel["id"]})
        return "ok", None
    pw = r"^(?P<c>.*?)\s*po\s+" + WYR + r"\s+Q(?P<a>\d+)\s+"
    m = re.match(pw + r"skreśla\s+się\s+(?P<z>" + ZN + r")(?:\s+(?:i|oraz)\s+(?:" + WYR + r"\s+)?Q(?P<b>\d+))?$", s)
    if m:
        a = qs[int(m["a"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", a + znak(m["z"]) + (" " + qs[int(m["b"])] if m["b"] else ""), a)
    m = re.match(pw + SIE + KW + r"\s+(?P<z>" + ZN + r")$", s)
    if m:
        a = qs[int(m["a"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", a, a + znak(m["z"]))
    m = re.match(pw + r"(?P<z>" + ZN + r")\s+zastępuj\w+\s+się\s+(?P<do>" + ZN + r")$", s)
    if m:
        a = qs[int(m["a"])]
        return _wyrazy(m["c"], scope, ctx, wezel, "zamien_wyrazy", a + znak(m["z"]), a + znak(m["do"]))
    lista = r"Q\d+(?:\s*(?:,|\bi\b|\boraz\b)\s*(?:" + WYR + r"\s+)?Q\d+)+"
    m = re.match(r"^(?P<c>.*?)\s*(?:skreśla\s+się\s+" + WYR + r"\s+(?P<l>" + lista + r")|" + WYR + r"\s+(?P<l2>" + lista + r")\s+skreśla\s+się)$", s)
    if m and not KWALIF.search(m["c"]):
        for q in re.findall(r"Q(\d+)", m["l"] or m["l2"]):
            st = _wyrazy(m["c"], scope, ctx, wezel, "skresl_wyrazy", qs[int(q)], None)
            if st[0] != "ok":
                return st
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*na\s+końcu\s+(?P<r>" + WYR + r"\s+Q\d+\s+(?:zastępuj|skreśla).*|skreśla\s+się\s+" + WYR + r"\s+Q\d+)$", s)
    if m and not re.search(r"zdani|wspóln|wprowadzeni", m["c"]):
        n0 = len(ctx.ops)
        st = _segment(nrm(m["c"] + " " + m["r"]), qs, scope, wezel, ctx)
        for op in ctx.ops[n0:]:
            op["ostatnie"] = True
        return st
    return None


def _segment_podst(seg: str, qs, scope, wezel, ctx: Ctx):
    s = seg.strip().rstrip(",;.:").strip()
    s = re.sub(r"^(?:oraz|a|i)\s+", "", s)
    s = re.sub(r"^[-–]\s+", "", s)  # tiret otwierajacy polecenie podpunktu
    if not s:
        return "scope", scope
    s = bez_odmiany(s)
    if (m := OZNACZENIE.search(s)) and re.search(r"(?:uchyla|skreśla)\s+się", s) and "wyraz" not in s and " jako " not in s:
        return _bez_oznaczenia(s, m, qs, scope, wezel, ctx)
    w = _dopisek(s, qs, scope, wezel, ctx)
    if w:
        return w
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
        tresc = bez_rodzica(tresc, sc[0])
        if len(sc) == 1:
            tresc = [etykietuj(e) for e in tresc]
            if sc[0][-1][0] != "art" and any(e[0] == "art" for e in tresc):
                return "blad", "obcy_artykul_w_cytacie"  # cytat ust./pkt/lit. nie zawiera artykulow: ELI wlalo inne polecenie (DU/2012/1166)
            tresc = _bez_obcych_artykulow(tresc, sc[0][-1][0] == "art", wezel, ctx)
            ctx.ops.append({"typ": "zastap_jednostke", "cel": sc[0], "tresc": tresc, "zrodlo": wezel["id"]})
            return "ok", None
        tresc = [etykietuj(e) for e in rozbij_cytat(tresc, sc)]
        gr = grupy(tresc, sc[0][-1][0])
        if gr and len(gr) < len(sc):
            gr = grupy(rozdziel_scalone(tresc), sc[0][-1][0])
        if gr and len(gr) > len(sc) and len({p[:-1] for p in sc}) == 1:  # "ust. 3a-5": srodek zakresu znamy dopiero z cytatu
            et = [g[0][1] for g in gr]
            cel_et = [p[-1][1] for p in sc]
            if len(set(et)) == len(et) and et[0] == cel_et[0] and et[-1] == cel_et[-1] and set(cel_et) <= set(et) and re.search(r"[-–]|\bdo\b", m["c"]):
                sc = [sc[0][:-1] + ((sc[0][-1][0], x),) for x in et]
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
    s = re.sub(r"\bpo\s+((?:art\.|ust\.|§|pkt|lit\.|tiret)\s*\S+)(?=\s+(?:na\s+końcu\s+)?(?:kropk\w+|przecin\w+|średnik\w*)\s+zastępuj|\s+dodaje\s+się\s+(?:kropk\w+|przecin\w+|średnik\w*)\s+(?:i|oraz)\s)", r"w \1", s)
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
        if nazwa == "art":
            elems = _bez_obcych_artykulow(elems, False, wezel, ctx)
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


def _polacz_zamiany(ops: list[dict], n0: int, n_pocz: int) -> None:
    """Zamiana, ktorej szukany tekst wystepuje w wyniku wczesniejszej zamiany tego samego polecenia i miejsca ("IV" -> "III" oraz
    "III" -> "II"): obie dzialaja na tekst wyjsciowy, wiec staja sie jedna operacja z polem `dalsze`."""
    for op in ops[n0:]:
        if op["typ"] != "zamien_wyrazy" or "ostatnie" in op:
            continue
        for w in ops[n_pocz:n0]:
            if (w["typ"] == "zamien_wyrazy" and w["cel"] == op["cel"] and w.get("wiersz") == op.get("wiersz") and "ostatnie" not in w
                    and re.search(r"(?<!\w)" + re.escape(op["szukaj"]) + r"(?!\w)", w["zamien"])):
                w["dalsze"] = w.get("dalsze", []) + [(op["szukaj"], op["zamien"])]
                ops.remove(op)
                break


BEZ_MIEJSCA = re.compile(r"^(?:oraz\s+|a\s+|i\s+)?(?:(?:po|przed)\s+)?(?:" + WYR + r"\s+Q|skreśla\s+się\s+" + WYR + r")")


def przetworz_szkielet(wezel, low: str, qs, scope, ctx: Ctx, naglowek: bool = False):
    kontekst = ctx.kontekst  # "w dziale III:" obowiazuje tylko w podpunktach tego polecenia
    try:
        _przetworz_szkielet(wezel, low, qs, scope, ctx, naglowek)
    finally:
        ctx.kontekst = kontekst


CYTAT_W_ZDANIU = re.compile(r"^(?P<p>[^Q]*\b(?:brzmieni[eu])(?:\s+następując\w+)?)\s*:?\s+Q(?P<q>\d+)[\s,;.]*$")
POZA_JEDNOSTKAMI = re.compile(r"^(?:w\s+tytule\s+ustawy|(?:do\s+tytułu\s+ustawy\s+)?dodaje\s+się\s+odnośnik|w\s+odnośniku|odnośnik\w*|preambuła|w\s+preambule"
                              r"|w\s+(?:tytule|nazwie)\s+" + STRUKT_DOP2 + r"\s+" + ET_STR + r"\s+(?:po\s+|skreśla\s+się\s+)?" + WYR + r")\b")


def _cytat_w_zdaniu(tekst: str) -> list:
    """Cytat wpisany w zdanie polecenia ("... otrzymuje brzmienie: „7. ... 8. ...”") -> pozycje cytatu, jednostka na pozycje."""
    from jednostki import podziel_scalone
    m = re.match(r"^(Art\.\s*\S+?\.)\s+((?:§\s*)?1\s?\..*)$", tekst, re.S)
    cz = [m[1]] + podziel_scalone(m[2]) if m else podziel_scalone(tekst)
    return [[("tekst", x)] for x in cz]


def _przetworz_szkielet(wezel, low: str, qs, scope, ctx: Ctx, naglowek: bool):
    odn = re.match(r"^(?:w\s+)?odnośnik", low.strip())
    if (POZA_JEDNOSTKAMI.match(low.strip()) and not re.search(r"\bart\.|\bust\.|§", low)
            and (odn or not wezel["dzieci"])):  # odnosniki, tytul i preambula nie sa jednostkami tekstu
        ctx.ops.append({"typ": "zmiana_naglowka", "cel": (), "zrodlo": wezel["id"]})
        return
    m = CYTAT_W_ZDANIU.match(low)
    if m and not wezel["cytaty"] and not wezel["dzieci"]:
        wezel, low = {**wezel, "cytaty": _cytat_w_zdaniu(qs[int(m["q"])])}, m["p"]
    biez = scope
    ostatni_scope = None
    poprz: list = []
    kwal: dict = {}
    n_pocz = len(ctx.ops)
    if not low.strip():  # sam przypis dolny ("Zmiany tekstu jednolitego ... ogloszone w Dz. U."): nie jest poleceniem
        return
    for seg in podziel(low):
        n0 = len(ctx.ops)
        if len(poprz) > 1 and BEZ_MIEJSCA.match(nrm(seg)):  # "w ust. 1 i 2 wyrazy A ..., a wyrazy B ...": druga zmiana tez w obu miejscach
            wyn = [przetworz_segment(seg, qs, c, wezel, ctx) for c in poprz]
            st, v = next((w for w in wyn if w[0] == "blad"), wyn[0])
        else:
            st, v = przetworz_segment(seg, qs, biez, wezel, ctx)
        if st == "ok" and kwal and BEZ_MIEJSCA.match(nrm(seg)):  # i w tym samym zdaniu / czesci wspolnej
            for o in ctx.ops[n0:]:
                if o["typ"] in ("zamien_wyrazy", "skresl_wyrazy"):
                    o.update(kwal)
                    if o["typ"] == "zdanie_wyrazy":
                        o.setdefault("zamien", "")
        if st == "ok":
            _polacz_zamiany(ctx.ops, n0, n_pocz)
        if st == "ok" and len(ctx.ops) > n0:
            poprz = list(dict.fromkeys(o["cel"] for o in ctx.ops[n0:]))
            o = ctx.ops[-1]
            kwal = {k: o[k] for k in ("wiersz",) if k in o} or ({"typ": o["typ"], "nr": o["nr"]} if o["typ"] == "zdanie_wyrazy" else {})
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
