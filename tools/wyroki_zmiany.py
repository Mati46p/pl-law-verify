"""Czy przepis z wyroku TK zmieniono po wyroku (Refs #123).

Dowod: nowela ogloszona po dacie wyroku (z "Aktow zmieniajacych" ustawy), ktorej polecenie dotyczace TEJ ustawy zmienia,
uchyla albo dodaje ten przepis, jednostke podrzedna w nim albo zastepuje/uchyla jednostke nadrzedna. Polecenia czyta parser
nakladki (tools/nakladka/polecenia.py) z HTML noweli (data/html, data/nowele_html). Nie zgadujemy: brak HTML noweli albo
polecenie nierozpoznane nie jest dowodem, wpis zostaje.

Wyrok o przepisie zmieniajacym (art. 1 pkt 4 ustawy o zmianie ustawy X): rozwiazujemy go do jednostek ustawy X, ktore
polecenie zmienia; wpis odpada, gdy wszystkie zmieniono po wyroku.
"""
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent / "nakladka"))
import eli as eli_html  # noqa: E402
import polecenia  # noqa: E402

POZIOMY = {"art.": "art", "ust.": "ust", "pkt": "pkt", "lit.": "lit"}
USTAWA_ZMIENIAJACA_RE = re.compile(r"^\s*(?:Ustawa\s+z\s+dnia\s+\d+\s+\w+\s+\d{4}\s*r\.\s*)?o\s+zmianie\s", re.I)
DAWNE_BRZMIENIE_RE = re.compile(r"w\s+brzmieniu\s+(?:obowiązującym\s+)?(?:do|przed|sprzed)\s", re.I)
WYKONANY_RE = re.compile(r"wprowadza\s+się|otrzymuj\w+\s+brzmienie|dodaje\s+się|skreśla\s+się|uchyla\s+się|zastępuje\s+się|wchodz\w+\s+w\s+życie", re.I)
ID_RE = re.compile(r"(?:^|-)(arti|pass|para|pint|lett|tire)_([^-]+)")


def sciezka_adresu(adres: str) -> tuple:
    """"art. 263 ust. 7" -> (("art", "263"), ("ust", "7"))."""
    return tuple((POZIOMY[p], n) for p, n in re.findall(r"(art\.|ust\.|pkt|lit\.)\s*(\S+)", adres))


def sciezka_wezla(uid: str) -> tuple:
    return tuple((polecenia.RODZAJ_ELI[r], e.replace("_", "^").lower()) for r, e in ID_RE.findall(uid or ""))


def jednostki_operacji(op: dict) -> list[tuple]:
    """Jednostki ustawy, ktore operacja tworzy albo zmienia."""
    cel = tuple(op.get("cel") or ())
    if op["typ"] != "dodaj_po":
        return [cel] if cel else []
    nowe = op.get("nowe")
    rodzic = cel[:-1] if cel and cel[-1][0] == nowe else cel
    return [rodzic + ((nowe, str(e).lower()),) for e in op.get("etykiety") or []]


def dotyka(op: dict, przepis: tuple) -> bool:
    if op["typ"] == "zmiana_naglowka":
        return False
    for j in jednostki_operacji(op):
        if j[:len(przepis)] == przepis:  # ten przepis albo jednostka w nim
            return True
        # jednostka nadrzedna: tylko gdy zastapiona, uchylona albo dodana od nowa (zamiana wyrazow moze dotyczyc innej czesci)
        if przepis[:len(j)] == j and op["typ"] in ("zastap_jednostke", "uchyl", "dodaj_po"):
            return True
    return False


def pod_przepisem(wezel: tuple, przepis: tuple) -> bool:
    """Wezel noweli lezy w przepisie z wyroku (poziom ust. z id ELI moze nie wystepowac w adresie)."""
    if not wezel or wezel[0] != przepis[0]:
        return False
    reszta = iter(wezel[1:])
    return all(x in reszta for x in przepis[1:])


