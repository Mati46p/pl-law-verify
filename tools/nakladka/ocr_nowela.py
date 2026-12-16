"""Tekst noweli z OCR (data/ocr_uklad/RRRR_POZ/p-N.txt) -> wezly artykulow jak z eli.wczytaj_artykuly (Refs #70).

Dla nowel, ktorych ELI nie wystawia w HTML (tylko PDF). Jednostki (Art./ust./pkt/lit./tiret) z poczatku wiersza;
wiersze cytatu blokowego (po „ albo w nieddomknietym cudzyslowie) trafiaja do `cytaty` ostatniej jednostki jako ("tekst", wiersz),
a polecenia.etykietuj odczytuje z nich etykiety. Cudzyslowy ASCII z OCR sa poprawiane, a niedomkniety cytat konczy sie
na artykule o kolejnym numerze. Niczego nie zgadujemy: bledy OCR w tekscie polecenia konczy przeglad (wyrazy_nie_znalezione itd.).
"""
import os
import re
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parent.parent
if str(TOOLS) not in sys.path:
    sys.path.insert(0, str(TOOLS))
from tekst_do_html import ART_RE, LIT_RE, PKT_RE, TIRET_RE, USTEP_RE, popraw_cudzyslowy_ocr  # noqa: E402

KAT = Path(os.environ.get("OCR_DANE") or r"C:\Users\mati0\pl-law-verify\data") / "ocr_uklad"
TYTUL = re.compile(r"(USTAWA|DEKRET|ROZPORZ.DZENIE|OBWIESZCZENIE|UCHWA.A)(\s|$)")
PODPIS = re.compile(r"(Prezydent Rzeczypospolitej( Polskiej)?|Przewodnicz.cy Rady Pa.stwa|Prezes Rady Ministr.w|Marsza.ek Sejmu)\s*:")
TIRET_OCR = re.compile(r"^[-\u2013\u2014]\s+(.*)$")


def sciezka(eli: str) -> Path | None:
    """Warstwa tekstowa PDF (pdf_tekst.py, od 1990) albo katalog OCR ukladu."""
    _, rok, poz = eli.split("/")
    t = KAT.parent / "pdf_tekst" / f"{rok}_{poz}.txt"
    if t.is_file():
        return t
    d = KAT / f"{rok}_{poz}"
    return d if d.is_dir() and any(d.glob("p-*.txt")) else None


def wiersze_noweli(d: Path) -> list[str]:
    if d.is_file():
        w = d.read_text(encoding="utf-8").split(chr(10))
        return _tnij([x for x in w if x.strip()])
    strony = sorted(d.glob("p-*.txt"), key=lambda p: int(p.stem.split("-")[1]))
    w = "\n".join(p.read_text(encoding="utf-8", errors="replace").strip() for p in strony).split("\n")
    return _tnij(w)


def _tnij(w: list[str]) -> list[str]:
    start = next((i for i, x in enumerate(w) if TYTUL.match(x.strip())), None)
    if start is not None:  # strona Dz.U. mieści kilka aktow: tniemy ogon poprzedniego i poczatek nastepnego
        w = w[start:]
        k = next((i for i, x in enumerate(w) if PODPIS.match(x.strip())), None)
        if k is not None:
            w = w[:k + 1]
    # ELI w tresci uzywa lacznika "-" tam, gdzie PDF ma pauze/półpauze; tiret na poczatku wiersza zostaje jako znacznik jednostki
    return [popraw_cudzyslowy_ocr(re.sub(r"(?<=\S)[–—](?=\S)|(?<=\s)[–—](?=\s)", "-", x.strip())) for x in w if x.strip()]


def _wezel(uid, rodzaj, etyk, tekst):
    return {"id": uid, "rodzaj": rodzaj, "etykieta": etyk, "naglowek": "", "tekst": tekst, "cytaty": [], "dzieci": []}


def czysc_cytat(w: str) -> str:
    return re.sub(r"[”\"]\s*[;,.]*\s*$", "", w.lstrip("„\"“ ")).strip() if w else w


ART_UST = re.compile(r"^(Art\.\s*\d+[a-z]{0,3}(?:\^\d+)?\.)\s+((?:§\s*)?\d+[a-z]{0,3}\.\s+.*)$", re.S)


