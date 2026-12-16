"""Drzewo jednostek tekstu bazowego (markdown LawCodex/lexifina, html_tj po normalizacji) z numerami wierszy (Refs #70).

Rozpoznawanie jednostek jak w tools/tekst_do_html.py (te same wyrazenia; tam do HTML z id, tu z zakresami wierszy,
bo nakladka edytuje tekst w miejscu): Art. N. -> art; N. / (N) / § N. -> ust; N) -> pkt; a) -> lit; - -> tiret.
Sciezka jednostki: krotka (rodzaj, etykieta), np. (("art","5"),("ust","2"),("pkt","3")).
"""
import html
import re
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent.parent
if str(TOOLS) not in sys.path:
    sys.path.insert(0, str(TOOLS))
from tekst_do_html import ART_RE, LIT_RE, PKT_RE, TIRET_RE, USTEP_RE  # noqa: E402

USTEP2_RE = re.compile(r"^\((\d+[a-z]{0,3})\)\s+(\S.*)$")
PAR_RE = re.compile(r"^§\s*(\d+[a-z]{0,3})\s*\?\.\s*(.*)$")
NAGLOWEK_RE = re.compile(r"^(?:#+\s*(?!Art\.)|(?:DZIAŁ|Dział|Rozdział|ROZDZIAŁ|Oddział|ODDZIAŁ|Tytuł|TYTUŁ|Księga|KSIĘGA|Część|CZĘŚĆ)\b)")
RANGA = {"art": 0, "ust": 1, "pkt": 2, "lit": 3, "tir": 4}
ODWROT = {v: k for k, v in RANGA.items()}


def normalizuj_html_tj(tekst: str) -> str:
    """Tekst z html_tj (surowy tekst HTML, puste wiersze, etykiety w osobnych wierszach) -> wiersze jednostek."""
    t = html.unescape(tekst).replace("\xa0", " ")
    w = [re.sub(r"[ \t]+", " ", x).strip() for x in t.split("\n")]
    w = [x for x in w if x]
    out, i = [], 0
    et = re.compile(r"^(Art\. ?\d+[a-z]{0,3}\.|\d+[a-z]{0,3}\.|\d+[a-z]{0,3}\)|[a-z]\)|[-–])$")
    while i < len(w):
        x = w[i]
        if et.match(x) and i + 1 < len(w):
            x = x + " " + w[i + 1]
            i += 1
        out.append(x)
        i += 1
    return "\n".join(out) + "\n"


def czysc(w: str) -> tuple[str, str]:
    """Wiersz -> (prefiks dekoracji, wiersz bez dekoracji markdown: wciecie, punktor listy)."""
    m = re.match(r"^(\s*(?:[-*]\s+)?)(.*)$", w)
    if m and re.match(r"^(\d+[a-z]{0,3}|[a-z])\s*\?\)", m[2]):
        return m[1], m[2]
    return "", w.strip()


def klasyfikuj(w: str):
    """-> (rodzaj, etykieta, reszta) albo None."""
    pref, c = czysc(w)
    m = ART_RE.match(c)
    if m:
        return "art", m[1], m[2]
    if (m := PAR_RE.match(c)):
        return "ust", m[1], m[2]
    if (m := USTEP_RE.match(c)):
        return "ust", m[2], m[3]  # grupa 1 to opcjonalny znak "§" (USTEP_RE ma 3 grupy)
    if (m := USTEP2_RE.match(c)):
        return "ust", m[1], m[2]
    if (m := PKT_RE.match(c)):
        return "pkt", m[1], m[2]
    if (m := LIT_RE.match(c)):
        return "lit", m[1], m[2]
    if (m := TIRET_RE.match(c)):
        return "tir", None, m[1]
    return None


class Jednostka:
    __slots__ = ("sciezka", "start", "wlasny_koniec", "koniec")

    def __init__(self, sciezka, start):
        self.sciezka, self.start, self.wlasny_koniec, self.koniec = sciezka, start, start + 1, start + 1


