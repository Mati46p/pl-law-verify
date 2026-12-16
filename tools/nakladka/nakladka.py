"""Nakladanie nowel na tekst bazowy: ops z polecenia.py -> aplikator.py (Refs #70)."""
import re

import aplikator
import eli
import polecenia
from jednostki import Tekst, klasyfikuj


def art_czesciowe(wezly: list[dict]) -> set:
    """Numery artykulow noweli wymienionych w wyjatkach od ogolnej daty wejscia w zycie (wejscie czesciowe)."""
    teksty = []

    def idz(n):
        teksty.append(n["tekst"])
        for d in n["dzieci"]:
            idz(d)
    for n in wezly:
        idz(n)
    wynik = set()
    for t in teksty:
        if re.search(r"wchodz\w*\s+w\s+życie", t) and re.search(r"art\.\s*\d", t):
            tail = re.sub(r"^Art\.\s*\d+\w*\.", "", t.strip())
            for m in re.finditer(r"art\.\s*(\d+)\s*(?:[-" + chr(0x2013) + r"]\s*(\d+))?", tail):
                a, b = int(m[1]), int(m[2] or m[1])
                wynik |= {str(i) for i in range(a, min(b, a + 80) + 1)}
    return wynik


def nakladaj(T: Tekst, nowela_html_sciezka, cel: dict, nowela_id: str, wezly=None):
    """Nanosi jedna nowele na T. -> {operacje_ok, bledy:[{powod, op/tekst}], brak_polecen}."""
    wezly = wezly if wezly is not None else eli.wczytaj_artykuly(nowela_html_sciezka)
    ops, nier = polecenia.wyciagnij(wezly, cel)
    bledy = [{"nowela": nowela_id, "jednostka": n["jednostka"], "powod": n["powod"], "tekst": n["tekst"]} for n in nier]
    cz = art_czesciowe(wezly)
    ok = 0
    stara = int(nowela_id.split("/")[1]) < 1990  # przed 1990 t.j. usuwa uchylone jednostki zamiast "(uchylony)"
    for op in ops:
        m = re.search(r"arti_(\d+)", op["zrodlo"])
        if m and m[1] in cz:
            bledy.append({"nowela": nowela_id, "jednostka": op["zrodlo"], "powod": "wejscie_czesciowe", "typ": op["typ"]})
            continue
        if stara and op["typ"] == "uchyl":
            op = {**op, "typ": "usun"}
        pow_ = aplikator.zastosuj(T, op)
        if pow_:
            bledy.append({"nowela": nowela_id, "jednostka": op["zrodlo"], "powod": pow_, "typ": op["typ"],
                          "cel": "/".join(f"{k}:{v}" for k, v in op["cel"]),
                          **({"szukaj": op["szukaj"]} if "szukaj" in op else {})})
        else:
            ok += 1
    if not ops and not nier:
        bledy.append({"nowela": nowela_id, "powod": "brak_polecen_dla_aktu"})
    return {"operacje_ok": ok, "operacje_razem": len(ops) + len(nier), "bledy": bledy}


def norm(t: str) -> str:
    t = t.replace("\xa0", " ")
    t = re.sub("[" + "".join(chr(c) for c in (0x22, 0x201e, 0x201d, 0x201c, 0xab, 0xbb)) + "]", '"', t)
    t = re.sub("[" + chr(0x2013) + chr(0x2014) + "]", "-", t)
    return re.sub(r"\s+", " ", t).strip()


def usun_nawiasy(t: str, wzor: str) -> str:
    """Usuwa zrownowazone nawiasy () zawierajace wzor (np. publikator Dz. U.) wraz z przypisem doklejonym za nim."""
    out, i = [], 0
    while i < len(t):
        if t[i] == "(":
            g, j = 0, i
            while j < len(t):
                g += t[j] == "("
                g -= t[j] == ")"
                if g == 0:
                    break
                j += 1
            blok = t[i:j + 1]
            if re.search(wzor, blok):
                i = j + 1
                continue
        out.append(t[i])
        i += 1
    return "".join(out)


