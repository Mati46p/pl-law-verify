"""Przepisy przeterminowane: data konca obowiazywania juz minela, a przepis nadal stoi w tekscie aktu.

Wzor: `expired` z lean-us-law. Wynik to usterki rodzaju `przeterminowany` (rodzina `nieaktualne`,
zrodlo `mechaniczne`), jedna na jednostke i date.

Wzorce (data slowna "31 grudnia 2020 r." albo "31.12.2020"; D < dzis):
  1. "traci/traca moc [z dniem|w dniu] D"
  2. "obowiazuje/obowiazuja do [dnia] D", "stosuje sie do [dnia] D", "ma/maja zastosowanie do [dnia] D",
     "zachowuje/zachowuja moc do [dnia] D", "pozostaje w mocy do [dnia] D"
  3. "Do dnia D stosuje sie / obowiazuje / zachowuje ..." (przepis przejsciowy z data na poczatku zdania)
  4. "w latach RRRR-RRRR" (RRRR koncowy < rok dzis), gdy zdanie niesie czasownik obowiazywania/stosowania
     ("stosuje sie", "obowiazuje", "realizuje sie", "finansuje sie", "ustala sie"); data konca = 31 grudnia RRRR

Wykluczenia (i dlaczego):
  - jednostki uchylone ("Art. 5. (uchylony)", flaga `uchylona` z parsera): nie ma czego przeterminowac;
  - przepisy o wejsciu w zycie ("wchodzi w zycie z dniem D"): to data poczatku, nie konca;
    odrzucamy tez dopasowania z "wchodzi/wchodza/weszl ... w zycie" w oknie wokol;
  - terminy dla organow i podmiotow ("w terminie do dnia D", "nie pozniej niz D", "najpozniej do D"
    w tej samej klauzuli): termin wykonania czynnosci, nie utrata mocy przepisu;
  - jednostki nowelizujace inny akt ("otrzymuje brzmienie", "dodaje sie", "skresla sie", "zmienia sie",
    "wprowadza sie zmiany"): data w cytowanej tresci dotyczy cudzego przepisu, nie tej jednostki;
  - data przyszla albo dzisiejsza (dopiero zadziala).
Wynik to sygnal do przegladu (przepis przejsciowy, ktory spelnil role, bywa celowo w tekscie), nie wyrok.

Podpiecie do build_all: `przeterminowanie.przeterminowane_korpusu(html, tj_pliki)` (html i tj_pliki z
build_all.znajdz_html()/znajdz_tj(); wybor tekstu jak tam: niepusty TJ przed pierwotnym) -> lista usterek.
Akty tylko z drzewa HF (bez pliku HTML) sa pomijane. Jednostki: `parsuj()["jednostki"]` (id, tekst, uchylona).
CLI: python tools/przeterminowanie.py [--dane KATALOG] [--out results/przeterminowane.json] [--dzis RRRR-MM-DD]
"""
import argparse
import datetime
import json
import pathlib
import re
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent))

ROOT = pathlib.Path(__file__).resolve().parent.parent
DZIS = datetime.date(2026, 12, 11)
MIESIACE = {"stycznia": 1, "lutego": 2, "marca": 3, "kwietnia": 4, "maja": 5, "czerwca": 6, "lipca": 7,
            "sierpnia": 8, "września": 9, "października": 10, "listopada": 11, "grudnia": 12}
_MIES = "|".join(MIESIACE)
# data: "31 grudnia 2020 r." albo "31.12.2020"
DATA = (rf"(?:(?P<d>\d{{1,2}})\s+(?P<m>{_MIES})\s+(?P<r>\d{{4}})|"
        rf"(?P<d2>\d{{1,2}})\.(?P<m2>\d{{1,2}})\.(?P<r2>\d{{4}}))")
_FL = re.I

TRACI_RE = re.compile(rf"\btrac(?:i|ą)\s+moc\s+(?:(?:z\s+dniem|w\s+dniu)\s+)?{DATA}", _FL)
DO_RE = re.compile(
    r"\b(?:obowiązuj(?:e|ą)|stosuj(?:e|ą)\s+się|ma(?:ją)?\s+zastosowanie|zachowuj(?:e|ą)\s+moc|"
    rf"pozostaj(?:e|ą)\s+w\s+mocy)\s+do\s+(?:dnia\s+)?{DATA}", _FL)
