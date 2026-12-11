"""Normalizacja deterministyczna: dehyfenacja na koncu linii, NFC, naglowki i paginy.

Kazda funkcja zwraca (tekst, zmiany); zmiany to lista slownikow {przed, po, zrodlo} do dziennika.
"""
import re
import unicodedata

MYSLNIKI = "-­‐‑"  # laczniki i miekki lacznik; pauz (–, —) NIE ruszamy

_DASH = r"[–—-]"
# Naglowek strony: "Dziennik Ustaw [Nr N] [– S –] Poz. N" i warianty z numerem strony
NAGLOWKI = [
    re.compile(rf"^\s*(?:{_DASH}\s*\d+\s*{_DASH}\s*)?Dziennik\s+Ustaw(?:\s+Nr\s*\d+)?\s*"
               rf"(?:{_DASH}\s*\d+\s*{_DASH}\s*)?Poz\.?\s*\d+\s*$", re.I),
    re.compile(rf"^\s*{_DASH}\s*\d+\s*{_DASH}\s*Poz\.?\s*\d+\s*$", re.I),
    re.compile(rf"^\s*Poz\.?\s*\d+\s*{_DASH}\s*\d+\s*{_DASH}\s*$", re.I),
    re.compile(rf"^\s*{_DASH}\s*\d{{1,4}}\s*{_DASH}\s*$"),  # sama paginacja "– 5 –"
    re.compile(r"^\s*©\s*Kancelaria\s+Sejmu\b.*$", re.I),
]

_KONIEC = re.compile(rf"([^\W\d_])[{re.escape(MYSLNIKI)}][ \t]*\n[ \t]*([^\W\d_\s])", re.U)


def dehyfenacja(tekst: str, czest=None, min_czest: int = 1):
    """Laczy wyraz podzielony lacznikiem na koncu linii (litera-\\nmala litera).

    czest: opcjonalnie funkcja slowo->czestosc. Gdy podana i sklejona forma jest nieznana,
    a obie czesci znane (np. "polsko-\\nniemiecki"), zostaje lacznik, znika tylko nowa linia.
    Wielka litera po lacznikach i cyfra przed nim: bez zmian.
    """
    zmiany = []

    def podmien(m):
        lewo = re.search(r"[^\W\d_]+$", tekst[: m.start() + 1])
        prawo = re.match(r"[^\W\d_]+", tekst[m.end() - 1 :])
        l = lewo.group(0) if lewo else m.group(1)
        p = prawo.group(0) if prawo else m.group(2)
        if not p[0].islower():
            return m.group(0)
        zlaczone = l + p
        if czest is not None and czest(zlaczone.lower()) < min_czest \
                and czest(l.lower()) >= min_czest and czest(p.lower()) >= min_czest:
            zmiany.append({"przed": f"{l}-\n{p}", "po": f"{l}-{p}",
                           "zrodlo": "regula:dehyfenacja-zachowaj"})
            return m.group(1) + "-" + m.group(2)
        zmiany.append({"przed": f"{l}-\n{p}", "po": zlaczone, "zrodlo": "regula:dehyfenacja"})
        return m.group(1) + m.group(2)

    return _KONIEC.sub(podmien, tekst), zmiany


def usun_naglowki(tekst: str):
    zmiany, wynik = [], []
    for linia in tekst.split("\n"):
        if any(r.match(linia) for r in NAGLOWKI):
            zmiany.append({"przed": linia.strip(), "po": "", "zrodlo": "regula:naglowek"})
            continue
        wynik.append(linia)
    return "\n".join(wynik), zmiany


def spacje(tekst: str) -> str:
    """Kolaps wielokrotnych spacji i spacji koncowych."""
    return "\n".join(re.sub(r"[ \t ]+", " ", l).strip() for l in tekst.split("\n"))


def normalizuj(tekst: str, czest=None):
    """NFC -> naglowki -> dehyfenacja -> spacje. Zwraca (tekst, zmiany)."""
    zmiany = []
    t = unicodedata.normalize("NFC", tekst).replace("\r\n", "\n").replace("\r", "\n")
    t, z = usun_naglowki(t)
    zmiany += z
    t, z = dehyfenacja(t, czest)
    zmiany += z
    return spacje(t), zmiany
