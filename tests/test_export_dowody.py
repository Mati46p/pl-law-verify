import os
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import export_dowody  # noqa: E402

DANE = export_dowody.zbuduj()
ZR = export_dowody.wczytaj("results/norm_candidates.json")


def test_normy_maja_kod_lean():
    assert len(DANE["normy"]) == 205
    for n in DANE["normy"].values():
        assert n["lean"]["kod"].strip(), n["id"]
        assert n["lean"]["linia"] >= 1


def test_liczba_kandydatow():
    assert len(DANE["kandydaci"]) == len(ZR)


def test_kandydaci_model_i_normy():
    for k in DANE["kandydaci"]:
        assert k["model"], (k["a"], k["b"])
        assert k["a"] in DANE["normy"] and k["b"] in DANE["normy"]