def norm_luzna(t: str) -> str:
    """Normalizacja luzna dla zlotego wzorca: bez adresow publikacyjnych, przypisow t.j., wielkosci liter i interpunkcji koncowej."""
    t = norm(t)
    t = usun_nawiasy(t, r"Dz\.\s?U\.|M\.\s?P\.")
    t = re.sub(r"\d+\)\s*(?:Zmiany|Przez|Dodany|Ze zmian|Zmieniony|Utracił|Uchylon|Skreślon|Obecnie|Wyrok|Traci).*$", "", t)
    t = re.sub(r"\s*zmiany\s+(?:tekstu\s+jednolitego\s+)?wymienion\w+\s+ustawy\s+zosta\w+\s+ogłoszon.*$", "", t, flags=re.I)
    t = re.sub(r"(?<=[^\s\d(])\d{1,2}\)\s*(?:ustawa\s+(?:została|weszła)|z\s+dniem|wprowadzenie\s+do|w\s+zakresie|"
               r"zdanie\s+(?:pierwsze|wstępne|drugie)|zamieszczon\w+\s+w|dodan\w+\s+przez|dyrektywa\s+\d|część\s+wspólna).*$", "", t, flags=re.I)
    return re.sub(r"[\s.;,:]+$", "", t.lower())


def slownik(T: Tekst, luzny: bool = False) -> dict:
    """sciezka -> tekst wlasny jednostki bez etykiety (znormalizowany)."""
    out = {}
    for u in T.jednostki:
        wiersze = T.linie[u.start:u.wlasny_koniec]
        k = klasyfikuj(wiersze[0])
        wiersze = [k[2] if k else wiersze[0]] + wiersze[1:]
        out[u.sciezka] = (norm_luzna if luzny else norm)(" ".join(wiersze))
    return out


def porownaj(wynik: Tekst, oczekiwany: Tekst):
    a, b = slownik(wynik), slownik(oczekiwany)
    klucze = set(a) | set(b)
    ident = sum(1 for k in klucze if a.get(k) == b.get(k))
    rozne = [(k, a.get(k), b.get(k)) for k in sorted(klucze) if a.get(k) != b.get(k)]
    return {"jednostek": len(klucze), "identyczne": ident, "odsetek": round(ident / len(klucze), 4) if klucze else None,
            "rozne": rozne}


def ocena(baza: dict, wynik: dict, oczek: dict) -> dict:
    """Metryka zlotego wzorca: slowniki sciezka->tekst (nakladka.slownik) przed, po nalozeniu i oczekiwany (t.j.).
    Pomijamy artykuly, ktore t.j. zastepuje adnotacja "(pominiety...": nie sa trescia ustawy bazowej.
    zmienione = jednostki, ktore noweli naprawde zmienily (baza != oczekiwany); naprawione = z nich zgodne po nalozeniu;
    szkody = jednostki bez zmiany w t.j., ktore nakladka zepsula."""
    pomin = {k[:1] for k, v in oczek.items() if len(k) == 1 and v.startswith("(pomini")}
    klucze = [k for k in set(baza) | set(wynik) | set(oczek) if k[:1] not in pomin]
    zm = [k for k in klucze if baza.get(k) != oczek.get(k)]
    nap = [k for k in zm if wynik.get(k) == oczek.get(k)]
    szk = [k for k in klucze if baza.get(k) == oczek.get(k) and wynik.get(k) != oczek.get(k)]
    ident = sum(1 for k in klucze if wynik.get(k) == oczek.get(k))
    ident0 = sum(1 for k in klucze if baza.get(k) == oczek.get(k))
    dot = [k for k in klucze if wynik.get(k) != baza.get(k)]
    dot_ok = [k for k in dot if wynik.get(k) == oczek.get(k)]
    return {"dotkniete": len(dot), "dotkniete_zgodne": len(dot_ok),
            "zle_dotkniete": [(k, baza.get(k), wynik.get(k), oczek.get(k)) for k in sorted(dot) if wynik.get(k) != oczek.get(k)],
            "jednostek": len(klucze), "identyczne_przed": ident0, "identyczne_po": ident, "zmienione_w_tj": len(zm),
            "naprawione": len(nap), "szkody": len(szk),
            "niezgodne": [(k, wynik.get(k), oczek.get(k)) for k in sorted(klucze) if wynik.get(k) != oczek.get(k)]}
