"""Eksport danych dla strony z-dykty.pl/prawo (kontrakt wersja "1", patrz docs/kontrakt-prawo.md).

Uzycie: python tools/export_prawo.py --wejscie results --wyjscie dist/prawo

Wejscie (brak pliku = pusta sekcja):
- faults.json: lista usterek {eli, przepis, kategoria, rodzaj, twierdzenie, cytat, link}.
- werdykty_usterek.json: lista {stem, przepis, odeslanie, werdykt, typ, uwaga}. `stem` to
  "RRRR_POZ" -> eli "DU/RRRR/POZ". Klucz dopasowania: (eli, przepis). Gdy dla klucza jest wiele
  werdyktow (rozne odeslania), wybierany jest ten, ktorego `odeslanie` wystepuje w cytacie
  usterki; w ostatecznosci pierwszy. Usterka bez werdyktu ma werdykt/typ/uwaga = null.
- graph.json: {nodes:[{id,etykieta,typ,...}], edges:[{src,dst,typ}]} -> wezly/krawedzie
  (z=src, do=dst, rodzaj=typ); wnioski wezla = liczba usterek aktu o tym eli.
  Tytul aktu = etykieta wezla typu "akt", o ile rozni sie od samego eli, inaczej null.

- norm_candidates.json: kandydaci na sprzecznosc norm -> sprzecznosci.json (eli = Kodeks cywilny, stala
  ELI_KC = DU/1964/93, bo kandydaci pochodza z data/norms/kc_535_602.json).
- ../data/acts/RRRR/POZ.json (obok katalogu wejscia): tytuly aktow dla akty_nazwy.json.
- PlLaw/Acts/DU_RRRR_POZ.lean w korzeniu repo: istnienie pliku -> `plik_lean` we wnioskach.

Wyjscie: indeks.json, wnioski.json, graf.json, sprzecznosci.json, akty_nazwy.json oraz plaskie pliki
akt_<eli z '/' -> '_'>.json.
Tylko stdlib.
"""
import argparse
import hashlib
import json
import re
import subprocess
import sys
from datetime import datetime, timezone
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent))
from baza.dane import ELI_KC, normalizuj_eli  # noqa: E402
from gen_lean import czysc_cytat  # noqa: E402
import normy_kodeksy  # noqa: E402
import rodziny  # noqa: E402
from oceny import ODRZUCONE, Rejestr  # noqa: E402
import weryfikacja  # noqa: E402

KORZEN = Path(__file__).resolve().parent.parent
# Skroty dopasowywane po tytule (male litery, bez kropki koncowej): tytul konczy sie ' r. - <fraza>' i nie jest nowelizacja.
SKROTY = [
    ("kodeks postepowania cywilnego", "KPC"), ("kodeks postępowania cywilnego", "KPC"),
    ("kodeks postepowania karnego", "KPK"), ("kodeks postępowania karnego", "KPK"),
    ("kodeks postepowania administracyjnego", "KPA"), ("kodeks postępowania administracyjnego", "KPA"),
    ("kodeks rodzinny i opiekunczy", "KRO"), ("kodeks rodzinny i opiekuńczy", "KRO"),
    ("kodeks spolek handlowych", "KSH"), ("kodeks spółek handlowych", "KSH"),
    ("kodeks cywilny", "KC"), ("kodeks karny", "KK"), ("kodeks pracy", "KP"),
    ("ordynacja podatkowa", "Ordynacja podatkowa"),
]

WERSJA = "1"
REPO = "Mati46p/pl-law-verify"


def wczytaj(sciezka, domyslne):
    try:
        return json.loads(Path(sciezka).read_text(encoding="utf-8"))
    except (FileNotFoundError, json.JSONDecodeError):
        return domyslne


_SEGMENTY = {"arti": "art.", "para": "§", "pass": "ust.", "pint": "pkt", "lett": "lit.", "tire": "tiret"}
_CZYTELNY_RE = re.compile(r"^(?:art\.|§) \S+")
_ZAL_RE = re.compile(r"^zal_([0-9][0-9A-Za-z]*)$")
_SEG_RE = re.compile(r"^(arti|para|pass|pint|lett|tire)_([0-9A-Za-z][0-9A-Za-z_]*)$")


