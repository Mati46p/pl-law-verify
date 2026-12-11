"""Zestawienie dwoch OCR: Paddle (nasz) vs tekst HF (Tesseract), na poziomie slow.

Zgodne slowa sa zablokowane (nie ruszamy). Rozbieznosci wracaja jako sporne miejsca z kandydatami.
Tekst HF czytamy z data/hf/*.parquet (kolumna markdown); cache dla zadanych aktow w
data/ocr_zloty/hf_cache.json.
"""
import json
import re

from rapidfuzz.distance import Levenshtein

from . import sciezki as sc

_KRAWEDZ = re.compile(r"^[^\w§]+|[^\w§]+$")


def klucz(token: str) -> str:
    """Slowo do porownania: bez interpunkcji na brzegach, male litery."""
    k = _KRAWEDZ.sub("", token).lower()
    return k or token


def rdzen_span(token: str):
    """(a, b) – zakres rdzenia tokenu bez interpunkcji na brzegach (albo caly token)."""
    m = re.search(r"[\w§](?:.*[\w§])?", token)
    return (m.start(), m.end()) if m else (0, len(token))


def czysc_markdown(md: str) -> str:
    """Z markdownu HF zostaje sam tekst: bez uwag konwertera (> ...), naglowkow #, znacznikow."""
    linie = []
    for l in md.split("\n"):
        if l.lstrip().startswith(">"):
            continue
        l = re.sub(r"^\s*#+\s*", "", l)
        l = re.sub(r"[*|`\\]|<[^>]+>", " ", l)
        if re.fullmatch(r"[\s\-:]*", l):
            continue
        linie.append(l)
    return "\n".join(linie)


def slowa_hf(md: str) -> list[str]:
    return czysc_markdown(md).split()


def dopasuj(klucze_p: list[str], klucze_h: list[str]):
    """Zwraca (zablokowane: set indeksow Paddle, sporne: lista slownikow).

    sporne: {"i0","i1" (zakres Paddle), "p": slowa Paddle, "h": slowa HF}.
    Blok replace o rownej dlugosci rozbity na pary 1:1.
    """
    zablok, sporne = set(), []
    for op in Levenshtein.opcodes(klucze_p, klucze_h):
        if op.tag == "equal":
            zablok.update(range(op.src_start, op.src_end))
        elif op.tag == "replace":
            if op.src_end - op.src_start == op.dest_end - op.dest_start:
                for d in range(op.src_end - op.src_start):
                    i, j = op.src_start + d, op.dest_start + d
                    sporne.append({"i0": i, "i1": i + 1, "p": [klucze_p[i]], "h": [klucze_h[j]]})
            else:
                sporne.append({"i0": op.src_start, "i1": op.src_end,
                               "p": klucze_p[op.src_start:op.src_end],
                               "h": klucze_h[op.dest_start:op.dest_end]})
        elif op.tag == "delete":
            sporne.append({"i0": op.src_start, "i1": op.src_end,
                           "p": klucze_p[op.src_start:op.src_end], "h": []})
    return zablok, sporne


def eli(akt: str) -> str:
    return "DU/" + akt.replace("_", "/")


def wczytaj_hf(akty: list[str]) -> dict:
    """akt -> {"md": ..., "ocr_pages": int, "pages": int}; strumieniowo z parquetow, z cache."""
    import pyarrow.parquet as pq

    cache_p = sc.ZLOTY / "hf_cache.json"
    cache = json.loads(cache_p.read_text(encoding="utf-8")) if cache_p.exists() else {}
    brak = {eli(a): a for a in akty if a not in cache}
    if brak:
        for f in sorted(sc.HF.glob("*.parquet")):
            if not brak:
                break
            pf = pq.ParquetFile(f)
            for b in pf.iter_batches(batch_size=64, columns=["eli", "markdown", "ocr_pages", "pages"]):
                d = b.to_pydict()
                for e, md, o, p in zip(d["eli"], d["markdown"], d["ocr_pages"], d["pages"]):
                    if e in brak:
                        cache[brak.pop(e)] = {"md": md, "ocr_pages": int(o or 0), "pages": int(p or 0)}
        cache_p.parent.mkdir(parents=True, exist_ok=True)
        cache_p.write_text(json.dumps(cache, ensure_ascii=False), encoding="utf-8")
    return {a: cache[a] for a in akty if a in cache}
