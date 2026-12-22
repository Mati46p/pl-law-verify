"""Wyjatki od ogolnej daty wejscia noweli w zycie: "z wyjatkiem art. 1 pkt 3 lit. b, ktory wchodzi w zycie z dniem 1 stycznia 2019 r." (Refs #101).

Wynik: [(sciezka jednostki noweli, data ISO)]. Data ogolna noweli pochodzi z metadanych ELI, tu sa tylko wyjatki.
Nie zgadujemy: data zalezna od zdarzenia ("z dniem okreslonym w komunikacie"), zakres zawezony ("w zakresie art. 27e") albo tekst,
ktorego nie rozumiemy, nie daje wyjatku - taka czesc idzie z cala nowela, jak dotad."""
import calendar
import datetime as dt
import re

RANGI = ("art", "ust", "pkt", "lit", "tir")
RODZAJ = {"art.": "art", "ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit", "tiret": "tir"}
ID_RODZAJ = {"arti": "art", "pass": "ust", "para": "ust", "pint": "pkt", "lett": "lit", "tire": "tir"}
MIES = {k: i + 1 for i, k in enumerate("stycznia lutego marca kwietnia maja czerwca lipca sierpnia września października listopada grudnia".split())}
SLOWNIE = {k: i + 2 for i, k in enumerate("dwóch trzech czterech pięciu sześciu siedmiu ośmiu dziewięciu dziesięciu jedenastu dwunastu".split())}

WCHODZI = re.compile(r"wchodz\w*\s+w\s+życie")
LICZBA = r"(\d+|" + "|".join(SLOWNIE) + r")"
# "ogłoszenia" ustawy, a nie "ogłoszenia komunikatu ministra ...": za slowem konczy sie data
OGL = r"ogłoszenia(?:\s+(?:niniejszej\s+)?ustawy)?(?:\s+w\s+Dzienniku\s+Ustaw(?:\s+Rzeczypospolitej\s+Polskiej)?)?(?!\s*,\s*o\s+któr)(?=\s*(?:[,;:.–-]|$|(?:z|i|oraz|a|art)\b))"
OD_OGL = r"\s+od\s+(?:dnia|daty)\s+(?:jej\s+|jego\s+)?" + OGL
DZIEN = re.compile(r"\s*,?\s*(?:z\s+dniem|z\s+mocą\s+od(?:\s+dnia)?|od\s+dnia)\s+(\d{1,2})\s+(" + "|".join(MIES) + r")\s+(\d{4})(?:\s*r\.?|\s+roku)?")
Z_OGL = re.compile(r"\s*,?\s*z\s+dniem\s+(?:jej\s+)?" + OGL)
PO_OGL = re.compile(r"\s*,?\s*z\s+dniem\s+następującym\s+po\s+dniu\s+" + OGL)
PO_DNIACH = re.compile(r"\s*,?\s*po\s+upływie\s+" + LICZBA + r"\s+dni" + OD_OGL)
PO_MIES = re.compile(r"\s*,?\s*po\s+upływie\s+(?:" + LICZBA + r"\s+(miesi\w+|lat|roku)|(miesiąca|roku))" + OD_OGL)
PIERWSZEGO = re.compile(r"\s*,?\s*(?:z\s+)?pierwszego\s+dnia\s+miesiąca\s+następującego\s+po\s+miesiącu\s+" + OGL)
MOC = re.compile(r"\s*,?\s*z\s+mocą\s+od(?:\s+dnia)?\s+\d{1,2}\s+\w+\s+\d{4}(?:\s*r\.?|\s+roku)?")

ET = r"(?:\d+[a-ząćęłńóśźżA-Z]*(?:\^\d+[a-z]*)?|[a-zćłńśźż]{1,2}(?![\w.]))"
PORZ_TIR = {"pierwsz": "1", "drugi": "2", "trzeci": "3", "czwart": "4", "piąt": "5", "szóst": "6", "siódm": "7", "ósm": "8", "dziewiąt": "9", "dziesiąt": "10"}
ET_TIR = r"(?:" + "|".join(PORZ_TIR) + r")\w*"
ZAKRES = r"\s*[-–]\s*"
LISTA = ET + r"(?:" + ZAKRES + ET + r")?(?:(?:\s*,\s*|\s+i\s+|\s+oraz\s+|\s+lub\s+)" + ET + r"\)?(?:" + ZAKRES + ET + r")?)*"
LISTA_TIR = ET_TIR + r"(?:(?:\s*,\s*|\s+i\s+|\s+oraz\s+|" + ZAKRES + r")" + ET_TIR + r")*"
POZYCJA = re.compile(r"(?:(art\.|ust\.|§|pkt|lit\.)\s*(" + LISTA + r")\)?|(tiret)\s+(" + LISTA_TIR + r"))")
OBOJETNE = re.compile(r"^(?:[\s,;:–-]|\b(?:i|oraz|a|także|przepis\w*|z|wyjątkiem|tym|że)\b)*$")
ZAWEZENIE = re.compile(r"\bw\s+(?:zakresie|części|odniesieniu)\b|\bdotycz\w*|\bstosuj\w*|\bdodawan\w*")


