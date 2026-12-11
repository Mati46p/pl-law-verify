"""Bramka: czy zmiana tokenu jest bezpieczna. Wszystkie warstwy przepuszczaja zmiany tu.

dopusc(przed, po, kontekst, leks=None, inne=None) -> (bool, powod)
kontekst: tekst na lewo od tokenu albo krotka (lewo, prawo).
"""
import re

from rapidfuzz.distance import Levenshtein

MARKERY = {"art", "§", "ust", "pkt", "lit", "poz", "rozdz", "nr", "dz", "tiret", "ods", "oddz",
           "cz", "zał", "r", "w", "zł", "gr", "tys", "mln", "mld", "proc", "ha", "kg", "km",
           "par", "s", "str", "wyd"}
# czesci rozdzielenia nie moga tworzyc oznaczen odesłań
ODESL_CZESCI = {"art", "§", "ust", "pkt", "lit", "poz", "rozdz", "tiret", "oddz", "ods"}
MIESIACE = {"stycznia", "lutego", "marca", "kwietnia", "maja", "czerwca", "lipca", "sierpnia",
            "września", "października", "listopada", "grudnia", "styczeń", "luty", "marzec",
            "kwiecień", "maj", "czerwiec", "lipiec", "sierpień", "wrzesień", "październik",
            "listopad", "grudzień"}
# po tych markerach nastepny token to oznaczenie jednostki redakcyjnej (np. "lit. a") – nie ruszamy
PO_MARKERZE = {"art", "§", "ust", "pkt", "lit", "poz", "rozdz", "nr", "tiret", "oddz", "ods", "cz"}
MAX_EDYCJI = 2
MAX_UDZIAL = 0.30
KROTKI_TOKEN = 4  # krotsze tokeny: najwyzej 1 edycja, bez progu procentowego

_CYFRY = re.compile(r"\d+")


def _rdzen(s: str) -> str:
    return s.strip().strip(".,;:()[]\"'„”").lower()


def _lewo(kontekst) -> str:
    if isinstance(kontekst, (tuple, list)):
        return kontekst[0] if kontekst else ""
    return kontekst or ""


def dopusc(przed: str, po: str, kontekst="", leks=None, inne=None):
    """Zwraca (True, "") albo (False, powod)."""
    if przed == po:
        return True, ""
    if not po.strip():
        return False, "puste"
    # 1. cyfry: ten sam ciag liczb
    if _CYFRY.findall(przed) != _CYFRY.findall(po):
        return False, "cyfry"
    # 2. odesłania: marker (art., §, ust., pkt, lit. ...) i oznaczenie po markerze
    rp, ro = _rdzen(przed), _rdzen(po)
    if ("§" in przed) != ("§" in po):
        return False, "odesłanie"
    if rp in MARKERY or (ro in MARKERY and rp != ro):
        return False, "odesłanie"
    lewo = re.findall(r"\S+", _lewo(kontekst))
    if lewo and _rdzen(lewo[-1]) in PO_MARKERZE:
        return False, "odesłanie"
    # 3. daty (nazwy miesiecy)
    if rp in MIESIACE or ro in MIESIACE:
        return False, "data"
    # 4. liczba tokenow: tylko czyste rozdzielenie sklejenia
    czesci = po.split()
    if len(czesci) > 1 and ("".join(czesci).lower() != przed.lower() or len(czesci) > 3):
        return False, "liczba tokenów"
    if len(czesci) > 1 and any(_rdzen(c) in ODESL_CZESCI for c in czesci):
        return False, "odesłanie"
    # 5. wielka litera spoza leksykonu = nazwa wlasna; wolno tylko, gdy wynik jest znany
    if leks is not None and przed[:1].isupper() and not przed.isupper():
        if not all(leks.zna(c) for c in czesci):
            return False, "nazwa własna"
    # 6. odleglosc edycyjna
    if len(czesci) > 1:
        pass  # samo wstawienie spacji (<=2), litery te same
    else:
        dist = Levenshtein.distance(przed, po)
        if dist > MAX_EDYCJI:
            return False, "edycja>2"
        if len(przed) < KROTKI_TOKEN:
            if dist > 1:
                return False, "edycja krótki"
        elif dist / len(przed) > MAX_UDZIAL:
            return False, "edycja>30%"
    # 7. wynik musi byc znany w leksykonie albo u drugiego zrodla
    if leks is not None:
        wynik = [c.lower() for c in czesci]
        if not all(leks.zna(c) for c in wynik) and not (inne and all(c in inne for c in wynik)):
            return False, "nieznane w leksykonie"
    return True, ""