NA_POCZATKU_RE = re.compile(
    rf"(?:^|(?<=[.;:]\s)|(?<=\)\s))(?:Art\.\s*\S+\s+|\S+\)\s+|\d+\.\s+)?Do\s+dnia\s+{DATA}(?:\s*r\.)?[^.;]{{0,120}}?"
    r"\b(?:stosuj|obowiązuj|zachowuj|pozostaj|ma(?:ją)?\s+zastosowanie)", _FL)
LATA_RE = re.compile(r"\bw\s+latach\s+(?P<od>\d{4})\s*[-–]\s*(?P<do>\d{4})\b", _FL)
LATA_CZASOWNIK_RE = re.compile(
    r"\b(?:stosuj(?:e|ą)\s+się|obowiązuj(?:e|ą)\b|realizuj(?:e|ą)\s+się|finansuj(?:e|ą)\s+się|ustala\s+się|"
    r"ma(?:ją)?\s+zastosowanie)\b", _FL)

WEJSCIE_RE = re.compile(r"\b(?:wchodz(?:i|ą)|wesz(?:ł|ła|ły|ło))\b[^.;]{0,40}\bw\s+życie", _FL)
TERMIN_RE = re.compile(r"\bw\s+terminie\b|\bnie\s+później\s+niż\b|\bnajpóźniej\b", _FL)
NOWELIZACJA_RE = re.compile(
    r"otrzymuj(?:e|ą)\s+brzmienie|dodaje\s+się|skreśla\s+się|zmienia\s+się|wprowadza\s+się\s+(?:następując|zmian)",
    _FL)
UCHYLONY_RE = re.compile(r"\(\s*uchylon[aey]\s*\)", _FL)


# "Przepisy wykonawcze/umowy/decyzje zachowuja moc do dnia D", "art. 77a ustawy zmienianej traci moc z dniem D": data konczy moc
# czego innego niz ten przepis; dotyczy tej jednostki tylko, gdy podmiotem jest wlasna ustawa albo rozporzadzenie (Refs #123)
MOC_RE = re.compile(r"\b(?:trac(?:i|ą)|zachowuj(?:e|ą)|pozostaj(?:e|ą)\s+w)\s+moc", _FL)
WLASNA_MOC_RE = re.compile(r"(?:^|[.;]\s|\s)(?:niniejsz\w+\s+)?(?:ustawa|rozporządzenie|dekret|przepis(?:\s+(?:ust\.|§)\s*\d+[a-z]*)?)(?:\s+niniejsz\w+)?(?:,\s+z\s+wyjątkiem[^;]*,)?\s*$|^(?:\s*(?:Art\.|§|ust\.)?\s*\d+[a-z]*\.)*\W*$", _FL)
UMOWA_RE = re.compile(r"(?:^|[.;]\s+)(?:Umow|Decyzj|Zezwoleni|Plan|Program)\w*\b[^;]*$")
# "ustawy z dnia ... o ... w latach 2004-2006": lata z tytulu ustawy; "ktorzy w latach 1994-1996 nabyli prawo": lata zdarzenia
TYTUL_RE = re.compile(r"\bustaw\w*\s+(?:z\s+dnia|o)\s[^;:]*$", _FL)
KTORZY_RE = re.compile(r"\bktór\w+\s+$", _FL)


# "Traci moc ustawa z dnia ..., z wyjatkiem art. 46a, ktory obowiazuje do dnia D" (takze gdy "traci moc" stoi w jednostce
# nadrzednej): data dotyczy przepisu uchylanej ustawy
TRACI_AKT_RE = re.compile(r"(?:\btrac(?:i|ą)\s+moc|\bmoc\s+(?:obowiązującą\s+)?trac(?:i|ą))\b[^;]{0,80}?(?:ustaw|dekret|rozporządzeni)\w*\s+z\s+dnia", _FL)
CUDZY_ART_RE = re.compile(
    r"(?:^\s*(?:\d+[a-z]*\)|[a-z]\)|-)?\s*|wyjątkiem\s+|wyłączeniem\s+|z\s+tym\s*,?\s*że\s+)(?:przepis\w*\s+)?art\s*\d\w*"
    r"(?:[\s,–-]|\d\w*|\bart\b|\bust\b|\bpkt\b|\blit\b|\boraz\b|\bi\b|§)*(?:któr\w+\s+)?$", _FL)
