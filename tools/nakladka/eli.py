"""HTML ELI (text.html) -> drzewo jednostek z cytatami (Refs #70).

Wezel: {id, rodzaj (arti|para|pint|lett|tire|inny), etykieta, tekst (tekst wlasny, z cudzyslowami), cytaty, dzieci}.
Cytat (cite-box) = lista pozycji: ("jednostka", wezel) albo ("tekst", str). Struktura odpowiada temu, co ELI
wystawia dla ustaw zmieniajacych (pro-rplc-text, cite-box) i dla t.j. (jednostki z id).
"""
import html as _html
import re
from html.parser import HTMLParser

VOID = {"br", "meta", "link", "img", "hr", "input"}


class _El:
    __slots__ = ("tag", "attrs", "ch")

    def __init__(self, tag, attrs):
        self.tag, self.attrs, self.ch = tag, dict(attrs), []

    def klasy(self) -> set:
        return set((self.attrs.get("class") or "").lower().split())


class _P(HTMLParser):
    def __init__(self):
        super().__init__(convert_charrefs=True)
        self.root = _El("root", [])
        self.st = [self.root]

    def handle_starttag(self, tag, attrs):
        e = _El(tag, attrs)
        self.st[-1].ch.append(e)
        if tag not in VOID:
            self.st.append(e)

    def handle_endtag(self, tag):
        for i in range(len(self.st) - 1, 0, -1):
            if self.st[i].tag == tag:
                del self.st[i:]
                return

    def handle_data(self, d):
        self.st[-1].ch.append(d)


PRZYPIS = "\ue000"  # slad po wycietym przypisie redakcyjnym; `spacja` zamienia go na odstep albo nic


def plaski(e, przed: str = "") -> str:
    if isinstance(e, str):
        return e
    if e.tag in ("script", "style"):
        return ""
    if e.tag == "a" and "gloss-link" in e.klasy():
        return PRZYPIS  # numer i tresc przypisu ELI ("7)Zmiana wymieniona w odnosniku 6 ...") w srodku zdania; pomija go tez parse_act.py (Refs #103)
    t, poprz = "", None
    for c in e.ch:
        x = plaski(c, przed + t)
        if (x and t and isinstance(c, _El) and c.tag == "i" and isinstance(poprz, _El) and poprz.tag == "i"
                and t[-1].isalnum() and x[0].isalnum()):
            t += " "  # sasiednie <I>I grupy</I><I>inwalidow</I> w t.j.: osobne wyrazy bez odstepu w HTML
        poprz = c
        if x and t and re.search(r"\^\d+[a-z]{0,2}$", t) and x[0].isalpha() and not re.match(r"[a-z]{1,2}", x):
            t += " "  # '23^1dodaje' -> '23^1 dodaje': indeks gorny skleja sie z nastepnym wyrazem
        t += x
    if (e.tag == "sup" and re.fullmatch(r"\s*\d{1,2}[a-z]{0,2}\s*", t)
            and re.search(r"\d[a-z]{0,2}$", przed) and not re.search(r"(?<![A-Za-z])[kcdm]?m$", przed)):
        return "^" + t.strip()  # indeks gorny (art. 449^1), konwencja jak w tekst_do_html
    return t


def spacja(s: str) -> str:
    if PRZYPIS in s:
        s = re.sub(rf"\s*{PRZYPIS}[\s{PRZYPIS}]*(?=[.,;:)”]|$)", "", s).replace(PRZYPIS, " ")
    return re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()


RODZAJE = {"arti": "arti", "para": "para", "pint": "pint", "lett": "lett", "tire": "tire"}


def _jednostka(e: _El) -> bool:
    return e.tag == "div" and "unit" in e.klasy() and any(k.startswith("unit_") for k in e.klasy())


def _zbierz(e: _El, w: dict) -> None:
    """Zbiera tekst wlasny, cytaty i dzieci jednostki/cite-body `e` do slownika `w`."""
    for c in e.ch:
        if isinstance(c, str):
            continue
        k = c.klasy()
        if _jednostka(c):
            w["dzieci"].append(_wezel(c))
        elif "cite-box" in k:
            w["cytaty"].append(_cytat(c))
        elif c.tag in ("script", "style") or "qmark-opn" in k or "qmark-cls" in k or "trailer" in k:
            continue
        elif c.tag == "h3":
            continue
        elif c.tag == "ul" and c.attrs.get("data-template") == "xEnum":
            _lista_tiret(c, w)
        elif c.tag == "div" and ("unit-inner" in k or "cite-body" in k):
            _zbierz(c, w)
        elif c.tag == "div" and (c.attrs.get("data-template") == "xText" or "pro-text" in k or "pro-rplc-text" in k
                                 or "pro-cite-text" in k):
            if any(isinstance(x, _El) and (_jednostka(x) or "cite-box" in x.klasy()) for x in c.ch):
                _zbierz(c, w)
            else:
                w["_t"].append(plaski(c))
        elif c.tag == "div":
            _zbierz(c, w)


