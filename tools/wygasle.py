"""Kandydaci na "przepisy wygasle": przepis stoi w tekscie ustawy, a jego wlasny okres stosowania minal (Refs #126).

Szerzej niz tools/przeterminowanie.py: liczy sie kompletnosc, kazdego kandydata i tak ocenia czlowiek albo model.
Zasada: w tekscie jednostki maskujemy daty, ktore na pewno nie sa okresem stosowania (tytuly i adresy publikacyjne
cytowanych aktow, wejscie w zycie, urodzenia, cytowane brzmienia), zbieramy konce okresow i bierzemy NAJPOZNIEJSZY.
Jednostka odpada, gdy ma jakakolwiek date od dzis w przod albo otwarte "od ..." po ostatnim koncu.
Zakres: ustawy z results/pokrycie_6129.json; ustawy o zmianie ustaw i budzetowe sa pomijane (liczone w podsumowaniu).

CLI: python tools/wygasle.py --out PLIK [--czesc I/N]     (czesc liczona w osobnym procesie)
     python tools/wygasle.py --out PLIK --scal P1 P2 ...  (scalenie czesci)
"""
import argparse
import calendar
import datetime
import hashlib
import json
import pathlib
import re
import sys
import tempfile

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

ROOT = pathlib.Path(__file__).resolve().parent.parent
DZIS = datetime.date(2026, 12, 29)
_F = re.I

# ---------------------------------------------------------------------------- slownik dat
_M = [("styczeń", "stycznia", "styczniu"), ("luty", "lutego", "lutym"), ("marzec", "marca", "marcu"),
      ("kwiecień", "kwietnia", "kwietniu"), ("maj", "maja", "maju"), ("czerwiec", "czerwca", "czerwcu"),
      ("lipiec", "lipca", "lipcu"), ("sierpień", "sierpnia", "sierpniu"), ("wrzesień", "września", "wrześniu"),
      ("październik", "października", "październiku"), ("listopad", "listopada", "listopadzie"),
      ("grudzień", "grudnia", "grudniu")]
NR_MIES = {f: i for i, formy in enumerate(_M, 1) for f in formy}
MIES = "(?:" + "|".join(sorted(NR_MIES, key=len, reverse=True)) + ")"
ROK = r"(?:1[89]\d\d|20\d\d)"
R = r"(?:\s*r\.|\s+roku\b)"
DATA = rf"(?:\d{{1,2}}\s+{MIES}\s+{ROK}|\d{{1,2}}\.\d{{1,2}}\.{ROK})(?:{R})?"
DATA_RE = re.compile(rf"(?<![\d.])(?:(\d{{1,2}})\s+({MIES})\s+({ROK})|(\d{{1,2}})\.(\d{{1,2}})\.({ROK}))", _F)


def _data(r, m=12, d=31):
    try:
        r, m = int(r), int(m)
        return datetime.date(r, m, min(int(d), calendar.monthrange(r, m)[1]))
    except ValueError:
        return None


def data_z(s):
    m = DATA_RE.search(s)
    if not m:
        return None
    if m[1]:
        return _data(m[3], NR_MIES[m[2].lower()], m[1])
    return _data(m[6], m[5], m[4])