# "Budzety uchwalone na 1990 r. obowiazuja do 31 grudnia 1990 r.": koniec roku budzetowego, nie przepisu
BUDZET_RE = re.compile(r"\bbudżet\w*\b[^.;]{0,80}?\bna\s+(?:rok\s+)?(\d{4})\b[^;]*$", _FL)
# "Przepisy art. 153 obowiazuja do dnia D", a art. 153 jest juz oznaczony jako uchylony: nie ma czego zglaszac
PRZEPIS_ART_RE = re.compile(r"\bPrzepis\w*\s+art\.\s*(\d+[a-z]*)(?:\s+ust\.\s*\d+[a-z]*)?\s*$")


def _bez_kropek(t: str) -> str:
    return re.sub(r"\b(art|ust|pkt|lit|r)\.", r"\1", t)


def _cudza_data(tekst: str, m: re.Match, nadrzedne: str, uchylone_art: set) -> bool:
    przed = tekst[:m.start()]
    if (b := BUDZET_RE.search(_bez_kropek(przed))) and int(b[1]) == _do_daty(m).year:
        return True
    if (p := PRZEPIS_ART_RE.search(przed)) and p[1] in uchylone_art:
        return True
    if not TRACI_AKT_RE.search(nadrzedne + " " + tekst):
        return False
    klauzula = re.split(r"[.;:]", _bez_kropek(przed))[-1]
    return bool(CUDZY_ART_RE.search(klauzula))


def _do_daty(m: re.Match) -> datetime.date | None:
    g = m.groupdict()
    try:
        if g["d"]:
            return datetime.date(int(g["r"]), MIESIACE[g["m"].lower()], int(g["d"]))
        return datetime.date(int(g["r2"]), int(g["m2"]), int(g["d2"]))
    except (ValueError, KeyError):
        return None


def _cytat(tekst: str, poz: int, dlugosc: int = 200) -> str:
    return tekst[max(0, poz - 60):max(0, poz - 60) + dlugosc].strip()


def _klauzula_przed(tekst: str, poz: int) -> str:
    """Tekst od ostatniego '.', ';' albo ':' przed pozycja."""
    przed = tekst[:poz]
    return przed[max(przed.rfind("."), przed.rfind(";"), przed.rfind(":")) + 1:]


def trafienia(tekst: str, dzis: datetime.date = DZIS, nadrzedne: str = "",
              uchylone_art: set = frozenset()) -> list[tuple[datetime.date, str, str]]:
    """(data_konca, cytat, wzorzec) dla tekstu jednej jednostki; puste, gdy wykluczona."""
    if UCHYLONY_RE.search(tekst[:80]) or NOWELIZACJA_RE.search(tekst):
        return []
    wynik = []
    for nazwa, rx in (("traci_moc", TRACI_RE), ("do_dnia", DO_RE), ("do_dnia_poczatek", NA_POCZATKU_RE)):
        for m in rx.finditer(tekst):
            d = _do_daty(m)
            if d is None or d >= dzis:
                continue
            if WEJSCIE_RE.search(tekst[max(0, m.start() - 60):m.end() + 60]):
                continue
            if nazwa == "do_dnia_poczatek" and re.search(r"\bod\s+dnia\s+[^;]{0,30}$", tekst[max(0, m.start() - 45):m.start()], _FL):
                continue  # "od dnia D1 r. do dnia D2 r." to okres, nie koniec obowiazywania
            if TERMIN_RE.search(_klauzula_przed(tekst, m.start()) + m.group(0)):
                continue
            if nazwa == "do_dnia_poczatek" and re.search(r"(?:zachowuj|pozostaj)$", m[0], _FL):
                continue
            if MOC_RE.match(m[0]) and not WLASNA_MOC_RE.search(tekst[:m.start()]):
                continue
            if nazwa == "do_dnia" and m[0].lower().startswith("obowiązuj") and UMOWA_RE.search(tekst[:m.start()]):
                continue
            if nazwa == "do_dnia" and _cudza_data(tekst, m, nadrzedne, uchylone_art):
                continue
            wynik.append((d, _cytat(tekst, m.start()), nazwa))
    for m in LATA_RE.finditer(tekst):
        rok = int(m["do"])
        if TYTUL_RE.search(tekst[max(0, m.start() - 200):m.start()]) or KTORZY_RE.search(tekst[max(0, m.start() - 20):m.start()]):
            continue
        if rok >= dzis.year or rok < int(m["od"]):
            continue
        zdanie = tekst[max(0, m.start() - 150):m.end() + 150]
        if not LATA_CZASOWNIK_RE.search(zdanie) or WEJSCIE_RE.search(zdanie):
            continue
        if tekst[m.end():m.end() + 8].lstrip().startswith("(Dz") or "urodzon" in tekst[max(0, m.start() - 40):m.start()]:
            continue  # tytul cytowanego aktu albo rocznik osob, nie okres obowiazywania
        wynik.append((datetime.date(rok, 12, 31), _cytat(tekst, m.start()), "lata"))
    return wynik


