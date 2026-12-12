"""Testy benchmarku sprzecznosci (Refs #61)."""
import os
import sys

sys.path.insert(0, os.path.dirname(os.path.dirname(os.path.abspath(__file__))))
import benchmark_sprzecznosci as bm  # noqa: E402


def test_co_najmniej_50_i_determinizm():
    a, b = bm.generuj(2026), bm.generuj(2026)
    assert len(a) >= 50
    assert a == b
    assert len({w["id"] for w in a}) == len(a)


def test_klucz_i_warianty():
    wst = bm.generuj(2026)
    assert {w["trudnosc"] for w in wst} == {"latwy", "trudny"}
    dane = bm.wczytaj()
    for w in wst:
        assert w["oczekiwane"]
        if "wstrzykniete" in w:
            z = next(n for n in dane[w["plik"]] if n["id"] == w["zrodlo"])
            assert w["wstrzykniete"]["modalnosc"] != z["modalnosc"]


def test_latwe_odwrocenie_wykrywane():
    wst = [w for w in bm.generuj(2026) if w["wariant"] == "latwy_odwrocenie"]
    assert bm.ocen(wst)["ogolem"]["recall"] >= 0.8


def test_trudne_nie_lepsze_od_latwych():
    wynik = bm.ocen(bm.generuj(2026))
    assert wynik["trudne"]["recall"] <= wynik["latwe"]["recall"]


def test_klucz_usunietego_wyjatku_jest_prawdziwy():
    """Po usunieciu wyjatku (spoza pary) albo zdjeciu `wyjatki_od` z normy pary silnik widzi sprzecznosc."""
    wst = [w for w in bm.generuj(2026) if w["wariant"] == "latwy_usuniety_wyjatek"]
    assert len(wst) >= 10
    assert bm.ocen(wst)["ogolem"]["recall"] == 1.0
    for w in wst:
        assert not set(w["usuniete"]) & set(w["zrodlo"])   # nigdy nie usuwamy normy z pary


def test_podzial_trening_test_bez_przecieku():
    wst = bm.generuj(2026)
    assert {w["podzial"] for w in wst} == {"trening", "test"}
    zr = lambda p: {i for w in wst if w["podzial"] == p for i in ([w["zrodlo"]] if isinstance(w["zrodlo"], str) else w["zrodlo"])}
    assert not zr("trening") & zr("test")
    syn = bm.podzial_synonimow(2026)
    for i in (0, 1):
        assert not set(syn["trening"][i]) & set(syn["test"][i])
    assert len(syn["trening"][0]) + len(syn["test"][0]) == len(bm.SYNONIMY_CZYNNOSCI)
    assert bm.generuj(2026) == wst
