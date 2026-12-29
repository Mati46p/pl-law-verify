"""Jedna taksonomia wad: typ usterki -> rodzina (wzor: 5 rodzin wad z lean-us-law) (Refs #53).

Rodziny: odeslanie, numeracja, brzmienie, logika, nieaktualne.
Nieznany typ rzuca KeyError: nowy typ usterki musi dostac rodzine tutaj, zamiast przejsc po cichu.
"""
RODZINY = ("odeslanie", "numeracja", "brzmienie", "logika", "nieaktualne")

# typ (pole `rodzaj` faults.json, klasa kandydata Z3, typ grafu) -> rodzina
TYP_RODZINA = {
    # faults.json (build_all.py, parse_act.py)
    "odeslanie_do_nieistniejacej_jednostki": "odeslanie",
    "odeslanie_do_uchylonego": "nieaktualne",
    "id_zdublowany": "numeracja",
    "art_bez_numeru": "numeracja",
    "luka_numeracji": "numeracja",  # art. n i n+2 sa, n+1 brak (dowod: gaps_real w Lean)
    # artykul jest w innym urzedowym tekscie tego aktu: zgubil go odczyt (cel_w_zrodle.py), wiec wada zrodla (#123)
    "artykul_zgubiony_w_odczycie": "numeracja",
    # jednostka bez id w HTML to dziura w numeracji, nie blad tresci.
    "jednostka_bez_id": "numeracja",
    # Watpliwe: akt bez tekstu (skan PDF, brak jednostek) to brak/uszkodzenie tekstu zrodlowego,
    # nie numeracja ani odeslanie, wiec `brzmienie` (blad tekstu).
    "brak_tekstu": "brzmienie",
    "akt_bez_jednostek": "brzmienie",  # dawna nazwa brak_tekstu (spotykana w fixturach)
    # ext_faults.json: typ = "ext_" + status celu (gen_ext_lean.py)
    "ext_nie_istnieje": "odeslanie",
    "ext_brak_w_danych": "odeslanie",  # cel spoza zbioru danych: odeslanie, ktorego nie da sie rozwiazac
    "ext_uchylony": "nieaktualne",
    # wyroki TK (gen_lean.py, held_faults): przepis uznany za niezgodny z Konstytucja nadal stoi w tekscie
    "uznany_niezgodny": "nieaktualne",
    "odeslanie_do_niezgodnego": "nieaktualne",
    # wyrok TK "w zakresie": przepis niezgodny tylko w czesci; mechaniczne, bez dowodu Lean
    "niezgodny_w_zakresie": "nieaktualne",
    "przeterminowany": "nieaktualne",  # data końcowa przepisu minęła, a przepis stoi w tekście
    # kandydaci Z3 (z3_check.py, pole `klasa`): wszystkie to wnioski o normach
    "sprzecznosc": "logika",
    "prawdziwa": "logika",  # prawdziwa sprzecznosc (decyzja koordynatora)
    "pozorna_lex_specialis": "logika",
    "pozorna_wyjatek": "logika",
    # Watpliwe: cykle w grafie odeslan/zmian to wlasnosc logiczna grafu (petla w zaleznosciach),
    # nie blad numeru ani tresci, wiec `logika`.
    "cykl_odeslan": "logika",
    "cykl_zmian": "logika",
}


def rodzina(typ):
    """Rodzina wady dla typu usterki; nieznany typ = KeyError."""
    try:
        return TYP_RODZINA[typ]
    except KeyError:
        raise KeyError(f"nieznany typ usterki {typ!r}: dopisz go do tools/rodziny.py") from None


def rodzina_ext(status):
    """Rodzina usterki odeslania zewnetrznego wg statusu celu (ext_faults.json)."""
    return rodzina("ext_" + status)
