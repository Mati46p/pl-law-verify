"""Drzewo struktury z HF (dziennik-ustaw*-md.parquet, kolumna tree) -> HTML czytany przez parse_act.Parser.

Po co: teksty jednolite i czesc ustaw pierwotnych API Sejmu ma tylko w PDF (pusty HTML); Hugging Face ma
z nich drzewo (art/par/ust/pkt/lit/tir). Generujemy ten sam kod jednostek co ELI:
<div class="unit unit_arti pro-text" id="arti_5-para_2">Art. 5. ... <div class="unit unit_para ...">.

Uzycie: tree_do_html(tree) -> str; wczytaj_drzewa(data_dir) -> mapping eli -> tree (lazy).
Znane ograniczenie (#44, nie do naprawy w parserze): drzewa HF same gubia czesc jednostek (wezel bez numeru, pominiete
ustepy/punkty), wiec liczba jednostek z drzewa bywa mniejsza niz w tekscie z ELI. Konwerter przepisuje drzewo wiernie i
niczego nie odtwarza; usterki z tego powodu to blad danych HF, nie parsera (rozpoznac po znaczniku "[drzewo HF]" w logu build_all).
Wersja tekstu: TJ ma tresc w annexes[].body (body to obwieszczenie), ustawa pierwotna w body.
"""
import collections.abc
import glob
import html
import json
import os
import pathlib
import re

# rodzaj w drzewie -> (rodzaj ELI, prefiks numeru w tekscie jednostki)
RODZAJE = {"art": "arti", "par": "para", "ust": "para", "pkt": "pint", "lit": "lett", "tir": "tire", "tiret": "tire"}
SUP = {"¹": "1", "²": "2", "³": "3", "⁰": "0", "⁴": "4", "⁵": "5", "⁶": "6", "⁷": "7", "⁸": "8", "⁹": "9",
       "ᵃ": "a", "ᵇ": "b", "ᶜ": "c", "ᵈ": "d", "ᵉ": "e", "ᶠ": "f", "ᵍ": "g", "ʰ": "h", "ⁱ": "i", "ʲ": "j",
       "ᵏ": "k", "ˡ": "l", "ᵐ": "m", "ⁿ": "n", "ᵒ": "o", "ᵖ": "p", "ʳ": "r", "ˢ": "s", "ᵗ": "t", "ᵘ": "u",
       "ᵛ": "v", "ʷ": "w", "ˣ": "x", "ʸ": "y", "ᶻ": "z"}
PRZYPIS_RE = re.compile(r"\[\^\w+\]")


def _sup_na_ascii(s: str) -> str:
    return "".join(SUP.get(c, c) for c in s)


def id_numeru(num: str) -> str:
    """"1031¹" -> "1031_1", "39b¹" -> "39b_1" (jak ELI: indeks gorny po podkresleniu); '-' ASCII zamieniony (separator id)."""
    wynik, w_sup = [], False
    for c in num.strip():
        if c in SUP:
            if not w_sup:
                wynik.append("_")
            w_sup = True
            wynik.append(SUP[c])
        else:
            w_sup = False
            wynik.append("–" if c == "-" else c)
    return "".join(wynik)


def _html_tekstu(s: str) -> str:
    """Tekst z indeksami gornymi -> HTML z <sup> (parser zamienia <sup> na ^)."""
    # przypisy Markdown "[^9]" (odsylacz do przypisu, np. "art. 47[^9]") nie sa tekstem przepisu;
    # zostawione rozbijaja rozpoznanie odeslan do innych aktow
    s = PRZYPIS_RE.sub("", s)
    wynik, bufor = [], []

    def zrzut() -> None:
        if bufor:
            wynik.append("<sup>" + html.escape(_sup_na_ascii("".join(bufor))) + "</sup>")
            bufor.clear()

    for c in s:
        if c in SUP:
            bufor.append(c)
        else:
            zrzut()
            wynik.append(html.escape(c, quote=False))
    zrzut()
    return "".join(wynik)


def _prefiks(rodzaj: str, num: str | None) -> str:
    n = _html_tekstu(num) if num else ""
    return {"art": f"Art. {n}.", "par": f"§ {n}.", "ust": f"{n}.", "pkt": f"{n})", "lit": f"{n})", "tir": "–", "tiret": "–"}[rodzaj]


