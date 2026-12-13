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


def szkielet(tekst: str):
    """Tekst polecenia -> (szkielet z Q0, Q1... w miejscu cytatow, lista cytatow)."""
    qs: list[str] = []

    def rep(m):
        qs.append(nrm(m.group(1)))
        return f" Q{len(qs) - 1} "
    s = nrm(tekst)
    s = re.sub(r"„([^„”]*)”", rep, s)
    s = re.sub(r'"([^"]*)"', rep, s)
    return nrm(s), qs


def male(szk: str) -> str:
    return re.sub(r"Q(\d+)", lambda m: "\x00" + m[1], szk).lower().replace("\x00", "Q")


def etykieta(x: str) -> str:
    for k, v in PORZ.items():
        if x.startswith(k):
            return v
    return x


def rozwin_liste(txt: str) -> list[str]:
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
            out.append((rod, n["etykieta"] if rod != "tir" else None, n["tekst"]))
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
    r"^(?:Art\.\s*(\d+[a-z]{0,3})\.|§\s*(\d+[a-z]{0,3})\.|(\d+[a-z]{0,3})\.|\((\d+[a-z]{0,3})\)|(\d+[a-z]{0,3})\)|([a-z])\)|([-–]))\s*(.*)$",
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
    return [p for c in wezel["cytaty"] for p in c]


# --- naglowek aktu ---
def usun_naglowek(s: str, cel: dict):
    """Usuwa ze szkieletu (male litery) odwolanie do ustawy bazowej; -> (reszta, znaleziono)."""
    d = re.escape(cel["data"])
    m = re.search(r"(?:w\s+|do\s+)?ustaw(?:a|y|ie|ą|ę)\s+z\s+dnia\s+" + d + r"\s*r\.?", s)
    if not m:
        return s, False
    reszta = s[m.end():]
    slowa = re.findall(r"[\wąćęłńóśźż]+", cel["ogon"].lower())[:10]
    if slowa:
        wystapienia = re.findall(r"[\wąćęłńóśźż]+", reszta[:600])[:len(slowa)]
        if wystapienia != slowa:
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
    toks, ost = tokeny(c) if c.strip() else ([], "")
    if ost:
        return "blad", "cel_nieczytelny"
    sc = sciezki(scope, toks) if toks else [scope]
    if not sc or not sc[0]:
        return "blad", "brak_zakresu_zmiany_wyrazow"
    for p in sc:
        op = {"typ": typ, "cel": p, "szukaj": a, "zrodlo": wezel["id"]}
        if typ == "zamien_wyrazy":
            op["zamien"] = b
        ctx.ops.append(op)
    return "ok", None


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