# ---------------------------------------------------------------------------- maskowanie
_ADRES = re.compile(r"\((?:[^()]|\([^()]*\))*?(?:Dz\.\s*U\.|M\.\s*P\.|Dz\.\s*Urz\.|\bpoz\.\s*\d)(?:[^()]|\([^()]*\))*\)")
_LUZNY_ADRES = re.compile(rf"(?:Dz\.\s*U\.|M\.\s*P\.|Dz\.\s*Urz\.)(?:\s*(?:UE|WE|z\s+{ROK}{R}|Nr|L|C|poz\.|str\.|s\.|zm\.|\d+|[,;]|\bi\b|\boraz\b))+")
_CYTOWANE = re.compile(r"„[^„”]{40,}”")
MASKA_TYTULU = re.compile(rf"\bz\s+dnia\s+{DATA}", _F)  # "ustawy z dnia D": tytul cytowanego aktu
MASKI = [
    # nazwa budzetu
    re.compile(rf"\b(?:ustaw\w+\s+budżetow\w+|budżetow\w+\s+na)\s+(?:na\s+)?(?:rok\s+)?{ROK}(?:{R})?", _F),
    # tytul z latami: "ustawy z dnia D o narodowym planie rozwoju w latach 2004-2006" (bez przecinka miedzy)
    re.compile(rf"(?<=§)[^§;:,()]{{0,200}}?\b(?:w|na)\s+lata(?:ch)?\s+{ROK}\s*[-–]\s*{ROK}", _F),
    # wejscie w zycie
    re.compile(rf"\b(?:wchodz\w*|wesz\w+|wejści\w+)\s+w\s+życie\s+(?:z\s+dniem\s+|w\s+dniu\s+|dnia\s+)?{DATA}", _F),
    # daty urodzenia
    re.compile(rf"\burodz\w+\s+(?:(?:przed|po|do|od|w)\s+)?(?:(?:dniem|dniu|dnia|roku|latach)\s+)?"
               rf"(?:{DATA}|{ROK}(?:\s*[-–]\s*{ROK})?(?:{R})?)(?:\s+(?:do|a)\s+(?:dnia\s+)?{DATA})?", _F),
    # dawne brzmienie cudzego przepisu
    re.compile(rf"\bw\s+brzmieniu\s+(?:obowiązującym|sprzed)\s+(?:do\s+|przed\s+|w\s+)?(?:(?:dnia|dniem|dniu|roku)\s+)?(?:{DATA}|{ROK}{R})", _F),
    # zdarzenia historyczne (sluzba, represje) sprzed 1990 r.
    re.compile(r"\bw\s+(?:latach|okresie\s+od)\s[^;,.]{0,30}?19[0-8]\d(?:\s*r\.)?\s*(?:[-–]|do)\s*[^;,]{0,30}?19[0-8]\d", _F),
]
# "... nabyte/wydane/wszczete do dnia D": granica zdarzen, nie okres stosowania
ZDARZENIE_RE = re.compile(
    r"\b(?:wydan|wszczęt|nabyt|zawart|złożon|powstał|rozpoczęt|zarejestrowan|uzyskan|przyznan|dokonan|poniesion|udzielon|utworzon"
    r"|zgłoszon|powołan|mianowan|wniesion|doręczon|przyjęt|niezakończon|zakończon|otrzyman|wybudowan|oddan)\w*"
    r"(?:\s+(?:i|oraz|lub|a|niezakończon\w+|jeszcze)\s*\w*)?(?:\s+(?:przed|jeszcze))?\s*$", _F)


def maskuj(t: str) -> str:
    def zakryj(rx, s, znak="#"):
        return rx.sub(lambda m: znak * len(m[0]), s)
    t = zakryj(_CYTOWANE, t)
    t = zakryj(_ADRES, t)
    t = zakryj(_LUZNY_ADRES, t)
    t = zakryj(MASKA_TYTULU, t, "§")
    for rx in MASKI:
        t = zakryj(rx, t)
    return t


# ---------------------------------------------------------------------------- konce okresow
_DO = (r"\b(?:do|po\s+dzień|nie\s+później(?:\s+jednak(?:że)?)?\s+niż(?:\s+(?:w\s+dniu|do))?|najpóźniej(?:\s+(?:w\s+dniu|do|dnia))?"
       r"|upływa(?:\s+z\s+dniem)?|upływem)\s+(?:dnia\s+)?")
_LATA_LISTA = rf"{ROK}(?:{R})?(?:\s*(?:[-–\u2014]|,|\bi\b|\boraz\b|\blub\b|\bdo\b)\s*{ROK}(?:{R})?)*"
_PRZYM_ROKU = r"(?:(?:szkoln|akademick|budżetow|obrotow|podatkow|gospodarcz|kalendarzow|rozliczeniow|składkow|zasiłkow|świadczeniow)\w+\s+)"

