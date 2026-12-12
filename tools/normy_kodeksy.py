"""Rejestr pilotow norm poza KC art. 535-602 (Refs #41, #55): kodeks pracy, KPA, kodeks karny, Ordynacja podatkowa, Prawo o ruchu drogowym.

Kazdy wpis wskazuje modul pierwszego typowania (`tools/typowanie_<kod>.py`) i drugiego, niezaleznego
(`tools/typowanie_<kod>_druga.py`, tylko wylosowane przepisy). Tekst zrodlowy to migawka TJ z `samples/`
(`tools/migawka_tj.py`); `PLIK`, `HTML`, `PREFIKS` bierzemy z modulu pierwszego typowania.
Z tego rejestru korzystaja: extract_norms (skladanie), waliduj_normy (cytaty, druga lektura),
gen_norms_lean (moduly Lean), export_prawo (ELI aktu).
"""
import importlib

KODEKSY = [
    {"kod": "kp", "nazwa": "Kodeks pracy, czas pracy (art. 128-151^18)", "eli": "DU/1974/141", "modul": "typowanie_kp",
     "druga": "typowanie_kp_druga", "przestrzen": "PlLaw.KP", "lean": "PlLaw/NormsKP.lean"},
    {"kod": "kpa", "nazwa": "KPA, doreczenia, wezwania, terminy (art. 39-66)", "eli": "DU/1960/168", "modul": "typowanie_kpa",
     "druga": "typowanie_kpa_druga", "przestrzen": "PlLaw.KPA", "lean": "PlLaw/NormsKPA.lean"},
    {"kod": "kk", "nazwa": "Kodeks karny, zasady odpowiedzialnosci i kary (art. 1-44)", "eli": "DU/1997/553", "modul": "typowanie_kk",
     "druga": "typowanie_kk_druga", "przestrzen": "PlLaw.KK", "lean": "PlLaw/NormsKK.lean"},
    {"kod": "ord", "nazwa": "Ordynacja podatkowa, wygasniecie zobowiazan, ulgi, przedawnienie, nadplata (art. 66-72)", "eli": "DU/1997/926",
     "modul": "typowanie_ord", "druga": "typowanie_ord_druga", "przestrzen": "PlLaw.ORD", "lean": "PlLaw/NormsORD.lean"},
    {"kod": "prd", "nazwa": "Prawo o ruchu drogowym, zasady ruchu (art. 19-30)", "eli": "DU/1997/602", "modul": "typowanie_prd",
     "druga": "typowanie_prd_druga", "przestrzen": "PlLaw.PRD", "lean": "PlLaw/NormsPRD.lean"},
    {"kod": "pit", "nazwa": "PIT, obowiazki platnikow (art. 41-42g)", "eli": "DU/1991/350", "modul": "typowanie_pit",
     "druga": "typowanie_pit_druga", "przestrzen": "PlLaw.PIT", "lean": "PlLaw/NormsPIT.lean"},
    {"kod": "cit", "nazwa": "Ustawa o CIT, koszty uzyskania przychodow, art. 16 ust. 1 i wybrane ust. 3-5, art. 16c", "eli": "DU/1992/86",
     "modul": "typowanie_cit", "druga": "typowanie_cit_druga", "przestrzen": "PlLaw.CIT", "lean": "PlLaw/NormsCIT.lean"},
    {"kod": "kpc", "nazwa": "KPC, postepowanie zabezpieczajace (art. 730-752^6)", "eli": "DU/1964/296", "modul": "typowanie_kpc",
     "druga": "typowanie_kpc_druga", "przestrzen": "PlLaw.KPC", "lean": "PlLaw/NormsKPC.lean"},
]
SEED = 20261211
N_PROBKA = 40
KATALOG_DRUGA = "data/norms_druga"


def modul(nazwa: str):
    return importlib.import_module(nazwa)


def modul_druga(k: dict):
    """Modul drugiego czytania kodeksu albo None, gdy jeszcze nie powstal (nowy kodeks przed druga lektura)."""
    try:
        return importlib.import_module(k["druga"])
    except ModuleNotFoundError as e:
        if e.name != k["druga"]:
            raise
        return None


def plik_do_html() -> dict[str, str]:
    """{nazwa pliku norm: sciezka migawki TJ (wzgledem korzenia repo)}; dla pilotow poza KC."""
    return {modul(k["modul"]).PLIK: modul(k["modul"]).HTML for k in KODEKSY}
