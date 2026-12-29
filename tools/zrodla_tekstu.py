"""Wybor zrodla tekstu aktu, wspolny dla build_all.py (PlLaw/Acts) i gen_ext_lean.py (PlLaw/ExtActs), Refs #82.

Priorytet jak w build_all: tekst aktualny (lawcodex, lexifina, ocr_uklad) > tekst jednolity (data/html_tj)
> pierwotny HTML (data/html, samples); akt bez jednostek w wybranym pliku dostaje zapasowo OCR skanu (data/ocr_uklad).
Funkcje biora korzen repo i katalog danych jawnie, zeby oba generatory mogly miec rozne `--dane`.
"""
import json
import os
import pathlib
import re

from tekst_do_html import konwertuj as tekst_do_html

NAZWA_RE = re.compile(r"^(\d{4})_(\d+)$")
ZRODLA_TEKSTU_AKTUALNEGO = ("lawcodex", "lexifina", "ocr_uklad", "pdf_u")
DOWODY_NAKLADKI = ("nakladka", "nakladka_reczna")


ZASLEPKA_MAX_BAJTOW = 8192
# Prefiksy id jednostek w HTML ISAP (zmierzone na data/html); "part_" celowo pominiete: stub tez ma <section id="part_1">.
JEDNOSTKA_ID_RE = re.compile(r'id="(?:arti|chpt|para|pint|pass|lett|bran|titl|book|schp|slet|unit)_', re.I)
LAWCODEX_RE = re.compile(r"^du-(\d{4})-(\d+)(?:-|\.md$)")


def jest_zaslepka(plik: pathlib.Path) -> bool:
    """Strona-zaslepka ISAP (~1,6 KB): tylko link "patrz oryginal" do text.pdf, zero jednostek (drzewo `children` puste).
    Normalny HTML aktu ma jednostki (id="arti_..."), wiec nigdy nie jest zaslepka. Refs #105."""
    try:
        if plik.stat().st_size > ZASLEPKA_MAX_BAJTOW:
            return False
        h = plik.read_text(encoding="utf-8", errors="replace")
    except OSError:
        return False
    return "patrz orygina" in h and not JEDNOSTKA_ID_RE.search(h)


def znajdz_html(root: pathlib.Path, data: pathlib.Path, tylko: set[str] | None = None) -> dict[str, pathlib.Path]:
    """RRRR_POZ -> plik; data/html ma pierwszenstwo przed samples. Zaslepka ISAP = brak HTML (#105).
    `tylko`: ogranicza czytane pliki do podanych aktow (przebieg pomiarowy)."""
    wynik: dict[str, pathlib.Path] = {}
    for katalog in (root / "samples", data / "html"):
        if katalog.is_dir():
            for p in katalog.glob("*.html"):
                if NAZWA_RE.match(p.stem) and (tylko is None or p.stem in tylko):
                    if jest_zaslepka(p):
                        wynik.pop(p.stem, None)
                    else:
                        wynik[p.stem] = p
    return wynik


def znajdz_zaslepki(root: pathlib.Path, data: pathlib.Path, tylko: set[str] | None = None) -> set[str]:
    """RRRR_POZ aktow, ktorych jedyny pierwotny plik w data/html (samples) to zaslepka ISAP."""
    wynik: set[str] = set()
    for katalog in (root / "samples", data / "html"):
        if katalog.is_dir():
            wynik |= {p.stem for p in katalog.glob("*.html") if NAZWA_RE.match(p.stem)
                      and (tylko is None or p.stem in tylko) and jest_zaslepka(p)}
    return wynik


def lawcodex_zapasowy(root: pathlib.Path, data: pathlib.Path, tmp: pathlib.Path,
                      html: dict[str, pathlib.Path] | None = None,
                      tylko: set[str] | None = None) -> dict[str, pathlib.Path]:
    """Akty z zaslepka zamiast HTML dostaja tekst lawcodex (data/lawcodex/**/du-RRRR-POZ-*.md) jako HTML jednostek w `tmp`.
    Akt, ktory ma juz plik w `html` (prawdziwy HTML), pomijany. Refs #105."""
    zasl = znajdz_zaslepki(root, data, tylko) - set(html or {})
    kat = data / "lawcodex"
    if not zasl or not kat.is_dir():
        return {}
    wynik: dict[str, pathlib.Path] = {}
    for dp, _, pliki in os.walk(kat):
        for n in sorted(pliki):
            m = LAWCODEX_RE.match(n)
            stem = f"{m.group(1)}_{int(m.group(2))}" if m else ""
            if stem in zasl and stem not in wynik:
                t = (pathlib.Path(dp) / n).read_text(encoding="utf-8")
                koniec = t.find(chr(10) + "---", 3) if t.startswith("---") else -1
                t = t[koniec + 4:].lstrip(chr(10)) if koniec > 0 else t
                if not t.strip():
                    continue
                plik = tmp / f"{stem}.html"
                plik.write_text(tekst_do_html(t), encoding="utf-8", newline=chr(10))
                wynik[stem] = plik
    return wynik


