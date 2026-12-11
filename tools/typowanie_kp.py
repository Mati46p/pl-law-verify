"""Reczne typowanie norm: Kodeks pracy, dzial szosty "Czas pracy" (art. 128-151^18), tekst jednolity DU/2026/1245.
PIERWSZE typowanie (Refs #41), format jak tools/typowanie_kc.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kp_czas_pracy.json"
HTML = "samples/kp_tj_art128-151.html"
PREFIKS = "kp"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
PD, PR, ST, SA = "pracodawca", "pracownik", "strony", "sąd"
ZW = "inny:zakladowa_organizacja_zwiazkowa"

# --- normy ---
