"""Wyroki Trybunalu Konstytucyjnego jako dane: przepisy uznane za niezgodne (Refs #53).

Wzor: lean-us-law (`heldUnconstitutional`). Wejscie: data/tk/html (sentencje, fetch_tk.py) i meta aktow
(data/acts/RRRR/POZ.json, pole references["Orzeczenie TK"] = wyroki dotyczace aktu). Wyjscie: data/tk/held.json
  {eli_aktu: [{adres, wyrok, sygnatura, data_wyroku, data_ogloszenia, utrata_mocy, w_zakresie, cytat,
               zrodlo: "mechaniczne", ...}]}
Konserwatywnie (brak zgadywania): wpis powstaje tylko wtedy, gdy w jednej klauzuli sentencji
  - stoi lista adresow (art./§/ust./pkt/lit.) tuz przed oznaczeniem aktu "z dnia D M RRRR r. <tytul>",
    zgodnym z tytulem aktu powiazanego z wyrokiem w metadanych (data + pierwsze slowa tytulu),
  - orzeczenie jest dodatnie ("jest/sa niezgodny", bez "zgodny" i bez "nie jest niezgodny" w klauzuli),
  - klauzula nie laczy przepisow slowami "w zwiazku z" (wtedy niezgodna jest kombinacja),
  - data utraty mocy da sie wyliczyc: ogloszenie wyroku w Dz.U. (art. 190 ust. 3 Konstytucji) albo "po upływie
    N miesiecy/dni od dnia ogloszenia" albo data bezwzgledna; inne sformulowanie "traci moc" = pominiecie wyroku.
Wyroki sprzed Konstytucji z 1997 r. (17.10.1997) pomijamy: Sejm mogl odrzucic orzeczenie TK.
Wyrok interpretacyjny ("rozumiany w ten sposob, ze", "rozumiany jako", "w rozumieniu") dostaje w_zakresie: przepis obowiazuje.
Wpis o przepisie zmienionym po wyroku (tools/wyroki_zmiany.py) dostaje pole "pominiety" i zostaje w pliku jako slad;
wczytaj_held go nie zwraca. LEAN_PL_LAW_HELD = inny plik niz <dane>/tk/held.json.
Nie ma dopasowania, gdy akt nazwany jest tylko skrotem ("ustawy o ...") albo odsylaczem ("ustawy powolanej w ...").
"""
import argparse
import datetime
import html as html_lib
import json
import os
import pathlib
import re
import sys

import wyroki_zmiany

ROOT = pathlib.Path(__file__).resolve().parent.parent
KONSTYTUCJA = "1997-10-17"
MIESIACE = {"stycznia": 1, "lutego": 2, "marca": 3, "kwietnia": 4, "maja": 5, "czerwca": 6, "lipca": 7,
            "sierpnia": 8, "września": 9, "października": 10, "listopada": 11, "grudnia": 12}
LICZEBNIKI = {"jednego": 1, "dwóch": 2, "trzech": 3, "czterech": 4, "pięciu": 5, "sześciu": 6, "siedmiu": 7,
              "ośmiu": 8, "dziewięciu": 9, "dziesięciu": 10, "jedenastu": 11, "dwunastu": 12, "osiemnastu": 18,
              "dwudziestu czterech": 24, "trzydziestu": 30, "sześćdziesięciu": 60}

DATA_RE = re.compile(r"z\s+dnia\s+(\d{1,2})\s+(\w+)\s+(\d{4})\s*r\.?", re.I)
WERDYKT_RE = re.compile(r"\b(?:jest|są|są)\s+(nie\s+)?(niezgodn|zgodn)", re.I)
PUNKT_RE = re.compile(r"(?:(?<=\s)|^)(?:[IVX]{1,4}\.?|\d{1,2}\.|[a-z]\))\s+(?=(?:Art\.|art\.|§|Przepis|\d))")
_NR = r"\d+[a-z]*(?:\^\d+[a-z]*)?"
_LIT = r"[a-z]{1,2}(?![\wąćęłńóśźż])"
# kolejna litera listy tylko przed dalszym ciagiem adresu ("lit. a i w zakresie": "w" to nie litera)
_LITERY = rf"{_LIT}(?:\s*(?:,|i|oraz)\s*(?:lit\.\s*)?{_LIT}(?=\s*(?:,|i\s|oraz|ustawy|rozp|dekretu|$)))*"
_LICZBY = rf"{_NR}(?:\s*(?:,|i|oraz)\s*(?:(?:ust\.|§|pkt)\s*)?{_NR})*"
ADRES_RE = re.compile(
    r"(?P<art>(?:[Aa]rt\.|§)\s*(?P<n>\d+(?:\^\d+|\s\d+(?=\s*(?:ust|§|pkt|lit|ustawy|rozp|dekretu|kodeksu|[,]|i\s|oraz|w\s)))?[a-z]*))"
    rf"(?P<reszta>(?:\s*(?:(?:ust\.|§|pkt)\s*{_LICZBY}|lit\.\s*{_LITERY})|\s*(?:,|i|oraz)\s*{_NR})*)")
