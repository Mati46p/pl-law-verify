"""Leksykon form (male litery) z korpusu HTML aktow: data/html i data/html_tj.

Cache: data/ocr_zloty/leksykon.json (slowo -> czestosc). Akty ze zlotego zbioru sa pomijane,
zeby leksykon nie znal prawdy, z ktora porownujemy wynik.
"""
import html
import json
import re
import sys
from collections import Counter

from . import sciezki as sc

_TAG = re.compile(r"<(script|style)\b.*?</\1>|<[^>]+>", re.S | re.I)
_SLOWO = re.compile(r"[^\W\d_]+", re.U)


def tekst_html(raw: str) -> str:
    return html.unescape(_TAG.sub(" ", raw))


def buduj(zapisz: bool = True) -> Counter:
    wyklucz = {p.name for p in sc.ZLOTY.iterdir() if p.is_dir()} if sc.ZLOTY.exists() else set()
    cnt: Counter = Counter()
    n = 0
    for kat in (sc.HTML, sc.HTML_TJ):
        if not kat.exists():
            continue
        for p in kat.glob("*.html"):
            if p.stem in wyklucz:
                continue
            tekst = tekst_html(p.read_text(encoding="utf-8", errors="replace"))
            cnt.update(w.lower() for w in _SLOWO.findall(tekst))
            n += 1
    print(f"leksykon: {n} plikow, {len(cnt)} form, {sum(cnt.values())} wystapien", file=sys.stderr)
    if zapisz:
        sc.ZLOTY.mkdir(parents=True, exist_ok=True)
        sc.LEKSYKON.write_text(json.dumps(cnt, ensure_ascii=False), encoding="utf-8")
    return cnt


class Leksykon:
    """Slowo -> czestosc. `min_czest` = prog, od ktorego forma liczy sie jako znana."""

    def __init__(self, czestosci: dict[str, int], min_czest: int = 2):
        self.c = czestosci
        self.min_czest = min_czest
        self.suma = sum(czestosci.values()) or 1

    def czest(self, slowo: str) -> int:
        return self.c.get(slowo.lower(), 0)

    def zna(self, slowo: str) -> bool:
        return self.czest(slowo) >= self.min_czest

    def __contains__(self, slowo: str) -> bool:
        return self.zna(slowo)


def wczytaj(min_czest: int = 2, przebuduj: bool = False) -> Leksykon:
    if przebuduj or not sc.LEKSYKON.exists():
        buduj()
    return Leksykon(json.loads(sc.LEKSYKON.read_text(encoding="utf-8")), min_czest)


if __name__ == "__main__":
    buduj()