class Zmiany:
    def __init__(self, dane: pathlib.Path, dzis: str):
        self.dane, self.dzis = pathlib.Path(dane), dzis
        self._meta, self._wezly, self._ops, self._listy = {}, {}, {}, {}
        self.bez_tekstu: set = set()

    def meta(self, eli: str) -> dict:
        if eli not in self._meta:
            _, rok, poz = eli.split("/")
            p = self.dane / "acts" / rok / f"{poz}.json"
            self._meta[eli] = json.loads(p.read_text(encoding="utf-8")) if p.is_file() else self._z_listy(rok, int(poz))
        return self._meta[eli]

    def _z_listy(self, rok: str, poz: int) -> dict:
        """Tytul i data ogloszenia z data/lists, gdy aktu nie ma w data/acts (bez references)."""
        if rok not in self._listy:
            p = self.dane / "lists" / f"DU_{rok}.json"
            d = json.loads(p.read_text(encoding="utf-8")) if p.is_file() else []
            self._listy[rok] = {a["pos"]: a for a in (d["items"] if isinstance(d, dict) else d)}
        return self._listy[rok].get(poz, {})

    def wezly(self, eli: str) -> list:
        if eli not in self._wezly:
            _, rok, poz = eli.split("/")
            p = next((p for k in ("html", "nowele_html") if (p := self.dane / k / f"{rok}_{poz}.html").is_file()
                      and p.stat().st_size > 0), None)
            if p is None:
                self.bez_tekstu.add(eli)
            self._wezly[eli] = eli_html.wczytaj(p) if p else []
        return self._wezly[eli]

    def operacje(self, nowela: str, ustawa: str) -> list:
        """Polecenia noweli dotyczace ustawy."""
        k = (nowela, ustawa)
        if k not in self._ops:
            cel = polecenia.cel_z_tytulu(self.meta(ustawa).get("title") or "")
            self._ops[k] = polecenia.wyciagnij(self.wezly(nowela), cel)[0] if cel and self.wezly(nowela) else []
        return self._ops[k]

    def tekst(self, eli: str, przepis: tuple) -> str:
        """Tekst przepisu aktu (bez jednostek podrzednych) razem z poczatkiem jego artykulu; "" gdy brak HTML."""
        def szukaj(wezly):
            for w in wezly:
                s = sciezka_wezla(w.get("id") or "")
                if s and (s == przepis or s == przepis[:1]):
                    yield w.get("tekst") or ""
                yield from szukaj(w.get("dzieci") or [])
        return " ".join(szukaj(self.wezly(eli)))

    def _odniesienia(self, eli: str, rodzaj: str) -> list:
        return [x for x in (self.meta(eli).get("references") or {}).get(rodzaj, []) if x.get("id")]

    def zmiana_po(self, ustawa: str, przepis: tuple, data: str) -> str | None:
        """ELI noweli, ktora po dacie `data` zmienila przepis ustawy (juz obowiazujacej), albo None."""
        for x in sorted(self._odniesienia(ustawa, "Akty zmieniające"), key=lambda x: (x.get("date") or "", x["id"])):
            wejscie = x.get("date") or ""
            if (wejscie and (wejscie <= data or wejscie > self.dzis)) or x["id"] == ustawa:
                continue
            ogl = self.meta(x["id"]).get("announcementDate") or self.meta(x["id"]).get("promulgation") or ""
            if ogl <= data or (not wejscie and ogl > self.dzis):
                continue
            if any(dotyka(op, przepis) for op in self.operacje(x["id"], ustawa)):
                return x["id"]
        return None

    def cele_zmieniajace(self, akt: str, przepis: tuple) -> list[tuple]:
        """[(ustawa, jednostka)] zmieniane przez przepis `przepis` aktu `akt`; puste, gdy to nie przepis zmieniajacy."""
        wynik = []
        for x in self._odniesienia(akt, "Akty zmienione"):
            for op in self.operacje(akt, x["id"]):
                if op["typ"] != "zmiana_naglowka" and pod_przepisem(sciezka_wezla(op.get("zrodlo")), przepis):
                    wynik += [(x["id"], j) for j in jednostki_operacji(op)]
        return wynik

    def powod(self, eli: str, wpis: dict) -> str | None:
        """Powod pominiecia wpisu z held.json albo None (wpis zostaje)."""
        przepis, data = sciezka_adresu(wpis["adres"]), wpis.get("data_wyroku") or wpis.get("data_ogloszenia")
        if not przepis or not data:
            return None
        if DAWNE_BRZMIENIE_RE.search(wpis.get("cytat") or ""):
            return "wyrok dotyczy dawnego brzmienia"
        nowela = self.zmiana_po(eli, przepis, data)
        if nowela:
            return f"zmieniony po wyroku ustawą {nowela}"
        cele = self.cele_zmieniajace(eli, przepis)
        if not cele:
            # przepis zmieniajacy albo o wejsciu w zycie, ktorego celu nie umiemy wskazac: wykonal sie raz. Przepis przejsciowy ustawy
            # zmieniajacej zostaje, bo moze nadal dzialac (DU/2012/1548 art. 11)
            zmienia = USTAWA_ZMIENIAJACA_RE.search(self.meta(eli).get("title") or "") and WYKONANY_RE.search(self.tekst(eli, przepis))
            return "przepis ustawy zmieniającej: wykonany" if zmienia else None
        nowele = [self.zmiana_po(u, j, data) for u, j in cele]
        if all(nowele):
            return (f"przepis zmieniający; jednostki w {', '.join(sorted({u for u, _ in cele}))} zmienione po wyroku "
                    f"ustawą {', '.join(sorted(set(nowele)))}")
        return None


def oznacz(held: dict, dane: pathlib.Path, dzis: str) -> tuple[int, set]:
    """Dopisuje pole "pominiety" wpisom o przepisach zmienionych po wyroku. Zwraca (liczba, nowele bez HTML)."""
    z, n = Zmiany(dane, dzis), 0
    for eli, lista in held.items():
        for wpis in lista:
            powod = z.powod(eli, wpis)
            if powod:
                wpis["pominiety"] = powod
                n += 1
    return n, z.bez_tekstu