# adres po takim slowie jest tylko przywolany ("o ktorej mowa w art.", "dodany przez art.", "wejscia w zycie art.")
PRZYWOLANY_RE = re.compile(r"(?<![\wąćęłńóśźż])(?:w|we|przez|z|ze|do|od|na|życie|podstawie)\s*$", re.I)
KODEKS_RE = re.compile(r"\s*(?:ustawy\s*)?[-–]\s*(Kodeks(?:\s+(?!w\s|jest|są|rozumian)[a-ząćęłńóśźż]+){1,3})")
LACZNIK_RE = re.compile(r"\s*(?:,|i|oraz)\s*")
# brzmienie, ktorego juz nie ma: "w brzmieniu obowiazujacym do ...", "... od 1 stycznia 2016 r. do 8 sierpnia 2022 r."
DAWNE_RE = re.compile(r"w\s+brzmieniu\s+(?:obowiązującym\s+)?(?:(?:do|przed|sprzed)\s|od\s+(?:dnia\s+)?\d{1,2}\s+\w+\s+\d{4}\s*r\.\s*do\s)", re.I)
NADANE_RE = re.compile(r"w\s+brzmieniu\s+nadanym\s+(?:przez\s+art\.[^.]{0,30}?)?(?:przez\s+)?ustaw\w+\s+z\s+(?:dnia\s+)?(\d{1,2})\s+(\w+)\s+(\d{4})", re.I)
POZIOM = {"ust.": "ust", "§": "ust", "pkt": "pkt", "lit.": "lit"}
SLOWA_TYTULU = 3


def norm_tytul(s: str) -> list[str]:
    s = html_lib.unescape(s or "").lower()
    return re.findall(r"[a-ząćęłńóśźż0-9]+", s)


def data_iso(d, m, y):
    mm = MIESIACE.get(m.lower())
    return f"{int(y):04d}-{mm:02d}-{int(d):02d}" if mm else None


def klucz_aktu(tytul: str):
    """(data aktu, pierwsze slowa tytulu po dacie) z tytulu aktu: 'Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny'."""
    m = DATA_RE.search(tytul or "")
    if not m:
        return None
    d = data_iso(*m.groups())
    slowa = norm_tytul(tytul[m.end():].split("(")[0])[:SLOWA_TYTULU]  # do nawiasu z Dz.U.
    return (d, tuple(slowa)) if d and slowa else None


def tekst_sentencji(surowy: str) -> str:
    surowy = re.sub(r"(?i)(?<=\d)<sup[^>]*>\s*(\d+[a-z]?)\s*</sup>", r"^\1", surowy)  # indeks gorny: § 2^1
    t = html_lib.unescape(re.sub(r"<[^>]+>", " ", surowy)).replace("\xa0", " ")
    t = re.sub(r"\s+", " ", t)
    i = t.find("orzeka")
    j = t.find("Pokaż całość")
    if i < 0:
        return ""
    t = t[i + len("orzeka"):j if j > i else len(t)]
    return t.lstrip(" :")


def _wartosci(s: str) -> list[str]:
    return re.findall(_NR, s)


def rozbij_adres(m) -> list[tuple] | None:
    """Dopasowanie ADRES_RE -> lista adresow (krotki par (poziom, numer)); lista tylko na najglebszym poziomie."""
    art = re.sub(r"\s+", "^", m.group("n").strip()).lower()
    if "^" in art:
        pass
    poziomy: list[tuple[str, list[str]]] = [("art", [art])]
    reszta = m.group("reszta") or ""
    if m.group("art").startswith("§"):
        poziomy = [("art", [art])]  # samotny § bez artykulu (rozporzadzenie): adres '§ n' traktujemy jak art
    for blok in re.finditer(rf"(ust\.|§|pkt)\s*({_LICZBY})|(lit\.)\s*({_LITERY})", reszta):
        if blok.group(3):
            poziomy.append(("lit", [x for x in re.findall(r"[a-z]+", blok.group(4)) if x not in ("i", "oraz", "lit")]
                            or [blok.group(4)]))
        else:
            poziomy.append((POZIOM[blok.group(1)], _wartosci(blok.group(2))))
    if not poziomy[1:] and re.match(r"\s*(?:,|i|oraz)", reszta):
        poziomy[0] = ("art", [art] + _wartosci(reszta))
    for _, w in poziomy[:-1]:
        if len(w) != 1:
            return None
    kolejnosc = [p for p, _ in poziomy]
    if kolejnosc != sorted(kolejnosc, key=["art", "ust", "pkt", "lit"].index) or len(set(kolejnosc)) != len(kolejnosc):
        return None
    baza = tuple((p, w[0]) for p, w in poziomy[:-1])
    p, w = poziomy[-1]
    return [baza + ((p, x),) for x in w]


