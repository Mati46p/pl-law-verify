"""Sprawdza odeslania wewnetrzne aktu: czy wskazany art./ust./pkt/lit. istnieje.

Uzycie: python tools/check_refs.py samples/2024_1061.html
To prototyp warstwy 3 przed przeniesieniem twierdzen do Lean.
"""
import collections
import html as html_lib
import json
import re
import sys

sys.path.insert(0, __file__.rsplit("\\", 1)[0].rsplit("/", 1)[0])
from parse_act import KONCOWE_RE, parsuj, rodzice  # noqa: E402
from przeterminowanie import DZIS, MIESIACE  # noqa: E402

AMBIGUOUS = "ambiguous"
PROG_SYSTEMOWY, MIN_ODESLAN = 0.9, 5  # ulamek nieistniejacych celow w akcie, od ktorego to wada parsera


def systemowy(zle: int, razem: int) -> bool:
    """Czy tak duzy ulamek odeslan z jednego aktu do nieistniejacych celow wskazuje wade parsera, nie prawa."""
    return razem >= MIN_ODESLAN and zle >= PROG_SYSTEMOWY * razem


KLUCZ = {"art": "arti", "ust": "para", "pkt": "pint", "lit": "lett"}


def adres(jid: str) -> tuple:
    """id HTML -> krotka (art, ust, pkt, lit) z numerami; ust i § oba jako 'para'."""
    czesci = dict(re.findall(r"(arti|para|pint|lett)_([^-]+)", jid))
    z = re.match(r"zal_([^-]+)-", jid)
    if z:  # jednostka zalacznika nie dostaje adresu aktu glownego (#74)
        return ("zal_" + z[1],) + tuple(czesci.get(KLUCZ[k]) for k in ("art", "ust", "pkt", "lit"))
    return tuple(czesci.get(KLUCZ[k]) for k in ("art", "ust", "pkt", "lit"))


def norm(n: str | None) -> str | None:
    # "152^6^a" (id jednostki) i "152^6a" (tekst) to ten sam numer
    return re.sub(r"\^(?=[a-z])", "", n.replace("_", "^").lower()) if n else n


# --- Rozdzielczosc odeslan: przyczyna kazdego odeslania, ktore nie trafia w zywa jednostke (Refs #70) ---
# Przyczyny po naszej stronie (wada zrodla/parsera/konwertera, nie prawa) dostaja status AMBIGUOUS;
# realne bledy ustawodawcy zostaja usterka (status "usterka", z przyczyna).
PRZYCZYNY_NASZE = {
    "akt_bez_artykulow",           # akt ma tylko § / ust. (rozporzadzenie): "art. N" to odeslanie do ustawy, nie do aktu
    "paragraf_w_akcie_bez_paragrafow",  # "art. 328 § 1": zaden przepis aktu nie zaczyna sie od §, wiec to kodeks zewnetrzny
    "indeks_gorny_sklejony",       # "art. 31^1stosuje": konwerter skleil indeks gorny z nastepnym slowem (tekst_do_html.py)
    "zalacznik",                   # odeslanie z zalacznika (numeracja osobna, #74): nie rozstrzygamy po adresie aktu
}
INDEKS_SKLEJONY_RE = re.compile(r"\^\d+[a-ząćęłńóśźż]{3,}")
# Przepis jednorazowy albo celowo wskazujacy dawne brzmienie: gdy powstal, cel istnial, wiec pozniejsze uchylenie celu nie jest
# usterka (Refs #123). Trzy oznaki: wskazane dawne brzmienie, termin liczony od wejscia ustawy w zycie, miniony rok.
PRZEJSCIOWY_RE = re.compile(
    r"w\s+brzmieniu\s+(?:obowiązującym|dotychczasowym|sprzed|nadanym)|na\s+podstawie\s+(?:dotychczasowych\s+)?przepisów\s+dotychczasowych"
    r"|(?:dni(?:a|em|u)|przed)\s+wejści(?:a|em|u)\s+w\s+życie\s+(?:niniejszej\s+|tej\s+)?(?:ustawy|przepisu|przepisów|rozporządzenia|art\.)"
    r"|dni(?:a|em|u)\s+(?:ogłoszenia\s+|wejścia\s+w\s+życie\s+)(?:niniejszej\s+)?ustawy"
    r"|po\s+raz\s+pierwszy|\bdo\s+czasu\b|pozostaj[eą]\s+w\s+mocy|zachowuj[eą]\s+moc|przepisy\s+dotychczasowe"
    r"|\((?:zawierający|zawierająca)\s", re.I)
