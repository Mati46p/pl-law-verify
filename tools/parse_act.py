"""HTML aktu z ELI -> plaska lista jednostek redakcyjnych i odeslan (JSON).

Uzycie: python tools/parse_act.py samples/2024_1061.html [--out out.json]

Jednostka: element z klasa "unit unit_<rodzaj> pro-text". Pomijamy "pro-cite-text"
(cytowany tekst przepisow innych aktow, np. w ustawach zmieniajacych).
Odeslania:
  - zewnetrzne: <a class="pro-lexlink" href=".../eli/acts/DU/RRRR/POZ/...">
  - wewnetrzne: "art. 12 ust. 3 pkt 4" w tekscie bez wskazania innego aktu.
"""
import argparse
import html
import json
import re
from html.parser import HTMLParser

RODZAJE = {
    "arti": "art", "para": "ust", "pint": "pkt", "lett": "lit", "tire": "tiret",
    "book": "ksiega", "part": "czesc", "titl": "tytul", "chpt": "rozdzial",
    "bran": "dzial", "schp": "oddzial", "pass": "fragment",
}
# Ustep w artykule bywa oznaczony jako unit_pass ("arti_5-pass_1", naglowek "1."), nie unit_para:
# traktujemy go jak ustep (id "arti_5-para_1"). Fragmenty obwieszczenia (pass_ poza artykulem, np. KC)
# nie maja przodka arti_ i zostaja fragmentami.
NAWIAS_USTEP_RE = re.compile(r"-pint_\((\w+)")
USTEP_PASS_RE = re.compile(r"(arti_[^-]+)-pass_")
ELI_RE = re.compile(r"/eli/acts/(DU|MP)/(\d{4})/(\d+)")
# art. 12, art. 12a, art. 649^1 (indeks gorny zapisujemy jako ^), z opcjonalnym ust./§/pkt/lit.
REF_RE = re.compile(
    r"\bart\.\s*(?P<art>\d+[a-zł]*(?:\^\d+(?:(?!ust\.|iart\.|iust\.|oraz|lub|pkt|lit\.|i\d)[a-z])*)?)"
    r"(?:\s*(?:ust\.|§)\s*(?P<ust>\d+[a-zł]*(?:\^\d+(?:(?!ust\.|iart\.|iust\.|oraz|lub|pkt|lit\.|i\d)[a-z])*)?))?"
    r"(?:\s*pkt\s*(?P<pkt>\d+[a-zł]*(?:\^\d+(?:(?!ust\.|iart\.|iust\.|oraz|lub|pkt|lit\.|i\d)[a-z])*)?))?"
    r"(?:\s*lit\.\s*(?P<lit>[a-zł]+))?"
    r"(?P<dalej>\s+(?:ustawy|ustawie|kodeksu|Kodeksu|rozporządzenia|ustawą)\b)?"
)

NUM = r"\d+[a-zł]*(?:\^\d+(?:(?!ust\.|iart\.|iust\.|oraz|lub|pkt|lit\.|i\d)[a-z])*)?"
NUM_RE = re.compile(NUM)
LISTA_RE = re.compile(
    rf"\bart\.\s*{NUM}(?P<reszta>(?:\s*(?:[-–]|,|\bi\b|\boraz\b|\blub\b)\s*{NUM}(?![\w^])(?![,.]\d)(?! \d{{3}}(?!\d))(?![\s.]*(?:ust|pkt|lit|§)))+)"
    r"(?P<dalej>\s+(?:ustawy|ustawie|kodeksu|Kodeksu|rozporządzenia|ustawą)\b)?"
)


# Kontekst "inny akt": jednostka (albo nadrzedna) wskazuje akt zmieniany lub cytowany z Dz. U.
# ("W ustawie z dnia ... (Dz. U. ...) wprowadza sie zmiany:", "art. 5 ... ustawy z dnia ... (Dz. U.").
OBCY_KONTEKST_RE = re.compile(
    r"Dz\.\s*U\.|wprowadza\s+się\s+(?:następujące\s+)?zmiany|zmienia\s+się\s+następująco"
    r"|ulega\s+zmianie|w\s+brzmieniu\s*:", re.I)
# czynnosci nowelizacyjne w samej jednostce ("art. 69 otrzymuje brzmienie", "po art. 3e dodaje sie")
OBCY_CZYNNOSC_RE = re.compile(
    r"otrzymuj\w*\s+brzmienie|zastępuje\s+się|dodaje\s+się|wprowadza\s+się|w\s+brzmieniu\s*:", re.I)
# ref po "sankcje:" dotyczy aktu wskazanego wczesniej w jednostce
SANKCJE_RE = re.compile(r"otrzymuj\w*\s+(?:następujące\s+)?sankcj\w+\s*:", re.I)
DZU_RE = re.compile(r"Dz\.\s*U\.")
# ogon odeslania: wyliczenie numerow konczace sie wskazaniem aktu ("art. 117 § 2, art. 118 ustawy", "art. 124 tego kodeksu",
# "art. 60, 62 i 63 Kodeksu karnego", "art. 92 i 93 Traktatu ..."). Nazwa wlasna aktu (wielka litera) moze stac bez spacji
# po indeksie gornym ("art. 77^4Kodeksu"). Grupa `nazwa`: poczatek nazwy do rozpoznania w slowniku (#21).
_NAZWY_WLASNE = (r"Wspólnotow\w+\s+Kodeks\w*|Kodeks\w*|Prawa\s+o|Konstytucj\w*|Ordynacj\w*|Prawa|Prawie|Prawem|Prawo|Traktat\w*|Konwencj\w*|Kart[aęy]|Układ\w*"
                 r"|TFUE|TUE|Kpa|Kpc|Kpk|Kkw|Kks|Kro|Kodek-\s*s\w+|Protokoł\w*|Dyrektyw\w*|Rozporządzeni\w*|Regulamin\w*|Statut\w*|Umow\w*|Ustaw[aąęy]|Dekret\w*|Pakt\w*")
_PRZERWNIK = (r"[\s,;—]|\bi\b|\boraz\b|\blub\b|\balbo\b|\bodpowiednio\b|[-–]|\d+[a-zł]*(?:\^\d+[a-z]*)?(?!\d)|\bart\.|\bust\.|\bpkt\b|§|\bl[a-d]\b|\bz\s+(?:wyłączeniem|wyjątkiem)\s+art\.\s*\d+[a-z]*\s*,\s*oraz\s+(?=(?:roz)?dział)"
              r"|\blit\.|\bppkt\b|\b[ivx]{2,}\b|\bzałącznik\w*(?:\s+(?:nr\s+)?(?:\d+|[IVX]+))?\s+do\b|\b(?![iw]\b)[a-z]\b|\)|\([ivx]+\)|\bw\b|\bprzepis\w*|\bwydan\w+"
              r"|\bzdani\w+|\bakapit\w*|\b(?:dział|rozdział|oddział|tytuł|księg|część|części)\w*|\b[IVX]+[a-z]*\b|\b(?:pierwsz|drugi|trzeci|czwart|piąt|ostatni)\w*|\btiret\b"
              r"|\btymi\s+przepis\w+|\btego\s+artykułu"
              r"|\bna\s+podstawie\b|\bw\s+związku\s+z\b|\bw\s+zw\.\s+z\b")