def znajdz_tj(data: pathlib.Path) -> dict[str, pathlib.Path]:
    """RRRR_POZ aktu -> plik tekstu jednolitego (data/html_tj); TJ ma pierwszenstwo przed pierwotnym."""
    k = data / "html_tj"
    return {p.stem: p for p in k.glob("*.html") if NAZWA_RE.match(p.stem)} if k.is_dir() else {}


def znajdz_tekst_aktualny(root: pathlib.Path, data: pathlib.Path) -> dict[str, dict]:
    """RRRR_POZ -> {plik, czy_aktualny, zrodlo, data_wersji} dla aktow, ktorych tekst aktualny (data/tekst_aktualny/*.txt,
    results/tekst_aktualny.json z tools/tekst_aktualny.py) pochodzi z lawcodex, lexifina (markdown z numeracja
    jednostek) albo z OCR ukladu (ocr_uklad; konwersja z ocr=True). Teksty z html_tj zostaja przy html_tj: txt jest z nich tylko odartym z tagow tekstem bez struktury."""
    wykaz = root / "results" / "tekst_aktualny.json"
    katalog = next((k for k in (data / "tekst_aktualny", root / "data" / "tekst_aktualny") if k.is_dir()), None)
    if not wykaz.is_file() or katalog is None:
        return {}
    wynik = {}
    for w in json.loads(wykaz.read_text(encoding="utf-8"))["akty"]:
        nalozona = w["czy_aktualny"] and w.get("dowod_aktualnosci") in DOWODY_NAKLADKI  # wynik nakladki jest tylko w .txt
        if w["zrodlo"] not in ZRODLA_TEKSTU_AKTUALNEGO and not nalozona:
            continue
        stem = w["akt"].split("/", 1)[1].replace("/", "_")
        plik = katalog / f"{stem}.txt"
        if plik.is_file() and plik.stat().st_size > 0:
            wynik[stem] = {"plik": plik, "czy_aktualny": w["czy_aktualny"], "zrodlo": w["zrodlo"], "data_wersji": w["data_wersji"]}
    return wynik


def dowiedzione_urzedowe(root: pathlib.Path) -> set[str]:
    """RRRR_POZ aktow, ktorych aktualnym tekstem jest wprost plik urzedowy (html_tj albo html) z dowodem aktualnosci."""
    wykaz = root / "results" / "tekst_aktualny.json"
    if not wykaz.is_file():
        return set()
    return {w["akt"].split("/", 1)[1].replace("/", "_") for w in json.loads(wykaz.read_text(encoding="utf-8"))["akty"]
            if w["zrodlo"] in ("html_tj", "html") and w["czy_aktualny"] and w.get("dowod_aktualnosci")
            and w["dowod_aktualnosci"] not in DOWODY_NAKLADKI}


def tekst_aktualny_do_html(ta: dict, plik: pathlib.Path) -> None:
    """Zapisuje tekst aktualny jako HTML jednostek w `plik`."""
    plik.write_text(tekst_do_html(ta["plik"].read_text(encoding="utf-8"), ocr=ta["zrodlo"] == "ocr_uklad"),
                    encoding="utf-8", newline="\n")


def tekst_z_ocr_zapasowy(data: pathlib.Path, stem: str, tmp: pathlib.Path) -> pathlib.Path | None:
    """Akt bez jednostek w pliku tekstu (pusty HTML albo zaslepka ELI), ale z OCR skanu w data/ocr_uklad/RRRR_POZ:
    HTML jednostek z tekstu OCR w katalogu tymczasowym, albo None. Przyczyna 10 ustaw w mocy bez modulu Lean (#76):
    tekst_aktualny.json wskazywal zrodlo bez pliku txt, wiec OCR nie wchodzil do analizy."""
    rok, poz = stem.split("_", 1)
    kat = data / "ocr_uklad"
    if not (kat / stem).is_dir():
        return None
    from tekst_aktualny import tekst_ocr  # import leniwy: moduł ciagnie nowele_po_tj i pokrycie_tekstu
    tekst = tekst_ocr(kat, rok, poz)
    if not tekst:
        return None
    plik = tmp / f"{stem}.ocr.html"
    plik.write_text(tekst_do_html(tekst, ocr=True), encoding="utf-8", newline="\n")
    return plik


