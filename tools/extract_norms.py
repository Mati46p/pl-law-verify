"""Szkic i zlozenie norm KC art. 535-602 (pilot typowanych norm, Refs #11).

Uzycie: python tools/extract_norms.py [--html samples/2024_1061.html]
Wyjscie:
  data/norms/szkic_kc_535_602.json  - jednostki z parsera: {"przepis", "cytat"} (bez typowania)
  data/norms/kc_535_602.json        - normy otypowane recznie (tools/typowanie_kc.py), z weryfikacja cytatow
  data/norms/slownik.json           - {"czynnosci": {id: opis}, "warunki": {id: opis}}
Typowanie jest praca reczna/modelowa; skrypt tylko sprawdza, ze kazdy cytat jest dosłownym fragmentem
jednostki wskazanej przez `przepis`, i nadaje identyfikatory.
"""
import argparse
import json
import os
import re
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, KAT)
import parse_act  # noqa: E402
import typowanie_kc  # noqa: E402

KORZEN = os.path.dirname(KAT)
OD, DO = 535, 602
ETYKIETA = re.compile(r"^(?:Art\.\s*\S+?\.\s*|§\s*(?:\d+[a-z]*\.\s*)?|\d+\)\s*|[a-z]\)\s*)")


def _bez_sufiksu_dubla(jid: str) -> str:
    # parse_act dubluje id ze zrodla sufiksem "~k" (#74/#77); adres przepisu go nie zna (dubel = wada ISAP, ten sam przepis)
    return re.sub(r"~\d+", "", jid)


def numer_art(jid: str) -> str | None:
    jid = _bez_sufiksu_dubla(jid)
    # numer z literami ("41a", "43ba") i indeksem gornym ("151^9a"), jak w KPA i KP (Refs #41)
    if re.search(r"(?:^|-)zal_", jid):
        return None  # zalacznik ma wlasna numeracje, nie myli sie z artykulem tresci
    m = re.search(r"arti_(\d+[a-z]*)(?:_(\d+[a-z]*))?(?=-|$)", jid)
    if not m:
        return None
    return m.group(1) + (f"^{m.group(2)}" if m.group(2) else "")


def przepis_jednostki(jid: str) -> str | None:
    jid = _bez_sufiksu_dubla(jid)
    art = numer_art(jid)
    if art is None:
        return None
    s = f"art. {art}"
    m = re.search(r"para_(\d*[a-z]*)(?:_(\d+[a-z]*))?(?=-|$)", jid)
    if m:
        s += f" § {(m.group(1) or '1') + ('^' + m.group(2) if m.group(2) else '')}"
    m = re.search(r"pint_(\d+[a-z]*)(?:_(\d+[a-z]*))?(?=-|$)", jid)
    if m:
        s += f" pkt {m.group(1) + ('^' + m.group(2) if m.group(2) else '')}"
    m = re.search(r"lett_([a-z]+)", jid)
    if m:
        s += f" lit. {m.group(1)}"
    return s


def jednostki_zakresu(html: str, od: int = OD, do: int = DO) -> dict[str, str]:
    """przepis -> tekst jednostki (z etykieta), dla art. od-do z indeksami gornymi."""
    wynik = {}
    for j in parse_act.parsuj(html)["jednostki"]:
        if j["rodzaj"] not in ("art", "ust", "pkt", "lit"):
            continue
        art = numer_art(j["id"])
        if art is None or not od <= int(re.match(r"\d+", art).group()) <= do:
            continue
        wynik[przepis_jednostki(j["id"])] = j["tekst"]
    return wynik


def tresc(tekst: str) -> str:
    return ETYKIETA.sub("", tekst).strip()


def szkic(jed: dict[str, str]) -> list[dict]:
    out = []
    for p, t in jed.items():
        c = tresc(t)
        if c and c not in ("(uchylony)", "(uchylona)", "(uchylone)"):
            out.append({"przepis": p, "cytat": c})
    return out


# Kodeksy sprzed poprawki (Refs #57): kolejne normy tego samego przepisu dostaja sufiks literowy (…p8b), co moze kolidowac
# z punktem 8b. Ich id sa juz wszedzie (Lean, wyniki), wiec zostaja; nowe kody uzywaja jednoznacznego „~N".
PREFIKSY_SUFIKS_LITEROWY = frozenset({"kc", "kp", "kpa", "kk", "ord", "prd"})


def id_normy(przepis: str, nr: int, prefiks: str = "kc") -> str:
    m = re.match(r"art\. (\S+?)(?: § (\S+?))?(?: pkt (\S+?))?(?: lit\. ([a-z]+))?$", przepis)
    art, par, pkt, lit = m.group(1).replace("^", "_"), m.group(2), m.group(3), m.group(4)
    par = par.replace("^", "_") if par else par
    pkt = pkt.replace("^", "_") if pkt else pkt
    s = f"{prefiks}-{art}-{par or ''}{'p' + pkt if pkt else ''}{'l' + lit if lit else ''}".rstrip("-")
    if not par and not pkt:
        s += "-0"
    if nr == 1:
        return s
    return s + (chr(ord("a") + nr - 1) if prefiks in PREFIKSY_SUFIKS_LITEROWY else f"~{nr}")


