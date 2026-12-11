"""Warstwa 5: LLM na podejrzanych tokenach (po warstwach 2, 3, 4).

Podejrzany token = slowo z samych liter, dluzsze niz 2 znaki, spoza leksykonu, niezablokowane
(zgodne z HF), bez cyfr, nie fragment przy lacznik. LLM dostaje okno +-1 zdanie, liste kandydatow
z leksykonu (odleglosc edycyjna <= 2) i ma zwrocic poprawna forme zmieniona minimalnie albo
slowo bez zmian. Odpowiedz wymuszona schematem JSON (llama.cpp json_schema), temperatura 0.
Kazda zmiana przechodzi przez bramka.dopusc; w dzienniku zrodlo = "llm:<model>".
"""
import json
import re

from rapidfuzz import process
from rapidfuzz.distance import Levenshtein

from . import bramka, llm, normalizuj, sciezki as sc

SCHEMAT = {
    "type": "object",
    "properties": {"poprawka": {"type": "string", "minLength": 1, "maxLength": 40}},
    "required": ["poprawka"],
    "additionalProperties": False,
}
MIN_DLUGOSC = 3
MAX_KAND = 5
MAX_OKNO = 60  # tokenow na strone zdania (obcinamy bardzo dlugie zdania)
_KONIEC = re.compile(r"[.!?]$")
_SKROTY = {"art", "ust", "pkt", "lit", "poz", "nr", "dz", "u", "r", "w", "zł", "tj", "np", "m.in", "ww", "zm", "itp", "itd"}

PROMPT = (
    "Tekst pochodzi z automatycznego rozpoznawania (OCR) polskiego aktu prawnego i zawiera błędy "
    "rozpoznania: brakujące ogonki, pomylone litery, sklejone wyrazy. Słowo w nawiasach «» jest "
    "podejrzane. Zwróć jego poprawną postać, zmieniając jak najmniej znaków. Jeśli słowo jest "
    "poprawne (np. nazwisko, nazwa własna, rzadka forma), zwróć je bez zmian. Nie zmieniaj cyfr "
    "ani oznaczeń przepisów.\n"
    "{kand}Fragment:\n{okno}\n\n"
    'Odpowiedz wyłącznie JSON: {{"poprawka": "<słowo>"}}'
)


class Kandydaci:
    """Najblizsze formy z leksykonu (odleglosc edycyjna <= 2), z cache."""

    def __init__(self, leks):
        self.leks = leks
        self.formy = [w for w, c in leks.c.items() if c >= leks.min_czest]
        self.cache: dict[str, list[str]] = {}

    def daj(self, slowo: str) -> list[str]:
        k = slowo.lower()
        if k in self.cache:
            return self.cache[k]
        wyn = process.extract(k, self.formy, scorer=Levenshtein.distance, score_cutoff=2,
                              limit=40, processor=None)
        # najpierw blizsze, w obrebie odleglosci czestsze
        wyn.sort(key=lambda x: (x[1], -self.leks.czest(x[0])))
        self.cache[k] = [w for w, _, _ in wyn[:MAX_KAND]]
        return self.cache[k]


def podejrzane(tok_tekst: str, zablok: bool, leks):
    """Zwraca (a, b) zakres rdzenia podejrzanego tokenu albo None."""
    if zablok:
        return None
    from . import zestaw
    a, b = zestaw.rdzen_span(tok_tekst)
    rdzen = tok_tekst[a:b]
    if len(rdzen) < MIN_DLUGOSC or not rdzen.isalpha() or leks.zna(rdzen):
        return None
    if (a > 0 and tok_tekst[a - 1] in normalizuj.MYSLNIKI) or (b < len(tok_tekst) and tok_tekst[b] in normalizuj.MYSLNIKI):
        return None
    if rdzen.lower() in _SKROTY:
        return None
    return a, b


def _granice_zdan(teksty: list[str]) -> list[int]:
    """Indeks poczatku zdania dla kazdego tokenu strony (plaska lista)."""
    pocz, cur = [], 0
    for i, t in enumerate(teksty):
        pocz.append(cur)
        r = t.rstrip(")»\"”")
        if _KONIEC.search(r) and r.rstrip(".!?").lower() not in _SKROTY and not r[:1].isdigit():
            cur = i + 1
    return pocz


def okno(teksty: list[str], i: int, pocz: list[int]) -> str:
    """Zdanie z tokenem i, poprzednie i nastepne; token oznaczony «»."""
    s0 = pocz[i]
    # poczatek poprzedniego zdania
    p0 = pocz[s0 - 1] if s0 > 0 else 0
    # koniec nastepnego zdania
    n = len(teksty)
    j = i
    while j + 1 < n and pocz[j + 1] == s0:
        j += 1
    k = j + 1
    if k < n:
        s1 = pocz[k]
        while k + 1 < n and pocz[k + 1] == s1:
            k += 1
    else:
        k = j
    lo, hi = max(p0, i - MAX_OKNO), min(k, i + MAX_OKNO)
    czesci = list(teksty[lo:hi + 1])
    czesci[i - lo] = "«" + czesci[i - lo] + "»"
    return " ".join(czesci)


def zapytaj(rdzen: str, fragment: str, kand: list[str], model: str = ""):
    """Wywoluje serwer; zwraca poprawke (str) albo None przy bledzie / zlym formacie."""
    kt = ("Podpowiedź – podobne słowa ze słownika: " + ", ".join(kand) + ".\n") if kand else ""
    prompt = PROMPT.format(kand=kt, okno=fragment)
    try:
        odp = llm.popraw(prompt, json_schema=SCHEMAT, max_tokens=48, timeout=120)
        return json.loads(odp)["poprawka"].strip()
    except (OSError, ValueError, KeyError):
        return None


def warstwa(strony: dict, leks, akt, zmiany, stat, model: str, kand: Kandydaci, odpowiedz=zapytaj):
    """strony: {nr: [[Tok]]} (z korekta.py). odpowiedz: wstrzykiwalne (atrapa w testach)."""
    zrodlo = f"llm:{model}"
    for n in sorted(strony):
        linie = strony[n]
        plasko = [(li, k) for li, l in enumerate(linie) for k in range(len(l))]
        teksty = [linie[li][k].tekst for li, k in plasko]
        pocz = _granice_zdan(teksty)
        for i, (li, k) in enumerate(plasko):
            tok = linie[li][k]
            sp = podejrzane(tok.tekst, tok.zablok, leks)
            if not sp:
                continue
            a, b = sp
            rdzen = tok.tekst[a:b]
            stat["pytania"] = stat.get("pytania", 0) + 1
            kontekst = okno(teksty, i, pocz)
            nowy = odpowiedz(rdzen, kontekst, kand.daj(rdzen), model)
            if not nowy or nowy == rdzen:
                continue
            lewo = " ".join(t.tekst for t in linie[li][max(0, k - 3):k])
            ok, powod = bramka.dopusc(rdzen, nowy, lewo, leks)
            if not ok:
                stat["odrzucone"][powod] += 1
                continue
            tok.tekst = tok.tekst[:a] + nowy + tok.tekst[b:]
            tok.zablok = True
            stat["zmiany"][zrodlo] += 1
            zmiany.append({"przed": rdzen, "po": nowy, "zrodlo": zrodlo, "akt": akt, "strona": n,
                           "kontekst": kontekst})
            teksty[i] = tok.tekst
