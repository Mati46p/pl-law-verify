"""Baza: leniwy odczyt results/*.json, data/acts i PlLaw/Acts/*.lean.

Brak pliku = pusta lista. Wszystkie metody zwracają zwykłe dicty (gotowe do JSON).
Każdy rekord wynikowy ma pole `dowod` = {cytat, link, plik_lean}.
"""
from __future__ import annotations

import json
import re
from pathlib import Path

ISAP = "https://isap.sejm.gov.pl/isap.nsf/DocDetails.xsp?id="
ELI_KC = "DU/1964/93"  # kandydaci na sprzecznosc (norm_candidates) pochodza z Kodeksu cywilnego
LEAN_NORM_KC = "PlLaw/NormsKC.lean"  # dowody kandydatow z tools/gen_norms_lean.py


_ELI_RE = re.compile(r"DU/\d{4}/\d+")


def normalizuj_eli(eli):
    """'DU/1956/57', 'DU_1956_57' i '1956_57' -> 'DU/1956/57'.

    Wynik spoza wzorca DU/RRRR/N (np. ścieżka z '..') -> ''.
    """
    s = str(eli or "").strip().strip("/").replace("_", "/")
    if not s:
        return ""
    if not s.upper().startswith("DU/"):
        s = "DU/" + s
    wynik = "DU/" + s[3:]
    return wynik if _ELI_RE.fullmatch(wynik) else ""


def _stem(eli):
    return normalizuj_eli(eli)[3:].replace("/", "_")


def _nr(przepis):
    """'art. 5', 'Art 5', '5' -> 'art. 5'."""
    s = str(przepis or "").strip()
    if not s:
        return ""
    s = re.sub(r"^art\.?\s*", "", s, flags=re.I)
    return "art. " + s


def _strona(lista, limit, offset):
    offset = max(0, int(offset or 0))
    if limit is None:
        return lista[offset:]
    return lista[offset:offset + max(0, int(limit))]


