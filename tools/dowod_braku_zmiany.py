"""Dowod braku zmiany: czy nowela z "Aktow zmieniajacych" ELI naprawde wskazuje nasza ustawe (Refs #105).

Powiazania ISAP czesto dotycza ustawy bazowej, ktora nasza ustawa ("o zmianie ustawy X") sama zmieniala.
Dla pary (ustawa, nowela) wynik to: wskazana, powiazanie_bez_zmiany, orzeczenie_tk albo nie_wiadomo.
Zasada: falszywy brak zmiany to najgorszy blad, wiec kazda watpliwosc daje nie_wiadomo.
Tekst i tytul porownujemy po zlozeniu do malych liter bez znakow diakrytycznych (bledy OCR).

Uzycie: python tools/dowod_braku_zmiany.py [--dane KAT] [--wyniki KAT] [--akty DU/1935/129 ...] [--out PLIK]
"""
import argparse
import functools
import html
import json
import re
import sys
import unicodedata
from collections import Counter
from pathlib import Path

GLOWNY = Path(r"C:\Users\mati0\pl-law-verify")
WYNIKI_TU = Path(__file__).resolve().parent.parent / "results"

MIESIACE = "stycznia|lutego|marca|kwietnia|maja|czerwca|lipca|sierpnia|wrzesnia|pazdziernika|listopada|grudnia"
DATA_RE = re.compile(r"\b(\d{1,2})\s*(" + MIESIACE + r")\s+(\d{4})(?:\s*(?:r\b\.?|roku\b))?")
NAWIAS_RE = re.compile(r"\s*\((?:[^()]|\([^()]*\))*\)")
# kawalki listy publikacyjnej: rok, numer, pozycje
CYTAT_RE = re.compile(
    r"(?:\bz\s+(?P<rok>\d{4})\s*r\b\.?)|(?:\bnr\.?\s*(?P<nr>\d+))"
    r"|(?:\bpoz\b\.?\s*(?P<poz>\d+(?:\s*(?:,|\bi\b|\boraz\b)\s*\d+(?!\s*r\b)(?!\d))*))")
DZU_RE = re.compile(r"\bdz\.?\s*u\b")
TK_RE = re.compile(r"trybunalu konstytucyjnego")
OGOLNE = {"o", "w", "z", "i", "a", "do", "na", "od", "po", "dla", "lub", "oraz", "sprawie", "zmianie", "zmiany",
          "zmian", "zmieniajaca", "ustawy", "ustawie", "ustaw", "ustawa", "dekretu", "dekrecie", "niektorych",
          "innych", "przepisy", "przepisow", "przepisach", "uchyleniu", "uzupelnieniu"}
MIN_DLUGOSC = 300
PRZYPIS_ZMIAN_RE = re.compile(r"zmiany .{0,80}ogloszone w dz\. ?u\.(?: ?r\. ?p\.)?\s*$")
BRZMIENIE_RE = re.compile(r"w brzmieniu (?:nadanym|ustalonym)(?: przez)?(?: art\.[^;]{0,40}?)? (?:przez )?ustaw\w+ $")
NAGLOWEK_TK_RE = re.compile(r"(?:wyrok|orzeczenie|postanowienie) trybunalu konstytucyjnego")


@functools.lru_cache(maxsize=4096)
def norm(t: str) -> str:
    """Male litery bez diakrytykow, sklejone przeniesienia, jedna spacja; polpauzy jako lacznik."""
    t = t.replace("\u00ad", "").replace("\u0142", "l").replace("\u0141", "L")
    t = "".join(c for c in unicodedata.normalize("NFKD", t) if not unicodedata.combining(c))
    t = re.sub(r"(?<=[^\W\d_])-[ \t]*\r?\n\s*(?=[a-z])", "", t)
    t = t.replace("\u2013", "-").replace("\u2014", "-")
    return re.sub(r"\s+", " ", t).lower().strip()


def z_html(t: str) -> str:
    t = re.sub(r"(?is)<(script|style|head)\b.*?</\1>", " ", t)
    return html.unescape(re.sub(r"<[^>]+>", " ", t))


def rdzen(w: str) -> str:
    return w if len(w) <= 3 else w[:max(3, len(w) - 3)]


