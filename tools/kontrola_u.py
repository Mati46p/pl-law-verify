"""Kontrola odczytu PDF ujednoliconych (tools/tekst_u.py): ten sam stan prawny z niezaleznego zrodla (Refs #70).

Zbior kontrolny: akty, ktorych t.j. z naglowka PDF mamy jako HTML ELI. Porownujemy tylko artykuly, ktorych numeru nie wymienia zadna
pozniejsza nowela z naglowka (one maja w obu tekstach te sama tresc). Oba teksty ida ta sama droga co
do Lean (tekst_do_html -> parse_act); kazda roznica to blad odczytu PDF, blad odczytu HTML albo wada zrodla.
Uzycie: python tools/kontrola_u.py [--czesc I/N] [--akty DU/..,..] [--roznice K]
Wynik na stdout: JSON {akty, jednostek, zgodnych, tylko_pdf, tylko_html, rozna_tresc, per_akt}.
"""
import argparse
import difflib
import functools
import html
import json
import pickle
import re
import sys
import time
import unicodedata
from array import array
from pathlib import Path

TOOLS = Path(__file__).resolve().parent
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import aktualnosc  # noqa: E402
import nakladka as N  # noqa: E402
import pdf_tekst  # noqa: E402
import tekst_u  # noqa: E402
import weryfikacja_nakladki as V  # noqa: E402
from parse_act import Parser  # noqa: E402
from pobierz import sciezka  # noqa: E402
from tekst_do_html import konwertuj  # noqa: E402

DANE = V.DANE


CYTAT_RE = re.compile(r'<div class="pro-cite-text">.*?</div>', re.S)


def jednostki_lean(h: str) -> dict[str, str]:
    """HTML jednostek -> {id: tekst} tym samym parserem, z ktorego powstaja moduly Lean; bez cytowanych brzmien."""
    p = Parser()
    p.feed(CYTAT_RE.sub(" ", h))
    p.close()
    p.domknij_teksty()
    return {j["id"]: j["tekst"] for j in p.jednostki if j["id"].startswith(("arti_", "chpt_", "bran_", "titl_", "part_", "book_")) and "arti_" in j["id"]}


def kanon(t: str) -> str:
    """Same litery i cyfry: bez spacji i interpunkcji (LawCodex rozrywa slowa), znacznikow i tresci przypisow t.j., adresow publ."""
    t = html.unescape(t)
    t = re.sub(r"\s*:\s*[\u201e\"].*$", "", t, flags=re.S)
    t = re.sub(r"-{3}\s*Przypisy.*$|\[\^\d+\]:.*$", "", t, flags=re.S | re.I)
    t = N.usun_nawiasy(t, r"Dz\.\s?U|M\.\s?P\.|Dz\.\s?Urz")
    t = re.sub(r"</?sup>|\^", "", t)
    t = re.sub(r"(?<=[^\W\d_.,;:)\u201d])\d{1,3}\)|(?<=[.,;:)\u201d])\d{1,3}\\?\)", " ", t)
    return re.sub(r"[\W_]+", "", t.lower())


def sciezka_id(j: str) -> str:
    return re.sub(r"(?<=\d)_(?=[a-z])", "", j[j.index("arti_"):])  # ELI "516_6_a" = "516_6a"


def slownik(tekst: str, surowy_html: bool = False) -> dict[str, str]:
    """art. -> cala tresc artykulu (jednostki po kolei). Podzial na jednostki sprawdza osobno luki(): LawCodex sam dzieli blednie."""
    wyn: dict[str, str] = {}
    for k, v in jednostki_lean(tekst if surowy_html else konwertuj(tekst)).items():
        a = sciezka_id(k).split("-")[0]
        wyn[a] = wyn.get(a, "") + kanon(NAGL_RE.sub("", v))
    return wyn


NAGL_RE = re.compile(r"\s(?:#+\s*)?(?:Rozdział|ROZDZIAŁ|DZIAŁ|Dział|Oddział|ODDZIAŁ|TYTUŁ|Tytuł|KSIĘGA|Księga|CZĘŚĆ)\s+(?:[IVXLC]+|\d+)[a-z]*\b.*$", re.S)


def luki(tekst: str) -> list[str]:
    """Struktura odczytu PDF: ustepy, punkty i litery kazdej jednostki maja numeracje bez luk i powtorzen (poza literowymi wstawkami)."""
    dzieci: dict[tuple[str, str], list[int]] = {}
    zle = []
    for k in jednostki_lean(konwertuj(tekst)):
        rod, _, os_ = k.rpartition("-")
        if "~" in k:
            zle.append(k)
        m = re.fullmatch(r"(para|pint)_(\d+)", os_)
        if m:
            dzieci.setdefault((rod, m[1]), []).append(int(m[2]))
        elif m := re.fullmatch(r"lett_([a-z])", os_):
            dzieci.setdefault((rod, "lett"), []).append(ord(m[1]) - 96)
    for (rod, r), n in dzieci.items():
        if n != list(range(1, len(n) + 1)):
            zle.append(f"{rod}-{r}: {n[:12]}")
    return zle