class Baza:
    def __init__(self, katalog_repo):
        self.katalog = Path(katalog_repo)
        self._cache = {}

    # --- ładowanie ---
    def _json(self, nazwa):
        if nazwa not in self._cache:
            sciezka = self.katalog / "results" / (nazwa + ".json")
            try:
                dane = json.loads(sciezka.read_text(encoding="utf-8"))
            except (OSError, ValueError):
                dane = None
            self._cache[nazwa] = dane
        return self._cache[nazwa]

    def _lista(self, nazwa):
        d = self._json(nazwa)
        return d if isinstance(d, list) else []

    def _graf(self):
        d = self._json("graph")
        return d if isinstance(d, dict) else {}

    def _akty(self):
        if "_akty" not in self._cache:
            wynik = {}
            for p in sorted((self.katalog / "data" / "acts").glob("*/*.json")):
                try:
                    d = json.loads(p.read_text(encoding="utf-8"))
                except (OSError, ValueError):
                    continue
                if not isinstance(d, dict):
                    continue
                eli = normalizuj_eli(d.get("ELI") or f"DU/{p.parent.name}/{p.stem}")
                wynik[eli] = d
            self._cache["_akty"] = wynik
        return self._cache["_akty"]

    def _lean(self, eli):
        if not normalizuj_eli(eli):
            return None
        rel = f"PlLaw/Acts/DU_{_stem(eli)}.lean"
        return rel if (self.katalog / rel).is_file() else None

    # --- dowód ---
    def _dowod(self, eli, cytat="", link=""):
        eli = normalizuj_eli(eli)
        if not link:
            a = self._akty().get(eli)
            if a and a.get("address"):
                link = ISAP + a["address"]
        return {"cytat": cytat or "", "link": link or "",
                "plik_lean": self._lean(eli) if eli else None}

    # --- API ---
    def akt(self, eli):
        eli = normalizuj_eli(eli)
        a = self._akty().get(eli)
        if a is None and self._lean(eli) is None:
            return None
        a = a or {}
        return {
            "eli": eli, "tytul": a.get("title", ""), "status": a.get("status", ""),
            "adres": a.get("displayAddress", ""), "typ": a.get("type", ""),
            "w_mocy": a.get("inForce", ""),
            "liczba_usterek": len(self.usterki(eli=eli, limit=None)),
            "dowod": self._dowod(eli, a.get("title", "")),
        }

    def przepis(self, eli, nr):
        eli = normalizuj_eli(eli)
        if not eli:
            return None
        et = _nr(nr)
        wezel = None
        for n in self._graf().get("nodes", []):
            if n.get("typ") == "przepis" and normalizuj_eli(n.get("eli")) == eli \
                    and n.get("etykieta") == et:
                wezel = n
                break
        ust = [u for u in self.usterki(eli=eli, limit=None) if u.get("przepis") == et]
        if wezel is None and not ust:
            return None
        return {"eli": eli, "przepis": et, "w_grafie": wezel is not None,
                "usterki": ust,
                "odeslania": [o for o in self.odeslania(eli)
                              if o.get("zrodlo_przepis") == et],
                "dowod": self._dowod(eli, et)}

    def usterki(self, eli=None, rodzaj=None, kategoria=None, limit=50, offset=0):
        eli_n = normalizuj_eli(eli) if eli else None
        if eli and not eli_n:
            return []  # niepoprawne ELI nie wyłącza filtra
        wery = {}
        for w in self._lista("werdykty_usterek"):
            wery[(w.get("stem"), w.get("przepis"), w.get("odeslanie"))] = w
        wynik = []
        for zrodlo in ("faults", "ext_faults"):
            for u in self._lista(zrodlo):
                if u.get("kategoria") == "regula" and kategoria != "regula":
                    continue  # zdjete regula (#126): tylko na wyrazne zyczenie
                e = normalizuj_eli(u.get("eli"))
                if eli_n and e != eli_n:
                    continue
                if rodzaj and u.get("rodzaj") != rodzaj:
                    continue
                if kategoria and u.get("kategoria") != kategoria:
                    continue
                r = dict(u)
                r["eli"] = e
                r["zrodlo_danych"] = zrodlo
                w = wery.get((_stem(e), u.get("przepis"), u.get("cytat")))
                if w:
                    r["werdykt"] = w.get("werdykt")
                r["dowod"] = self._dowod(e, u.get("cytat", ""), u.get("link", ""))
                wynik.append(r)
        return _strona(wynik, limit, offset)

    def sprzecznosci(self, klasa=None, przepis=None, limit=50, offset=0):
        wynik = []
        szuk = str(przepis).lower() if przepis else None
        for c in self._lista("norm_candidates"):
            if klasa and c.get("klasa") != klasa:
                continue
            if szuk and not any(szuk in str(p).lower() for p in c.get("przepisy") or []) \
                    and szuk not in str(c.get("a", "")).lower() \
                    and szuk not in str(c.get("b", "")).lower():
                continue
            r = dict(c)
            d = self._dowod(c.get("eli") or ELI_KC, " | ".join(c.get("cytaty") or []))
            if not c.get("eli") and (self.katalog / LEAN_NORM_KC).is_file():
                d["plik_lean"] = LEAN_NORM_KC
            r["dowod"] = d
            wynik.append(r)
        return _strona(wynik, limit, offset)

    def odeslania(self, eli):
        eli = normalizuj_eli(eli)
        if not eli:
            return []
        wynik = []
        for e in self._graf().get("edges", []):
            if not str(e.get("typ", "")).startswith("odeslanie"):
                continue
            src, dst = str(e.get("src", "")), str(e.get("dst", ""))
            s_eli, _, s_prz = src.partition("#")
            d_eli = dst.partition("#")[0]
            wych = normalizuj_eli(s_eli) == eli
            if not wych and normalizuj_eli(d_eli) != eli:
                continue
            wynik.append({
                "src": src, "dst": dst, "typ": e.get("typ"),
                "kierunek": "wychodzace" if wych else "przychodzace",
                "zrodlo_przepis": s_prz.replace("art_", "art. ") if s_prz else "",
                "dowod": self._dowod(eli, src + " -> " + dst),
            })
        return wynik

    def szukaj(self, tekst, limit=20):
        t = str(tekst or "").lower()
        if not t:
            return []
        wynik = []
        for u in self.usterki(limit=None):
            if t in str(u.get("cytat", "")).lower() or t in str(u.get("przepis", "")).lower():
                wynik.append({"typ": "usterka", **u})
        for s in self.sprzecznosci(limit=None):
            if t in s["dowod"]["cytat"].lower() or any(t in str(p).lower() for p in s.get("przepisy", [])):
                wynik.append({"typ": "sprzecznosc", **s})
        return _strona(wynik, limit, 0)
