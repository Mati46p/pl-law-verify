"""Wspolne sciezki i tokenizacja.

Dane (data/pdf, data/html, data/hf, data/ocr_*) leza w glownym repo, bo sa poza gitem;
worktree czyta je stamtad. Nadpisanie: zmienna srodowiskowa OCR_DANE.
"""
import os
import re
from pathlib import Path

REPO = Path(__file__).resolve().parents[2]
DANE = Path(os.environ.get("OCR_DANE", r"C:\Users\mati0\pl-law-verify\data"))
PDF = DANE / "pdf"
HTML = DANE / "html"
HTML_TJ = DANE / "html_tj"
HF = DANE / "hf"
ZLOTY = DANE / "ocr_zloty"
POPRAWIONE = DANE / "ocr_poprawione"
LEKSYKON = ZLOTY / "leksykon.json"
PODZIAL = ZLOTY / "podzial.json"
WYNIK = REPO / "results" / "ocr_korekta.json"

# slowo = ciag samych liter (bez cyfr i podkreslen), niesasiadujacy z cyfra/literą
SLOWO = re.compile(r"(?<![\w§])[^\W\d_]+(?![\w])")
OGONKI = set("ąćęłńóśźżĄĆĘŁŃÓŚŹŻ")


def lista_stron(katalog: Path) -> list[Path]:
    """Pliki p-N.txt w kolejnosci numerycznej."""
    return sorted(katalog.glob("p-*.txt"), key=lambda p: int(p.stem.split("-")[1]))


def czytaj(p: Path) -> str:
    return p.read_text(encoding="utf-8", errors="replace")
