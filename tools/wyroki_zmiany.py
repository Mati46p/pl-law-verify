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

MIESIACE = {m: i for i, m in enumerate("stycznia lutego marca kwietnia maja czerwca lipca sierpnia września października listopada grudnia".split(), 1)}
POZIOMY = {"art.": "art", "ust.": "ust", "pkt": "pkt", "lit.": "lit"}
USTAWA_ZMIENIAJACA_RE = re.compile(r"^\s*(?:Ustawa\s+z\s+dnia\s+\d+\s+\w+\s+\d{4}\s*r\.\s*)?o\s+zmianie\s", re.I)
DAWNE_BRZMIENIE_RE = re.compile(r"w\s+brzmieniu\s+(?:obowiązującym\s+)?(?:do|przed|sprzed)\s", re.I)
WYKONANY_RE = re.compile(r"wprowadza\s+się|otrzymuj\w+\s+brzmienie|dodaje\s+się|skreśla\s+się|uchyla\s+się|zastępuje\s+się|wchodz\w+\s+w\s+życie", re.I)
# przepis przejsciowy ustawy zmieniajacej z wyrazna oznaka jednorazowosci w jego tresci
JEDNORAZOWY_RE = re.compile(r"\bDo\s+spraw\s+wszczętych")
DO_DNIA_RE = re.compile(r"\bdo\s+dnia\s+\d{1,2}\s+\w+\s+(\d{4})\s*r\.")
ROK_RE = re.compile(r"\b(?:Za|za|w)\s+(\d{4})\s*r\.")
ID_RE = re.compile(r"(?:^|-)(arti|pass|para|pint|lett|tire)_([^-]+)")


def sciezka_adresu(adres: str) -> tuple:
    """"art. 263 ust. 7" -> (("art", "263"), ("ust", "7"))."""
    return tuple((POZIOMY[p], n) for p, n in re.findall(r"(art\.|ust\.|pkt|lit\.)\s*(\S+)", adres))


def sciezka_wezla(uid: str) -> tuple:
    return tuple((polecenia.RODZAJ_ELI[r], e.replace("_", "^").lower()) for r, e in ID_RE.findall(uid or ""))