def przepis_czytelny(przepis):
    """Id jednostki ("arti_477_9-para_2_1") -> "art. 477^9 § 2^1"; czytelny zapis zwraca bez zmian,
    nieznany format (np. "pass_3", "chpt_I-arti_5", "pint_(1") = None, nigdy surowe id."""
    p = (przepis or "").strip()
    if not p:
        return None
    if _CZYTELNY_RE.match(p):
        return p
    czesci = []
    segs = p.split("-")
    zal = _ZAL_RE.match(segs[0])
    if zal:  # zalacznik: "zal_2a-none_1-pint_3" -> "zał. 2a pkt 3" (none_ = brak naglowka, pomijany)
        czesci.append(f"zał. {zal[1]}")
        segs = [x for x in segs[1:] if not x.startswith("none_")]
    for i, seg in enumerate(segs):
        m = _SEG_RE.match(seg)
        if not m or (i == 0 and not zal) != (m[1] == "arti"):
            return None
        etykieta = "ust." if m[1] == "pass" else _SEGMENTY[m[1]]  # pass w artykule = ustep (jak w parse_act)
        czesci.append(f"{etykieta} {m[2].replace('_', '^')}")
    return " ".join(czesci)


def id_wniosku(u):
    surowe = "|".join(str(u.get(k, "")) for k in ("eli", "przepis", "rodzaj", "cytat"))
    return hashlib.sha1(surowe.encode("utf-8")).hexdigest()[:12]


_SLEDZONE = {}


def _sledzone_lean(korzen):
    """Nazwy plikow PlLaw/Acts/*.lean sledzonych przez git; None, gdy korzen nie jest repo."""
    if korzen not in _SLEDZONE:
        try:
            wyj = subprocess.run(["git", "-C", korzen, "ls-files", "PlLaw/Acts"], capture_output=True,
                                 text=True, check=True).stdout
            _SLEDZONE[korzen] = {Path(p).name for p in wyj.splitlines()}
        except (OSError, subprocess.CalledProcessError):
            _SLEDZONE[korzen] = None
    return _SLEDZONE[korzen]


def url_lean(eli, commit_hash, korzen):
    n = normalizuj_eli(eli)
    if not n or commit_hash in ("", "nieznany"):
        return None
    nazwa = "DU_" + n[3:].replace("/", "_") + ".lean"
    if not (Path(korzen) / "PlLaw" / "Acts" / nazwa).is_file():
        return None
    sledzone = _sledzone_lean(str(korzen))
    if sledzone is not None and nazwa not in sledzone:
        return None  # plik nieskomitowany: link na GitHubie dalby 404
    return f"https://github.com/{REPO}/blob/{commit_hash}/PlLaw/Acts/{nazwa}"


# Etykieta `zrodlo` kazdego wniosku (kontrakt: docs/kontrakt-prawo.md):
#   dowod_lean  - jest twierdzenie Lean sprawdzone jadrem (faults_broken, dead_faults, dup_k);
#   mechaniczne - sprawdzone skryptem (parser, silnik kandydatow tools/kandydaci.py) bez twierdzenia Lean;
#   odczyt      - heurystyka albo model (nieuzywane przez biezace kategorie, zarezerwowane).
ZRODLO_RODZAJU = {
    "odeslanie_do_nieistniejacej_jednostki": "dowod_lean",
    "odeslanie_do_uchylonego": "dowod_lean",
    "id_zdublowany": "dowod_lean",  # tylko gdy generator wyemitowal dup_k (pole `twierdzenie` niepuste)
    "luka_numeracji": "dowod_lean",  # gaps_real w akcie
    "uznany_niezgodny": "mechaniczne",  # held_faults dowodzi tylko obecnosci adresu z listy; dopasowanie sentencji TK do adresu jest mechaniczne
    "odeslanie_do_niezgodnego": "mechaniczne",  # jw.
}


