"""Rozdzielanie sklejen: token spoza leksykonu -> 2-3 slowa znane w leksykonie.

Dwa tory, oba wysokiej precyzji (prawdziwe slowa spoza leksykonu sa liczne, a zle rozdzielenie
psuje poprawny wyraz – patrz ablacja w results/ocr_korekta.json):
  1. camelCase: "WyzszejSzkoly" -> granice male->Wielka, kazda czesc znana.
  2. male litery: DP po slowniku; czesci >= MIN_CZESC liter i dosc czeste, albo slowo
     funkcyjne (w, z, i) tylko jako pierwsza czesc; pierwsza czesc nie moze byc przedrostkiem
     zlozen; token musi byc zupelnie nieznany (czestosc 0).
"""
import math
import re

FUNKCYJNE = {"w", "z", "i"}  # tylko na poczatku podzialu
# przedrostki zlozen (przedkoncesyjny, miedzysystemowy...) nie sa osobnymi slowami
PRZEDROSTKI = {"przed", "poza", "między", "średnio", "samo", "pod", "nad", "bez", "przeciw", "ponad",
               "współ", "wielo", "czas", "pozasłużbowego", "około", "pół", "inter", "anty", "mikro",
               "makro", "mini", "maxi", "wice", "ekstra", "pseudo", "quasi", "prze", "nie"}
MIN_CZESC = 4
MAX_CZESCI = 3
MIN_CZEST_CZESCI = 50
KARA_PODZIALU = 4.0  # w nat; wyzsza = rzadziej dzielimy
MIN_DLUGOSC_TOKENU = 7

_CAMEL = re.compile(r"(?<=[a-ząćęłńóśźż])(?=[A-ZĄĆĘŁŃÓŚŹŻ])")


def _koszt(leks, czesc: str, pierwsza: bool):
    c = leks.czest(czesc)
    if len(czesc) < MIN_CZESC:
        if czesc not in FUNKCYJNE or not pierwsza or c < MIN_CZEST_CZESCI:
            return None
    elif c < max(MIN_CZEST_CZESCI, leks.min_czest) or (pierwsza and czesc in PRZEDROSTKI):
        return None
    return -math.log(c / leks.suma)


def _camel(token: str, leks):
    czesci = _CAMEL.split(token)
    if 2 <= len(czesci) <= MAX_CZESCI + 1 and all(len(c) >= 3 and leks.zna(c) for c in czesci):
        return czesci
    return None


def podziel(token: str, leks, max_czesci: int | None = None):
    """Lista czesci (z oryginalna wielkoscia liter) albo None, gdy brak pewnego podzialu."""
    max_czesci = max_czesci or MAX_CZESCI
    if not token.isalpha() or leks.zna(token):
        return None
    c = _camel(token, leks)
    if c:
        return c
    if len(token) < MIN_DLUGOSC_TOKENU or leks.czest(token) > 0:
        return None
    male = token.lower()
    n = len(male)
    INF = float("inf")
    best = [[INF] * (n + 1) for _ in range(max_czesci + 1)]
    wstecz = [[None] * (n + 1) for _ in range(max_czesci + 1)]
    best[0][0] = 0.0
    for k in range(1, max_czesci + 1):
        for i in range(1, n + 1):
            for j in range(0, i):
                if best[k - 1][j] == INF:
                    continue
                kosz = _koszt(leks, male[j:i], j == 0)
                if kosz is None:
                    continue
                v = best[k - 1][j] + kosz
                if v < best[k][i]:
                    best[k][i] = v
                    wstecz[k][i] = j
    kand = [(best[k][n] + KARA_PODZIALU * (k - 1), k) for k in range(2, max_czesci + 1)
            if best[k][n] < INF]
    if not kand:
        return None
    _, k = min(kand)
    granice, i = [], n
    while k > 0:
        j = wstecz[k][i]
        granice.append((j, i))
        i, k = j, k - 1
    return [token[a:b] for a, b in reversed(granice)]