# akty wskazywane slowem pospolitym (nie nazwa wlasna): "art. 7 lit. b rozporzadzenia 2137/85", "art. 5 ust. 1 dyrektywy Rady"
_AKT_POSPOLITY = (r"tego\s+rozporządzenia|tej\s+dyrektywy|wymienion\w+\s+ustaw\w+|prawa\s+o|ustawy|ustawie|ustawą|kodeksu|rozporządzenia|rozporządzeniu|dekretu|dyrektywy|dyrektywie|decyzji\s+(?:wykonawczej\s+|delegowanej\s+)?(?:Rady|Komisji|Parlamentu)"
                  r"|[Kk]onwencji|[Tt]raktatu|[Uu]mowy|[Pp]orozumienia|[Pp]rotokołu|(?:tego\s+)?[Uu]kładu|[Ss]tatutu|[Kk]arty|tego\s+kodeksu|tej\s+ustawy|w\s+brzmieniu\s+nadanym"
                  r"|ustaw\s+(?:wymienion|zmienian|powołan|wskazan|określon)\w+|przepisów\s+emerytalnych")
# przymiotnik przed nazwa aktu: "art. 9 unijnego kodeksu celnego"
_PRZYMIOTNIK_AKTU = r"(?:(?:unijn|wspólnotow|europejsk|powyższ|cytowan|powołan|wymienion|wspomnian|wykonawcz|delegowan)\w+\s+)?"
# skrot kodeksu, takze malymi literami i z kropkami: "art. 91-95 K.p.a.", "art. 130 § 5 kkw", "art. 1142^1 k.p.c."
_SKROT_KODEKSU = (r"[Kk]\.?\s?(?:[Pp]\.?\s?(?:[AaCcKkWw]\.?|[Ss]\.?\s?[Ww]\.?)?|[Kk]\.?\s?[SsWw]?\.?|[Cc]\.?|[Rr]\.?\s?(?:i\s?)?[Oo]\.?"
                  r"|[Ss]\.?\s?[Hh]\.?|[Ww]\.?)(?![\w-])")
OGON_AKTU_RE = re.compile(
    rf"^(?:{_PRZERWNIK})*"
    rf"(?:\s{_PRZYMIOTNIK_AKTU}(?:{_AKT_POSPOLITY})\b"
    rf"|\s*{_SKROT_KODEKSU}"
    rf"|\s*(?:tego\s+)?{_PRZYMIOTNIK_AKTU}(?P<nazwa>(?:{_NAZWY_WLASNE})\b(?:\s+[a-ząćęłńóśźż]+){{0,3}}))")
# odeslanie poprzedzone "w zakresie/czesci dotyczacym ..." (przepisy wchodzace w zycie): dotyczy aktu zmienianego
DOTYCZACYM_RE = re.compile(r"dotycząc\w+\s+(?:przepis\w+\s+)?$")
# nazwa aktu stoi PRZED odeslaniem: "przepisy Kodeksu postepowania ... z wyjatkiem art. 647", "W Kodeksie cywilnym
# skresla sie art. 136 i art. 137", "przepisy Kodeksu X: art. 9-11, 127 § 1" (do odeslania same numery i spojniki)
_LISTA_NUMEROW = (r"(?:(?:[\s,]|\bi\b|\boraz\b|\blub\b|\bw\b|[-–]|\d+[a-z]*(?:\^\d+[a-z]*)?|\bart\.|\bust\.|\bpkt\b|§|\blit\.|[a-z]\))*+)$")
PRZED_W_RE = re.compile(rf"(?:{_NAZWY_WLASNE})\b(?:\s+[a-ząćęłńóśźż]+){{0,3}}\s+w\s+" + _LISTA_NUMEROW)
PRZED_NAZWA_RE = re.compile(
    rf"(?:{_NAZWY_WLASNE}|ustaw\w+\s+z\s+dnia|Dz\.\s*U\.)\b[^;:]{{0,250}}?(?:z\s+wyjątkiem|z\s+wyłączeniem|wyjątkiem|wyłączeniem|skreśla\s+się|uchyla\s+się"
    rf"|dodaje\s+się|zmienia\s+się|stosuje\s+się\s+odpowiednio|:)\s*(?:przepis\w*\s+)?"
    rf"(?:(?:[\s,]|\bi\b|\boraz\b|\blub\b|\bw\b|[-–]|\d+[a-z]*(?:\^\d+[a-z]*)?|\bart\.|\bust\.|\bpkt\b|§|\blit\.|[a-z]\))*+)$")
# "na zasadach okreslonych w tym rozporzadzeniu, z wylaczeniem art. 1fb": przepisy rozporzadzenia nazwanego wczesniej
PRZED_TYM_AKCIE_RE = re.compile(
    r"\bw\s+(?:tym\s+rozporządzeniu|tej\s+dyrektywie|tej\s+decyzji)\s*,\s*z\s+(?:wyłączeniem|wyjątkiem)\s+" + _LISTA_NUMEROW)
AKT_UE_NAZWANY_RE = re.compile(r"(?:rozporządzeni|dyrektyw|decyzj)\w+\s+(?:\([A-Z, ]+\)\s*)?(?:Rady|Komisji|Parlamentu|nr\b|\d+/\d+)")
# "stosuje sie, z wyjatkiem art. 10, ..., ustawe z dnia ...": wylaczone przepisy naleza do ustawy nazwanej po wyliczeniu
PRZED_WYJATKIEM_RE = re.compile(r"stosuj\w+\s+się(?:\s+odpowiednio)?\s*,?\s+z\s+(?:wyjątkiem|wyłączeniem)\s+" + _LISTA_NUMEROW)
OGON_USTAWE_RE = re.compile(rf"^(?:{_PRZERWNIK})*+\s*+(?:ustawę|rozporządzenie)\s+z\s+dnia\b")
# "o ktorych mowa w art. 13 ust. 2:" a akt stoi dopiero w punkcie: "1) lit. c oraz ust. 5 rozporzadzenia 2019/4"
PUNKT_Z_AKTEM_RE = re.compile(
    r"^(?:\d+[a-z]*|[a-z])\)\s*(?:(?:lit\.|ust\.|pkt|§)\s*\w+(?:\s*(?:[,–-]|\boraz\b|\bi\b|\blub\b))?\s*)++"
    r"(?:rozporządzenia|ustawy|dyrektywy|kodeksu)\b")
# akt wskazany posrednio: "ustawy, o ktorej mowa w art. 1", "ustawy wymienionej w art. 1", "ustawy uchylanej w art. 214"
AKT_POSREDNI_RE = re.compile(
    r"(?:ustaw\w+|rozporządzeni\w+|dekret\w*|kodeks\w*),?\s+(?:o\s+któr\w+\s+mowa|wymienion\w+|uchylan\w+|zmienian\w+"
    r"|zmieniając\w+|nowelizowan\w+)\s+(?:w\s+)?art\.")
