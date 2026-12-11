"""Reczne typowanie norm: Kodeks postepowania administracyjnego, doreczenia, wezwania, terminy (art. 39-66), tekst jednolity DU/2025/1691.
PIERWSZE typowanie (Refs #41), format jak tools/typowanie_kc.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kpa_doreczenia_terminy.json"
HTML = "samples/kpa_tj_art39-66.html"
PREFIKS = "kpa"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
ORG, STR, PE, PO = "organ", "strona", "inny:pelnomocnik", "inny:poczta_lub_operator"
OG = "inny:ogol_adresatow"

# --- normy ---
