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


def plaski(e) -> str:
    if isinstance(e, str):
        return e
    if e.tag in ("script", "style"):
        return ""
    if e.tag == "a" and "gloss-link" in e.klasy():
        return " "  # odnosnik redakcyjny z tekstem przypisu w srodku ("20)Przez art. 1 pkt 2 ..."), nie tresc przepisu; jak w parse_act.py
    out = []
    for c in e.ch:
        t = plaski(c)
        # sasiednie <I>..</I><I>..</I> w t.j. (zmienione wyrazy) nie maja miedzy soba spacji: "I grupy" + "inwalidow"
        if out and isinstance(c, _El) and c.tag == "i" and out[-1][0] == "i" and not out[-1][1].endswith(" ") and not t.startswith(" "):
            out.append(("", " "))
        out.append((c.tag if isinstance(c, _El) else "", t))
    return "".join(t for _, t in out)


def spacja(s: str) -> str:
    s = re.sub(r"\s+", " ", s.replace("\xa0", " ")).strip()
    s = re.sub(r" (?=[,;.:)”])", "", s)
    return re.sub(r"(?<=[(„]) ", "", s)  # po wycieciu przypisu zostaje spacja przed znakiem interpunkcyjnym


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


def _wezel(e: _El) -> dict:
    uid = e.attrs.get("id") or ""
    rodzaj = next((k[5:] for k in e.klasy() if k.startswith("unit_")), "inny")
    ost = uid.rsplit("-", 1)[-1]
    etyk = ost.split("_", 1)[1] if "_" in ost else ""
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


def _id_dubli(arts: list[dict]) -> dict:
    """id jednostki -> ile razy wystepuje w drzewie (ELI t.j. powtarza jednostke z wersja przyszla, np. "(uchylony)20)Przez art. 1 pkt 2 ..."
    albo nowym brzmieniem po dacie wejscia zmiany). Parser tools/parse_act.py nadaje drugiemu wystapieniu sufiks "~2" i zapisuje
    usterke zrodla `id_zdublowany`; tu czytamy wersje obowiazujaca, czyli pierwsze wystapienie."""
    licz: dict = {}

    def idz(n):
        if n["id"]:
            licz[n["id"]] = licz.get(n["id"], 0) + 1
        for d in n["dzieci"]:
            idz(d)
    for a in arts:
        idz(a)
    return licz


def do_linii(arts: list[dict], bez_dubli: bool = True) -> str:
    """Artykuly ELI -> tekst kanoniczny (Art. N. tekst / N. / N) / a) / -), ten sam co przyjmuje jednostki.Tekst.
    bez_dubli: drugie i dalsze wystapienie tego samego id (wraz z poddrzewem) jest pomijane (wersja przyszla, patrz _id_dubli)."""
    out = []
    widziane: set = set()

    def w(n, art=False):
        if bez_dubli and n["id"]:
            if n["id"] in widziane:
                return
            widziane.add(n["id"])
        if n["rodzaj"] == "arti":
            out.append(f"Art. {n['etykieta']}. {n['tekst']}".rstrip())
        elif n["rodzaj"] in _PREF:
            out.append(_PREF[n["rodzaj"]](n["etykieta"]) + n["tekst"])
        for d in n["dzieci"]:
            w(d)
    for a in arts:
        w(a)
    return "\n".join(out) + "\n"