WSKAZANIE_AKTU_RE = re.compile(r"(?:mowa|wymienion\w+|uchylan\w+|zmienian\w+|zmieniając\w+|nowelizowan\w+|określon\w+)\s+(?:w\s+)?$")
# "pkt 5 w zakresie art. 5 ust. 2, art. 8 ust. 2 i art. 13", "w zakresie dodawanych art. 71b": przepisy aktu zmienianego
PRZED_ZAKRES_RE = re.compile(
    r"(?:w\s+(?:zakresie|części)(?:\s+\w+){0,2}?|dodawan\w+|dotycząc\w+)\s+(?:przepis\w+\s+)?"
    r"(?:(?:[\s,]|\bi\b|\boraz\b|\blub\b|\bw\b|[-–]|\d+[a-z]*(?:\^\d+[a-z]*)?|\bart\.|\bust\.|\bpkt\b|§|\blit\.|[a-z]\))*+)$")
# przepisy koncowe: odeslanie do nieistniejacej jednostki to zwykle przepis aktu zmienianego, nie wlasnego
# w jednostce (lub nadrzednej) pada nazwa innego aktu: brakujacy cel to prawie zawsze ten akt
INNY_AKT_RE = re.compile(rf"(?:{_NAZWY_WLASNE})\b|ustaw\w+\s+z\s+dnia|Dz\.\s*U\.|\bustaw[yąie]\s+o\s+\w+"
                         r"|rozporządzeni\w+\s+(?:\w+\s+)?nr\b|\b(?:tego|tej)\s+(?:układu|umowy|konwencji)\b|dyrektyw\w+|decyzj\w+\s+Rady"
                         r"|\bkodeks\w*\s+(?:karn|cywiln|pracy|postęp|rodzin|handl|wykrocz|morsk|spółek|drogow|celn)\w*|\bprawo\s+karne\b")
# czesc wspolna po ostatnim punkcie: "b) ... - ustawy z dnia 28 wrzesnia 1991 r. o kontroli skarbowej", "3) ... - Ordynacji podatkowej"
ROZPORZADZENIE_UE_RE = re.compile(r"rozporządzeni\w+\s+(?:\([A-Z, ]+\)\s*)?\d+/\d+")
CZESC_WSPOLNA_RE = re.compile(rf"[–—-]\s*(?:przepis\w+\s+)?(?:ustaw\w+\s+(?:z\s+dnia|o\s)|(?:{_NAZWY_WLASNE})\b|(?:rozporządzeni[ea]|dyrektyw[ay]|konwencji|dekretu)\s+(?:Parlamentu|Rady|Komisji|Prezydenta|nr\b|\(|\d|z\s+dnia))")
NOWELA_ART_RE = re.compile(r"Art\.\s*\S+\s+(?:W\s+)?(?:ustawie|rozporządzeniu|dekrecie|Kodeksie)\b.{0,1500}?(?:wprowadza\s+się\s+(?:następujące\s+)?zmiany|otrzymuj\w+\s+brzmienie|zmienia\s+się\s+następująco)", re.S)
# ustawa zmieniajaca inne akty: brakujacy cel odeslania w jej przepisach to prawie zawsze akt zmieniany
NOWELA_RE = re.compile(r"wprowadza\s+się\s+(?:następujące\s+)?zmiany|otrzymuj\w+\s+brzmienie|zmienia\s+się\s+następująco|ulega\s+zmianie")
KONCOWE_RE = re.compile(r"wchodz\w*\s+w\s+życie|zachowuj\w*\s+moc|tracą\s+moc|zachowują\s+moc")
_SLOWNIK: list | None = None
STALE_CELE = ((("konstytucj",), "Konstytucja"), (("traktat",), "Traktat"), (("konwencj",), "Konwencja"))


def _slownik() -> list:
    """Nazwy kodeksow i ustaw o nazwie wlasnej z metadanych data/acts: [(rdzenie slow, ELI)], dluzsze pierwsze."""
    global _SLOWNIK
    if _SLOWNIK is not None:
        return _SLOWNIK
    import glob
    import os
    zapis = os.environ.get("LEAN_PL_LAW_SLOWNIK")  # przebieg pomiarowy: gotowy slownik zamiast czytania ~27 tys. plikow
    if zapis and os.path.isfile(zapis):
        with open(zapis, encoding="utf-8") as fh:
            _SLOWNIK = [(tuple(k), v) for k, v in json.load(fh)]
        return _SLOWNIK
    kat = [os.environ.get("LEAN_PL_LAW_DATA"), os.path.join(os.path.dirname(os.path.dirname(os.path.abspath(__file__))), "data"),
           os.path.join(os.path.expanduser("~"), "pl-law-verify", "data")]
    wpisy: dict[tuple, tuple] = {}
    tyt = re.compile(r"^Ustawa z dnia \d+ \w+ \d{4} r\.?\s*[-–]?\s*((?:Kodeks|Prawo|Ordynacja)\s[^.]+?)\.?$", re.I)
    for k in kat:
        if not k or not os.path.isdir(os.path.join(k, "acts")):
            continue
        for f in glob.glob(os.path.join(k, "acts", "*", "*.json")):
            try:
                with open(f, encoding="utf-8") as fh:
                    d = json.load(fh)
                m = tyt.match((d.get("title") or "").strip())
            except (OSError, ValueError, AttributeError):
                continue
            if not m or d.get("publisher") != "DU":
                continue
            klucz = _rdzenie(m[1])
            eli = (d["year"], f"DU/{d['year']}/{d['pos']}")
            if klucz not in wpisy or eli[0] > wpisy[klucz][0]:
                wpisy[klucz] = eli
        break
    _SLOWNIK = sorted(((k, v[1]) for k, v in wpisy.items()), key=lambda x: -len(x[0]))
    if zapis:
        with open(zapis, "w", encoding="utf-8") as fh:
            json.dump(_SLOWNIK, fh, ensure_ascii=False)
    return _SLOWNIK


def _rdzenie(nazwa: str) -> tuple:
    return tuple(w.lower()[:4] for w in re.findall(r"[^\W\d_]+", nazwa))


def cel_z_nazwy(nazwa: str) -> str | None:
    """ELI aktu o podanej nazwie (dowolna odmiana) albo etykieta stala (Konstytucja, Traktat); inaczej None."""
    r = _rdzenie(nazwa)
    for klucz, eli in _slownik():
        if r[:len(klucz)] == klucz:
            return eli
    for klucz, etykieta in STALE_CELE:
        if r and r[0] == klucz[0][:4]:
            return etykieta
    return None