def zrodlo_wniosku(u, istnieje=None):
    """(zrodlo, nazwa twierdzenia Lean albo None). Nazwa z pola `twierdzenie` usterki (faults.json).
    `istnieje` (callable nazwa -> bool, patrz `twierdzenie_w_lean`): `dowod_lean` tylko dla twierdzenia, ktore faktycznie
    jest w pliku Lean; inaczej `mechaniczne` (kontrakt eksportu, Refs #65)."""
    z = ZRODLO_RODZAJU.get(u.get("rodzaj", ""), "mechaniczne")
    tw = u.get("twierdzenie") or None
    if z == "dowod_lean" and tw and (istnieje is None or istnieje(tw)):
        return z, tw
    return "mechaniczne", None


def twierdzenia_pliku(korzen, sciezka_wzgledna):
    """Nazwy twierdzen z jednego pliku .lean (pusty zbior, gdy brak pliku)."""
    try:
        tekst = (Path(korzen) / sciezka_wzgledna).read_text(encoding="utf-8")
    except OSError:
        return frozenset()
    return frozenset(re.findall(r"^theorem (\w+)", tekst, re.M))


def twierdzenie_w_lean(korzen=KORZEN):
    """Sprawdzarka `istnieje` dla `zrodlo_wniosku`: pelna nazwa `PlLaw.<Akty|ExtActs>.DU_R_P.<twierdzenie>` -> czy
    `theorem <twierdzenie>` jest w PlLaw/<Akty|ExtActs>/DU_R_P.lean. Wyniki per plik w pamieci."""
    pamiec = {}

    def istnieje(nazwa):
        czesci = nazwa.split(".")
        if len(czesci) < 3 or czesci[0] != "PlLaw":
            return False
        sciezka = "/".join(czesci[:-1]) + ".lean"
        if sciezka not in pamiec:
            pamiec[sciezka] = twierdzenia_pliku(korzen, sciezka)
        return czesci[-1] in pamiec[sciezka]
    return istnieje


def twierdzenia_normskc(korzen=KORZEN, plik="NormsKC.lean"):
    """Nazwy twierdzen z PlLaw/<plik> (pusty zbior, gdy brak pliku)."""
    try:
        tekst = (Path(korzen) / "PlLaw" / plik).read_text(encoding="utf-8")
    except OSError:
        return set()
    return set(re.findall(r"^theorem (\w+) ", tekst, re.M))


def id_sprzecznosci(c):
    surowe = "|".join(str(c.get(k, "")) for k in ("a", "b", "klasa", "czynnosc"))
    return hashlib.sha1(surowe.encode("utf-8")).hexdigest()[:12]


def zbuduj_sprzecznosci(kandydaci, twierdzenia=None, plik="NormsKC.lean", przestrzen="", eli=""):
    """(sprzecznosci, pozorne): klasa `pozorna_*` (wyjatek, lex specialis) to nie sprzecznosc.
    Numer twierdzenia k = pozycja kandydata od 1 (jak w gen_norms_lean); `twierdzenia` = nazwy z modulu `plik`;
    `przestrzen` (np. "PlLaw.UmowyKC") poprzedza nazwe w polu twierdzenieLean."""
    tw = twierdzenia_normskc(plik=plik) if twierdzenia is None else twierdzenia
    wynik, pozorne, widziane = [], [], set()
    for k, c in enumerate(kandydaci if isinstance(kandydaci, list) else [], 1):
        nazwa = f"konfliktPelny_{k}" if c.get("klasa") == "sprzecznosc" else f"pozorny_{k}"
        lean = (f"{przestrzen}.{nazwa}" if przestrzen else nazwa) if nazwa in tw else None
        rek = {"id": id_sprzecznosci(c), "a": c.get("a", ""), "b": c.get("b", ""), "klasa": c.get("klasa", ""),
               "rodzina": rodziny.rodzina(c.get("klasa", "")),
               "czynnosc": c.get("czynnosc", ""), "podmiot": c.get("podmiot", ""),
               "modalnosci": list(c.get("modalnosci") or []), "przepisy": list(c.get("przepisy") or []),
               "cytaty": list(c.get("cytaty") or []),
               "model_z3": {k: bool(v) for k, v in (c.get("model") or {}).items()},
               "eli": c.get("eli") or eli or ELI_KC,
               "zrodlo": "dowod_lean" if lean else "mechaniczne", "twierdzenieLean": lean}
        if rek["id"] not in widziane:
            widziane.add(rek["id"])
            (pozorne if rek["klasa"].startswith("pozorna_") else wynik).append(rek)
    return wynik, pozorne


