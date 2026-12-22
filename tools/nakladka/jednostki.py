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

USTEP2_RE = re.compile(r"^\((\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?)\)\s+(\S.*)$")
# Zakres pominietych/uchylonych artykulow w t.j. ELI (id arti_23-27): "Art. 23-27. (pominiete)" to jedna jednostka (Refs #101).
ART_ZAKRES_RE = re.compile(r"^Art\.\s*(\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?-\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?)\s*\.\s*(.*)$")
# Podpunkty z litera podwojna ("aa)", "da)"); LIT_RE z tekst_do_html lapie tylko pojedyncza litere (Refs #101).
LIT2_RE = re.compile(r"^([a-z]{2,3})\s*\)\s*(.*)$")
PAR_RE = re.compile(r"^§\s*(\d+[a-z]{0,6}(?:\^\d+)?)\s*\?\.\s*(.*)$")
NAGLOWEK_RE = re.compile(r"^(?:#+\s*(?!Art\.)|(?:DZIAŁ|Dział|Rozdział|ROZDZIAŁ|Oddział|ODDZIAŁ|Tytuł|TYTUŁ|Księga|KSIĘGA|Część|CZĘŚĆ)\b)")
RANGA = {"art": 0, "ust": 1, "pkt": 2, "lit": 3, "tir": 4}
ODWROT = {v: k for k, v in RANGA.items()}


def normalizuj_html_tj(tekst: str) -> str:
    """Tekst z html_tj (surowy tekst HTML, puste wiersze, etykiety w osobnych wierszach) -> wiersze jednostek."""
    t = html.unescape(tekst).replace("\xa0", " ")
    w = [re.sub(r"[ \t]+", " ", x).strip() for x in t.split("\n")]
    w = [x for x in w if x]
    out, i = [], 0
    et = re.compile(r"^(Art\. ?\d+[a-z]{0,6}(?:\^\d+)?\.|\d+[a-z]{0,6}(?:\^\d+)?\.|\d+[a-z]{0,6}(?:\^\d+)?\)|[a-z]\)|[-–])$")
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
    if m and re.match(r"^(\d+[a-z]{0,6}(?:\^\d+)?|[a-z])\s*\?\)", m[2]):
        return m[1], m[2]
    return "", w.strip()


def klasyfikuj(w: str):
    """-> (rodzaj, etykieta, reszta) albo None."""
    pref, c = czysc(w)
    m = ART_RE.match(c)
    if m:
        return "art", m[1], m[2]
    if (m := ART_ZAKRES_RE.match(c)):
        return "art", m[1], m[2]
    if (m := PAR_RE.match(c)):
        return "ust", m[1], m[2]
    if (m := USTEP_RE.match(c)):
        return "ust", m[2], m[3]  # grupa 1 to opcjonalny znak "§" (USTEP_RE ma 3 grupy)
    if (m := USTEP2_RE.match(c)):
        return "ust", m[1], m[2]
    if (m := PKT_RE.match(c)):
        return "pkt", m[1], m[2]
    if (m := LIT_RE.match(c)) or (m := LIT2_RE.match(c)):
        return "lit", m[1], m[2]
    if (m := TIRET_RE.match(c)):
        return "tir", None, m[1]
    return None


_SKR = {"art", "ust", "pkt", "poz", "lit", "nr", "r", "zm", "tj", "w", "s", "ok", "cz", "tiret", "oraz", "i", "lub", "z", "do", "od", "na", "po"}
_KAND = re.compile(r"(?<=[.;:] )(\d+)([a-z]{0,6}(?:\^\d+)?)(\.|\))(?= \S)|(?<=[.;:] )([a-z])(\))(?= \S)")


def _nastepnik(poprz, num: int, suf: str) -> bool:
    """Czy (num, suf) jest naturalnym nastepnikiem etykiety poprz = (num, suf)."""
    pn, ps = poprz
    if num == pn and suf and (ps == "" and suf == "a" or ps and len(suf) == len(ps) and ord(suf[-1]) == ord(ps[-1]) + 1 and suf[:-1] == ps[:-1]):
        return True
    return num == pn + 1 and suf == ""


