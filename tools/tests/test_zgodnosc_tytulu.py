"""Cudza tresc pod tytulem ustawy (Refs #105): DU/1990/171 mial tresc ustawy o Policji."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import tekst_aktualny as T  # noqa: E402
import zgodnosc_tytulu as Z  # noqa: E402

TYTUL = "Ustawa z dnia 11 kwietnia 1990 r. zmieniająca ustawę o zmianie Konstytucji Rzeczypospolitej Polskiej"


def test_tytul_dopisany_przez_zbior_nie_dowodzi_tresci():
    t = f"# {TYTUL}\nDz.U. 1990 Nr 30 poz. 179 USTAWA z dnia 6 kwietnia 1990 r. o Policji\n### Art. 1. Tworzy się Policję"
    assert not Z.ma_tytul(t, TYTUL) and Z.obcy_naglowek(t, TYTUL) == "6 kwietnia 1990"


def test_wlasna_tresc():
    t = f"USTAWA z dnia 11 kwietnia 1990 r. {TYTUL[33:]}\nArt. 1. W ustawie"
    assert Z.ma_tytul(t, TYTUL) and Z.obcy_naglowek(t, TYTUL) is None


def test_wspolne_slowa():
    a = " ".join(f"slowo{chr(97 + i % 26)}{chr(97 + i // 26)}" for i in range(60))
    assert Z.wspolne(a, a) == 1.0 and Z.wspolne(a, a.replace("slowo", "wyraz")) == 0.0 and Z.wspolne("krotki tekst", a) is None


def test_zla_pozycja_dostaje_tekst_z_eli(tmp_path):
    zr = {"html_tj": set(), "lawcodex_meta": {"DU/1990/171": {"plik": "x.md", "retrieved": "2026-10-11"}}, "lawcodex_kat": tmp_path,
          "lexifina_meta": {}, "html_kat": tmp_path, "html": {"1990_171"}}
    (tmp_path / "1990_171.html").write_text("<p>Art. 1. Właściwa treść</p>", encoding="utf-8")
    k = T.kandydaci("DU/1990/171", None, {"DU/1990/171": "1990-04-19"}, zr, None)
    assert [x["zrodlo"] for x in k] == ["html"] and "Właściwa treść" in k[0]["wczytaj"]()


def test_bez_nakladania_wygrywa_tekst_urzedowy():
    def k(z, d):
        return {"zrodlo": z, "data_wersji": d, "baza": "DU/2000/1", "wczytaj": lambda: z}
    kand, pr = [k("html", "2000-01-01"), k("lawcodex", "2026-10-11")], ("html_tj", "lawcodex", "lexifina", "ocr_uklad", "html")
    d = {"baza": "DU/2000/1", "dowod": "brak_nowel", "naglowek_u_zgodny": False, "nowele": {}, "do_nalozenia": []}
    ogl = {"DU/2000/1": "2000-01-01"}
    assert T.zastosuj_dowod({}, d, kand, ogl, pr, None)[1]["zrodlo"] == "html"
    d = {**d, "dowod": None, "nowele": {"DU/2001/1": None}, "do_nalozenia": ["DU/2001/1"]}
    assert T.zastosuj_dowod({}, d, kand, ogl, pr, None)[1]["zrodlo"] == "lawcodex"