def _miesiace(d: dt.date, n: int) -> dt.date:
    r, m = divmod(d.month - 1 + n, 12)
    r, m = d.year + r, m + 1
    return dt.date(r, m, min(d.day, calendar.monthrange(r, m)[1]))


def _data(t: str, poz: int, ogl: dt.date | None) -> tuple[str | None, int]:
    """Data zapisana od `poz` -> (ISO albo None, koniec zapisu)."""
    def liczba(x):
        return int(x) if x.isdigit() else SLOWNIE[x]
    if m := DZIEN.match(t, poz):
        try:
            return dt.date(int(m[3]), MIES[m[2]], int(m[1])).isoformat(), m.end()
        except ValueError:
            return None, m.end()
    d, m = None, None
    jeden = dt.timedelta(days=1)
    if m := Z_OGL.match(t, poz):
        d = ogl
    elif m := PO_OGL.match(t, poz):
        d = ogl and ogl + jeden
    elif m := PO_DNIACH.match(t, poz):
        d = ogl and ogl + dt.timedelta(days=liczba(m[1]) + 1)
    elif m := PO_MIES.match(t, poz):
        n = 1 if m[3] == "miesiąca" else 12 if m[3] else liczba(m[1]) * (1 if m[2].startswith("mies") else 12)
        d = ogl and _miesiace(ogl, n) + jeden
    elif m := PIERWSZEGO.match(t, poz):
        d = ogl and _miesiace(ogl.replace(day=1), 1)
    if not m:
        return None, poz
    k = MOC.match(t, m.end())  # "z dniem ogloszenia, z moca od dnia X": zmiana jest w tekscie od ogloszenia
    return d.isoformat() if d else None, k.end() if k else m.end()


def _etykiety(rodzaj: str, lista: str) -> list[str]:
    from polecenia import rozwin_liste
    if rodzaj != "tir":
        return rozwin_liste(lista.replace(")", "").lower())
    nry = [next(v for k, v in PORZ_TIR.items() if x.startswith(k)) for x in re.findall(ET_TIR, lista)]
    if len(nry) == 2 and re.search(ZAKRES, lista):
        return [str(i) for i in range(int(nry[0]), int(nry[1]) + 1)]
    return nry


def sciezki_zakresu(s: str) -> list[tuple]:
    """"art. 1 pkt 1, 2, pkt 7 lit. a, lit. b i art. 7" -> sciezki. Od zawezenia ("w zakresie ...") nic wiecej nie czytamy, a jednostka
    zawezona odpada; niezrozumialy fragment = cala lista pusta."""
    if re.search(r"\bustaw\w*\b|\bbrzmieniu\b", s):  # "art. 6 ust. 3 ustawy zmienianej w art. 15": to nie sa jednostki noweli
        return []
    z = ZAWEZENIE.search(s)
    zawezone = z is not None
    s = s[:z.start()] if z else s
    s = re.sub(r"\b(" + ET_TIR + r")\s+tiret\b", r"tiret \1", s)
    out: list[tuple] = []
    grupa: list[tuple] = []
    biez: list[tuple] = [()]
    poz = 0
    for m in POZYCJA.finditer(s):
        luka = s[poz:m.start()]
        if not OBOJETNE.match(luka):
            return []
        rodzaj = "tir" if m[3] else RODZAJ[m[1]]
        et = _etykiety(rodzaj, m[4] or m[2])
        glebiej = bool(biez[0]) and not luka.strip() and RANGI.index(rodzaj) > RANGI.index(biez[0][-1][0])
        if not glebiej:
            out += grupa
        if glebiej and len(biez) > 1:  # "pkt 1 i 2 lit. a": lit. nalezy do ostatniego punktu
            out += biez[:-1]
        rodzic = tuple(p for p in biez[-1] if RANGI.index(p[0]) < RANGI.index(rodzaj))
        if rodzaj != "art" and not rodzic:
            return []
        grupa = biez = [rodzic + ((rodzaj, e),) for e in et]
        poz = m.end()
    if not OBOJETNE.match(s[poz:]):
        return []
    return out + ([] if zawezone else grupa)


def _tekst(n: dict) -> str:
    return " ".join([n["tekst"]] + [_tekst(d) for d in n["dzieci"]])


def przepis(wezly: list[dict]) -> str | None:
    """Tekst ostatniego artykulu noweli o jej wejsciu w zycie."""
    for n in reversed(wezly):
        t = re.sub(r"\s+", " ", _tekst(n)).strip()
        if WCHODZI.search(t) and re.match(r"(?:\W*1\.\s*)?(?:Niniejsza\s+)?(?:ustawa|przepisy|dekret)\b", t, re.I):
            return t
    return None