ABS = [  # (wzorzec, regex); koniec okresu liczy _konce
    ("do_dnia", re.compile(rf"{_DO}(?P<data>{DATA})", _F)),
    ("traci_moc", re.compile(rf"\b(?:trac\w+\s+moc|moc\s+trac\w+|wygasa\w*)\s+(?:z\s+dniem|w\s+dniu|dnia)\s+(?P<data>{DATA})", _F)),
    ("traci_moc", re.compile(rf"\bz\s+dniem\s+(?P<data>{DATA})\s+(?:trac\w+\s+moc|wygasa\w*)", _F)),
    ("do_konca", re.compile(rf"\bdo\s+(?:dnia\s+)?(?:końca|upływu)\s+(?:(?P<data>{DATA})|(?:miesiąca\s+)?(?:(?P<mies>{MIES})\s+)?"
                            rf"(?:{_PRZYM_ROKU})?(?:roku\s+)?(?:{_PRZYM_ROKU})?(?P<rok>{ROK})(?:\s*/\s*(?P<rok2>{ROK}))?)", _F)),
    ("do_roku", re.compile(rf"\bdo\s+(?:(?P<mies>{MIES})\s+(?P<rok>{ROK})|(?:{_PRZYM_ROKU})?roku\s+(?:{_PRZYM_ROKU})?(?P<rok2>{ROK})"
                           rf"(?:\s*/\s*(?P<rok3>{ROK}))?|(?P<rok4>{ROK}){R})", _F)),
    ("od_do_lat", re.compile(rf"\bod\s+(?:roku\s+)?{ROK}(?:{R})?\s+do\s+(?:roku\s+)?(?P<rok>{ROK})\b", _F)),
    ("lata", re.compile(rf"\blata(?:ch|mi)?\s+(?:{_PRZYM_ROKU})?(?:od\s+)?(?P<lista>{_LATA_LISTA})", _F)),
    ("lata", re.compile(rf"(?<![\d/.])(?P<lista>{ROK}\s*[-–]\s*{ROK}){R}", _F)),
    ("rok_szkolny", re.compile(rf"\b(?:rok|roku|latach)\s+(?:szkoln|akademick|budżetow|obrotow|podatkow|gospodarcz|zasiłkow|świadczeniow"
                               rf"|rozliczeniow)\w+\s+(?:{ROK}\s*/\s*(?P<rok2>{ROK}|\d\d)|(?P<rok>{ROK}))", _F)),
    ("rok_szkolny", re.compile(rf"(?<![\d/]){ROK}\s*/\s*(?P<rok2>{ROK})(?![\d/])(?=[^;]{{0,3}}(?:{R}))", _F)),
    ("za_rok", re.compile(rf"\b(?:za|na|dla|w|we)\s+(?:(?:okres|czas)\s+)?(?:rok|roku|lata)\s+(?:{_PRZYM_ROKU})?(?P<lista>{_LATA_LISTA})", _F)),
    ("w_roku", re.compile(rf"\b(?:w|we|za|na|dla|i|oraz)\s+(?P<lista>{ROK}(?:\s*(?:,|\bi\b|\boraz\b)\s*{ROK})*){R}", _F)),
    ("w_miesiacu", re.compile(rf"\b(?:w|we|za|na|od|i|oraz|do)\s+(?:(?:miesiącu|miesiącach|okresie|dniach?|dniu)\s+)?(?:\d{{1,2}}(?:\s*[-–]\s*\d{{1,2}})?\s+)?"
                              rf"(?:{MIES}\s*(?:[-–,]|\bi\b|\boraz\b|\bdo\b)\s*(?:\d{{1,2}}\s+)?)*(?P<mies>{MIES})\s+(?P<rok>{ROK})", _F)),
    ("kwartal", re.compile(rf"\b(?:kwarta\w+|półrocz\w+)\s+(?:roku\s+)?(?P<rok>{ROK})", _F)),
    # pozycja harmonogramu albo wykazu: "8) 2024 r. – 20,6 mln zl"
    ("w_wykazie", re.compile(rf"(?:^|[:;]\s*)(?:(?:\d+[a-z]*|[a-z])\)\s*|[-–]\s*)?(?P<lista>{ROK}){R}\s*[-–]", _F)),
    ("nazwa_roku", re.compile(rf"\b(?:roku|rok)\s+(?P<rok>{ROK})\b", _F)),
]
# to, co stoi tuz przed miesiacem/rokiem, gdy chodzi o punkt w czasie, nie o okres
PUNKT_W_CZASIE = re.compile(r"\b(?:w\s+dniu|z\s+dniem|od\s+dnia|od|przed\s+dniem|po\s+dniu|na\s+dzień|stanu\s+na(?:\s+dzień)?|dzień)"
                            r"\s+(?:\d{1,2}\s+)?$", _F)