class Tekst:
    def __init__(self, tekst: str):
        self.linie = tekst.split("\n")
        if self.linie and self.linie[-1] == "":
            self.linie.pop()
        self.przebuduj()

    def przebuduj(self) -> None:
        L = self.linie
        art = ust = pkt = lit = None
        tir = 0
        gleb = 0
        widziane = set()
        jedn: list[Jednostka] = []
        self.styl = {}
        for i, w in enumerate(L):
            s = w.strip()
            if not s:
                continue
            if s.startswith(">"):
                continue
            w_cyt = gleb > 0 or s[0] in "„\"“"
            gleb = max(0, gleb + s.count("„") - s.count("”"))
            if w_cyt:
                continue
            k = klasyfikuj(w)
            if not k:
                continue
            rodzaj, et, _ = k
            if rodzaj == "art":
                sc = (("art", et),)
                nowa = (et, None, None, None, 0)
            elif art is None:
                continue
            elif rodzaj == "ust":
                sc = (("art", art), ("ust", et))
                nowa = (art, et, None, None, 0)
            elif rodzaj == "pkt":
                sc = (("art", art),) + ((("ust", ust),) if ust else ()) + (("pkt", et),)
                nowa = (art, ust, et, None, 0)
            elif rodzaj == "lit":
                if not pkt:
                    continue
                sc = (("art", art),) + ((("ust", ust),) if ust else ()) + (("pkt", pkt), ("lit", et))
                nowa = (art, ust, pkt, et, 0)
            else:
                et = str(tir + 1)
                sc = (("art", art),) + ((("ust", ust),) if ust else ()) + ((("pkt", pkt),) if pkt else ()) \
                    + ((("lit", lit),) if lit else ()) + (("tir", et),)
                nowa = (art, ust, pkt, lit, tir + 1)
            if sc in widziane:
                continue
            widziane.add(sc)
            art, ust, pkt, lit, tir = nowa
            self.styl.setdefault(rodzaj, (czysc(w)[0], w))
            jedn.append(Jednostka(sc, i))
        # zakresy: koniec = start nastepnej jednostki o randze <= (art, ust...), wlasny_koniec = start nastepnej jakiejkolwiek
        n = len(L)
        for idx, u in enumerate(jedn):
            nast = jedn[idx + 1].start if idx + 1 < len(jedn) else n
            u.wlasny_koniec = nast
            k = n
            for v in jedn[idx + 1:]:
                if len(v.sciezka) <= len(u.sciezka):
                    k = v.start
                    break
            u.koniec = k
        # przytnij zakresy do pierwszego naglowka strukturalnego i pustych wierszy na koncu
        for u in jedn:
            for fld in ("wlasny_koniec", "koniec"):
                e = getattr(u, fld)
                for j in range(u.start + 1, e):
                    if NAGLOWEK_RE.match(L[j].strip()):
                        e = j
                        break
                while e > u.start + 1 and not L[e - 1].strip():
                    e -= 1
                setattr(u, fld, e)
        self.jednostki = jedn
        self.idx = {u.sciezka: u for u in jedn}
        self.puste_miedzy = len(L) > 2 and any(not x.strip() for x in L[: min(40, len(L))])

    # --- odczyt ---
    def znajdz(self, sciezka):
        return self.idx.get(tuple(sciezka))

    def tekst_wlasny(self, u: Jednostka) -> str:
        return "\n".join(self.linie[u.start:u.wlasny_koniec])

    def tekst_calosci(self, u: Jednostka) -> str:
        return "\n".join(self.linie[u.start:u.koniec])

    def dzieci(self, u: Jednostka):
        n = len(u.sciezka)
        return [v for v in self.jednostki if v.start >= u.start and v.koniec <= u.koniec and len(v.sciezka) == n + 1
                and v.sciezka[:n] == u.sciezka and v is not u]

    # --- zapis ---
    def podmien_wiersze(self, od: int, do: int, nowe: list[str]) -> None:
        self.linie[od:do] = nowe
        self.przebuduj()

    def tekst(self) -> str:
        return "\n".join(self.linie) + "\n"