def przetworz_segment(seg: str, qs, scope, wezel, ctx: Ctx):
    """-> ("scope", nowy_scope) | ("ok", None) | ("blad", powod)."""
    s = seg.strip().rstrip(",;.:").strip()
    s = re.sub(r"^(?:oraz|a|i)\s+", "", s)
    if not s:
        return "scope", scope
    if NIEOBSL.search(s) and not s.startswith("uchyla"):
        return "blad", "konstrukcja_nieobslugiwana"
    m = re.match(r"^(?P<c>.*?)\s*otrzymuj\w+\s+brzmienie$", s)
    if m:
        toks, ost = tokeny(m["c"])
        sc = sciezki(scope, toks) if toks and not ost else None
        if not sc or not sc[0]:
            return "blad", "cel_nieczytelny"
        tresc = [etykietuj(e) for e in splaszcz(pozycje_cytatow(wezel))]
        if not tresc:
            return "blad", "brak_cytatu"
        if len(sc) == 1:
            ctx.ops.append({"typ": "zastap_jednostke", "cel": sc[0], "tresc": tresc, "zrodlo": wezel["id"]})
            return "ok", None
        gr = grupy(tresc, sc[0][-1][0])
        if not gr or len(gr) != len(sc):
            return "blad", "wiele_celow_niezgodne_z_cytatem"
        for p, g in zip(sc, gr):
            ctx.ops.append({"typ": "zastap_jednostke", "cel": p, "tresc": g, "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*otrzymuj\w+\s+brzmienie\s+Q(?P<q>\d+)$", s)
    if m:
        toks, ost = tokeny(m["c"])
        sc = sciezki(scope, toks) if toks and not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "zastap_jednostke", "cel": sc[0], "tresc": [etykietuj((None, None, qs[int(m["q"])]))],
                        "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?:(?P<c1>.*?)\s*(?P<k>uchyla|skreśla)\s+się|(?P<k2>uchyla|skreśla)\s+się\s+(?P<c2>.*))$", s)
    if m and not re.search(r"wyraz|Q\d", s):
        c = m["c1"] if m["c1"] is not None else m["c2"]
        toks, ost = tokeny(c)
        sc = sciezki(scope, toks) if toks and not ost else None
        if not sc or not sc[0]:
            return "blad", "cel_nieczytelny"
        typ = "uchyl" if (m["k"] or m["k2"]) == "uchyla" else "usun"
        for p in sc:
            ctx.ops.append({"typ": typ, "cel": p, "zrodlo": wezel["id"]})
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*dotychczasow\w+\s+treść\s+(?:otrzymuje\s+oznaczenie|oznacza\s+się\s+jako)\s+"
                 r"(?P<n>(?:ust\.|pkt|§)\s*\w+)(?:\s+(?:oraz|i)\s+(?P<reszta>dodaje\s+się\s+.*))?$", s)
    if m:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        nowe, o2 = tokeny(m["n"])
        if not sc or len(sc) != 1 or not sc[0] or o2 or len(nowe) != 1 or len(nowe[0][2]) != 1:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "oznacz_tresc", "cel": sc[0], "nowe": nowe[0][1], "etykieta": nowe[0][2][0],
                        "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(m["reszta"], qs, sc[0], wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*(?:na\s+końcu\s+)?(?P<z>kropk\w+|przecin\w+|średnik\w+)\s+zastępuj\w+\s+się\s+"
                 r"(?P<do>kropk\w+|przecin\w+|średnik\w+)(?:\s+(?:oraz|i)\s+(?P<reszta>dodaje\s+się\s+.*))?$", s)
    if m and "po wyraz" not in s:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "interpunkcja", "cel": sc[0], "z": znak(m["z"]), "do": znak(m["do"]), "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(m["reszta"], qs, _scope_rodzenstwa(sc[0], m["reszta"]), wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<c>.*?)\s*na\s+końcu\s+dodaje\s+się\s+(?P<p>średnik\w*|przecin\w+|kropk\w+)(?:\s+(?:oraz|i)\s+(?P<reszta>dodaje\s+się\s+.*))?$", s)
    if m:
        toks, ost = tokeny(m["c"]) if m["c"].strip() else ([], "")
        sc = sciezki(scope, toks) if not ost else None
        if not sc or len(sc) != 1 or not sc[0]:
            return "blad", "cel_nieczytelny"
        ctx.ops.append({"typ": "interpunkcja", "cel": sc[0], "z": None, "do": znak(m["p"]), "zrodlo": wezel["id"]})
        if m["reszta"]:
            return przetworz_segment(m["reszta"], qs, _scope_rodzenstwa(sc[0], m["reszta"]), wezel, ctx)
        return "ok", None
    m = re.match(r"^(?P<pre>.*?)\s*dodaje\s+się\s+(?:nowy\s+|nowe\s+|nową\s+)?"
                 r"(?P<n>(?:art\.|ust\.|§|pkt|lit\.|tiret)\s*[^Q]*?)(?:\s+w\s+brzmieniu)?$", s)
    if m:
        nowe, ost = tokeny(m["n"])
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
        if not sc or len(sc) != 1 or not sc[0]:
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
    m = re.match(r"^(?P<c>.*?)\s*(?:" + QUAL + WYR + r"\s+Q(?P<a>\d+)\s+skreśla\s+się|skreśla\s+się\s+" + WYR + r"\s+Q(?P<a2>\d+))$", s)
    if m:
        return _wyrazy(m["c"], scope, ctx, wezel, "skresl_wyrazy", qs[int(m["a"] or m["a2"])], None)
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


def _scope_rodzenstwa(cel: tuple, reszta: str) -> tuple:
    """'dodaje się pkt 4' po zmianie interpunkcji w pkt 3: nowa jednostka tego samego rzedu trafia do rodzica."""
    m = re.search(r"dodaje\s+się\s+(?:nowy\s+|nowe\s+|nową\s+)?(art\.|ust\.|§|pkt|lit\.|tiret)", reszta)
    nazwa = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir"}.get(m[1]) if m else None
    if nazwa and cel and RANGA[nazwa] <= RANGA[cel[-1][0]]:
        return cel[:-1]
    return cel


def przetworz_szkielet(wezel, low: str, qs, scope, ctx: Ctx, naglowek: bool = False):
    biez = scope
    ostatni_scope = None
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