def _obce_w_tekscie(tekst: str, m: re.Match, tylko_ogon: bool = False) -> tuple[bool, str | None]:
    """(czy odeslanie dotyczy innego aktu, cel jesli rozpoznany z nazwy).

    Obce: po odeslaniu w tym samym zdaniu pada wskazanie innego aktu, odeslanie stoi po "otrzymuja sankcje:"
    albo po "w zakresie dotyczacym".
    tylko_ogon: sprawdza wylacznie wskazanie aktu po odeslaniu (fragmenty obwieszczenia, w ktorych
    "Dz. U." wystepuje w kazdym wierszu wykazu zmieniajacych ustaw)."""
    o = OGON_AKTU_RE.match(tekst[m.end():m.end() + 1500])
    cel = cel_z_nazwy(o["nazwa"]) if o and o["nazwa"] else None
    if tylko_ogon:
        return bool(o), cel
    s = SANKCJE_RE.search(tekst)
    if s and s.start() < m.start():
        return True, cel
    d = DZU_RE.search(tekst)
    if d and d.start() < m.start():
        return True, cel  # "W ustawie z dnia ... (Dz. U. ...) w art. 40a:" - art. aktu zmienianego
    if DOTYCZACYM_RE.search(tekst[max(0, m.start() - 40):m.start()]) or PRZED_ZAKRES_RE.search(tekst[max(0, m.start() - 300):m.start()]):
        return True, cel
    przed = tekst[max(0, m.start() - 400):m.start()]
    p = PRZED_NAZWA_RE.search(przed) or PRZED_W_RE.search(przed)
    if p:
        n = re.match(rf"(?:{_NAZWY_WLASNE})\b(?:\s+[a-ząćęłńóśźż]+){{0,3}}", przed[p.start():])
        return True, cel_z_nazwy(n[0]) if n else cel
    calosc = tekst[:m.start()]
    if PRZED_TYM_AKCIE_RE.search(calosc[-300:]) and AKT_UE_NAZWANY_RE.search(calosc):
        return True, cel
    if PRZED_WYJATKIEM_RE.search(calosc[-300:]) and OGON_USTAWE_RE.match(tekst[m.end():m.end() + 1500]):
        return True, cel
    if AKT_POSREDNI_RE.search(tekst) and not WSKAZANIE_AKTU_RE.search(tekst[max(0, m.start() - 40):m.start()]):
        return True, cel
    return bool(o), cel


# Jednostka uchylona: caly jej tekst to numer + "(uchylony/uchylona/uchylone)", np. "Art. 5. (uchylony)",
# "§ 2. (uchylony)", "3) (uchylony)". Zwykle zdanie z "uchylenie"/"uchyla się" nie pasuje (kotwica na caly tekst).
UCHYLONA_RE = re.compile(
    r"^(?:Art\.\s*\S+?\.|§\s*\S+?\.|\S+?\)|\S+?\.|[-–])?\s*\(\s*(?:uchylon[aey]|utracił[ao]?\s+moc)\s*\)\s*[;.,]?$", re.I)


# Tekst jednostki PO zamknietym cytacie, bedacy samym wyliczeniem numerow ("1296, 1585 i 1924."): ogon przypisu/wykazu,
# ktory zrodlowy HTML wiesza w ostatniej jednostce (np. lit. b przed cytatem), a nie jej tresc (#44).
OGON_LISTA_RE = re.compile(r"^(?:\d+[a-z]*(?:\^\d+[a-z]*)?\s*(?:,|\bi\b|\boraz\b)\s*)+\d+[a-z]*(?:\^\d+[a-z]*)?\s*[.;,]?$")
# odeslanie "ustawy z dnia ... r." (akt wskazany datowo, nie nazwa wlasna)
DATOWANA_RE = re.compile(r"(?:ustaw\w+|rozporządzeni\w+)\s+z\s+dnia\b")
# alias z definicji: "ustawy z dnia ... r. o X (Dz. U. ...), zwanej dalej „ustawą o X”"
ALIAS_RE = re.compile(r"zwan\w+\s+dalej\s+[„\"]ustaw\w+\s+(?P<alias>[^”\"]{3,80})[”\"]")
LISTA_ELEM_RE = re.compile(rf"(?P<sep>[-–]|,|\bi\b|\boraz\b|\blub\b)\s*(?P<n>{NUM})")


def _srodek_zakresu(a: str, b: str) -> list[str]:
    """Numery pomiedzy koncami zakresu "art. a-b": "6"-"8" -> ["7"], "598^6"-"598^9" -> ["598^7", "598^8"].
    Konce z literami ("31a-38") i zakresy dluzsze niz 300 nie sa rozwijane."""
    if a.isdigit() and b.isdigit():
        x, y = int(a), int(b)
        return [str(k) for k in range(x + 1, y)] if 1 < y - x <= 300 else []
    ma, mb = re.fullmatch(r"(\d+)\^(\d+)", a), re.fullmatch(r"(\d+)\^(\d+)", b)
    if ma and mb and ma[1] == mb[1]:
        x, y = int(ma[2]), int(mb[2])
        return [f"{ma[1]}^{k}" for k in range(x + 1, y)] if 1 < y - x <= 300 else []
    return []


def _numery_listy(poczatek: str, reszta: str) -> list[tuple[str, bool]]:
    """Numery z ogona wyliczenia/zakresu ("art. 5, 7-9 i 12": poczatek "5", reszta ", 7-9 i 12"), zakresy rozwiniete.
    Para (numer, wewn): wewn = srodkowy czlon rozwinietego zakresu (nie jego koniec); odeslanie zbiorcze
    do zakresu z uchylonym czy brakujacym srodkiem nie jest usterka prawa (#44)."""
    wynik, poprz = [], poczatek
    for m in LISTA_ELEM_RE.finditer(reszta):
        # tylko zakres bez spacji ("6-8"); "art. 18 – 306 000 000,00 zł" (kwota po mysliniku) nie jest zakresem artykulow
        if m["sep"] in "-–" and poprz and not (m.start() and reszta[m.start() - 1].isspace()):
            wynik.extend((k, True) for k in _srodek_zakresu(poprz, m["n"]))
        wynik.append((m["n"], False))
        poprz = m["n"]
    return wynik


ZAL_RE = re.compile(r"zal_([^-]+)-")


def _bez_none(jid: str) -> str:
    """Segment "none_" to cześć bez numeru ("none_-chpt_I-arti_1" w KK): wyrzucamy go z id,
    inaczej gen_lean uznaje cały akt za jednostki bez numeru (#21)."""
    if jid == "none_":
        return jid
    return "-".join(s for s in jid.split("-") if s != "none_") or jid


def rodzice(jid: str) -> list[str]:
    """id nadrzednych jednostek wg prefiksow id ("chpt_I-arti_5-para_2" -> "chpt_I-arti_5", "chpt_I")."""
    czesci = jid.split("-")
    return ["-".join(czesci[:i]) for i in range(len(czesci) - 1, 0, -1)]