def _wezel(n: dict, przodkowie: str, licznik: dict, wyj: list) -> None:
    typ = n.get("type")
    tekst = n.get("text") or ""
    if typ in RODZAJE:
        num = n.get("num")
        if typ in ("tir", "tiret"):
            licznik[przodkowie] = licznik.get(przodkowie, 0) + 1
            num = num or str(licznik[przodkowie])
        if not num:
            typ = "text"  # jednostka bez numeru: zwykly tekst, nie jednostka
        else:
            rodz = RODZAJE[typ]
            jid = (przodkowie + "-" if przodkowie else "") + f"{rodz}_{id_numeru(num)}"
            wyj.append(f'<div class="unit unit_{rodz} pro-text" id="{html.escape(jid)}">'
                       f'{_prefiks(typ, None if typ in ("tir", "tiret") else num)} {_html_tekstu(tekst)}')
            dzieci_licznik: dict = {}
            for d in n.get("children") or []:
                _wezel(d, jid, dzieci_licznik, wyj)
            wyj.append("</div>")
            return
    if typ == "heading":
        return  # naglowki dzialow nie sa jednostkami; pomijamy
    if typ == "text" and n.get("quoted"):
        wyj.append(f'<div class="pro-cite-text">{_html_tekstu(tekst)}</div>')
    elif tekst:
        wyj.append(f"<div>{_html_tekstu(tekst)}</div>")
    for d in n.get("children") or []:
        _wezel(d, przodkowie, licznik, wyj)


def _ma_art(wezly: list) -> bool:
    for n in wezly or []:
        if n.get("type") == "art" or _ma_art(n.get("children")):
            return True
    return False


def tree_do_html(tree) -> str:
    """Drzewo (dict albo JSON) -> HTML. TJ (art tylko w annexes) bierze zalaczniki, inaczej body."""
    if isinstance(tree, str):
        tree = json.loads(tree)
    body = tree.get("body") or []
    zalaczniki = [a.get("body") or [] for a in tree.get("annexes") or []]
    czesci = [body] if _ma_art(body) else [z for z in zalaczniki if _ma_art(z)] or [body]
    wyj: list[str] = ['<html><body>']
    for czesc in czesci:
        licznik: dict = {}
        for n in czesc:
            _wezel(n, "", licznik, wyj)
    wyj.append("</body></html>")
    return "\n".join(wyj)


class Drzewa(collections.abc.Mapping):
    """eli -> drzewo; indeks z kolumny eli i polozenia wiersza, drzewo czytane dopiero na zadanie.

    Czytana jest cala grupa wierszy i zostaje w pamieci tylko ostatnia: sasiednie akty leza w tej samej grupie,
    a filtr pyarrow po `eli` przegladal za kazdym razem caly plik (2 s na akt, 9 tys. aktow w build_all)."""

    def __init__(self, data_dir) -> None:
        self._plik: dict[str, str] = {}
        self._miejsce: dict[tuple[str, str], tuple[int, int]] = {}  # (plik, eli) -> (grupa, wiersz) pierwszego wiersza
        self._grupa: tuple | None = None  # ((plik, grupa), kolumna tree)
        self._cache: dict[str, dict | None] = {}
        try:
            import pyarrow.compute as pc
            import pyarrow.parquet as pq
        except ImportError:
            print("tree_to_html: brak pyarrow, drzewa HF niedostepne")
            self._pq = None
            return
        self._pq = pq
        for f in sorted(glob.glob(os.path.join(str(data_dir), "hf", "dziennik-ustaw*md.parquet"))):
            # indeks tylko wierszy Z drzewem (po jednej grupie: nie trzymamy drzew w pamieci)
            for g in range(pq.read_metadata(f).num_row_groups):
                t = self._czytaj_grupe(f, g, ["eli", "tree"])
                ma = pc.greater(pc.binary_length(t.column("tree")), 0).to_pylist()
                for w, (eli, jest) in enumerate(zip(t.column("eli").to_pylist(), ma)):
                    self._miejsce.setdefault((f, eli), (g, w))
                    if jest:
                        self._plik.setdefault(eli, f)

    def _czytaj_grupe(self, plik: str, grupa: int, kolumny: list[str]):
        with self._pq.ParquetFile(plik) as p:  # zamykany od razu: Windows nie usunie otwartego pliku
            return p.read_row_group(grupa, columns=kolumny)

    def _surowe(self, eli: str) -> str | None:
        f = self._plik[eli]
        g, w = self._miejsce[f, eli]
        if self._grupa is None or self._grupa[0] != (f, g):
            self._grupa = None  # zwolnij poprzednia przed wczytaniem nastepnej
            self._grupa = ((f, g), self._czytaj_grupe(f, g, ["tree"]).column("tree"))
        return self._grupa[1][w].as_py()

    def __getitem__(self, eli: str):
        if eli not in self._plik:
            raise KeyError(eli)
        if eli not in self._cache:
            surowe = self._surowe(eli)
            self._cache[eli] = json.loads(surowe) if surowe else None
            while len(self._cache) > 4:  # drzewa bywaja duze: trzymamy tylko ostatnie
                del self._cache[next(iter(self._cache))]
        if self._cache[eli] is None:
            raise KeyError(eli)  # wiersz bez drzewa
        return self._cache[eli]

    def __contains__(self, eli) -> bool:
        return eli in self._plik  # indeks zawiera tylko wiersze z drzewem

    def __iter__(self):
        return iter(self._plik)

    def __len__(self) -> int:
        return len(self._plik)


def wczytaj_drzewa(data_dir) -> Drzewa:
    return Drzewa(pathlib.Path(data_dir))