def rozdziel_etykiety(w: str) -> list[str]:
    """Wiersz cytatu "Art. 5. 1. Tekst" -> ["Art. 5.", "1. Tekst"] (ELI daje artykul i ustep jako osobne jednostki)."""
    m = ART_UST.match(w)
    return [m[1], m[2]] if m else [w]


def wezly(wiersze: list[str]) -> list[dict]:
    """Wiersze noweli -> artykuly z dziecmi (para/pint/lett/tire) i cytatami."""
    arts: list[dict] = []
    art = ust = pkt = lit = None
    tir = 0
    gleb = 0
    ost_art = 0
    otw = None  # ostatnia otwarta jednostka (do niej dokladamy tekst i cytaty)
    widz: set[str] = set()
    cyt_otwarty = False
    for w in wiersze:
        ma = ART_RE.match(w)
        cyt = gleb > 0 or w[0] in "„\"“"
        if cyt and gleb > 0 and ma and ma[1] == str(ost_art + 1) and w[0] not in "„\"“":
            gleb, cyt = 0, False  # brak domkniecia cytatu po bledzie OCR
        gleb = max(0, gleb + w.count("„") - w.count("”"))
        if cyt and otw is not None:
            if not cyt_otwarty:
                otw["cytaty"].append([])
                cyt_otwarty = True
            for czesc in rozdziel_etykiety(czysc_cytat(w) if w[0] in "„\"“" or gleb == 0 else w):
                otw["cytaty"][-1].append(("tekst", czesc))
            if gleb == 0:
                cyt_otwarty = False
            continue
        cyt_otwarty = False
        nowa = None
        if ma:
            n = ma[1].replace("^", "_")
            nowa = (f"arti_{n}", "arti", n, f"Art. {ma[1]}. {ma[2]}".strip())
            if nowa[0] not in widz:
                if ma[1].isdigit():
                    ost_art = int(ma[1])
                art, ust, pkt, lit, tir = n, None, None, None, 0
                nw = _wezel(nowa[0], "arti", n, ma[2].strip())
                arts.append(nw)
                widz.add(nowa[0])
                otw = nw
                continue
            nowa = None
        elif art is None:
            continue
        else:
            baza = f"arti_{art}"
            if (m := USTEP_RE.match(w)):
                uid, rod, et, tx = f"{baza}-para_{m[2]}", "para", m[2], m[3]
                nast = (m[2], None, None, 0)
                rodzic = arts[-1]
            elif (m := PKT_RE.match(w)):
                b = baza + (f"-para_{ust}" if ust else "")
                uid, rod, et, tx = f"{b}-pint_{m[1]}", "pint", m[1], m[2]
                nast = (ust, m[1], None, 0)
                rodzic = None
            elif (m := LIT_RE.match(w)) and pkt:
                b = baza + (f"-para_{ust}" if ust else "") + f"-pint_{pkt}"
                uid, rod, et, tx = f"{b}-lett_{m[1]}", "lett", m[1], m[2]
                nast = (ust, pkt, m[1], 0)
                rodzic = None
            elif (m := TIRET_OCR.match(w)):
                b = baza + (f"-para_{ust}" if ust else "") + (f"-pint_{pkt}" if pkt else "") + (f"-lett_{lit}" if lit else "")
                uid, rod, et, tx = f"{b}-tire_{tir + 1}", "tire", "", m[1]
                nast = (ust, pkt, lit, tir + 1)
                rodzic = None
            else:
                if otw is not None:
                    otw["tekst"] = (otw["tekst"] + " " + w).strip()
                continue
            if uid in widz:
                otw["tekst"] = (otw["tekst"] + " " + w).strip()
                continue
            nw = _wezel(uid, rod, et, tx.strip())
            # rodzic = najblizsza jednostka wyzszego rzedu z biezacej sciezki
            sciez = uid.rsplit("-", 1)[0]
            rodzic = next((x for x in reversed(_plaskie(arts)) if x["id"] == sciez), arts[-1])
            rodzic["dzieci"].append(nw)
            widz.add(uid)
            ust, pkt, lit, tir = nast
            otw = nw
            continue
        if otw is not None:
            otw["tekst"] = (otw["tekst"] + " " + w).strip()
    return arts


def _plaskie(arts):
    out = []

    def idz(n):
        out.append(n)
        for d in n["dzieci"]:
            idz(d)
    for a in arts:
        idz(a)
    return out


def wczytaj_artykuly(eli_id: str) -> list[dict] | None:
    d = sciezka(eli_id)
    return wezly(wiersze_noweli(d)) if d else None