def podziel_scalone(w: str) -> list[str]:
    """Wiersz z kilkoma jednostkami w jednym akapicie ('7a. ... 7b. ...', '1) ... 2) ...') -> osobne wiersze.

    Dzieli tylko na etykiecie po koncu zdania ('.', ';', ':'), poza cudzyslowem, gdy poprzedni wyraz nie jest
    skrotem odesla (art., ust., poz., nr...) i etykieta jest nastepnikiem poprzedniej tego samego rodzaju
    (albo poczatkiem listy pkt/lit). Fragment poprzedzony czyms innym zostaje w jednym wierszu."""
    if len(w) < 12 or w[0] in " >#*|":
        return [w]
    k = klasyfikuj(w)
    if not k or k[0] == "tir":
        return [w]
    ost = {}
    if k[0] in ("ust", "pkt"):
        m = re.match(r"^\(?(\d+)([a-z]{0,6}(?:\^\d+)?)", czysc(w)[1].lstrip("§ "))
        if m:
            ost[k[0]] = (int(m[1]), m[2])
    elif k[0] == "lit" and len(k[1]) == 1:
        ost["lit"] = (ord(k[1]) - 96, "")
    cuts = []
    gleb = 0
    pos = 0
    kand = list(_KAND.finditer(w))
    if not kand:
        return [w]
    for m in kand:
        gleb = w.count("„", 0, m.start()) - w.count("”", 0, m.start())
        if gleb > 0:
            continue
        pre = w[:m.start() - 2]
        mw = re.search(r"([^\W\d_]+)$", pre)
        if mw and mw[1].lower() in _SKR and w[m.start() - 2] == ".":
            continue
        if m[1]:
            num, suf, kon = int(m[1]), m[2], m[3]
            rodz = "ust" if kon == "." else "pkt"
            lab = (num, suf)
        else:
            rodz, num, suf = "lit", ord(m[4]) - 96, ""
            lab = (num, "")
        prev = ost.get(rodz)
        if prev is None:
            if rodz == "ust" or lab != (1, ""):
                continue
        elif not _nastepnik(prev, *lab):
            continue
        ost[rodz] = lab
        if rodz == "pkt":
            ost.pop("lit", None)
        if rodz == "ust":
            ost.pop("pkt", None)
            ost.pop("lit", None)
        cuts.append(m.start())
    if not cuts:
        return [w]
    pts = [0] + cuts + [len(w)]
    return [w[a:b].strip() for a, b in zip(pts, pts[1:])]


class Jednostka:
    __slots__ = ("sciezka", "start", "wlasny_koniec", "koniec")

    def __init__(self, sciezka, start):
        self.sciezka, self.start, self.wlasny_koniec, self.koniec = sciezka, start, start + 1, start + 1


class Tekst:
    def __init__(self, tekst: str, struktura: dict | None = None):
        self.struktura = struktura  # etykieta artykulu -> sciezka rozdzialu/dzialu (struktura.py); None = z naglowkow w tekscie
        self.linie = tekst.split("\n")
        if self.linie and self.linie[-1] == "":
            self.linie.pop()
        self.linie = [x for w in self.linie for x in podziel_scalone(w)]
        self.przebuduj()

    def _cytat_sie_zamyka(self, i: int, gleb: int) -> bool:
        """Czy cudzyslow otwarty przed wierszem i zamyka sie gdzies dalej (cytat wieloartykulowy w nowelizacji).
        Bilans wierszy liczony raz na przebieg (suma prefiksowa + minimum sufiksowe), bez przeszukiwania od i za kazdym razem.
        Przeciecie zera konczy sprawdzanie, wiec obcinanie do 0 nie wplywa na wynik: wystarczy min(P[j+1]) <= P[i] - gleb."""
        pref, sufmin = self._bilans
        return sufmin[i] <= pref[i] - gleb

    def przebuduj(self) -> None:
        L = self.linie
        pref = [0]
        for x in L:
            pref.append(pref[-1] + x.count("„") - x.count("”"))
        sufmin = [0] * (len(L) + 1)
        sufmin[len(L)] = float("inf")
        for j in range(len(L) - 1, -1, -1):
            sufmin[j] = min(sufmin[j + 1], pref[j + 1])
        self._bilans = (pref, sufmin)
        art = ust = pkt = lit = None
        tir = 0
        gleb = 0
        od_poczatku = False  # cudzyslow otwarty na poczatku wiersza (cytat nowelizacji) vs w srodku zdania (zbedny w tekscie)
        widziane = set()
        jedn: list[Jednostka] = []
        self.styl = {}
        for i, w in enumerate(L):
            s = w.strip()
            if not s:
                continue
            if s.startswith(">"):
                continue
            if gleb > 0 and s[0] not in "„\"“" and ART_RE.match(s)                     and not (od_poczatku and self._cytat_sie_zamyka(i, gleb)):
                gleb = 0  # zbedny „ w tekscie bazowym (np. KC art. 619) nie przecieka na reszte kodeksu
            w_cyt = gleb > 0 or s[0] in "„\"“"
            przed = gleb
            gleb = max(0, gleb + s.count("„") - s.count("”"))
            if przed == 0 and gleb > 0:
                od_poczatku = s[0] in "„\"“"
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
        sc = tuple(sciezka)
        u = self.idx.get(sc)
        if u is None and ("ust", "1") in sc:
            # art. bez ustepow (punkty wprost pod artykulem): nowele pisza "art. 17 ust. 1 pkt 2", tekst ma "art. 17 pkt 2"
            i = sc.index(("ust", "1"))
            if not any(k[i][0] == "ust" for k in self.idx if len(k) > i and k[:i] == sc[:i]):
                u = self.idx.get(sc[:i] + sc[i + 1:])
        return u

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