def zgodne(slowo: str, rdz: str, wzor: str) -> bool:
    """Czy slowo z noweli jest forma slowa z tytulu."""
    if len(wzor) <= 3:
        return slowo == wzor
    return slowo.startswith(rdz) and abs(len(slowo) - len(wzor)) <= 4


@functools.lru_cache(maxsize=None)
def cechy(tytul: str, adres: str):
    """Data, slowa tytulu i adres (rok, pozycja) aktu."""
    t = norm(tytul)
    m = DATA_RE.search(t)
    data = (int(m[1]), m[2], int(m[3])) if m else None
    ogon = NAWIAS_RE.sub(" ", t[m.end():]) if m else ""
    slowa = tuple((rdzen(w), w) for w in re.findall(r"[a-z0-9]+", ogon))
    a = re.fullmatch(r"W[DM][UP](\d{4})(\d{3})(\d{4})", adres or "")
    pub = (int(a[1]), int(a[3])) if a else None
    return data, slowa, pub


def dopasowanie(reszta: str, slowa) -> tuple[int, int]:
    """Ile poczatkowych slow tytulu (i ile z nich znaczacych) stoi na poczatku reszty."""
    n = tresc = 0
    for s, (r, w) in zip(re.findall(r"[a-z0-9]+", reszta[:600]), slowa):
        if not zgodne(s, r, w):
            break
        n += 1
        tresc += w not in OGOLNE
    return n, tresc


def po_dacie(t: str, koniec: int) -> str:
    """Tekst po dacie bez nawiasow publikacyjnych, przypisow i myslnikow (tytul powolanego aktu)."""
    r = t[koniec:koniec + 2500]
    while True:
        r2 = re.sub(r"^(?:[\s.,*\-\]\[]+|\d{1,2}\)|\((?:[^()]|\([^()]*\))*\))", "", r)
        if r2 == r:
            return r
        r = r2


@functools.lru_cache(maxsize=4096)
def daty_tekstu(t: str) -> tuple:
    return tuple(((int(m[1]), m[2], int(m[3])), m.start(), m.end()) for m in DATA_RE.finditer(t))


@functools.lru_cache(maxsize=4096)
def cytaty(t: str) -> tuple:
    """(start, rok albo None, pozycja, poczatek listy) dla kazdej pozycji z listy publikacyjnej."""
    wynik = []
    rok = None
    ost = -10 ** 6
    lista = 0
    for m in CYTAT_RE.finditer(t):
        if m.start() - ost > 120 or DZU_RE.search(t[ost:m.start()] if ost > 0 else ""):
            rok = None
        if m.start() - ost > 12:
            lista = m.start()
        ost = m.end()
        if m["rok"]:
            rok = int(m["rok"])
        elif m["poz"]:
            for p in re.findall(r"\d+", m["poz"]):
                wynik.append((m.start(), rok, int(p), lista))
    return tuple(wynik)


def cytat(t: str, a: int, b: int) -> str:
    s = max(0, a - 160)
    return t[s:min(len(t), b + 100, s + 300)]


def _wynik(w: str, d: str) -> dict:
    return {"wynik": w, "dowod": d[:500]}