def jednostki_operacji(op: dict) -> list[tuple]:
    """Jednostki ustawy, ktore operacja tworzy albo zmienia."""
    if op["typ"] == "zastap_strukture":  # caly rozdzial: artykuly w nowej tresci
        return [(("art", str(a["etykieta"]).lower()),) for a in op.get("artykuly") or []]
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
        if przepis[:len(j)] == j and op["typ"] in ("zastap_jednostke", "uchyl", "dodaj_po", "zastap_strukture"):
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
            ops = polecenia.wyciagnij(self.wezly(nowela), cel)[0] if cel and self.wezly(nowela) else []
            if not ops and cel and "," in cel["ogon"] and self.wezly(nowela):
                # tytul ustawy zmienial sie po drodze: nowela cytuje inny dalszy ciag
                ops = polecenia.wyciagnij(self.wezly(nowela), {**cel, "ogon": cel["ogon"].split(",")[0]})[0]
            self._ops[k] = ops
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

    def jednorazowy(self, eli: str, przepis: tuple) -> bool:
        """Tresc przepisu (z ustepem, do ktorego odsyla) mowi o zamknietym okresie albo sprawach w toku."""
        tekst = self.tekst(eli, przepis)
        for n in re.findall(r"o\s+któr\w+\s+mowa\s+w\s+ust\.\s*(\d+)", tekst):
            tekst += " " + self.tekst(eli, przepis[:1] + (("ust", n),))
        tekst = re.sub(r"\(Dz\.\s*U\.[^)]*\)", " ", tekst)
        rok = int(eli.split("/")[1])  # "w 1939 r." to nie okres obowiazywania noweli
        minal = any(int(r) < int(self.dzis[:4]) for r in DO_DNIA_RE.findall(tekst))
        return bool(JEDNORAZOWY_RE.search(tekst)) or minal or any(rok <= int(r) <= rok + 1 for r in ROK_RE.findall(tekst))

    def utracil(self, eli: str, przepis: tuple) -> bool:
        """Tekst aktualny aktu ma przy tej jednostce albo jej artykule "(utracil moc)" lub "(uchylony)"."""
        _, rok, poz = eli.split("/")
        p = self.dane / "tekst_aktualny" / f"{rok}_{poz}.txt"
        if not p.is_file():
            return False
        m = re.search(rf"^### Art\. {re.escape(przepis[0][1])}\.(.*?)(?=^### |\Z)", p.read_text(encoding="utf-8"), re.M | re.S)
        if not m:
            return False
        if re.match(r"\s*\((?:utraci|uchyl)", m.group(1)):
            return True
        nr = re.escape(przepis[-1][1])
        znak = {"ust": rf"(?:{nr}\.|§\s*{nr}\.)", "pkt": rf"{nr}\)", "lit": rf"{nr}\)"}.get(przepis[-1][0])
        return bool(znak and re.search(rf"(?<!\w){znak}\s*\((?:utraci|uchyl)", m.group(1)))

    def zastapiony(self, ustawa: str, przepis: tuple, nadane: str, data: str) -> bool:
        """Brzmienie nadane ustawa z dnia `nadane` zastapiono jeszcze przed wyrokiem (ogloszonym po `data`)."""
        for x in self._odniesienia(ustawa, "Akty zmieniające"):
            m = self.meta(x["id"])
            ogl = m.get("announcementDate") or m.get("promulgation") or ""
            t = re.search(r"z\s+dnia\s+(\d{1,2})\s+(\w+)\s+(\d{4})", m.get("title") or "")
            if not t or not (nadane < ogl <= data) or (x.get("date") or "9") > data:
                continue
            dzien = f"{t[3]}-{MIESIACE.get(t[2], 0):02d}-{int(t[1]):02d}"
            if dzien <= nadane:
                continue
            if any(op["typ"] in ("zastap_jednostke", "uchyl") and jednostki_operacji(op)
                   and przepis[:len(jednostki_operacji(op)[0])] == jednostki_operacji(op)[0]
                   for op in self.operacje(x["id"], ustawa)):
                return True
        return False

    def powod(self, eli: str, wpis: dict) -> str | None:
        """Powod pominiecia wpisu z held.json albo None (wpis zostaje)."""
        przepis, data = sciezka_adresu(wpis["adres"]), wpis.get("data_wyroku") or wpis.get("data_ogloszenia")
        if not przepis or not data:
            return None
        if wpis.get("dawne_brzmienie") or DAWNE_BRZMIENIE_RE.search(wpis.get("cytat") or ""):
            return "wyrok dotyczy dawnego brzmienia"
        if wpis.get("brzmienie_z_dnia") and self.zastapiony(eli, przepis, wpis["brzmienie_z_dnia"], data):
            return "wyrok dotyczy dawnego brzmienia"
        if przepis[-1][0] == "lit" and not wpis.get("w_zakresie") and self.utracil(eli, przepis):
            return "litera utraciła moc i jest tak oznaczona w tekście"
        nowela = self.zmiana_po(eli, przepis, data)
        if nowela:
            return f"zmieniony po wyroku ustawą {nowela}"
        cele = self.cele_zmieniajace(eli, przepis)
        zmieniajaca = USTAWA_ZMIENIAJACA_RE.search(self.meta(eli).get("title") or "")
        if cele:
            nowele = [self.zmiana_po(u, j, data) for u, j in cele]
            if all(nowele):
                return (f"przepis zmieniający; jednostki w {', '.join(sorted({u for u, _ in cele}))} zmienione po wyroku "
                        f"ustawą {', '.join(sorted(set(nowele)))}")
            if zmieniajaca:
                # wykonany, ale gdy zmieniona jednostka nadal obowiazuje, wadliwe brzmienie stoi w ustawie zmienianej (DU/2005/66 art. 1 pkt 1)
                obalone = all(n or self.utracil(u, j) for n, (u, j) in zip(nowele, cele))
                return "przepis ustawy zmieniającej: wykonany, a zmieniona jednostka już nie obowiązuje" if obalone else None
        if not zmieniajaca:
            return None
        # przepis zmieniajacy albo o wejsciu w zycie wykonal sie raz, takze gdy celu nie umiemy wskazac
        if WYKONANY_RE.search(self.tekst(eli, przepis)):
            return "przepis ustawy zmieniającej: wykonany"
        # przejsciowy zostaje, chyba ze sam mowi, ze byl jednorazowy
        if self.jednorazowy(eli, przepis):
            return "przepis przejściowy ustawy zmieniającej: jednorazowy"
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