def teksty_artykulow(html: str) -> dict[str, str]:
    """"art. N" (z indeksem gornym) -> caly tekst artykulu (wszystkie jednostki, znormalizowane spacje)."""
    wynik: dict[str, list[str]] = {}
    for p, t in jednostki_zakresu(html, 0, 10**6).items():
        wynik.setdefault(p.split(" §")[0].split(" pkt")[0].split(" lit.")[0], []).append(re.sub(r"\s+", " ", t))
    return {k: " ".join(v) for k, v in wynik.items()}


def zloz(jed: dict[str, str], typowanie=typowanie_kc) -> tuple[list[dict], dict]:
    licznik: dict[str, int] = {}
    ids: dict[str, str] = {}      # klucz "przepis#n" -> id
    wiersze = []
    for w in typowanie.NORMY:
        p = w["przepis"]
        if p not in jed:
            raise ValueError(f"brak jednostki: {p}")
        norm = re.sub(r"\s+", " ", jed[p])
        if re.sub(r"\s+", " ", w["cytat"]) not in norm:
            raise ValueError(f"cytat nie jest fragmentem {p}: {w['cytat'][:60]}")
        licznik[p] = licznik.get(p, 0) + 1
        nid = id_normy(p, licznik[p], getattr(typowanie, "PREFIKS", "kc"))
        ids[f"{p}#{licznik[p]}"] = nid
        wiersze.append((nid, w))
    normy = []
    for nid, w in wiersze:
        wyj = []
        for ref in w["wyj"]:
            klucz = ref if "#" in ref else ref + "#1"
            if klucz not in ids:
                raise ValueError(f"wyjatek od nieznanej normy: {ref} (w {nid})")
            wyj.append(ids[klucz])
        szcz = []
        for ref in w.get("szcz", []):
            klucz = ref if "#" in ref else ref + "#1"
            if klucz not in ids:
                raise ValueError(f"lex specialis wobec nieznanej normy: {ref} (w {nid})")
            szcz.append(ids[klucz])
        normy.append({"id": nid, "przepis": w["przepis"], "cytat": w["cytat"], "podmiot": w["podmiot"],
                      "modalnosc": w["modalnosc"], "czynnosc": w["czynnosc"], "warunki": w["warunki"],
                      "wyjatki_od": wyj, "szczegolna_wobec": szcz, "pewnosc": w["pewnosc"], "uwagi": w["uwagi"]})
    if len({n["id"] for n in normy}) != len(normy):
        raise ValueError("zduplikowane id norm")
    czyn = {n["czynnosc"] for n in normy}
    war = set()
    for n in normy:
        for x in n["warunki"]:
            war.add(x[5:] if x.startswith("brak_") else x)
    opisy = {x: typowanie.OPISY_CZYNNOSCI.get(x, x.replace("_", " ")) for x in sorted(czyn)}
    opisy_w = {x: typowanie.OPISY.get(x, x.replace("_", " ")) for x in sorted(war)}
    slownik = {"_konwencja": "warunek `brak_X` oznacza negacje faktu `X`; opis rowny identyfikatorowi (bez podkreslen) = opis domyslny",
               "czynnosci": opisy, "warunki": opisy_w}
    return normy, slownik


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("--html", default=os.path.join(KORZEN, "samples", "2024_1061.html"))
    ap.add_argument("--modul", default="typowanie_kc", help="modul typowania w tools/ (domyslnie pilot art. 535-602)")
    a = ap.parse_args()
    typowanie = typowanie_kc if a.modul == "typowanie_kc" else __import__(a.modul)
    katalog = os.path.join(KORZEN, "data", "norms")
    os.makedirs(katalog, exist_ok=True)
    if a.modul == "typowanie_kc":
        jed = jednostki_zakresu(a.html)
        normy, slownik = zloz(jed)
        for nazwa, dane in (("szkic_kc_535_602.json", szkic(jed)), ("kc_535_602.json", normy), ("slownik.json", slownik)):
            with open(os.path.join(katalog, nazwa), "w", encoding="utf-8") as f:
                json.dump(dane, f, ensure_ascii=False, indent=1)
                f.write("\n")
        print(f"jednostki w szkicu: {len(szkic(jed))}, normy: {len(normy)}")
        return
    # modul moze wskazac wlasny tekst zrodlowy (migawka TJ innego kodeksu, tools/migawka_tj.py)
    html = os.path.join(KORZEN, *getattr(typowanie, "HTML", "").split("/")) if getattr(typowanie, "HTML", "") else a.html
    jed = jednostki_zakresu(html, 0, 10**6)
    normy, slownik = zloz(jed, typowanie)
    katalog = os.path.join(KORZEN, *getattr(typowanie, "KATALOG", "data/norms").split("/"))
    os.makedirs(katalog, exist_ok=True)
    with open(os.path.join(katalog, typowanie.PLIK), "w", encoding="utf-8") as f:
        json.dump(normy, f, ensure_ascii=False, indent=1)
        f.write("\n")
    with open(os.path.join(katalog, typowanie.PLIK.replace(".json", "_slownik.json")), "w", encoding="utf-8") as f:
        json.dump(slownik, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"{typowanie.PLIK}: normy: {len(normy)}")


if __name__ == "__main__":
    main()