def ocen(meta_aktu: dict, tekst_noweli: str | None, tytul_noweli: str) -> dict:
    """Rozstrzyga, czy tekst noweli wskazuje akt z meta_aktu jako przedmiot zmiany lub uchylenia."""
    tn = norm(tytul_noweli or "")
    if TK_RE.search(tn) and re.match(r"(wyrok|orzeczenie|postanowienie|obwieszczenie)", tn):
        return _wynik("orzeczenie_tk", tytul_noweli[:300])
    if not tn and tekst_noweli:
        tk = NAGLOWEK_TK_RE.search(norm(tekst_noweli)[:300])
        if tk:
            return _wynik("orzeczenie_tk", norm(tekst_noweli)[:300])
    data, slowa, pub = cechy(meta_aktu.get("title") or "", meta_aktu.get("address") or "")
    if not tekst_noweli:
        return _wynik("nie_wiadomo", "brak tekstu noweli")
    t = norm(tekst_noweli)
    if len(t) < MIN_DLUGOSC or not re.search(r"\bart\b|\bart\.|\u00a7|\barti?ykul|\bstanowi\b", t):
        return _wynik("nie_wiadomo", f"tekst za krotki albo zaslepka ({len(t)} znakow)")
    if not data or not slowa:
        return _wynik("nie_wiadomo", "akt bez daty lub nazwy w tytule")

    daty = daty_tekstu(t)
    watpliwe = None
    inny_z_tej_daty = None
    nasze_daty = []
    for d, a, b in daty:
        if d != data:
            if d[1:] == data[1:]:  # ten sam miesiac i tytul, inny dzien: OCR gubi cyfry ("1 5 lutego" w DU/1994/306)
                n, tresc = dopasowanie(po_dacie(t, b), slowa)
                if n >= min(len(slowa), 8) and tresc:
                    watpliwe = watpliwe or "ten sam tytul i miesiac, inny dzien: " + cytat(t, a, b)
            continue
        nasze_daty.append(a)
        reszta = po_dacie(t, b)
        n, tresc = dopasowanie(reszta, slowa)
        if n >= min(len(slowa), 8):
            if BRZMIENIE_RE.search(t[max(0, a - 100):a].removesuffix("z dnia ").removesuffix("z ")):
                watpliwe = watpliwe or "akt powolany tylko jako zrodlo brzmienia: " + cytat(t, a, b)
                continue
            return _wynik("wskazana", "data i tytul: " + cytat(t, a, b))
        if tresc >= 2 or (tresc and n >= 3 and slowa[0][1] not in OGOLNE - {"o", "w"}):
            watpliwe = watpliwe or "data i czesc tytulu: " + cytat(t, a, b)
        elif re.match(r"(o|w sprawie|w przedmiocie|prawo|kodeks|przepisy|ordynacja) ", reszta):
            inny_z_tej_daty = inny_z_tej_daty or cytat(t, a, b)
        elif not DZU_RE.search(t[b:b + 60]):
            watpliwe = watpliwe or "data bez czytelnego tytulu i adresu: " + cytat(t, a, b)

    # adres: czyj jest wykaz, w ktorym stoi nasza pozycja
    wykaz = None
    if pub:
        rok, poz = pub
        for start, r, p, lista in cytaty(t):
            if p != poz:
                continue
            przed = [x for x in daty if x[1] < lista and lista - x[1] < 1500]
            wlasciciel = przed[-1] if przed else None
            # rok domyslny: rok aktu, przy ktorym stoi wykaz
            if (r or (wlasciciel[0][2] if wlasciciel else None)) not in (rok, None):
                continue
            if PRZYPIS_ZMIAN_RE.search(t[max(0, lista - 200):lista]):
                wykaz = wykaz or "przypis ze zmianami innego aktu: " + cytat(t, start, start + 20)
                continue
            if not wlasciciel:
                watpliwe = watpliwe or "adres bez nazwy aktu: " + cytat(t, start, start + 20)
                continue
            d, a, b = wlasciciel
            nazwa = po_dacie(t, b)
            if d == data:
                n, _ = dopasowanie(nazwa, slowa)
                if n >= min(len(slowa), 3):
                    return _wynik("wskazana", "data, adres i tytul: " + cytat(t, a, start))
                if not re.match(r"(o|w sprawie|w przedmiocie|prawo|kodeks|przepisy|ordynacja) ", nazwa):
                    watpliwe = watpliwe or "data i adres bez zgodnego tytulu: " + cytat(t, a, start)
                continue
            n, tresc = dopasowanie(nazwa, slowa)
            if n >= min(len(slowa), 8) and tresc:
                return _wynik("wskazana", "adres i tytul, data odczytana z bledem: " + cytat(t, a, start))
            if not DZU_RE.search(t[b:start + 1]) and not DZU_RE.search(t[max(0, start - 300):start + 1]):
                watpliwe = watpliwe or "pozycja bez Dz.U. obok: " + cytat(t, start, start + 20)
                continue
            wykaz = wykaz or (f"wykaz przy akcie z dnia {d[0]} {d[1]} {d[2]} r. ({nazwa[:80]}): "
                              + cytat(t, start, start + 20))

    watpliwe = watpliwe or _wzmianka_bez_daty(t, slowa, data, daty)
    if watpliwe:
        return _wynik("nie_wiadomo", watpliwe)
    if wykaz:
        return _wynik("powiazanie_bez_zmiany", wykaz)
    if inny_z_tej_daty:
        return _wynik("powiazanie_bez_zmiany", "inna ustawa z tej samej daty: " + inny_z_tej_daty)
    return _wynik("powiazanie_bez_zmiany", "brak daty, tytulu i adresu")