# Oznaki, przy ktorych nieistniejacy cel mial prawo istniec: samo "do czasu wydania decyzji" ani "w brzmieniu nadanym" go nie tlumaczy
PRZEJSCIOWY_SCISLE_RE = re.compile(
    r"w\s+brzmieniu\s+(?:obowiązującym|dotychczasowym|sprzed)|(?:dni(?:a|em|u)|przed)\s+wejści(?:a|em|u)\s+w\s+życie\s+(?:niniejszej\s+|tej\s+)?ustawy"
    r"|po\s+raz\s+pierwszy|przepisy\s+dotychczasowe|\((?:zawierający|zawierająca)\s", re.I)
# "(Dz. U. z 2001 r. ...)", "ustawy z dnia 6 czerwca 1997 r.", "rozporzadzenia ... 2017/1129": rok aktu, nie termin
ROK_AKTU_RE = re.compile(r"\((?:Dz\.|M\.\s*P)[^)]*\)|\b(?:ustaw|rozporządze|dyrektyw|decyzj|konwencj|umow|dekret|kodeks)\w*[^.;]{0,120}?\bz\s+dnia\s+\d+\s+\w+\s+\d{4}\s*r?\.?"
                         r"|\d{4}/\d+|\bz\s+\d{4}\s*r\.\s*(?:poz|Nr)\b", re.I)
# Rok musi byc data ("w 2007 r.", "w latach 2004–2006", "za rok 2008"), nie kwota ani masa; "od 1999 r." to poczatek stanu trwalego
ROK_RE = re.compile(r"(?<!\bod )(?<!\burodzon.. )(?:\b(?:w|za|na|do|po|przed|roku?|lata|latach|rok(?:iem|u)?|dni(?:a|em|u)|" + "|".join(MIESIACE) + r")\s+)((?:19|20)\d{2})\b(?=\s*(?:r\b|rok|[-–]\s*\d{4}|(?:i|oraz|,)\s*\d{4}|[.;,)]|$))", re.I)
OD_DATY_RE = re.compile(r"\bod\s+(?:dnia\s+)?\d{1,2}\s+(?:" + "|".join(MIESIACE) + r")\s+\d{4}|\burodz\w+\s+(?:przed|po|do|w)\s+(?:dniem?\s+|dniu\s+)?(?:\d{1,2}\s+\w+\s+)?\d{4}", re.I)
USTEP_CEL_RE = re.compile(r"(?:ust\.|§)\s*(\d+[a-z]*)")


def _jednorazowy(tekst: str, rok: int) -> bool:
    return bool(PRZEJSCIOWY_RE.search(tekst)) or any(
        int(m[1]) < rok for m in ROK_RE.finditer(OD_DATY_RE.sub(" ", ROK_AKTU_RE.sub(" ", tekst))))


def przejsciowy(teksty: dict[str, str], jid: str, rok: int = DZIS.year) -> bool:
    """Czy odeslanie z jednostki `jid` stoi w przepisie jednorazowym albo przejsciowym: ona sama, jednostka nadrzedna
    albo ustep tego samego artykulu, do ktorego sie odwoluje ("wniosek, o ktorym mowa w ust. 1")."""
    lancuch = [jid] + rodzice(jid)
    if any(_jednorazowy(teksty.get(x, ""), rok) for x in lancuch):
        return True
    art = next((x for x in lancuch if re.search(r"(?:^|-)arti_[^-]+$", x)), None)
    if art is None:
        return False
    for x in lancuch:
        for m in USTEP_CEL_RE.finditer(re.sub(r"art\.\s*\S+\s*(?:(?:ust\.|§|pkt|lit\.|,|i|oraz|lub)\s*[\d–^-]*[a-z]?\s*)*", " ", teksty.get(x, ""))):
            cel = f"{art}-para_{m[1]}"
            if cel not in lancuch and _jednorazowy(teksty.get(cel, ""), rok):
                return True
    return False