NAGL_KONIEC = re.compile(r"(?:rozdział|dział|oddział|tytuł|księga|część|zakres|przepis).{0,300}$")


WAZNE = ("do_wyjasnienia", "brak_w_pdf", "nadmiar_w_bazie")


def klasa(p: str | None, h: str | None) -> str:
    """Rodzaj roznicy (kanon PDF, kanon bazy): wady bazy LawCodex rozpoznawalne mechanicznie albo "do_wyjasnienia"."""
    if p is None or h is None:
        return "brak_w_pdf" if p is None else "brak_w_bazie"
    a, b = (unicodedata.normalize("NFKC", x).lower() for x in (p, h))
    if a == b:
        return "czcionka_wzoru"
    if len(a) + len(b) > 60000:
        return "do_wyjasnienia"
    op = [(t, a[i:j], b[k:m]) for t, i, j, k, m in difflib.SequenceMatcher(None, a, b, False).get_opcodes() if t != "equal"]
    if sorted("".join(x[1] for x in op)) == sorted("".join(x[2] for x in op)):
        return "kolejnosc"  # czesc wspolna wyliczenia przed punktami albo po nich
    dod = [x[2] for x in op]
    if any(x[1] for x in op):
        return "do_wyjasnienia"
    if all(re.fullmatch(r"\d{1,3}", x) for x in dod):
        return "numer_przypisu_w_bazie"
    if b.startswith(a) and NAGL_KONIEC.match(b[len(a):]):
        return "naglowek_w_bazie"
    return "nadmiar_w_bazie"


def plik_bazy(akt: str) -> Path | None:
    s = akt[3:].replace("/", "_")
    return next((f for f in (DANE / "tekst_aktualny" / f"{s}.baza.txt", DANE / "tekst_aktualny" / f"{s}.txt") if f.is_file()), None)


@functools.lru_cache(maxsize=None)
def tekst_noweli(z: str) -> str:
    """Tekst noweli: HTML ELI, warstwa tekstowa PDF albo sam PDF; "" gdy brak."""
    f = sciezka(z)
    if f:
        return html.unescape(re.sub(r"<[^>]+>", " ", re.sub(r"<sup>\s*(\w+)\s*</sup>", r"^\1", f.read_text(encoding="utf-8", errors="replace"))))
    s = z[3:].replace("/", "_")
    f = DANE / "pdf_tekst" / f"{s}.txt"
    if f.is_file():
        return f.read_text(encoding="utf-8", errors="replace")
    f = pdf_tekst.znajdz_pdf(s)
    return pdf_tekst.wyciagnij(f) if f else ""


def zbior(akty: set[str] | None = None) -> list[tuple[str, str, Path, list[str]]]:
    """(akt, t.j. z naglowka, HTML tego t.j., nowele z naglowka po t.j.); tylko gdy kazda nowela ma tekst HTML."""
    nagl = json.loads((TOOLS.parent / "results" / "naglowki_u.json").read_text(encoding="utf-8"))
    ta = {w["akt"]: w for w in json.loads((TOOLS.parent / "results" / "tekst_aktualny.json").read_text(encoding="utf-8"))["akty"]}
    out = []
    for eli_, w in sorted(nagl.items()):
        n = sorted(w["akty"], key=aktualnosc.pozycja)
        if not n or akty is not None and eli_ not in akty:
            continue
        t, po = n[0], n[1:]
        f = V.zrodla_historia(eli_).get(t) or V.sciezka_tj(t)
        if f and V.powod_pominiecia_tekstu(f) is not None:
            f = None
        if not f and (ta.get(eli_) or {}).get("baza") == t and ta[eli_]["zrodlo"] == "lawcodex":
            f = plik_bazy(eli_)  # ten sam t.j. z niezaleznego zrodla (LawCodex, markdown)
        if f and all(tekst_noweli(z) for z in po):
            out.append((eli_, t, f, po))
    return out


ART_CACHE: dict[str, list[str]] = {}


def art_nowel(po: list[str]) -> set[str]:
    return set().union(*(ART_CACHE[z] if z in ART_CACHE else art_noweli(z) for z in po))


def art_noweli(z: str) -> set[str]:
    """Numery artykulow wymienione w nowelach: te artykuly mogly sie zmienic, wiec nie sa kontrola odczytu."""
    wyn = set()
    t = tekst_noweli(z)
    for m in re.finditer(r"\bart\.\s*((?:\d+[a-z]{0,6}(?:\^\d+[a-z]{0,2})?(?:\s*(?:,|i|oraz|lub|albo|-|\u2013)\s*)?)+)", t, re.I):
        L = re.findall(r"(\d+)([a-z]{0,6}(?:\^\d+[a-z]{0,2})?)", m[1])
        wyn |= {x + y for x, y in L}
        for z1, z2 in re.findall(r"(\d+)[a-z]*\s*[-\u2013]\s*(\d+)", m[1]):
            wyn |= {str(q) for q in range(int(z1), min(int(z2), int(z1) + 200) + 1)}
    return wyn