class Parser(HTMLParser):
    def __init__(self) -> None:
        super().__init__(convert_charrefs=True)
        self.stos: list[dict | None] = []  # dla kazdego otwartego div: jednostka albo None
        self.cytat = 0                      # glebokosc wewnatrz pro-cite-text
        self.jednostki: list[dict] = []
        self.linki: list[dict] = []
        self.w_sup = False
        self.przypis = 0                    # glebokosc wewnatrz <a class="gloss-link">
        self.bez_id: list[str] = []         # jednostki bez atrybutu id (pomijane), z poczatkiem tekstu
        self.prefiks = ""                   # "zal_N-" wewnatrz zalacznika (ISAP powtarza lokalne id w kazdej czesci, #74)
        self.nr_czesci = 0                  # ile div.part widziano; pierwsza to tresc aktu (bez prefiksu)
        self.czesci = 0                     # glebokosc wewnatrz div.part
        self.uzyte_zal: set[str] = set()
        self.wystapienia: dict[str, int] = {}  # id jednostki zalacznika -> ile razy wystapilo (sufiks "~k", #74)
        self.gl_id: str | None = None       # id przypisu, ktorego tekst wlasnie czytamy
        self.gl_gleb = 0
        self.glosy: dict[str, str] = {}     # id przypisu ("gloss-0:1:") -> tekst
        self.w_h2 = False
        self.h2_tekst = ""
        self.zal_start: int | None = None   # indeks pierwszej jednostki kolejnego nienumerowanego zalacznika obwieszczenia
        self.tekst_aktu_zajety = False      # obwieszczenie: pierwszy nienumerowany "Załącznik" to tekst aktu, kolejne to prawdziwe zalaczniki
        self.obwieszczenie = False          # pierwsza czesc to obwieszczenie o t.j.: "Załącznik" bez numeru = tekst aktu

    def biezaca(self) -> dict | None:
        for j in reversed(self.stos):
            if j is not None and not j.get("_czesc"):
                return j
        return None

    def handle_starttag(self, tag, attrs):
        a = dict(attrs)
        klasa = (a.get("class") or "").lower()
        if tag == "a" and "gloss-link" in klasa:
            self.przypis += 1  # odnosnik redakcyjny z tekstem przypisu, nie tresc przepisu
            j = self.biezaca()
            if j is not None and not self.cytat and (a.get("href") or "").lower().startswith("#gloss-"):
                j.setdefault("_gloss", []).append(a["href"][1:].lower())
            return
        if self.przypis:
            if tag == "a":
                self.przypis += 1
            return
        if tag == "h2" and "part" in klasa.split() and self.czesci:
            self.w_h2, self.h2_tekst = True, ""
        if tag == "sup":
            self.w_sup = True
            self._tekst("^")
        if tag == "a" and "pro-lexlink" in klasa and not self.cytat:
            m = ELI_RE.search(a.get("href") or "")
            j = self.biezaca()
            if m and j:
                self.linki.append({"z": j["id"], "do": f"{m[1]}/{m[2]}/{m[3]}"})
        if tag != "div":
            return
        if klasa == "gloss" and (a.get("id") or "").lower().startswith("gloss-"):
            self.gl_id, self.gl_gleb = a["id"].lower(), 0  # tekst przypisu redakcyjnego (sekcja na koncu czesci)
            self.glosy[self.gl_id] = ""
        if self.gl_id:
            self.gl_gleb += 1
        jednostka = None
        if "part" in klasa.split() and not self.cytat:
            self.nr_czesci += 1
            self.czesci += 1
            self.prefiks = "" if self.nr_czesci == 1 else self._prefiks_zal(str(self.nr_czesci - 1))
            self.stos.append({"_czesc": True})
            return
        if "pro-cite-text" in klasa or "cite-box" in klasa:
            self.cytat += 1
            self.stos.append({"_cytat": True})
            return
        m = re.match(r"unit unit_(\w+) pro-text", klasa)
        if m and not self.cytat and not a.get("id"):
            self.bez_id.append(m[1])
        if m and not self.cytat and a.get("id"):
            rodzaj = RODZAJE.get(m[1], m[1])
            jid = _bez_none(USTEP_PASS_RE.sub(r"\g<1>-para_", a["id"]))  # ustep w artykule zapisany jako pass_
            if m[1] == "pass" and jid != a["id"]:
                rodzaj = "ust"
            if m[1] == "pint" and NAWIAS_USTEP_RE.search(jid):
                # ustep numerowany "(1)" zapisany jako pint_(1 (1933_311): jak ustep
                rodzaj = "ust"
                jid = NAWIAS_USTEP_RE.sub(r"-para_\g<1>", jid)
            jid = self.prefiks + jid
            surowe = jid
            jid = self._unikalne_w_zal(jid)
            jednostka = {"id": jid, "rodzaj": rodzaj, "tekst": "", "_surowe": surowe,
                         "_nadrzedna": self.biezaca()}
            self.jednostki.append(jednostka)
        self.stos.append(jednostka)

    def _unikalne_w_zal(self, jid: str) -> str:
        """W jednym zalaczniku ISAP numeruje lokalnie kazdy blok (zawod w 2012/184, przedmiot w 2012/977),
        wiec "part_III-pass_1" wraca wielokrotnie (#74). Dziecko dziedziczy przemianowanie rodzica
        (id ISAP to sciezka), a kolejne wystapienie tego samego id dostaje sufiks "~k" (k>=2; bez "-",
        bo rodzice() i _adres() dziela po "-"). W tresci aktu to samo (#77): id jednostek sa unikalne w akcie, a dubel
        surowego id z ISAP nadal zglasza usterki_zrodla (id_zdublowany), bo to wada zrodla, nie parsera."""
        for j in reversed(self.stos):
            if j is not None and j.get("_surowe") and jid.startswith(j["_surowe"] + "-"):
                jid = j["id"] + jid[len(j["_surowe"]):]
                break
        k = self.wystapienia.get(jid, 0) + 1
        self.wystapienia[jid] = k
        return jid if k == 1 else f"{jid}~{k}"

    def _przemianuj_zalacznik(self, od: int) -> None:
        """Nienumerowany zalacznik obwieszczenia (po tekscie aktu) z id kolidujacymi z wczesniejsza trescia albo w sobie
        ("~k") dostaje prefiks zal_ (lokalna numeracja ISAP, #74). Bez kolizji id zostaja bez zmian."""
        czesc = self.jednostki[od:]
        wczesniej = {j["_surowe"] for j in self.jednostki[:od]}
        if not any(j["_surowe"] in wczesniej or "~" in j["id"] for j in czesc):
            return
        pref = self._prefiks_zal(str(self.nr_czesci - 1))
        stare: dict[str, str] = {}
        licznik: dict[str, int] = {}
        for j in czesc:
            surowe = pref + j["_surowe"]
            licznik[surowe] = licznik.get(surowe, 0) + 1
            nowe = surowe if licznik[surowe] == 1 else f"{surowe}~{licznik[surowe]}"
            stare[j["id"]] = nowe
            j["_surowe"], j["id"] = surowe, nowe
        for l in self.linki:
            l["z"] = stare.get(l["z"], l["z"])

    def _prefiks_zal(self, domyslny: str) -> str:
        n = domyslny
        if n in self.uzyte_zal:  # dwa zalaczniki o tym samym numerze: numer czesci rozstrzyga
            n = f"c{self.nr_czesci}"
        self.uzyte_zal.add(n)
        return f"zal_{n}-"

    def handle_endtag(self, tag):
        if self.przypis:
            if tag == "a":
                self.przypis -= 1
            return
        if tag == "h2" and self.w_h2:
            self.w_h2 = False
            m = re.search(r"Załącznik\s+nr\s+(\d+[a-z]*)", self.h2_tekst, re.I)
            if self.nr_czesci == 1 and re.search(r"obwieszczeni", self.h2_tekst, re.I):
                self.obwieszczenie = True
            if self.prefiks:
                self.uzyte_zal.discard(self.prefiks[4:-1])
                if m:
                    self.prefiks = self._prefiks_zal(m[1].lower())
                elif self.obwieszczenie and re.match(r"\s*Załącznik\b(?!\s+nr)",self.h2_tekst, re.I):
                    self.prefiks = ""  # obwieszczenie: nienumerowany "Załącznik" to sam tekst jednolity aktu
                    if self.tekst_aktu_zajety:
                        # kolejny nienumerowany "Załącznik" to prawdziwy zalacznik; prefiks dostanie dopiero przy kolizji id
                        # z wczesniejsza trescia (2001/761, 2005/202, 2019/1214), reszta aktow zachowuje dotychczasowe id
                        self.zal_start = len(self.jednostki)
                    self.tekst_aktu_zajety = True
                else:
                    self.prefiks = self._prefiks_zal(self.prefiks[4:-1])
        if tag == "sup":
            self.w_sup = False
        if tag != "div" or not self.stos:
            return
        if self.gl_id:
            self.gl_gleb -= 1
            if self.gl_gleb <= 0:
                self.gl_id = None
        j = self.stos.pop()
        if isinstance(j, dict) and j.get("_czesc"):
            self.czesci -= 1
            if self.zal_start is not None:
                self._przemianuj_zalacznik(self.zal_start)
                self.zal_start = None
            self.prefiks = ""
        if isinstance(j, dict) and j.get("_cytat"):
            self.cytat -= 1
            if not self.cytat:
                u = self.biezaca()
                if u is not None:
                    u["_po_cytacie"] = True  # dalszy tekst jednostki stoi POZA cytatem (ogon: patrz OGON_LISTA_RE)

    def handle_data(self, data):
        if self.gl_id:
            self.glosy[self.gl_id] += data
        if self.w_h2:
            self.h2_tekst += data
        if not self.cytat and not self.przypis:
            self._tekst(data)

    def _tekst(self, s: str) -> None:
        j = self.biezaca()
        if j is not None and not j.get("_cytat"):
            # kawalki do listy, sklejane raz w domknij_teksty (konkatenacja w petli byla kwadratowa: 2013_1520 >100 s)
            j.setdefault("_ok" if j.get("_po_cytacie") else "_tk", []).append(s)

    def domknij_teksty(self) -> None:
        """Skleja zebrane kawalki do j["tekst"] / j["_ogon"]; wolac po feed(), przed pierwszym odczytem."""
        for j in self.jednostki:
            tk = j.pop("_tk", None)
            if tk:
                j["tekst"] = j.get("tekst", "") + "".join(tk)
            ok = j.pop("_ok", None)
            if ok:
                j["_ogon"] = j.get("_ogon", "") + "".join(ok)


