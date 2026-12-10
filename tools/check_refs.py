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

KLUCZ = {"art": "arti", "ust": "para", "pkt": "pint", "lit": "lett"}


def adres(jid: str) -> tuple:
    """id HTML -> krotka (art, ust, pkt, lit) z numerami; ust i § oba jako 'para'."""
    czesci = dict(re.findall(r"(arti|para|pint|lett)_([^-]+)", jid))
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
    print(f"odeslan wewn.: {len(w['odeslania'])}, do nieistniejacych: {len(usterki)}")
    for u in usterki[:15]:
        print(" ", u["z"].split("-")[-1] if False else u["z"][-40:], "->", u["tekst"])
    print(collections.Counter(u["tekst"].split()[0] for u in usterki))
    json.dump(usterki, open(sys.argv[1] + ".usterki.json", "w", encoding="utf-8"), ensure_ascii=False, indent=1)


if __name__ == "__main__":
    main()