def akt_za_adresem(klauzula: str, koniec: int, nastepny: int):
    """Klucz aktu nazwanego po adresie (przed kolejnym adresem), albo None."""
    okno = klauzula[koniec:nastepny]
    if re.search(r"(?:powołan|wymienion|wskazan)", okno[:80]):
        return None
    m = DATA_RE.search(okno)
    if not m or m.start() > 140:
        return None
    return klucz_aktu("x " + okno[m.start():m.end() + 160])


def adresy_klauzuli(klauzula: str):
    """[(adres, klucz aktu)] z podmiotu klauzuli. Pusta, gdy kombinacja przepisow (w zwiazku z) albo brak aktu."""
    if re.search(r"w\s+związku\s+z\s+art|w\s+związku\s+z\s+§", klauzula, re.I):
        return []
    trafienia = list(ADRES_RE.finditer(klauzula))
    wynik = []
    przywolany, koniec = False, 0
    for k, m in enumerate(trafienia):
        # "w zakresie, w jakim w art. 27 ust. 3 ... wylacza": tu przywolany przepis jest tym, ktorego dotyczy skutek
        przywolany = bool((PRZYWOLANY_RE.search(klauzula[:m.start()])
                           and not re.search(r"w\s+jakim\s+w\s*$", klauzula[:m.start()]))
                          or (przywolany and LACZNIK_RE.fullmatch(klauzula[koniec:m.start()])))
        koniec = m.end()
        if przywolany:
            continue
        nast = trafienia[k + 1].start() if k + 1 < len(trafienia) else len(klauzula)
        klucz = akt_za_adresem(klauzula, m.end(), nast)
        kodeks = KODEKS_RE.match(klauzula[m.end():nast])
        if not klucz and kodeks:  # kodeks nazwany ponownie bez daty: "ustawy - Kodeks spolek handlowych w zakresie"
            klucz = ("", tuple(norm_tytul(kodeks.group(1))))
        if not klucz:
            continue
        adresy = rozbij_adres(m)
        if adresy:
            wynik += [(a, klucz) for a in adresy]
    return wynik


def utrata_mocy(sent: str, ogloszenie: str):
    """(data utraty mocy ISO, opis) albo (None, powod) gdy sformulowanie nie do wyliczenia."""
    ogl = datetime.date.fromisoformat(ogloszenie)
    tresci = list(re.finditer(r"traci(?:ły)?\s+moc", sent, re.I))
    if not tresci:
        return ogloszenie, "z dniem ogloszenia (art. 190 ust. 3 Konstytucji)"
    daty = []
    for m in tresci:
        okno = sent[m.start():m.start() + 260]
        if re.search(r"z\s+dniem\s+ogłoszenia", okno, re.I) and not re.search(r"upływem|upływie", okno[:90]):
            daty.append(ogl)
            continue
        mm = re.search(r"(?:z\s+upływem|po\s+upływie)\s+(?:(\d+)\s*(?:\([^)]*\))?|([a-ząęółśżźćń ]+?))\s+"
                       r"(miesięcy|miesiące|miesiąc|dni)\s+od\s+dnia\s+ogłoszenia", okno, re.I)
        if mm:
            n = int(mm.group(1)) if mm.group(1) else LICZEBNIKI.get((mm.group(2) or "").strip().lower())
            if n is None:
                return None, "nieznany liczebnik terminu"
            if mm.group(3).lower() == "dni":
                daty.append(ogl + datetime.timedelta(days=n))
            else:
                y, mo = divmod(ogl.month - 1 + n, 12)
                dzien = min(ogl.day, [31, 29 if (ogl.year + y) % 4 == 0 else 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31][mo])
                daty.append(datetime.date(ogl.year + y, mo + 1, dzien))
            continue
        ma = re.search(r"z\s+dniem\s+(\d{1,2})\s+(\w+)\s+(\d{4})\s*r", okno, re.I)
        if ma and data_iso(*ma.groups()):
            daty.append(datetime.date.fromisoformat(data_iso(*ma.groups())))
            continue
        return None, "niezrozumiale sformulowanie utraty mocy"
    return max(daty).isoformat(), "wg sentencji (najpozniejszy termin)"


