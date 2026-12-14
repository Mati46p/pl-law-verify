"""Sprawdza odeslania wewnetrzne aktu: czy wskazany art./ust./pkt/lit. istnieje.

Uzycie: python tools/check_refs.py samples/2024_1061.html
To prototyp warstwy 3 przed przeniesieniem twierdzen do Lean.
"""
import collections
import json
import re
import sys

sys.path.insert(0, __file__.rsplit("\\", 1)[0].rsplit("/", 1)[0])
from parse_act import parsuj  # noqa: E402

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
    usterki += niejedn
    json.dump(usterki, open(sys.argv[1] + ".usterki.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