# Rozdzial o takim tytule zbiera przepisy, ktore dzialaly przy wejsciu ustawy w zycie. Pomiar na trzech kontrolach (300 ocen, 2026-12-29):
# z 37 odeslan z takich rozdzialow 31 nie bylo wada, a wsrod odeslan do uchylonego filtr gubi jedna wade (Refs #123)
ROZDZIAL_RE = re.compile(r"^(?:Rozdział|Dział|Oddział|Tytuł|Część|Księga)\s+(?:[IVXLC]+|\d+)[a-z]{0,3}\b\.?\s*(.*)$", re.I)
ROZDZIAL_PRZEJSCIOWY_RE = re.compile(
    r"\bprzepisy?\b[^.;]{0,80}?\b(?:przejściow[ey]|epizodyczn[ey]|dostosowujące|końcow[ey]|wprowadzające)\b|^\W*(?:przejściowe|epizodyczne)\b", re.I)
_ART_ID_RE = re.compile(r'<[^>]*\bid="((?:[^"]*-)?arti_[^"-]+)"[^>]*>')
_BLOK_RE = re.compile(r"</?(?:p|div|h\d|li|section|table|tr|td|br)\b[^>]*>", re.I)


def artykuly_przejsciowe(surowy: str) -> set[str]:
    """Id artykulow, nad ktorymi najblizszy naglowek to rozdzial przepisow przejsciowych, epizodycznych albo koncowych."""
    t = _BLOK_RE.sub("\n", _ART_ID_RE.sub(lambda m: f"\n\x01{m[1]}\n", surowy))
    wiersze = [re.sub(r"\s+", " ", html_lib.unescape(re.sub(r"<[^>]*>", "", x))).strip() for x in t.split("\n")]
    wiersze, wynik, w_przej, cytat = [x for x in wiersze if x], set(), False, 0
    for i, x in enumerate(wiersze):
        if x[0] != "\x01" and cytat > 0:  # naglowek w cytowanym brzmieniu noweli nie dzieli tej ustawy
            cytat += x.count("„") - x.count("”")
            continue
        if x[0] == "\x01":
            cytat = 0
            if w_przej:
                wynik.add(x[1:])
        elif m := ROZDZIAL_RE.match(x):
            tytul = m[1] or next((y for y in wiersze[i + 1:i + 2] if y[0] != "\x01"), "")
            w_przej = bool(ROZDZIAL_PRZEJSCIOWY_RE.search(tytul))
        else:
            cytat = max(0, x.count("„") - x.count("”"))
    return wynik


def w_rozdziale_przejsciowym(jid: str, artykuly) -> bool:
    return any(x in artykuly for x in [jid] + rodzice(jid))


def oznacz(wartosci) -> tuple:
    """Adres z poziomami: ust. 1 i pkt 1 to rozne jednostki (jak gen_lean.oznacz)."""
    return tuple((k, norm(v)) for k, v in zip(("art", "ust", "pkt", "lit"), wartosci) if v is not None)