def _ma_cytat_lub_jednostke(e: _El) -> bool:
    for x in e.ch:
        if isinstance(x, _El) and x.tag == "div":
            k = x.klasy()
            if "cite-box" in k or _jednostka(x) or _ma_cytat_lub_jednostke(x):
                return True
    return False


def _tiret_zbierz(e: _El, w: dict) -> None:
    """Jak _zbierz, ale schodzi przez dowolnie zagniezdzone div-y (li > div > div > xText + cite-box) i pomija sam znacznik '-'."""
    for c in e.ch:
        if isinstance(c, str):
            continue
        if c.tag == "div" and not _jednostka(c) and "cite-box" not in c.klasy() and "unit-inner" not in c.klasy() \
                and c.attrs.get("data-template") != "xText":
            if re.fullmatch(r"[\s\-–]*", plaski(c).replace("\xa0", " ")):
                continue  # znacznik tiretu
            if _ma_cytat_lub_jednostke(c):
                _tiret_zbierz(c, w)
                continue
        _zbierz(_owin(c), w)


def _owin(c: _El) -> _El:
    o = _El("div", [])
    o.ch.append(c)
    return o


def _lista_tiret(ul: _El, w: dict) -> None:
    """Refs #101: lista <ul data-template="xEnum"> (tiret bez wlasnej jednostki, np. polecenia '- pkt 1 otrzymuje brzmienie:'
    pod 'w ust. 1:') -> dzieci rodzaju tire; ich tekst i cytaty trafiaja do polecen z kontekstem rodzica."""
    for i, li in enumerate((x for x in ul.ch if isinstance(x, _El) and x.tag == "li"), 1):
        d = {"id": f"{w.get('id', '')}-tire_{i}", "rodzaj": "tire", "etykieta": str(i), "naglowek": "",
             "_t": [], "cytaty": [], "dzieci": []}
        _tiret_zbierz(li, d)
        d["tekst"] = spacja(" ".join(d.pop("_t")))
        w["dzieci"].append(d)


def _wezel(e: _El) -> dict:
    uid = e.attrs.get("id") or ""
    rodzaj = next((k[5:] for k in e.klasy() if k.startswith("unit_")), "inny")
    ost = uid.rsplit("-", 1)[-1]
    etyk = ost.split("_", 1)[1].replace("_", "^") if "_" in ost else ""  # id arti_449_1 = art. 449^1
    etyk = re.sub(r"(\^\d+)\^([a-z]+)$", r"\1\2", etyk)  # id arti_479_30_a = art. 479^30a
    w = {"id": uid, "rodzaj": rodzaj, "etykieta": etyk, "_t": [], "cytaty": [], "dzieci": []}
    h = next((c for c in e.ch if isinstance(c, _El) and c.tag == "h3"), None)
    w["naglowek"] = spacja(plaski(h)) if h is not None else ""
    _zbierz(e, w)
    w["tekst"] = spacja(" ".join(w.pop("_t")))
    return w


def _cytat(box: _El) -> list:
    body = next((c for c in box.ch if isinstance(c, _El) and "cite-body" in c.klasy()), box)
    w = {"_t": [], "cytaty": [], "dzieci": []}
    out = []
    for c in body.ch:
        if isinstance(c, str):
            if c.strip():
                out.append(("tekst", spacja(c)))
        elif _jednostka(c):
            out.append(("jednostka", _wezel(c)))
        elif c.tag == "ul" and c.attrs.get("data-template") == "xEnum":  # nowe brzmienie tiretu albo czesci wspolnej ("- ...")
            lista = {"dzieci": []}
            _lista_tiret(c, lista)
            out += [("jednostka", d) for d in lista["dzieci"]]
        else:
            tmp = {"_t": [], "cytaty": [], "dzieci": []}
            if c.tag == "div" and "cite-box" not in c.klasy():
                if any(isinstance(x, _El) and _jednostka(x) for x in c.ch):
                    _zbierz(c, tmp)
                    for d in tmp["dzieci"]:
                        out.append(("jednostka", d))
                    if tmp["_t"]:
                        out.append(("tekst", spacja(" ".join(tmp["_t"]))))
                else:
                    t = spacja(plaski(c))
                    if t:
                        out.append(("tekst", t))
    return out