OD_RE = re.compile(
    rf"\b(?:od|począwszy\s+od|poczynając\s+od)\s+(?:dnia\s+|roku\s+)?(?:(?P<data>{DATA})|(?:{MIES}\s+)?(?P<rok>{ROK}){R}|roku\s+(?P<rok2>{ROK}))", _F)
NASTEPNE_RE = re.compile(r"\bi\s+(?:w\s+)?(?:latach\s+)?(?:następnych|kolejnych|dalszych)\b|\bi\s+latach\s+(?:następnych|kolejnych)"
                         r"|każd\w+\s+(?:następn|kolejn)\w+\s+rok", _F)

# ---------------------------------------------------------------------------- okresy wzgledne
_LICZ = {"jeden": 1, "jednego": 1, "jednej": 1, "dwa": 2, "dwóch": 2, "dwu": 2, "dwie": 2, "trzy": 3, "trzech": 3, "cztery": 4,
         "czterech": 4, "pięć": 5, "pięciu": 5, "sześć": 6, "sześciu": 6, "siedem": 7, "siedmiu": 7, "osiem": 8, "ośmiu": 8,
         "dziewięć": 9, "dziewięciu": 9, "dziesięć": 10, "dziesięciu": 10, "dwanaście": 12, "dwunastu": 12, "czternastu": 14,
         "piętnastu": 15, "osiemnastu": 18, "dwudziestu": 20, "dwudziestu czterech": 24, "trzydziestu": 30, "trzydziestu sześciu": 36,
         "sześćdziesięciu": 60, "dziewięćdziesięciu": 90}
_LICZBA = r"(?:\d{1,3}|" + "|".join(sorted(_LICZ, key=len, reverse=True)) + r")"
_JEDN = r"(?:dni|dnia|tygodni\w*|miesi[ąę]c\w*|lat|lata|roku|rok)"
_OD_WEJSCIA = (r"od\s+(?:dnia\s+|daty\s+)?(?:wejścia\s+w\s+życie(?P<czego>(?:\s+(?:niniejsz\w+|tej|przepis\w+|ustawy|rozporządzenia|dekretu"
               r"|art\.\s*\w+|ust\.\s*\w+))*(?:\s+§+)?)" + rf"|(?P<od_daty>{DATA}))")
WZGL_RE = re.compile(
    rf"\b(?:w\s+terminie|w\s+ciągu|przez(?:\s+okres)?|w\s+okresie|na\s+okres|(?:nie\s+)?dłużej\s+niż(?:\s+(?:przez|w\s+ciągu))?(?:\s+okres)?"
    rf"|przed\s+upływem|do\s+upływu|z\s+upływem)\s+(?:(?:najbliższ\w+|pierwsz\w+|kolejn\w+)\s+)?(?:(?P<n>{_LICZBA})\s+)?(?P<j>{_JEDN})"
    rf"(?:\s*,)?\s+(?:licząc\s+|następując\w+\s+)?(?:po\s+dniu\s+|po\s+dacie\s+)?(?:{_OD_WEJSCIA})", _F)