def normalizuj(t: str) -> str:
    t = html.unescape(t).replace("\xa0", " ")
    t = re.sub(r"\^\s+", "^", t)
    return re.sub(r"\s+", " ", t).strip()


ART_NUM_RE = re.compile(r"(?:Art\.|Artykuł)\s*(\d|[IVXLC]+)", re.I)
PAR_NUM_RE = re.compile(r"(\d+[a-z]*(?:\^\d+[a-z]*)?|§\s*\d)")


def _cytat(tekst: str, poz: int = 0) -> str:
    return tekst[max(0, poz - 80):poz + 80]


BRZMIENIE_DO_ZMIANY_RE = re.compile(r"(?:W tym brzmieniu )?obowiązuje do (?:wejścia w życie|dnia, o którym mowa)", re.I)


def _brzmienie_do_zmiany(p: Parser, j: dict) -> bool:
    """#105: t.j. z ISAP powtarza jednostke w dwoch brzmieniach: obowiazujacym do wejscia w zycie zmiany (przypis
    "[W tym brzmieniu] obowiazuje do wejscia w zycie zmiany...") i przyszlym (z tym samym id). Jednostka (albo jej
    przodek) z takim przypisem to pierwsze z pary; jej duble w brzmieniu przyszlym nie sa usterka numeracji.
    Id nadal sa unikalne (sufiks "~k" z _unikalne_w_zal), wiec zadna jednostka nie znika."""
    while j is not None:
        if any(BRZMIENIE_DO_ZMIANY_RE.search(p.glosy.get(g, "")) for g in j.get("_gloss", ())):
            return True
        j = j.get("_nadrzedna")
    return False


WERSJA_RE = re.compile(r"obowiązuje do|Ze zmianą wprowadzoną|W brzmieniu ustalonym|Wejdzie w życie", re.I)


def _kotwica_wersji(p: Parser, j: dict) -> dict | None:
    """#105: najblizsza jednostka (j albo przodek) z przypisem opisujacym brzmienie ("obowiazuje do", "Ze zmiana
    wprowadzona", "W brzmieniu ustalonym", "Wejdzie w zycie"). T.j. z kilkoma zmianami powtarza id wiecej niz dwa razy
    (1997/602, 2005/202): kazde kolejne brzmienie ma wlasna kotwice, wiec dubel pod ta sama kotwica to prawdziwy dubel."""
    while j is not None:
        if any(WERSJA_RE.search(p.glosy.get(g, "")) for g in j.get("_gloss", ())):
            return j
        j = j.get("_nadrzedna")
    return None


def usterki_zrodla(p: Parser, jednostki: list[dict]) -> list[dict]:
    """Problemy tekstu zrodlowego (nie bledy parsera): zwracane, nie rzucane."""
    u = []
    if not jednostki:
        u.append({"rodzaj": "brak_tekstu", "id_html": "", "cytat": "akt bez jednostek (np. tylko skan PDF)"})
    for rodzaj in p.bez_id:
        u.append({"rodzaj": "jednostka_bez_id", "id_html": "", "cytat": f"unit_{rodzaj}"})
    widziane: set[str] = set()
    stare: set[str] = set()  # surowe id jednostek brzmienia "do wejscia w zmiany" (a tym samym ich potomkow)
    kotwice: set[tuple] = set()  # (id, kotwica brzmienia) juz widziane: druga kopia pod ta sama kotwica to dubel
    wyciszone: set[str] = set()  # id, ktorego JEDEN dubel (brzmienie przyszle) juz wyciszono; trzecia kopia to usterka
    for j in p.jednostki:
        surowe = j["_surowe"]
        if _brzmienie_do_zmiany(p, j):
            stare.add(surowe)
        # dubel w zalaczniku to lokalna numeracja ISAP (#74), nie usterka; dubel w tresci aktu zostaje usterka zrodla.
        # Dubel brzmienia przyszlego (#105) to druga wersja tej samej jednostki, nie wada numeracji: patrz _brzmienie_do_zmiany.
        # Potomek przodka z przypisem tez jest "stary", wiec jego dubel w kopii przyszlej tez jest wyciszany (raz na id).
        kotwica = _kotwica_wersji(p, j)
        nowa_wersja = kotwica is not None and (surowe, id(kotwica)) not in kotwice
        if kotwica is not None:
            kotwice.add((surowe, id(kotwica)))
        if surowe in widziane and surowe in stare and not surowe.startswith("zal_") and (
                surowe not in wyciszone or nowa_wersja):
            wyciszone.add(surowe)
        elif surowe in widziane and not surowe.startswith("zal_"):
            u.append({"rodzaj": "id_zdublowany", "id_html": surowe, "cytat": _cytat(normalizuj(j["tekst"]))})
        widziane.add(surowe)
    for j in jednostki:
        if j["rodzaj"] == "art" and not ART_NUM_RE.match(j["tekst"]):
            u.append({"rodzaj": "art_bez_numeru", "id_html": j["id"], "cytat": _cytat(j["tekst"])})
        elif j["rodzaj"] == "pkt" and j["tekst"] and not PAR_NUM_RE.match(j["tekst"]):
            u.append({"rodzaj": "pkt_bez_numeru", "id_html": j["id"], "cytat": _cytat(j["tekst"])})
    return u