def parsuj(tekst_html: str) -> list[dict]:
    """Wezly najwyzszego poziomu (artykuly) z calego dokumentu; kolejnosc dokumentu."""
    p = _P()
    p.feed(tekst_html)
    out = []

    def idz(e):
        for c in e.ch:
            if isinstance(c, str):
                continue
            if _jednostka(c):
                out.append(_wezel(c))
            else:
                idz(c)
    idz(p.root)
    return out


def wczytaj(sciezka) -> list[dict]:
    return parsuj(open(sciezka, encoding="utf-8", errors="replace").read())


def artykuly(wezly: list[dict]) -> list[dict]:
    """Splaszcza kontenery (rozdzialy, dzialy...) do listy artykulow w kolejnosci dokumentu."""
    out = []
    for w in wezly:
        if w["rodzaj"] == "arti":
            out.append(w)
        else:
            out += artykuly(w["dzieci"])
    return out


def wczytaj_artykuly(sciezka) -> list[dict]:
    return artykuly(wczytaj(sciezka))


def jednostki_nowela(wezly: list[dict]) -> list[dict]:
    """Wezly nowel do szukania polecen: artykuly oraz wszystko, co nie jest artykulem (np. przepisy poza art.)."""
    return artykuly(wezly)


_PREF = {"para": lambda e: f"{e}. ", "pass": lambda e: f"{e}. ", "pint": lambda e: f"{e}) ", "lett": lambda e: f"{e}) ", "tire": lambda e: "- "}


def _etykieta_zakresu(n: dict) -> str:
    """Etykieta artykulu-zakresu z id ELI ('...-arti_23-27' -> '23-27', 'arti_62d-62u' -> '62d-62u'); '' gdy to nie zakres."""
    m = re.search(r"(?:^|-)arti_([^-_]+(?:_\d+)?)-([^-_]+(?:_\d+)?)$", n.get("id") or "")
    return f"{m[1]}-{m[2]}".replace("_", "^") if m else ""


def _id_poddrzewa(n: dict) -> set:
    out = {n["id"]}
    for d in n["dzieci"]:
        out |= _id_poddrzewa(d)
    return out


def do_linii(arts: list[dict]) -> str:
    """Artykuly ELI -> tekst kanoniczny (Art. N. tekst / N. / N) / a) / -), ten sam co przyjmuje jednostki.Tekst.

    Refs #101: zakres pominietych artykulow (id arti_23-27) ma etykiete "23-27" (wczesniej "Art. ." doklejone do poprzedniej
    jednostki). Druga wersja czasowa tej samej jednostki (to samo id rodzenstwa, np. "(uchylony)" po zmianie z przyszla data)
    jest pomijana, bo Tekst i tak widzi tylko pierwsza, a reszta doklejala sie do jej tresci. Pominiecie zostaje tylko wtedy,
    gdy nie zmienia zbioru jednostek dokumentu (druga wersja bywa jedynym nosnikiem punktow): inaczej artykuly, w ktorych jednostka
    by zniknela, zostaja bez pomijania, a reszta dokumentu z pomijaniem (#103; wczesniej jeden artykul wylaczal je wszedzie)."""
    def render(pomijaj: bool, bez: frozenset = frozenset()):
        out = []
        pominieto = [False]

        def w(n, wolno):
            if n["rodzaj"] == "arti":
                wolno = (n["etykieta"] or _etykieta_zakresu(n)) not in bez
                et = n["etykieta"] or _etykieta_zakresu(n)
                out.append(f"Art. {et}. {n['tekst']}".rstrip())
            elif n["rodzaj"] in _PREF:
                out.append(_PREF[n["rodzaj"]](n["etykieta"]) + n["tekst"])
            wiele(n["dzieci"], wolno)

        def wiele(lista, wolno=True):
            widziane = {}
            for d in lista:
                if pomijaj and wolno and d["id"] and d["rodzaj"] in _PREF:
                    if d["id"] in widziane and _id_poddrzewa(d) <= widziane[d["id"]]:
                        pominieto[0] = True
                        continue
                    widziane.setdefault(d["id"], _id_poddrzewa(d))
                w(d, wolno)
        wiele(arts)
        return "\n".join(out) + "\n", pominieto[0]

    t, pominieto = render(True)
    if not pominieto:
        return t
    from jednostki import Tekst
    t0, _ = render(False)


    def zbior(x: str) -> set:
        return {u.sciezka for u in Tekst(x).jednostki}
    pelny = zbior(t0)
    rozne = zbior(t) ^ pelny
    if not rozne:
        return t
    t1, _ = render(True, frozenset(s[0][1] for s in rozne if s and s[0][0] == "art"))
    return t1 if zbior(t1) == pelny else t0