PIERWSZE_RE = re.compile(
    rf"\bw\s+(?:pierwsz\w+\s+)(?:(?P<n>{_LICZBA})\s+)?(?P<j>latach|roku|miesiącach)\s+(?:po\s+(?:dniu\s+)?wejściu\s+w\s+życie|obowiązywania"
    rf"|od\s+(?:dnia\s+)?wejścia\s+w\s+życie)", _F)
ROK_WEJSCIA_RE = re.compile(r"\b(?:w|za|na)\s+rok\w*\s*,?\s+(?:w\s+którym\s+(?:niniejsza\s+)?ustawa\s+wesz\w+\s+w\s+życie"
                            r"|wejścia\s+w\s+życie)|\bw\s+roku\s+(?:jej\s+)?wejścia\s+w\s+życie", _F)


def _dodaj(d: datetime.date, n: int, j: str):
    j = j.lower()
    if j.startswith("dni") or j == "dnia":
        return d + datetime.timedelta(days=n)
    if j.startswith("tyg"):
        return d + datetime.timedelta(weeks=n)
    mies = n if j.startswith("miesi") else 12 * n
    r, m = divmod(d.month - 1 + mies, 12)
    return _data(d.year + r, m + 1, d.day)


def _konce(m: re.Match, nazwa: str):
    g = m.groupdict()
    if g.get("data"):
        return data_z(g["data"])
    if g.get("lista"):
        return _data(max(int(x) for x in re.findall(ROK, g["lista"])))
    rok = next((g[k] for k in ("rok2", "rok3", "rok4", "rok") if g.get(k)), None)
    if not rok:
        return None
    if len(rok) == 2:
        rok = "20" + rok
    if g.get("rok2") and nazwa == "rok_szkolny" and not re.search(r"budżet|obrot|podatk|gospodar", m[0], _F):
        return _data(rok, 9 if "akademick" in m[0].lower() else 8, 30 if "akademick" in m[0].lower() else 31)
    if g.get("mies"):
        return _data(rok, NR_MIES[g["mies"].lower()], 31)
    return _data(rok)


# "stosuje sie po raz pierwszy do ... za 2019 r.": poczatek stosowania, nie okres
PIERWSZY_RAZ_RE = re.compile(r"\bpo\s+raz\s+pierwszy\b", _F)


# jednorazowy obowiazek organu ("minister wyda ... w terminie"): termin wykonania, nie okres stosowania przepisu
OBOWIAZEK_ORGANU_RE = re.compile(r"(?:\b[Mm]inist\w+|\bRada\s+Ministrów|\bPrezes\s+Rady\s+Ministrów)\b[^.;]{0,250}?"
                                 r"\b(?:wyda|wydadzą|ogłosi|określi|powoła|przedstawi|przedłoży)\b")