@functools.lru_cache(maxsize=None)
def _wzor(r: str, w: str):
    """Wzorzec form slowa z tytulu (odpowiednik zgodne())."""
    if len(w) <= 3:
        return re.compile(rf"\b{w}\b")
    return re.compile(rf"\b{r}[a-z0-9]{{{max(0, len(w) - 4 - len(r))},{len(w) + 4 - len(r)}}}\b")


def _wzmianka_bez_daty(t: str, slowa, data, daty) -> str | None:
    """Tytul aktu (takze przestawiony lub z bledami OCR) bez innej daty przed nim."""
    zmieniajacy = bool({w for _, w in slowa[:3]} & {"zmianie", "zmiany", "zmian", "zmieniajaca"})
    wazne = [(r, w) for r, w in slowa[:10] if w not in OGOLNE and len(w) > 2]
    if not wazne:
        wazne = [(r, w) for r, w in slowa if len(w) > 2]
    if not wazne or zmieniajacy:
        # ustawy zmieniajacej nie powoluje sie bez daty
        return None
    pozycje = sorted((m.start(), i) for i, (r, w) in enumerate(wazne) for m in _wzor(r, w).finditer(t))
    prog = len(wazne) if len(wazne) <= 3 else -(-len(wazne) * 3 // 4)
    okno = 14 * len(slowa[:10])  # w znakach
    for k, (j, _) in enumerate(pozycje):
        widziane = set()
        for j2, i2 in pozycje[k:]:
            if j2 - j > okno:
                break
            widziane.add(i2)
        if len(widziane) < prog:
            continue
        a = j
        przed = [x for x in daty if x[2] <= a]
        if przed and przed[-1][0] != data:
            miedzy = NAWIAS_RE.sub(" ", t[przed[-1][2]:a])
            if len(miedzy) < 60 and not re.search(r"\bart\b|\bust\b|;", miedzy):
                continue  # to tytul aktu z inna data
        if len(wazne) == 1 and not re.search(r"(ustaw\w*|dekre\w*|praw\w*|kodeks\w*)( \S+){0,3} $", t[max(0, a - 60):a]):
            continue
        return "tytul bez daty: " + cytat(t, a, a + 80)
    return None


# ---------------- dane i CLI ----------------

def czytaj_json(p: Path):
    return json.loads(p.read_text(encoding="utf-8"))


def meta(dane: Path, eli: str) -> dict:
    _, rok, poz = eli.split("/")
    p = dane / "acts" / rok / f"{poz}.json"
    return czytaj_json(p) if p.is_file() else {}


# Dz.U. 2004-2009 w PDF: polskie znaki pod kodami Mac ("TRYBUNA\u00b8U", "Trybuna\u220f", "spis tre\u00caci dost\u00b4pne")
ZNAKI_MAC = str.maketrans({"\u00b8": "Ł", "\u220f": "ł", "\u00b4": "ę", "\u00e0": "ą", "\u00ca": "ś", "\u02dd": "ż", "\u0192": "ń", "\u00e7": "ć", "\u00ea": "ź"})


def popraw_mac(t: str) -> str:
    return t.translate(ZNAKI_MAC) if "\u220f" in t or "TRYBUNA\u00b8U" in t else t


def teksty(dane: Path, eli: str) -> list[tuple[str, str]]:
    """Wszystkie dostepne zrodla tekstu noweli: [(nazwa, tekst)]."""
    wyd, rok, poz = eli.split("/")
    n = f"{rok}_{poz}" if wyd == "DU" else f"{wyd}_{rok}_{poz}"  # pozycja Monitora Polskiego to inny akt niz ta sama pozycja Dz.U.
    out = []
    for kat in ("html", "nowele_html"):
        p = dane / kat / f"{n}.html"
        if p.is_file():
            out.append((kat, z_html(p.read_text(encoding="utf-8", errors="replace"))))
    p = dane / "pdf_tekst" / f"{n}.txt"
    if p.is_file():
        out.append(("pdf_tekst", popraw_mac(p.read_text(encoding="utf-8", errors="replace"))))
    strony = sorted((dane / "ocr_uklad" / n).glob("p-*.txt"), key=lambda s: int(s.stem.split("-")[1]))
    if strony:
        out.append(("ocr_uklad", "\n".join(s.read_text(encoding="utf-8", errors="replace") for s in strony)))
    return out


WAGA = {"orzeczenie_tk": 0, "wskazana": 1, "nie_wiadomo": 2, "powiazanie_bez_zmiany": 3}


def ocen_pare(dane: Path, m: dict, nowela: str, zrodla) -> dict:
    """Ocena po wszystkich zrodlach; wygrywa ostrozniejsza. Zaslepki licza sie tylko, gdy nie ma nic lepszego."""
    tytul = meta(dane, nowela).get("title") or ""
    oceny = [(ocen(m, t, tytul), z) for z, t in zrodla] or [(ocen(m, None, tytul), "brak")]
    data = cechy(m.get("title") or "", m.get("address") or "")[0]
    for x, z in oceny:
        # orzeczenie TK powolujace date naszego aktu moze orzekac o jego przepisach: oznaczamy do przegladu
        if data and x["wynik"] == "orzeczenie_tk":
            t = norm(dict(zrodla).get(z) or "")
            x["tk_powoluje_date_aktu"] = any(d == data for d, _, _ in daty_tekstu(t))
    pelne = [x for x in oceny if not x[0]["dowod"].startswith("tekst za krotki")] or oceny
    w, z = min(pelne, key=lambda x: WAGA[x[0]["wynik"]])
    return {"nowela": nowela, **w, "zrodlo": z}


def wynik_aktu(pary: list[dict]) -> str:
    wyniki = {p["wynik"] for p in pary}
    if not wyniki:
        return "nie_wiadomo"
    if wyniki <= {"powiazanie_bez_zmiany", "orzeczenie_tk"}:
        return "powiazanie_bez_zmiany"
    return "wskazana" if "wskazana" in wyniki else "nie_wiadomo"


def wybrane(dane: Path, wyniki: Path) -> list[str]:
    bramka = czytaj_json(wyniki / "bramka_danych.json")
    pelne = next(k for k in bramka["kryteria"] if k["id"] == "tekst_pelny")["akty"]
    ma_u = czytaj_json(dane / "pdf_u" / "index.json")
    return [a for a in pelne if a in ma_u and not ma_u[a]["ma_u"]]


def main(argv=None) -> int:
    ap = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    ap.add_argument("--dane", type=Path, default=GLOWNY / "data")
    ap.add_argument("--wyniki", type=Path, default=GLOWNY / "results")
    ap.add_argument("--akty", nargs="*")
    ap.add_argument("--out", type=Path, default=WYNIKI_TU / "dowod_braku_zmiany.json")
    a = ap.parse_args(argv)
    nowele = {x["akt"]: x["nowele"] for x in czytaj_json(a.wyniki / "nakladka.json")["akty"]}
    cache = functools.lru_cache(maxsize=None)(lambda n: teksty(a.dane, n))
    akty = []
    for akt in a.akty or wybrane(a.dane, a.wyniki):
        m = meta(a.dane, akt)
        pary = [ocen_pare(a.dane, m, n, cache(n)) for n in nowele.get(akt, [])]
        akty.append({"akt": akt, "pary": pary, "wynik_aktu": wynik_aktu(pary)})
    podsumowanie = {"akty": len(akty), "pary": sum(len(x["pary"]) for x in akty),
                    "wyniki_par": dict(Counter(p["wynik"] for x in akty for p in x["pary"])),
                    "wyniki_aktow": dict(Counter(x["wynik_aktu"] for x in akty)),
                    "akty_bez_zmiany_z_orzeczeniem_tk_o_dacie_aktu": sum(
                        x["wynik_aktu"] == "powiazanie_bez_zmiany"
                        and any(p.get("tk_powoluje_date_aktu") for p in x["pary"]) for x in akty)}
    a.out.parent.mkdir(parents=True, exist_ok=True)
    a.out.write_text(json.dumps({"podsumowanie": podsumowanie, "akty": akty}, ensure_ascii=False, indent=1),
                     encoding="utf-8")
    print(json.dumps(podsumowanie, ensure_ascii=False))
    return 0


if __name__ == "__main__":
    sys.exit(main())