def skroty_dla(tytul):
    t = (tytul or "").lower().strip().rstrip(".").strip()
    for fraza, sk in SKROTY:
        if t.endswith(" r. - " + fraza) and "o zmianie" not in t:
            return [sk]
    return []


def zbuduj_akty_nazwy(elis, tytuly_graf, dane_akty):
    wynik = []
    for eli in sorted(elis):
        tytul = dane_akty.get(eli) or tytuly_graf.get(eli) or eli
        wynik.append({"eli": eli, "tytul": tytul, "skroty": skroty_dla(tytul)})
    return wynik


def tytuly_z_data(katalog):
    wynik = {}
    for p in sorted(Path(katalog).glob("*/*.json")):
        try:
            d = json.loads(p.read_text(encoding="utf-8"))
        except (OSError, ValueError):
            continue
        if isinstance(d, dict) and d.get("title"):
            eli = normalizuj_eli(d.get("ELI") or f"DU/{p.parent.name}/{p.stem}")
            if eli:
                wynik[eli] = d["title"]
    return wynik


def adresy_isap(elis, katalog):
    """Link ISAP z metadanych: przed 2012 r. adres zawiera numer dziennika, ktorego z ELI nie da sie odtworzyc."""
    wynik = {}
    for eli in elis:
        meta = wczytaj(Path(katalog) / f"{eli.partition('/')[2]}.json", {})
        if meta.get("address"):
            wynik[eli] = ISAP + meta["address"]
    return wynik


def indeks_werdyktow(werdykty):
    wynik = {}
    for w in werdykty:
        eli = "DU/" + w.get("stem", "").replace("_", "/", 1)
        wynik.setdefault((eli, w.get("przepis", "")), []).append(w)
    return wynik


def wybierz_werdykt(lista, cytat):
    if not lista:
        return None
    for w in lista:
        if w.get("odeslanie") and w["odeslanie"] in cytat:
            return w
    return lista[0]