def ocr_bez_pliku_tekstu(data: pathlib.Path, znane, tylko: set[str] | None = None) -> list[str]:
    """RRRR_POZ aktow z OCR skanu (data/ocr_uklad/RRRR_POZ/p-N.txt) i metadanymi ustawy (data/acts, type == Ustawa), ktorych nie ma wsrod `znane`
    (pliki tekstu: html, TJ, tekst aktualny). Akt bez tekstu HTML w ISAP (textHTML=false, tylko skan PDF: DU/2026/1686,
    1703, 1709, 1713, DU/2008/59) nie mial pliku w data/html, wiec petla build_all / gen_ext_lean w ogole go nie widziala
    i OCR zapasowy (tekst_z_ocr_zapasowy) nie mial szansy zadzialac (#105)."""
    kat = data / "ocr_uklad"
    if not kat.is_dir():
        return []
    wyn = []
    for d in sorted(kat.iterdir()):
        m = NAZWA_RE.match(d.name)
        if not m or d.name in znane or (tylko is not None and d.name not in tylko) or not d.is_dir() or not any(d.glob("p-*.txt")):
            continue
        meta = data / "acts" / m[1] / f"{m[2]}.json"
        try:
            typ = json.loads(meta.read_text(encoding="utf-8")).get("type")
        except (OSError, ValueError):
            continue
        if typ != "Ustawa":  # zakres to ustawy; 116 rozporzadzen z samym OCR dawalo 114 aktow "bez jednostek" w gen_ext_lean (#105)
            continue
        wyn.append(d.name)
    return wyn


def zrodla_dla_ext(root: pathlib.Path, data: pathlib.Path, tmp: pathlib.Path) -> dict[str, pathlib.Path]:
    """RRRR_POZ -> plik HTML jednostek, z ktorego build_all budowalby modul aktu (ten sam priorytet zrodel), dla gen_ext_lean."""
    html = znajdz_html(root, data)
    tj = znajdz_tj(data)
    ta = znajdz_tekst_aktualny(root, data)
    wynik: dict[str, pathlib.Path] = {}
    html = {**html, **lawcodex_zapasowy(root, data, tmp, html)}
    for stem in sorted(set(html) | set(tj) | set(ta)):
        if stem in ta:
            plik = tmp / f"{stem}.html"
            tekst_aktualny_do_html(ta[stem], plik)
            wynik[stem] = plik
            continue
        wybrany = next((p for p in (tj.get(stem), html.get(stem)) if p and p.is_file() and p.stat().st_size > 0), None)
        if wybrany is not None:
            wynik[stem] = wybrany
    # akt z wykazu tekstu aktualnego bez pliku tekstu (brak txt, pusty TJ), ale z OCR skanu: OCR zamiast braku modulu
    wykaz = root / "results" / "tekst_aktualny.json"
    if wykaz.is_file():
        for w in json.loads(wykaz.read_text(encoding="utf-8"))["akty"]:
            stem = w["akt"].split("/", 1)[1].replace("/", "_")
            if stem not in wynik and NAZWA_RE.match(stem):
                zap = tekst_z_ocr_zapasowy(data, stem, tmp)
                if zap:  # nazwa pliku niesie ELI aktu (RRRR_POZ.html), wiec kopia bez sufiksu .ocr
                    (tmp / "ocr").mkdir(exist_ok=True)
                    cel = tmp / "ocr" / f"{stem}.html"
                    cel.write_bytes(zap.read_bytes())
                    wynik[stem] = cel
    # akt z OCR skanu, ale bez pliku tekstu w ISAP (textHTML=false) i bez wpisu w wykazie: OCR zamiast braku modulu (#105)
    for stem in ocr_bez_pliku_tekstu(data, set(wynik) | set(html) | set(tj) | set(ta)):
        zap = tekst_z_ocr_zapasowy(data, stem, tmp)
        if zap:
            (tmp / "ocr").mkdir(exist_ok=True)
            cel = tmp / "ocr" / f"{stem}.html"
            cel.write_bytes(zap.read_bytes())
            wynik[stem] = cel
    return wynik
