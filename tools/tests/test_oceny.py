"""Oceny pojedynczych znalezisk i ich skutek w eksporcie (#123)."""
import pathlib
import sys

import pytest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
import export_prawo  # noqa: E402
import oceny  # noqa: E402


def u(przepis, cytat="c", rodzaj="przeterminowany", kategoria="prawo"):
    return {"eli": "DU/2000/1", "przepis": przepis, "rodzaj": rodzaj, "cytat": cytat, "kategoria": kategoria, "link": "", "twierdzenie": ""}


def o(z, werdykt, **k):
    return {"id": export_prawo.id_wniosku(z), "eli": z["eli"], "przepis": z["przepis"], "rodzaj": z["rodzaj"], "werdykt": werdykt, "powod": "bo tak", **k}


def test_eksport_zdejmuje_odrzucone_i_dolacza_werdykt():
    a, b, c, d = u("art. 1"), u("art. 2"), u("art. 3"), u("art. 4")
    odrz = []
    wn, _ = export_prawo.zbuduj_wnioski([a, b, c, d], [], oceny=[o(a, "trafne"), o(b, "pozorne"), o(c, "fałszywe")], odrzucone=odrz)
    assert [(w["przepis"], w["werdykt"], w["uwaga"]) for w in wn] == [("art. 1", "trafne", "bo tak"), ("art. 4", None, None)]
    assert [w["werdykt"] for w in odrz] == ["pozorne", "fałszywe"]


def test_zmieniony_cytat_wymaga_nowej_oceny():
    wn, _ = export_prawo.zbuduj_wnioski([u("art. 1", "nowy")], [], oceny=[o(u("art. 1", "stary"), "pozorne")])
    assert [w["werdykt"] for w in wn] == [None]


def test_nowsza_kontrola_wygrywa_i_nieznany_werdykt_przerywa():
    a = u("art. 1")
    w = oceny.zlacz([{"plik": "1", "znaleziska": [o(a, "fałszywe")]}, {"plik": "2", "znaleziska": [o(a, "trafne")]}])
    assert [(x["werdykt"], x["kontrola"]) for x in w] == [("trafne", "2")]
    with pytest.raises(ValueError):
        oceny.zlacz([{"plik": "1", "znaleziska": [o(a, "ok")]}])