def zbuduj_wnioski(usterki, werdykty, commit_hash="", korzen=KORZEN, rejestr=None, watpliwe=None, liczniki=None, istnieje=None,
                   oceny=None, odrzucone=None):
    """(wnioski, usterki_zrodla): kategoria `zrodlo` to usterka parsowania, nie wniosek o prawie.
    `rejestr` (data/weryfikacja, tools/weryfikacja.py): wniosek `zrodlo=odczyt` bez wpisu `potwierdzona`
    nie trafia do listy glownej; wpis `watpliwa` laduje w `watpliwe` (jesli podane) z polem `uwaga_przesiewu`.
    `liczniki` (dict) dostaje odczyt_przed / odczyt_po. `istnieje`: patrz `zrodlo_wniosku`.
    `oceny` (lista z results/oceny_znalezisk.json, tools/oceny.py): werdykt i powod pojedynczej kontroli trafiaja do `werdykt` i `uwaga`;
    ocena "pozorne" albo "fałszywe" zdejmuje wniosek z listy glownej do `odrzucone`.
    Kategoria `regula` (#126): na liste tylko z ocena "trafne" (jako "prawo"); bez rozstrzygniecia nigdzie, sam licznik
    `liczniki["ukryte_bez_oceny"]`. Rodzaj `przeterminowany` nie jest wnioskiem: wygasle przepisy ida z wygasle.json."""
    rejestr = rejestr or {}
    pojedyncze = Rejestr(oceny or [])
    idx = indeks_werdyktow(werdykty)
    wynik, zrodlo, widziane = [], [], set()
    for u in usterki:
        w = wybierz_werdykt(idx.get((u.get("eli", ""), u.get("przepis", ""))), u.get("cytat", ""))
        rek = {
            "id": id_wniosku(u), "eli": u.get("eli", ""), "przepis": u.get("przepis", ""),
            "kategoria": u.get("kategoria", ""), "rodzaj": u.get("rodzaj", ""), "rodzina": rodziny.rodzina(u.get("rodzaj", "")),
            "werdykt": w.get("werdykt") if w else None, "typ": w.get("typ") if w else None,
            "twierdzenie": u.get("twierdzenie", ""), "cytat": czysc_cytat(u.get("cytat", ""), ucieta_lewo=False, ucieta_prawo=False),
            "przepisCzytelny": przepis_czytelny(u.get("przepis", "")),
            "link": u.get("link", ""), "uwaga": w.get("uwaga") if w else None,
            "plik_lean": url_lean(u.get("eli", ""), commit_hash, korzen),
        }
        rek["zrodlo"], rek["twierdzenieLean"] = zrodlo_wniosku(u, istnieje) if istnieje else zrodlo_wniosku(u)
        if u.get("dopasowanie"):
            rek["dopasowanie"] = u["dopasowanie"]  # sentencja TK -> adres: zrodlo=mechaniczne
        if rek["id"] in widziane:
            continue
        widziane.add(rek["id"])
        if rek["rodzaj"] == "przeterminowany" and rek["kategoria"] != "zrodlo":
            continue
        regula = rek["kategoria"] == "regula"
        if regula:
            o = pojedyncze.ocena(rek["id"])
            if not o or o["werdykt"] not in ODRZUCONE | {"trafne"}:
                if liczniki is not None:
                    liczniki["ukryte_bez_oceny"] = liczniki.get("ukryte_bez_oceny", 0) + 1
                continue
            rek["kategoria"] = "prawo"
        if rek["zrodlo"] == "odczyt":
            wpis = rejestr.get(rek["id"])
            if liczniki is not None:
                liczniki["odczyt_przed"] = liczniki.get("odczyt_przed", 0) + 1
            if not wpis or wpis["werdykt"] != "potwierdzona":
                if watpliwe is not None and wpis and wpis["werdykt"] == "watpliwa":
                    watpliwe.append({**rek, "uwaga_przesiewu": weryfikacja.uwaga_przesiewu(rek, rejestr)})
                continue
            if liczniki is not None:
                liczniki["odczyt_po"] = liczniki.get("odczyt_po", 0) + 1
        if rek["kategoria"] in ("prawo", "niepewne"):
            o = pojedyncze.ocena(rek["id"])
            if o:
                rek.update(werdykt=o["werdykt"], typ=None, uwaga=o["powod"])
                if o["werdykt"] in ODRZUCONE:
                    if odrzucone is not None:
                        odrzucone.append(rek)
                    continue
            wynik.append(rek)
        else:
            zrodlo.append(rek)
    return wynik, zrodlo


ISAP = "https://isap.sejm.gov.pl/isap.nsf/DocDetails.xsp?id="


def zbuduj_wygasle(rekordy, tytuly, linki):
    """Przepisy z miniona data (results/wygasle.json, tools/wygasle.py): tylko ocenione jako "trafne"."""
    wynik = []
    for r in rekordy if isinstance(rekordy, list) else []:
        if r.get("werdykt") != "trafne":
            continue
        eli, przepis = r.get("eli", ""), r.get("przepis", "")
        _, _, reszta = eli.partition("/")
        rok, _, poz = reszta.partition("/")
        link = linki.get(eli) or (f"{ISAP}WDU{rok}{int(poz):07d}" if rok.isdigit() and poz.isdigit() else "")
        wynik.append({"id": r.get("id", ""), "eli": eli, "tytul": tytuly.get(eli), "przepis": przepis,
                      "przepisCzytelny": przepis_czytelny(przepis),
                      "cytat": czysc_cytat(r.get("cytat", ""), ucieta_lewo=False, ucieta_prawo=False),
                      "dataKonca": r.get("data_konca"), "uwaga": r.get("powod"), "link": link})
    return wynik


def zbuduj_graf(graf, liczniki):
    wezly = [{"id": n["id"], "etykieta": n.get("etykieta") or n["id"], "wnioski": liczniki.get(n["id"], 0)}
             for n in graf.get("nodes", [])]
    kraw = [{"z": e["src"], "do": e["dst"], "rodzaj": e.get("typ", "")} for e in graf.get("edges", [])]
    return wezly, kraw