def klauzule(sent: str) -> list[tuple[str, str]]:
    """Dzieli sentencje na (podmiot, orzeczenie): podmiot = tekst przed 'jest/sa [nie] [nie]zgodny', od znacznika punktu."""
    czesci = PUNKT_RE.split(sent)
    wynik = []
    for c in czesci:
        w = WERDYKT_RE.search(c)
        if not w:
            continue
        podmiot = c[:w.start()]
        reszta = c[w.start():]
        if re.search(r"(?<![a-ząęółśżźćń])nie\s*$", podmiot, re.I):
            reszta = "nie " + reszta  # "nie jest niezgodny": orzeczenie zgodnosci, nie niezgodnosci
        # orzeczenie do konca klauzuli: do kolejnego znacznika (juz odciete) albo konca
        wynik.append((podmiot, reszta))
    return wynik


def dodatnie(reszta: str) -> bool:
    """Klauzula orzeka niezgodnosc, nie orzekajac zarazem zgodnosci ani nie przeczac niezgodnosci."""
    if re.search(r"\bnie\s+jest\s+niezgodn|\bnie\s+są\s+niezgodn", reszta, re.I):
        return False
    if re.search(r"(?<!nie)zgodn", reszta[:600], re.I) and not re.match(r"\s*(?:jest|są)\s+niezgodn", reszta, re.I):
        return False
    return bool(re.match(r"\s*(?:jest|są)\s+niezgodn", reszta, re.I))


def zakres(podmiot: str) -> bool:
    return bool(re.search(r"w\s+zakresie|w\s+części|w\s+rozumieniu|w\s+brzmieniu|\brozumian\w*", podmiot, re.I))


def z_wyroku(surowy_html: str, ogloszenie: str, klucze_aktow: dict, dzis: str):
    """Z jednego wyroku: ([wpisy], [powody pominiecia]). `klucze_aktow` {klucz aktu: eli}."""
    sent = tekst_sentencji(surowy_html)
    if not sent:
        return [], ["brak sentencji"]
    utrata, opis = utrata_mocy(sent, ogloszenie)
    wpisy, pominiete = [], []
    for podmiot, reszta in klauzule(sent):
        if not dodatnie(reszta):
            continue
        pary = adresy_klauzuli(podmiot)
        if not pary:
            pominiete.append("niedopasowany adres/akt w klauzuli")
            continue
        if utrata is None:
            pominiete.append(opis)
            continue
        w_zakresie = zakres(podmiot)
        brzmienie = {"dawne_brzmienie": True} if DAWNE_RE.search(podmiot) else {}
        nadane = NADANE_RE.search(podmiot)
        if nadane and data_iso(*nadane.groups()):
            brzmienie["brzmienie_z_dnia"] = data_iso(*nadane.groups())
        for adres, klucz in pary:
            eli = klucze_aktow.get(klucz)
            if not klucz[0]:
                pasuje = {e for (_, slowa), e in klucze_aktow.items() if klucz[1][:len(slowa)] == slowa}
                eli = pasuje.pop() if len(pasuje) == 1 else None
            if eli:
                wpisy.append({"eli": eli, "adres": adres, "utrata_mocy": utrata, "opis_utraty": opis,
                              "w_zakresie": w_zakresie, **brzmienie, "cytat": podmiot.strip()[-240:] + " " + reszta[:60].strip()})
            else:
                pominiete.append("akt klauzuli nie jest aktem powiazanym z wyrokiem")
    return wpisy, pominiete


def adres_tekst(a: tuple) -> str:
    nazwa = {"art": "art.", "ust": "ust.", "pkt": "pkt", "lit": "lit."}
    return " ".join(f"{nazwa[k]} {n}" for k, n in a)


_LISTY: dict = {}


def lista_rok(dane: pathlib.Path, rok: str) -> dict:
    """{pozycja: wpis listy} z data/lists/DU_<rok>.json (tytul, announcementDate wyroku)."""
    k = (str(dane), rok)
    if k not in _LISTY:
        p = dane / "lists" / f"DU_{rok}.json"
        d = json.loads(p.read_text(encoding="utf-8")) if p.exists() else []
        _LISTY[k] = {a["pos"]: a for a in (d["items"] if isinstance(d, dict) else d)}
    return _LISTY[k]