def klasyfikuj(w: dict) -> list[dict]:
    """Odeslania wewnetrzne aktu (wynik parsuj()) wskazujace nieistniejaca albo uchylona jednostke, z przyczyna.

    Zwraca rekordy {**odeslanie, "rodzaj": "nieistniejaca"|"uchylona", "przyczyna", "status": "ambiguous"|"usterka"|"historia"}.
    "historia" = odeslanie do uchylonego z przepisu przejsciowego/koncowego (w chwili wejscia w zycie cel istnial)."""
    jednostki = w["jednostki"]
    teksty = {j["id"]: j["tekst"] for j in jednostki}
    glowne = [j for j in jednostki if not re.search(r"(?:^|-)zal_", j["id"])]
    ma_art = any(adres(j["id"])[0] is not None for j in glowne)
    ma_para = any(j["tekst"].lstrip().startswith("§") for j in glowne)  # id para_ nosi i ust., i § (KLUCZ)
    istniejace, lacznie, uchyl = set(), {}, {}
    for j in glowne:
        a = oznacz(adres(j["id"]))
        for i in range(1, len(a) + 1):
            istniejace.add(a[:i])
        lacznie[a] = lacznie.get(a, 0) + 1
        uchyl[a] = uchyl.get(a, 0) + (1 if j.get("uchylona") else 0)
    uchylone = {a for a, n in uchyl.items() if n and n == lacznie[a]}
    martwe = {a for a in istniejace if any(a[:i] in uchylone for i in range(1, len(a) + 1))}
    arty = {a[:1] for a in istniejace if a}
    wynik = []
    for o in w["odeslania"]:
        cel = oznacz([o[k] for k in ("art", "ust", "pkt", "lit")])
        if cel in istniejace and cel not in martwe:
            continue
        if o.get("zakres_wewn"):
            continue  # srodek zakresu "art. a-b" (#44): konce zakresu sa sprawdzane osobno
        zrodlo_zal = bool(re.search(r"(?:^|-)zal_", o["z"]))
        if cel in istniejace:  # uchylona
            kontekst = [o["z"]] + rodzice(o["z"])
            if (any(KONCOWE_RE.search(teksty.get(x, "")) for x in kontekst) or przejsciowy(teksty, o["z"])
                    or w_rozdziale_przejsciowym(o["z"], w.get("art_przejsciowe", ()))):
                przyczyna, status = "przepis_przejsciowy", "historia"
            else:
                przyczyna, status = "uchylony_w_tekscie_obowiazujacym", "usterka"
            rodzaj = "uchylona"
        else:
            rodzaj = "nieistniejaca"
            if zrodlo_zal:
                przyczyna = "zalacznik"
            elif not ma_art:
                przyczyna = "akt_bez_artykulow"
            elif "§" in o["tekst"] and not ma_para:
                przyczyna = "paragraf_w_akcie_bez_paragrafow"
            elif INDEKS_SKLEJONY_RE.search(o["tekst"]):
                przyczyna = "indeks_gorny_sklejony"
            elif cel[:1] in arty:
                przyczyna = "brak_podjednostki"
            else:
                przyczyna = "brak_artykulu"
            status = AMBIGUOUS if przyczyna in PRZYCZYNY_NASZE else "usterka"
        wynik.append({**o, "rodzaj": rodzaj, "przyczyna": przyczyna, "status": status})
    return wynik


def main() -> None:
    w = parsuj(sys.argv[1])
    istniejace = set()
    for j in w["jednostki"]:
        # pomijamy brakujace poziomy (art. 5 pkt 1 bez ustepow), jak w odeslaniu
        a = tuple(norm(x) for x in adres(j["id"]) if x is not None)
        # kazdy prefiks adresu istnieje (art. 5 istnieje, jesli istnieje art. 5 ust. 1)
        for i in range(1, len(a) + 1):
            istniejace.add(a[:i])
    usterki = []
    for o in w["odeslania"]:
        cel = tuple(norm(o[k]) for k in ("art", "ust", "pkt", "lit"))
        cel = tuple(x for x in cel if x is not None)
        if cel not in istniejace:
            usterki.append(o)
    # AMBIGUOUS = wada parsera, nie prawa (#66): akt bez jednostek, >= 90% odeslan w nieistniejace albo cel
    # trafia w adres zdublowanego id (parser mogl zgubic wlasciwa jednostke). Nie liczy sie jako blad prawa.
    duble = {tuple(norm(x) for x in adres(u["id_html"]) if x is not None)
             for u in w.get("usterki_zrodla", []) if u["rodzaj"] == "id_zdublowany"}
    duble.discard(())
    caly = not w["jednostki"] or systemowy(len(usterki), len(w["odeslania"]))
    niejedn = []
    for o in list(usterki):
        cel = tuple(x for x in (norm(o[k]) for k in ("art", "ust", "pkt", "lit")) if x is not None)
        if caly or any(d[:len(cel)] == cel for d in duble):
            o["status"] = AMBIGUOUS
            niejedn.append(o)
            usterki.remove(o)
    print(f"odeslan wewn.: {len(w['odeslania'])}, do nieistniejacych: {len(usterki)}, ambiguous: {len(niejedn)}")
    for u in usterki[:15]:
        print(" ", u["z"].split("-")[-1] if False else u["z"][-40:], "->", u["tekst"])
    print(collections.Counter(u["tekst"].split()[0] for u in usterki))
    przyczyny = collections.Counter((r["rodzaj"], r["przyczyna"]) for r in klasyfikuj(w))
    for (rodzaj, przyczyna), n in sorted(przyczyny.items()):
        print(f"  przyczyna {rodzaj}/{przyczyna}: {n}")
    usterki += niejedn
    json.dump(usterki, open(sys.argv[1] + ".usterki.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
