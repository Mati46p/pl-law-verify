import json
import pathlib
import sys
import tempfile

import pytest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import export_dowody  # noqa: E402
import rodziny  # noqa: E402


def test_kazdy_typ_ma_rodzine_z_listy():
    assert rodziny.TYP_RODZINA
    for typ in rodziny.TYP_RODZINA:
        assert rodziny.rodzina(typ) in rodziny.RODZINY


def test_wszystkie_rodziny_uzyte():
    assert set(rodziny.TYP_RODZINA.values()) == set(rodziny.RODZINY)


def test_nieznany_typ_rzuca():
    with pytest.raises(KeyError):
        rodziny.rodzina("wymyslony_typ")
    with pytest.raises(KeyError):
        rodziny.rodzina_ext("cos_nowego")


def test_status_ext_i_rodzaje_w_kodzie_maja_rodzine():
    import ext_refs
    for s in (ext_refs.UCHYLONY, ext_refs.BRAK, ext_refs.NIE_ISTNIEJE):
        rodziny.rodzina_ext(s)
    for r in ("odeslanie_do_nieistniejacej_jednostki", "odeslanie_do_uchylonego", "id_zdublowany",
              "art_bez_numeru", "brak_tekstu", "jednostka_bez_id", "sprzecznosc", "pozorna_wyjatek",
              "pozorna_lex_specialis"):
        rodziny.rodzina(r)


def test_faults_csv_i_sqlite_maja_kolumne():
    import sqlite3
    rek = [{"eli": "DU/1/1", "rodzaj": "id_zdublowany", "rodzina": rodziny.rodzina("id_zdublowany")}]
    d = tempfile.mkdtemp()
    _, db, _, _ = export_dowody.zapisz_faults(rek, d)
    con = sqlite3.connect(db)
    try:
        assert con.execute("SELECT rodzina FROM faults").fetchone()[0] == "numeracja"
    finally:
        con.close()