def strony_z_cache(katalog: Path, pdf: Path, czytaj) -> list[list[list]]:
    """Segmenty znakow stron PDF z katalogu cache (tylko dane zrodlowe). Znaki jako napis i tablice, zeby plik byl maly."""
    f = katalog / f"{pdf.stem}.pickle"
    if f.is_file():
        strony = pickle.loads(f.read_bytes())
    else:
        strony = [[("".join(q[0] for q in c), *(array("d", (q[k] for q in c)) for k in (1, 2, 3))) for c in s] for s in czytaj(pdf)]
        katalog.mkdir(parents=True, exist_ok=True)
        f.write_bytes(pickle.dumps(strony))
    return [[list(zip(*c)) for c in s] for s in strony]


def main() -> None:
    ap = argparse.ArgumentParser(description=__doc__)
    ap.add_argument("--czesc", default="0/1")
    ap.add_argument("--akty", default="")
    ap.add_argument("--roznice", type=int, default=0)
    ap.add_argument("--zbior", default="", help="plik z zapisanym zbiorem kontrolnym (cache)")
    ap.add_argument("--art-cache", default="", help="JSON {nowela: [numery art.]} policzony wczesniej")
    ap.add_argument("--cel", default="", help="JSON z lista aktow, do ktorych ograniczyc zbior")
    ap.add_argument("--limit-s", type=float, default=80)
    ap.add_argument("--cache", default="", help="katalog na odczytane strony PDF (bez podzialu na jednostki)")
    a = ap.parse_args()
    if a.cache:
        czytaj = tekst_u.strony_pdf
        tekst_u.strony_pdf = lambda pdf: strony_z_cache(Path(a.cache), pdf, czytaj)
    if a.art_cache:
        ART_CACHE.update(json.loads(Path(a.art_cache).read_text(encoding="utf-8")))
    i, n = map(int, a.czesc.split("/"))
    if a.zbior and Path(a.zbior).is_file():
        z = [(x, y, Path(p), q) for x, y, p, q in json.loads(Path(a.zbior).read_text(encoding="utf-8"))]
    else:
        z = zbior(set(json.loads(Path(a.cel).read_text(encoding="utf-8"))) if a.cel else None)
        if a.zbior:
            Path(a.zbior).write_text(json.dumps([[x, y, str(p), q] for x, y, p, q in z]), encoding="utf-8")
    z = [x for x in z if not a.akty or x[0] in a.akty.split(",")][i::n]
    brzm = json.loads(tekst_u.BRZMIENIA.read_text(encoding="utf-8")) if tekst_u.BRZMIENIA.is_file() else {}
    t0 = time.time()
    r = {"kandydaci": len(z), "policzone": 0, "akty": 0, "akty_100": 0, "jednostek": 0, "zgodnych": 0,
         "tylko_pdf": 0, "tylko_html": 0, "rozna_tresc": 0, "akty_z_lukami": 0, "luki": 0, "lista_luk": [], "nierozstrzygniete": [], "klasy": {}, "per_akt": []}
    for akt, tj, plik, po in z:
        if time.time() - t0 > a.limit_s:
            break
        r["policzone"] += 1
        s = akt[3:].replace("/", "_")
        try:
            w = tekst_u.odczytaj(DANE / "pdf_u" / f"{s}.pdf", aktualnosc.STAN_NA, brzm.get(akt, []))  # jak tekst_aktualny.py
            tekst = w["tekst"]
            r["nierozstrzygniete"] += [[akt, x] for x in w["nierozstrzygniete"]]
        except ValueError as e:
            r["per_akt"].append([akt, str(e)])
            continue
        h_txt = plik.read_text(encoding="utf-8", errors="replace")
        p, h = slownik(tekst), slownik(h_txt, plik.suffix != ".txt")
        zm = art_nowel(po)
        art = lambda x: x.split("-")[0][5:].replace("_", "^")  # noqa: E731
        pomin = {art(x) for x, v in h.items() if "-" not in x and "pominiety" in v.replace("ę", "e")}
        k = {x for x in set(p) | set(h) if art(x) not in pomin and art(x) not in zm and art(x).split("^")[0] not in zm}
        zle = [x for x in sorted(k) if p.get(x) != h.get(x)]
        kl = {x: klasa(p.get(x), h.get(x)) for x in zle}
        for x in kl.values():
            r["klasy"][x] = r["klasy"].get(x, 0) + 1
        r["akty"] += 1
        lk = luki(tekst)
        r["luki"] += len(lk)
        r["akty_z_lukami"] += bool(lk)
        r["lista_luk"] += [[akt, x] for x in lk[:6]]
        r["akty_100"] += not zle
        r["jednostek"] += len(k)
        r["zgodnych"] += len(k) - len(zle)
        for x in zle:
            r["tylko_html" if x not in p else "tylko_pdf" if x not in h else "rozna_tresc"] += 1
        r["per_akt"].append([akt, len(k), len(zle)] + [[x, (p.get(x) or "BRAK"), (h.get(x) or "BRAK"), kl[x]] for x in sorted(zle, key=lambda x: kl[x] not in WAZNE)[:a.roznice]])
    print(json.dumps(r, ensure_ascii=False))


if __name__ == "__main__":
    main()