def zbuduj(dane: pathlib.Path, dzis: str | None = None) -> dict:
    """Przeglada akty z references['Orzeczenie TK'], zwraca {'held': {eli: [wpis]}, 'statystyki': {...}}."""
    dzis = dzis or datetime.date.today().isoformat()
    held: dict[str, list] = {}
    st = {"wyroki": 0, "wyroki_z_wpisem": 0, "wpisy": 0, "przed_konstytucja": 0, "pominiete": {}, "przyszle": 0}
    akty = {}
    for p in sorted((dane / "acts").glob("*/*.json")):
        m = json.loads(p.read_text(encoding="utf-8"))
        tk = [w["id"] for w in (m.get("references") or {}).get("Orzeczenie TK", []) if w.get("id")]
        if tk:
            akty[m.get("ELI") or f"DU/{p.parent.name}/{p.stem}"] = (m, tk)
    wyroki: dict[str, dict[tuple, str]] = {}
    for eli, (m, tk) in akty.items():
        k = klucz_aktu(m.get("title", ""))
        if not k:
            continue
        for w in tk:
            wyroki.setdefault(w, {})[k] = eli
    for w, klucze in sorted(wyroki.items()):
        _, rok, poz = w.split("/")
        html_p = dane / "tk" / "html" / f"DU_{rok}_{poz}.html"
        meta = lista_rok(dane, rok).get(int(poz))
        if not meta or not html_p.exists():
            continue
        tytul = meta.get("title", "")
        if not tytul.startswith("Wyrok Trybunału"):
            continue
        st["wyroki"] += 1
        data_w = (DATA_RE.search(tytul) and data_iso(*DATA_RE.search(tytul).groups())) or ""
        ogl = meta.get("announcementDate") or data_w
        if not ogl or (data_w or ogl) < KONSTYTUCJA:
            st["przed_konstytucja"] += 1
            continue
        sygn = re.search(r"sygn\.? akt\.?\s+(.+?)\.?\s*$", tytul, re.I)
        wpisy, pom = z_wyroku(html_p.read_text(encoding="utf-8", errors="replace"), ogl, klucze, dzis)
        for x in pom:
            st["pominiete"][x] = st["pominiete"].get(x, 0) + 1
        if wpisy:
            st["wyroki_z_wpisem"] += 1
        for x in wpisy:
            if x["utrata_mocy"] > dzis:
                st["przyszle"] += 1
                continue
            held.setdefault(x.pop("eli"), []).append({
                "adres": adres_tekst(x.pop("adres")), "wyrok": w, "sygnatura": sygn.group(1) if sygn else None,
                "data_wyroku": data_w, "data_ogloszenia": ogl, **x, "zrodlo": "mechaniczne"})
            st["wpisy"] += 1
    for lst in held.values():
        lst.sort(key=lambda x: (x["adres"], x["wyrok"]))
    st["pominiety_zmienione"], bez_tekstu = wyroki_zmiany.oznacz(held, dane, dzis)
    st["nowele_bez_html"] = len(bez_tekstu)
    return {"held": dict(sorted(held.items())), "statystyki": st}


def wczytaj_held(dane: pathlib.Path, wszystkie: bool = False) -> dict:
    """held.json (albo LEAN_PL_LAW_HELD) -> {eli: [wpis]} bez wpisow "pominiety"; brak pliku = brak wyrokow."""
    inny = os.environ.get("LEAN_PL_LAW_HELD")
    p = pathlib.Path(inny) if inny else dane / "tk" / "held.json"
    if not p.exists():
        return {}
    held = json.loads(p.read_text(encoding="utf-8")).get("held", {})
    if wszystkie:
        return held
    czynne = {eli: [w for w in lst if not w.get("pominiety")] for eli, lst in held.items()}
    return {eli: lst for eli, lst in czynne.items() if lst}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=os.environ.get("LEAN_PL_LAW_DATA") or str(ROOT / "data"))
    ap.add_argument("--wyjscie", help="plik wynikowy zamiast <dane>/tk/held.json")
    a = ap.parse_args()
    dane = pathlib.Path(a.dane)
    w = zbuduj(dane)
    wyjscie = pathlib.Path(a.wyjscie) if a.wyjscie else dane / "tk" / "held.json"
    wyjscie.parent.mkdir(parents=True, exist_ok=True)
    wyjscie.write_text(json.dumps(w, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")
    print(json.dumps(w["statystyki"], ensure_ascii=False), "akty:", len(w["held"]))


if __name__ == "__main__":
    sys.exit(main())