def cytat_wokol(t: str, od: int, do: int, dl: int = 200) -> str:
    start = max(0, od - max(40, (dl - (do - od)) // 2))
    return t[start:start + dl].strip()


def analizuj(tekst: str, wejscie: datetime.date | None = None, rok_aktu: int | None = None,
             dzis: datetime.date = DZIS):
    """(data_konca, cytat, wzorzec) dla jednostki albo None. `wejscie`: data wejscia w zycie ustawy."""
    if re.match(r"^.{0,30}\(\s*(?:uchylon[aey]|utracił\w*\s+moc|pominięt[aey])\s*\)\s*[;.,]?$", tekst, _F):
        return None
    t = maskuj(tekst)
    trafy = []  # (koniec, od, do, wzorzec)
    for nazwa, rx in ABS:
        for m in rx.finditer(t):
            d = _konce(m, nazwa)
            if d is None or (rok_aktu and d.year < rok_aktu - 1):  # okres sprzed aktu to opis przeszlosci
                continue
            if nazwa in ("do_dnia", "do_roku") and ZDARZENIE_RE.search(t[max(0, m.start() - 60):m.start()]):
                continue
            if nazwa in ("nazwa_roku", "w_miesiacu"):
                poz = m.start("mies") if nazwa == "w_miesiacu" else m.start()
                if PUNKT_W_CZASIE.search(t[max(0, m.start() - 20):poz]):
                    continue  # "od 1 maja 2004 r.", "w dniu 1 stycznia 2004 r." to punkt w czasie, nie okres
            if nazwa not in ("do_dnia", "do_konca", "traci_moc") and PIERWSZY_RAZ_RE.search(re.split(r"[;:]", t[:m.start()])[-1]):
                continue
            trafy.append((d, m.start(), m.end(), nazwa))
    for rx in (WZGL_RE, PIERWSZE_RE):
        for m in rx.finditer(t):
            g = m.groupdict()
            baza = data_z(g["od_daty"]) if g.get("od_daty") else wejscie
            if "§" in (g.get("czego") or ""):  # "od wejscia w zycie ustawy z dnia D": inna ustawa, jej data + 1 rok
                d0 = data_z(tekst[m.start("czego"):m.end("czego") + 30])
                baza = _dodaj(d0, 1, "rok") if d0 else None
            if m[0].lower().startswith(("w terminie", "w ciągu")) and OBOWIAZEK_ORGANU_RE.search(t):
                continue
            if baza is None:
                continue
            n = g.get("n")
            n = 1 if not n else int(n) if n.isdigit() else _LICZ[n.lower()]
            d = _dodaj(baza, n, g["j"])
            if d:
                trafy.append((d, m.start(), m.end(), "wzgledny"))
    if wejscie:
        for m in ROK_WEJSCIA_RE.finditer(t):
            trafy.append((_data(wejscie.year), m.start(), m.end(), "wzgledny"))
    if not trafy:
        return None
    koniec, od, do, wzorzec = max(trafy, key=lambda x: (x[0], -x[1]))
    if koniec >= dzis:
        return None
    if any((d := data_z(x[0])) and d >= dzis for x in DATA_RE.finditer(t)):
        return None
    if NASTEPNE_RE.search(t):
        return None
    for m in OD_RE.finditer(t):  # otwarte "od D" po ostatnim koncu: przepis nadal dziala
        if re.search(r"(?:przypada\w*\s+na\s+okres|obowiązując\w+)\s+$", t[max(0, m.start() - 40):m.start()], _F):
            continue  # "czesc przypadajaca na okres od ...", "rozklady obowiazujace od ...": nie przedluza tego przepisu
        d = data_z(m["data"]) if m["data"] else _data(m["rok"] or m["rok2"], 1, 1)
        if d and d >= koniec - datetime.timedelta(days=1):
            return None
    return koniec, cytat_wokol(tekst, od, do), wzorzec


# ---------------------------------------------------------------------------- adres i jednostki
_CZLONY = (("arti", "art."), ("para", "ust."), ("pint", "pkt"), ("lett", "lit."), ("tire", "tiret"))


def adres(jid: str, tekst_ust: str = "") -> str:
    cz = dict(re.findall(r"(arti|para|pint|lett|tire)_([^-~]+)", jid))
    wynik = []
    for k, naz in _CZLONY:
        if k in cz:
            if k == "para" and tekst_ust.startswith("§"):
                naz = "§"
            wynik.append(f"{naz} {cz[k].replace('_', '^').strip('()')}")
    zal = re.match(r"zal_([^-]+)-", jid)
    if zal:
        wynik.insert(0, f"zał. {zal[1]}")
    return " ".join(wynik) or jid


# pozycja harmonogramu: "3) w 2027 r. – ...", "8) 2024 r. – 20,6 mln zl"
POZYCJA_RE = re.compile(rf"^\S{{1,6}}\)\s*(?:(?:w|we|na|za|dla)\s+)?(?:rok\w*\s+)?(?P<rok>{ROK}){R}", _F)


def harmonogramy_trwajace(jednostki, dzis):
    """Rodzice wyliczen rocznych, w ktorych choc jedna pozycja siega biezacego roku lub dalej: harmonogram nie minal."""
    wynik = set()
    for j in jednostki:
        m = POZYCJA_RE.match(j["tekst"])
        if m and int(m["rok"]) >= dzis.year:
            wynik.add(j["id"].rpartition("-")[0])
    return wynik


def kandydaci_aktu(jednostki, eli, tytul, wejscie=None, rok_aktu=None, dzis=DZIS):
    teksty = {j["id"]: j["tekst"] for j in jednostki}
    uchylone = {j["id"] for j in jednostki if j.get("uchylona")}
    wynik, widziane = [], set()
    trwajace = harmonogramy_trwajace(jednostki, dzis)
    for j in jednostki:
        jid, tekst = j["id"], j["tekst"]
        czesci = jid.split("-")
        przodkowie = ["-".join(czesci[:i]) for i in range(1, len(czesci))]
        if jid in uchylone or any(p in uchylone for p in przodkowie):
            continue
        if POZYCJA_RE.match(tekst) and jid.rpartition("-")[0] in trwajace:
            continue
        a = analizuj(tekst, wejscie, rok_aktu, dzis)
        if not a:
            continue
        ust = next((teksty[p] for p in [jid] + przodkowie[::-1] if p in teksty and re.search(r"para_[^-]+$", p)), "")
        przepis = adres(jid, ust)
        kontekst = ""
        if re.search(r"(?:pint|lett|tire)_[^-]+$", jid):
            kontekst = " ".join(teksty[p] for p in przodkowie if p in teksty and re.search(r"(?:arti|para|pint|lett)_[^-]+$", p))
        koniec, cytat, wzorzec = a
        ident = hashlib.sha1(f"{eli}|{przepis}|wygasly|{cytat}".encode("utf-8")).hexdigest()[:12]
        if ident in widziane:
            continue
        widziane.add(ident)
        wynik.append({"id": ident, "eli": eli, "tytul": tytul, "przepis": przepis, "jid": jid, "tekst": tekst[:900],
                      "kontekst": kontekst[-900:], "cytat": cytat[:200], "data_konca": koniec.isoformat(), "wzorzec": wzorzec})
    return wynik


ZMIENIAJACA_RE = re.compile(r"\br\.\s*(?:[-–]\s*)?(?:o\s+zmianie|zmieniając\w+|o\s+zmianach\s+w\s+ustaw)", _F)
BUDZETOWA_RE = re.compile(r"ustawa\s+budżetowa|r\.\s*(?:o\s+)?(?:budżetow\w+\s+na|budżecie\s+(?:państwa\s+)?(?:na|w)\s|prowizorium)", _F)


def pomijany(tytul: str) -> str | None:
    if BUDZETOWA_RE.search(tytul):
        return "budzetowa"
    if ZMIENIAJACA_RE.search(tytul):
        return "zmieniajaca"
    return None


# ---------------------------------------------------------------------------- korpus: ten sam wybor tekstu co build_all
def teksty_aktow(stems):
    """(stem, meta, jednostki) w kolejnosci `stems`; wybor zrodla jak w build_all.main()."""
    import build_all as b
    import zrodla_tekstu
    from parse_act import parsuj
    tylko = set(stems)
    html = b.znajdz_html(tylko)
    ta = {k: v for k, v in b.znajdz_tekst_aktualny().items() if k in tylko}
    with tempfile.TemporaryDirectory(prefix="pl-law-wygasle-") as kat:
        tmp = pathlib.Path(kat)
        for stem, w in ta.items():
            plik = tmp / f"{stem}.html"
            plik.write_text(b.tekst_do_html(w["plik"].read_text(encoding="utf-8"), ocr=w["zrodlo"] == "ocr_uklad"),
                            encoding="utf-8", newline="\n")
            html[stem] = plik
        html.update(zrodla_tekstu.lawcodex_zapasowy(b.ROOT, b.DATA, tmp, html, tylko))
        tj = b.znajdz_tj()
        drzewa = None
        for stem in stems:
            rok, poz = stem.split("_")
            meta = b.metadane(rok, poz)
            sciezka = tj.get(stem) or html.get(stem)
            if stem in ta:
                sciezka = html[stem]
            elif meta:
                wlasciwy = tj.get(stem) if b.aktualnosc.najnowszy_tj(meta) else html.get(stem)
                if not b.niepusty(wlasciwy):
                    if drzewa is None:  # parquety sa duze: czytane tylko, gdy trzeba
                        drzewa = b.wczytaj_drzewa(b.DATA) if (b.DATA / "hf").is_dir() else {}
                    zd = b.zrodlo_z_drzewa(stem, meta, drzewa, tmp) if drzewa else None
                    if zd:
                        sciezka = zd[0]
            w = parsuj(str(sciezka)) if sciezka and pathlib.Path(sciezka).is_file() else {"jednostki": []}
            if not w["jednostki"] and stem not in ta:
                zap = b.tekst_z_ocr_zapasowy(stem, tmp)
                if zap:
                    w = parsuj(str(zap))
            yield stem, meta, w["jednostki"]


def _wejscie(meta, eli, reczne):
    for s in (meta.get("entryIntoForce"), meta.get("validFrom")):
        if s:
            return datetime.date.fromisoformat(s[:10])
    w = reczne.get(eli)
    d = data_z(w["cytat"]) if w else None
    if d:
        return d
    s = meta.get("announcementDate") or meta.get("promulgation")  # przyblizenie: ogloszenie + vacatio legis
    return datetime.date.fromisoformat(s[:10]) + datetime.timedelta(days=14) if s else None


def klucz_eli(eli):
    _, r, p = eli.split("/")
    return int(r), int(p)


def zapisz(sciezka, wynik):
    pathlib.Path(sciezka).write_text(json.dumps(wynik, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")


def main():
    ap = argparse.ArgumentParser()
    ap.add_argument("--out", required=True)
    ap.add_argument("--czesc", default="1/1")
    ap.add_argument("--scal", nargs="+")
    a = ap.parse_args()
    if a.scal:
        w = [x for p in a.scal for x in json.loads(pathlib.Path(p).read_text(encoding="utf-8"))]
        w.sort(key=lambda x: klucz_eli(x["eli"]))  # sortowanie stabilne: w akcie zostaje kolejnosc tekstu
        zapisz(a.out, w)
        print(f"scalone: {len(w)}")
        return
    import build_all as b
    i, n = (int(x) for x in a.czesc.split("/"))
    akty = json.loads((ROOT / "results" / "pokrycie_6129.json").read_text(encoding="utf-8"))["akty"]
    stems = sorted((x["akt"][3:].replace("/", "_") for x in akty), key=b.klucz)[i - 1::n]
    p = b.DATA / "wejscie_w_zycie.json"
    reczne = json.loads(p.read_text(encoding="utf-8")) if p.is_file() else {}
    wynik, pominiete = [], {"zmieniajaca": 0, "budzetowa": 0}
    z_kandydatem = dict(pominiete)
    bez_tekstu = 0
    for stem, meta, jednostki in teksty_aktow(stems):
        eli = "DU/" + stem.replace("_", "/")
        tytul = meta.get("title") or eli
        bez_tekstu += not jednostki
        k = kandydaci_aktu(jednostki, eli, tytul, _wejscie(meta, eli, reczne), int(stem.split("_")[0]))
        powod = pomijany(tytul)
        if powod:
            pominiete[powod] += 1
            z_kandydatem[powod] += bool(k)
        else:
            wynik += k
    zapisz(a.out, wynik)
    print(f"czesc {a.czesc}: aktow {len(stems)}, bez tekstu {bez_tekstu}, kandydatow {len(wynik)}, "
          f"pominiete {pominiete}, w tym z trafieniem {z_kandydatem} -> {a.out}")


if __name__ == "__main__":
    main()