def commit(korzen):
    try:
        return subprocess.run(["git", "-C", str(korzen), "rev-parse", "HEAD"], capture_output=True,
                              text=True, check=True).stdout.strip() or "nieznany"
    except Exception:
        return "nieznany"


def ustawy_w_mocy(wejscie):
    """Zbior ELI ustaw w mocy z results/eli_w_mocy.json (zakres bramki danych); None, gdy pliku nie ma."""
    d = wczytaj(Path(wejscie) / "eli_w_mocy.json", None)
    if not isinstance(d, dict) or not d.get("items"):
        return None
    return {e for e in (normalizuj_eli(x.get("ELI")) for x in d["items"]) if e}


def zbadane_ustawy(ustawy, korzen):
    """Ile ustaw w mocy automat faktycznie przeczytal: liczy sie tylko ustawa z modulem w PlLaw/Acts."""
    moduly = {p.stem for p in (Path(korzen) / "PlLaw" / "Acts").glob("DU_*.lean")}
    return sum(1 for e in ustawy if e.replace("/", "_") in moduly)


def zapisz(sciezka, obj):
    Path(sciezka).write_text(json.dumps(obj, ensure_ascii=False, indent=1) + "\n", encoding="utf-8")


def eksportuj(wejscie, wyjscie, korzen=KORZEN, dane_akty=None, rejestr=None):
    wejscie, wyjscie = Path(wejscie), Path(wyjscie)
    wyjscie.mkdir(parents=True, exist_ok=True)
    hash_commit = commit(korzen)
    if rejestr is None:  # rejestr drugiego czytania: data/weryfikacja/*.jsonl w korzeniu repo
        rejestr = weryfikacja.wczytaj_rejestr(Path(korzen) / "data" / "weryfikacja")
    watpliwe, liczniki, odrzucone = [], {}, []
    usterki = wczytaj(wejscie / "faults.json", [])
    wnioski, usterki_zrodla = zbuduj_wnioski(usterki, wczytaj(wejscie / "werdykty_usterek.json", []),
                             hash_commit, korzen, rejestr, watpliwe, liczniki,
                             istnieje=twierdzenie_w_lean(korzen), oceny=wczytaj(wejscie / "oceny_znalezisk.json", []),
                             odrzucone=odrzucone)
    sprzecznosci, pozorne = zbuduj_sprzecznosci(wczytaj(wejscie / "norm_candidates.json", []))
    # modul umow (Ksiega trzecia KC): kandydaci z results/z3, twierdzenia w PlLaw/NormsKCUmowy.lean
    sprz_u, poz_u = zbuduj_sprzecznosci(wczytaj(wejscie / "z3" / "kc_ksiega3_umowy.json", []),
                                        plik="NormsKCUmowy.lean", przestrzen="PlLaw.UmowyKC")
    sprzecznosci, pozorne = sprzecznosci + sprz_u, pozorne + poz_u
    # piloty poza KC (Refs #41): KP, KPA, KK; kandydaci z results/z3, twierdzenia w PlLaw/Norms<KOD>.lean (zrodlo=dowod_lean)
    for k in normy_kodeksy.KODEKSY:
        sp_k, po_k = zbuduj_sprzecznosci(wczytaj(wejscie / "z3" / normy_kodeksy.modul(k["modul"]).PLIK, []),
                                         plik=Path(k["lean"]).name, przestrzen=k["przestrzen"], eli=k["eli"])
        sprzecznosci, pozorne = sprzecznosci + sp_k, pozorne + po_k
    graf = wczytaj(wejscie / "graph.json", {})
    po_akcie = {}
    for w in wnioski:
        po_akcie.setdefault(w["eli"], []).append(w)
    wezly, kraw = zbuduj_graf(graf, {eli: len(v) for eli, v in po_akcie.items()})
    tytuly = {}
    for n in graf.get("nodes", []):
        if n.get("typ") == "akt" and n.get("etykieta") and n["etykieta"] != n["id"]:
            tytuly[n["id"]] = n["etykieta"]
    elis = sorted(set(po_akcie) | {n["id"] for n in graf.get("nodes", []) if n.get("typ") == "akt"})
    elis = [e for e in elis if e in po_akcie]  # indeks i pliki: tylko akty z wnioskami
    for eli in elis:
        zapisz(wyjscie / f"akt_{eli.replace('/', '_')}.json",
               {"wersja": WERSJA, "eli": eli, "tytul": tytuly.get(eli), "wnioski": po_akcie[eli]})
    dane_wygasle = wczytaj(wejscie / "wygasle.json", [])
    wygasle = zbuduj_wygasle(dane_wygasle, {**(dane_akty or tytuly_z_data(wejscie.parent / "data" / "acts")), **tytuly},
                             {**adresy_isap({w["eli"] for w in dane_wygasle}, wejscie.parent / "data" / "acts"),
                              **{u.get("eli"): u.get("link") for u in usterki if u.get("link")}})
    zapisz(wyjscie / "wygasle.json", {"wersja": WERSJA, "wygasle": wygasle})
    ustawy = ustawy_w_mocy(wejscie)  # None = brak wykazu: pola `zbadaneUstawy` i `ustawa` pomijamy, nie zgadujemy
    skala = {} if ustawy is None else {"zbadaneUstawy": zbadane_ustawy(ustawy, korzen)}
    czy_ustawa = lambda e: {} if ustawy is None else {"ustawa": e in ustawy}
    wg = lambda k: {x: sum(1 for w in wnioski if w[k] == x) for x in sorted({w[k] for w in wnioski})}
    zapisz(wyjscie / "indeks.json", {
        "wersja": WERSJA, "wygenerowano": datetime.now(timezone.utc).isoformat(timespec="seconds"),
        "zrodlo": {"repo": REPO, "commit": hash_commit},
        "statystyki": {"akty": len(elis), "wnioski": len(wnioski),
                       "wg_kategorii": wg("kategoria"), "wg_rodzaju": wg("rodzaj"),
                       "sprzecznosci": len(sprzecznosci), "pozorne": len(pozorne),
                       "usterkiZrodla": len(usterki_zrodla),
                       "odczytPrzedFiltrem": liczniki.get("odczyt_przed", 0), "odczytPoFiltrze": liczniki.get("odczyt_po", 0),
                       "odczytWatpliwe": len(watpliwe), "odrzucone": len(odrzucone),
                       "ukryteBezOceny": liczniki.get("ukryte_bez_oceny", 0), "wygasle": len(wygasle),
                       "ocenioneTrafne": sum(w["werdykt"] == "trafne" for w in wnioski), **skala},
        "akty": [{"eli": e, "tytul": tytuly.get(e), "wnioski": len(po_akcie[e]), **czy_ustawa(e)} for e in elis]})
    zapisz(wyjscie / "wnioski.json", {"wersja": WERSJA, "wnioski": wnioski, "usterkiZrodla": usterki_zrodla,
                                  "watpliweOdczyty": watpliwe, "odrzucone": odrzucone})
    zapisz(wyjscie / "sprzecznosci.json", {"wersja": WERSJA, "sprzecznosci": sprzecznosci, "pozorne": pozorne})
    tytuly_graf = {n["id"]: n["etykieta"] for n in graf.get("nodes", [])
                   if n.get("typ") == "akt" and n.get("etykieta") and n["etykieta"] != n["id"]}
    if dane_akty is None:
        dane_akty = tytuly_z_data(wejscie.parent / "data" / "acts")
    nazwane = set(elis) | {s["eli"] for s in sprzecznosci + pozorne} | set(tytuly_graf)
    zapisz(wyjscie / "akty_nazwy.json", zbuduj_akty_nazwy(nazwane, tytuly_graf, dane_akty))
    zapisz(wyjscie / "graf.json", {"wersja": WERSJA, "wezly": wezly, "krawedzie": kraw})
    return len(elis), len(wnioski), len(wezly), len(kraw)


def main():
    p = argparse.ArgumentParser(description=__doc__.split("\n")[0])
    p.add_argument("--wejscie", default="results")
    p.add_argument("--wyjscie", default="dist/prawo")
    a = p.parse_args()
    akty, wn, wz, kr = eksportuj(a.wejscie, a.wyjscie)
    print(f"akty={akty} wnioski={wn} wezly={wz} krawedzie={kr}")


if __name__ == "__main__":
    main()