def wyjatki(wezly: list[dict], ogloszenie: str | None) -> list[tuple[tuple, str]]:
    t = przepis(wezly)
    if not t:
        return []
    ogl = dt.date.fromisoformat(ogloszenie) if ogloszenie else None
    out: list[tuple[tuple, str]] = []
    poz, znana = None, False  # koniec poprzedniej daty; zakres wyjatku stoi miedzy nia a "ktore wchodza w zycie"
    for m in WCHODZI.finditer(t):
        data, koniec = _data(t, m.end(), ogl)
        if poz is not None and data:
            zakres = re.sub(r"\s*,?\s*[-–]?\s*któr[eya]\s*$", "", t[poz:m.start()])
            zakres = re.split(r"\bz\s+wyjątkiem\b:?|\bz\s+tym,?\s+że\b" + ("" if znana else "|;"), zakres)[-1]  # przed tym: data, ktorej nie znamy
            out += [(s, data) for s in sciezki_zakresu(zakres)]
        poz, znana = koniec, data is not None
    daty: dict[tuple, set] = {}
    for s, d in out:
        daty.setdefault(s, set()).add(d)
    return [(s, next(iter(d))) for s, d in daty.items() if len(d) == 1]  # ta sama jednostka z dwiema datami: nie wiadomo, ktora


ARTYKUL_HTML = re.compile(r'<div[^>]*\bclass="unit unit_arti\b[^>]*\bid="(?!\S*arti_\S*arti_)')


def artykul_wejscia(html: str) -> list[dict]:
    """Sam artykul o wejsciu w zycie ([] = brak): pelny rozbior duzych nowel to sekundy na kazda."""
    import eli
    poz = [m.start() for m in ARTYKUL_HTML.finditer(html)] + [len(html)]
    for a, b in zip(poz[-2::-1], poz[:0:-1]):
        if "wchodz" in html[a:b] and przepis(w := eli.artykuly(eli.parsuj(html[a:b]))):
            return w
    return []


def po_zmianach(wezly: list[dict], cel: dict | None, zmieniajace: list) -> list[dict]:
    """Artykul o wejsciu w zycie po pozniejszych zmianach (przesuniete daty): `zmieniajace` = pliki HTML ustaw zmieniajacych te nowele
    w kolejnosci. Zmiana, ktorej nie umiemy naniesc, zostawia tekst bez zmian."""
    import aplikator
    import eli
    import polecenia
    from jednostki import Tekst
    nr = wezly[0]["etykieta"] if wezly else None
    if not nr or not cel or not zmieniajace:
        return wezly
    T, zmiany = None, 0
    for f in zmieniajace:
        html = f.read_text(encoding="utf-8", errors="replace")
        if not re.search(r"art\.(?:&nbsp;|\s)*" + re.escape(nr) + r"\b", html):
            continue
        for op in polecenia.wyciagnij(eli.artykuly(eli.parsuj(html)), cel)[0]:
            if op["cel"] and op["cel"][0] == ("art", nr):
                T = T or Tekst(eli.do_linii(wezly))
                zmiany += aplikator.zastosuj(T, op) is None
    if not zmiany:
        return wezly
    tekst = " ".join(re.sub(r"^\s*(?:Art\.\s*[^\s.]+\.(?:\s*1\.)?|\d+[a-z]*\.|[^\s)]{1,5}\)|[-–])\s*", "", T.tekst_wlasny(u)) for u in T.jednostki)
    return [{**wezly[0], "tekst": re.sub(r"\(uchylon[ya]\)\s*[;,.]?", " ", tekst), "dzieci": []}]


def wyjatki_z_html(html: str, ogloszenie: str | None, cel: dict | None = None, zmieniajace=()) -> list[tuple[tuple, str]]:
    """Jak `wyjatki`, ale rozbiera tylko artykul o wejsciu w zycie, z uwzglednieniem jego pozniejszych zmian."""
    return wyjatki(po_zmianach(artykul_wejscia(html), cel, list(zmieniajace)), ogloszenie)


def sciezka_id(id_: str) -> tuple:
    """"chpt_2-arti_9-pint_1-lett_b" -> (("art", "9"), ("pkt", "1"), ("lit", "b"))."""
    out = []
    for cz in id_.split("-"):
        r, _, e = cz.partition("_")
        if r in ID_RODZAJ:
            out.append((ID_RODZAJ[r], re.sub(r"^(\d+[a-z]*)_(\d+)", r"\1^\2", e.lower())))
    return tuple(out)


def data_operacji(zrodlo: str, wyj: list[tuple[tuple, str]]) -> str | None:
    """Data z najdokladniejszego wyjatku obejmujacego jednostke noweli `zrodlo`; None = data ogolna noweli."""
    s = sciezka_id(zrodlo)
    traf = [(len(w), d) for w, d in wyj if s[:len(w)] == w]
    return max(traf)[1] if traf else None