def _norm(n: str | None) -> str | None:
    # "152^6^a" (id jednostki) i "152^6a" (tekst) to ten sam numer
    return re.sub(r"\^(?=[a-z])", "", n.replace("_", "^").lower()) if n else n


def _adres(jid: str) -> tuple:
    """id jednostki -> adres ((art, 5), (ust, 2), ...); ust i § oba jako ust (jak check_refs.adres + gen_lean)."""
    cz = dict(re.findall(r"(arti|para|pint|lett)_([^-]+)", jid))
    adr = tuple((k, _norm(cz[K])) for k, K in (("art", "arti"), ("ust", "para"), ("pkt", "pint"), ("lit", "lett")) if K in cz)
    z = ZAL_RE.match(jid)
    return (("zal", z[1]),) + adr if z else adr  # jednostka zalacznika nie dostaje adresu aktu glownego (#74)


def _adres_celu(o: dict) -> tuple:
    return tuple((k, _norm(o[k])) for k in ("art", "ust", "pkt", "lit") if o[k] is not None)


def parsuj(sciezka: str) -> dict:
    p = Parser()
    with open(sciezka, encoding="utf-8", errors="replace") as f:
        p.feed(f.read())
    p.close()
    p.domknij_teksty()
    jednostki = []
    odeslania = []
    obce = []   # odeslania do przepisow INNEGO aktu (zmienianego/cytowanego): zewnetrzne, nie wewnetrzne
    for j in p.jednostki:
        ogon = normalizuj(j.get("_ogon", ""))
        if ogon and not OGON_LISTA_RE.match(ogon):  # sam wykaz numerow po cytacie to ogon przypisu, nie tresc jednostki
            j["tekst"] += j["_ogon"]
    teksty = {j["id"]: normalizuj(j["tekst"]) for j in p.jednostki}
    linkuje = {}
    for l in p.linki:
        linkuje.setdefault(l["z"], []).append(l["do"])
    # aliasy z definicji ("ustawy z dnia ... (Dz. U. ...), zwanej dalej „ustawą o X”"): rdzenie slow aliasu -> ELI z pierwszego
    # lexlinku jednostki definiujacej. Tylko gdy jednostka wymienia dokladnie jedna ustawe datowa (inaczej cel niejednoznaczny).
    aliasy: dict[tuple, str] = {}
    for j in p.jednostki:
        t = teksty[j["id"]]
        a = ALIAS_RE.search(t)
        if a and linkuje.get(j["id"]) and len(DATOWANA_RE.findall(t[:a.start()])) == 1:
            aliasy.setdefault(_rdzenie(a["alias"]), linkuje[j["id"]][0])

    def cel_po_dalej(tekst: str, m: re.Match, jid: str, cel: str | None) -> str | None:
        """Cel odeslania do innego aktu wskazanego po numerach ("art. 9 pkt 14 ustawy ...", "art. 598^6-598^12 Kodeksu ...").

        Kolejnosc: nazwa wlasna ze slownika, alias z definicji, akt wskazany datowo ("ustawy z dnia ..."; tylko wlasny
        lexlink jednostki, nigdy cel aktu zmienianego z jednostki nadrzednej), inaczej cel z kontekstu."""
        reszta = tekst[m.start("dalej"):].lstrip()
        n = re.match(rf"(?:{_NAZWY_WLASNE})\b(?:\s+[a-ząćęłńóśźż]+){{0,3}}", reszta)
        if n and cel_z_nazwy(n[0]):
            return cel_z_nazwy(n[0])
        slowa = re.findall(r"[^\W\d_]+", reszta.split(" z dnia ")[0])
        for klucz, eli in aliasy.items():
            if len(slowa) > len(klucz) and tuple(w.lower()[:4] for w in slowa[1:1 + len(klucz)]) == klucz:
                return eli
        if DATOWANA_RE.match(reszta):
            wlasne = list(dict.fromkeys(linkuje.get(jid, [])))
            return wlasne[0] if len(wlasne) == 1 else None
        return cel

    def kontekst_obcy(jid: str) -> tuple[bool, str | None]:
        """(czy jednostka dotyczy innego aktu, ELI z lexlinku jednostki albo najblizszego rodzica).

        Wlasny tekst jednostki rozstrzyga tylko czynnosc nowelizacyjna ("otrzymuje brzmienie");
        samo "Dz. U." we wlasnym tekscie nie wystarcza (np. wykaz aktow, ktorych tekst
        jednolity nie obejmuje). Rodzice: Dz. U., lexlink albo "wprowadza sie zmiany".
        """
        rodzice_id = rodzice(jid)
        cel = next((linkuje[x][0] for x in [jid] + rodzice_id if x in linkuje), None)
        obcy = bool(OBCY_CZYNNOSC_RE.search(teksty.get(jid, "")))
        obcy = obcy or any(x in linkuje or OBCY_KONTEKST_RE.search(teksty.get(x, "")) for x in rodzice_id)
        return obcy, cel

    pierwsze_dziecko: dict[str, tuple] = {}
    for x in teksty:
        r = rodzice(x)
        if r:
            pierwsze_dziecko.setdefault(r[0], (x,))

    for j in p.jednostki:
        tekst = teksty[j["id"]]
        jednostki.append({"id": j["id"], "rodzaj": j["rodzaj"], "tekst": tekst,
                          "uchylona": bool(UCHYLONA_RE.match(tekst))})
        if j["rodzaj"] not in ("art", "ust", "pkt", "lit", "tiret"):
            continue  # naglowki (np. "Tytul IV (zawierajacy art. 397-404 - uchylony)") to opis, nie odeslanie
        obcy, cel = kontekst_obcy(j["id"])
        cel_lista = odeslania if not obcy else obce
        def dodaj(rekord: dict) -> None:
            if obcy:
                rekord["cel"] = cel
            cel_lista.append(rekord)

        for m in REF_RE.finditer(tekst):
            if m["dalej"]:
                # odeslanie do innego aktu ("art. 509 Kodeksu ..."): obce; cel z nazwy, inaczej z pro-lexlink.
                # Fragmenty obwieszczenia (pass_) zostaja bez wpisu (wykaz zmieniajacych ustaw, test KC).
                if not j["id"].startswith("pass_"):
                    obce.append({"z": j["id"], "art": m["art"], "ust": m["ust"], "pkt": m["pkt"], "lit": m["lit"],
                                 "tekst": m[0].strip(), "cel": cel_po_dalej(tekst, m, j["id"], cel)})
                continue
            # fragmenty obwieszczenia (pass_): tylko wskazanie aktu po odeslaniu ("art. 16 i art. 26 ustawy z dnia ...")
            czy_obce, cel_nazwa = _obce_w_tekscie(tekst, m, tylko_ogon=j["id"].startswith("pass_"))
            if not czy_obce and tekst[m.end():].strip() == ":":
                czy_obce = any(PUNKT_Z_AKTEM_RE.match(teksty[x]) for x in pierwsze_dziecko.get(j["id"], ()))
            if czy_obce:
                obce.append({"z": j["id"], "art": m["art"], "ust": m["ust"], "pkt": m["pkt"], "lit": m["lit"],
                              "tekst": m[0].strip(), "cel": cel_nazwa or cel})
                continue
            dodaj({
                "z": j["id"],
                "art": m["art"], "ust": m["ust"], "pkt": m["pkt"], "lit": m["lit"],
                "tekst": m[0].strip(),
            })
        # kolejne artykuly z wyliczen i zakresow: "art. 5 i 6", "art. 415-417", "art. 1, 3 oraz 7"
        for m in LISTA_RE.finditer(tekst):
            poczatek = NUM_RE.search(m[0], 4)[0]  # pierwszy numer wyliczenia (po "art."): lewy koniec ewentualnego zakresu
            czy_obce, cel_nazwa = _obce_w_tekscie(tekst, m, tylko_ogon=j["id"].startswith("pass_"))
            if m["dalej"] or czy_obce:
                if not j["id"].startswith("pass_"):
                    cel_listy = cel_po_dalej(tekst, m, j["id"], cel_nazwa or cel) if m["dalej"] else cel_nazwa or cel
                    for n, _ in _numery_listy(poczatek, m["reszta"]):
                        obce.append({"z": j["id"], "art": n, "ust": None, "pkt": None, "lit": None,
                                     "tekst": f"art. {n} (z: {m[0].strip()})", "cel": cel_listy})
                continue
            for n, wewn in _numery_listy(poczatek, m["reszta"]):
                dodaj({"z": j["id"], "art": n, "ust": None, "pkt": None, "lit": None,
                       "tekst": f"art. {n} (z: {m[0].strip()})", **({"zakres_wewn": True} if wewn else {})})
    # przepisy koncowe ("wchodzi w zycie", "zachowuja moc"): odeslanie do nieistniejacej jednostki to z reguly
    # przepis aktu zmienianego/uchylanego, nie wlasnego (#21); gdzie cel istnieje, zostaje wewnetrzne
    istn: set[tuple] = set()
    for j in p.jednostki:
        a = _adres(j["id"])
        istn.update(a[:i] for i in range(1, len(a) + 1))
    ma_ust = {a[0] for a in (_adres(j["id"]) for j in p.jednostki) if len(a) > 1 and a[1][0] == "ust"}
    # ustawa zmieniajaca: artykuly, ktore sama zmienia w innych aktach ("w art. 17c ..."); brakujacy cel o takim
    # numerze artykulu to ten sam akt zmieniany (samo "otrzymuje brzmienie" gdzies w akcie nie wystarcza: ukrywalo usterki)
    # Albo sam akt jest nowelizacja ("Art. 1. W ustawie z dnia ... wprowadza sie zmiany"), albo numer artykulu pada
    # w jego wlasnych zmianach cudzego aktu.
    pierwszy = next((j for j in p.jednostki if j["rodzaj"] == "art"), None)  # tylko pierwszy artykul aktu
    nowela_akt = bool(pierwszy and NOWELA_ART_RE.match(teksty[pierwszy["id"]]))
    nowela = {_norm(o["art"]) for o in obce}
    zostaje = []
    dzieci: dict[str, list[str]] = {}
    for x in teksty:
        r = rodzice(x)
        if r:
            dzieci.setdefault(r[0], []).append(x)

    def akt_w_wyliczeniu(jid: str) -> bool:
        """Akt nazwany nie w samej jednostce, lecz w czesci wspolnej po ostatnim punkcie wyliczenia albo w punktach pod
        "okreslone w art. 53 ust. 6:" (Refs #123)."""
        lancuch = [jid] + rodzice(jid)
        for x, r in zip(lancuch, lancuch[1:]):
            ost = dzieci.get(r, [None])[-1]
            if ost and _adres(x)[-1:] and _adres(x)[-1][0] in ("pkt", "lit") and CZESC_WSPOLNA_RE.search(teksty.get(ost, "")):
                return True
        # sama wzmianka o rozporzadzeniu UE w zwyklym zdaniu nie wystarcza: ukrywala blad DU/2020/1339 art. 22
        return teksty.get(jid, "").rstrip().endswith(":") and any(
            INNY_AKT_RE.search(teksty.get(x, "")) or ROZPORZADZENIE_UE_RE.search(teksty.get(x, "")) for x in [jid] + dzieci.get(jid, []))

    for o in odeslania:
        # "art. 24 ust. 1" / "art. 5 § 1" w artykule bez numerowanych ustepow to caly artykul
        if o["ust"] in ("1", "I") and ("art", _norm(o["art"])) not in ma_ust:
            o = {**o, "ust": None}
        inny = any(INNY_AKT_RE.search(teksty.get(x, "")) or AKT_POSREDNI_RE.search(teksty.get(x, ""))
                   for x in [o["z"]] + rodzice(o["z"])) or akt_w_wyliczeniu(o["z"])
        koncowe = any(KONCOWE_RE.search(teksty.get(x, "")) for x in [o["z"]] + rodzice(o["z"]))
        nowela_o = nowela_akt or _norm(o["art"]) in nowela
        # w ustawie kazdy przepis stoi w artykule; jednostka poza artykulem to rozporzadzenie, instrukcja albo zalacznik,
        # a jej "art. N" bez celu wskazuje ustawe, na ktorej podstawie ja wydano (Refs #123)
        poza_art = not any(k == "art" for k, _ in _adres(o["z"]))
        if (koncowe or nowela_o or inny or poza_art) and _adres_celu(o) not in istn:
            powod = "inny_akt" if inny else "koncowe" if koncowe else "nowela" if nowela_o else "zrodlo_poza_artykulem"  # kolejnosc: najmocniejsze wskazanie
            obce.append({**o, "cel": o.get("cel"), "powod": "brak_celu:" + powod})
        else:
            zostaje.append(o)
    odeslania = zostaje
    return {"jednostki": jednostki, "odeslania": odeslania, "odeslania_obce": obce, "linki": p.linki,
            "usterki_zrodla": usterki_zrodla(p, jednostki)}


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("html")
    ap.add_argument("--out")
    a = ap.parse_args()
    wynik = parsuj(a.html)
    if a.out:
        open(a.out, "w", encoding="utf-8").write(json.dumps(wynik, ensure_ascii=False, indent=1))
    print("jednostki:", len(wynik["jednostki"]), "odeslania wewn.:", len(wynik["odeslania"]),
          "obce:", len(wynik["odeslania_obce"]),
          "linki zewn.:", len(wynik["linki"]),
          "usterki zrodla:", len(wynik["usterki_zrodla"]))


if __name__ == "__main__":
    main()