def przeterminowane_jednostek(jednostki: list[dict], eli: str, dzis: datetime.date = DZIS) -> list[dict]:
    """Usterki z jednostek parsera (`parsuj(...)["jednostki"]`: id, tekst, uchylona)."""
    wynik, widziane = [], set()
    teksty = {j["id"]: j["tekst"] for j in jednostki}
    uchylone_art = {j["id"].rsplit("arti_", 1)[1] for j in jednostki
                    if j.get("uchylona") and re.search(r"(?:^|-)arti_[^-]+$", j["id"])}
    for j in jednostki:
        if j.get("uchylona"):
            continue
        czesci = j["id"].split("-")
        nadrzedne = " ".join(teksty.get("-".join(czesci[:i]), "") for i in range(1, len(czesci)))
        for d, cytat, _wzorzec in trafienia(j["tekst"], dzis, nadrzedne, uchylone_art):
            if (j["id"], d) in widziane:
                continue
            widziane.add((j["id"], d))
            wynik.append({"akt": eli, "adres": j["id"], "cytat": cytat, "data_konca": d.isoformat(),
                          "rodzaj": "przeterminowany", "rodzina": "nieaktualne", "zrodlo": "mechaniczne"})
    return wynik


def przeterminowane_aktu(sciezka, eli: str, dzis: datetime.date = DZIS) -> list[dict]:
    from parse_act import parsuj
    return przeterminowane_jednostek(parsuj(str(sciezka))["jednostki"], eli, dzis)


def przeterminowane_korpusu(html: dict, tj_pliki: dict, dzis: datetime.date = DZIS) -> list[dict]:
    """Jedna funkcja dla build_all. Wybor tekstu jak w build_all: niepusty TJ przed pierwotnym HTML
    (html, tj_pliki: RRRR_POZ -> plik, z build_all.znajdz_html/znajdz_tj). Akty z samego drzewa HF pomijane."""
    import build_all
    wynik = []
    for stem in sorted(html, key=build_all.klucz):
        plik = tj_pliki.get(stem)
        if not build_all.niepusty(plik):
            plik = html[stem]
        if not build_all.niepusty(plik):
            continue
        rok, poz = (str(x) for x in build_all.klucz(stem))
        wynik += przeterminowane_aktu(plik, f"DU/{rok}/{poz}", dzis)
    return wynik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--dane", default=None)
    ap.add_argument("--out", default=str(ROOT / "results" / "przeterminowane.json"))
    ap.add_argument("--dzis", default=DZIS.isoformat())
    a = ap.parse_args()
    import build_all
    if a.dane:
        build_all.DATA = pathlib.Path(a.dane)
    w = przeterminowane_korpusu(build_all.znajdz_html(), build_all.znajdz_tj(), datetime.date.fromisoformat(a.dzis))
    pathlib.Path(a.out).write_text(json.dumps(w, ensure_ascii=False, indent=1) + "\n", encoding="utf-8", newline="\n")
    print(f"przeterminowane: {len(w)} w {len({u['akt'] for u in w})} aktach -> {a.out}")


if __name__ == "__main__":
    main()
