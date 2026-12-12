"""Kontrakt eksportu (Refs #65): `zrodlo = dowod_lean` tylko dla usterek, ktorych twierdzenie istnieje w pliku Lean.

Test krzyzowy: results/faults.json i ext_faults.json (pole `twierdzenie`) oraz results/dowody.json (kandydaci, normy)
musza wskazywac nazwy, ktore sa w PlLaw/. Brak twierdzenia nie jest bledem usterki (zrodlo = mechaniczne),
ale `dowod_lean` bez twierdzenia w Lean jest bledem kontraktu.
"""
import json
import os
import re
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import export_prawo  # noqa: E402


def wczytaj(rel):
    with open(os.path.join(KORZEN, rel), encoding="utf-8") as f:
        return json.load(f)


def test_dowod_lean_tylko_z_istniejacym_twierdzeniem():
    istnieje = export_prawo.twierdzenie_w_lean(KORZEN)
    usterki = wczytaj("results/faults.json") + wczytaj("results/ext_faults.json")
    dowody = 0
    for u in usterki:
        zr, tw = export_prawo.zrodlo_wniosku(u, istnieje)
        if zr == "dowod_lean":
            dowody += 1
            assert tw and istnieje(tw), (u.get("eli"), tw)
        else:
            assert tw is None, (u.get("eli"), tw)
    assert dowody > 0


def test_usterki_z_twierdzeniem_maja_je_w_lean():
    """Plik wygenerowany razem z usterka: nazwa w results/ nie moze wisiec w powietrzu."""
    istnieje = export_prawo.twierdzenie_w_lean(KORZEN)
    brak = [(u["eli"], u["twierdzenie"]) for u in wczytaj("results/faults.json") + wczytaj("results/ext_faults.json")
            if u.get("twierdzenie") and not istnieje(u["twierdzenie"])]
    assert not brak, brak[:5]


def test_dowody_json_nazwy_twierdzen():
    dane = wczytaj("results/dowody.json")
    with open(os.path.join(KORZEN, "PlLaw", "NormsKC.lean"), encoding="utf-8") as f:
        lean = f.read()
    tw = set(re.findall(r"^theorem (\w+) ", lean, re.M))
    defs = set(re.findall(r"^def (n_\w+) ", lean, re.M))
    for k in dane["kandydaci"]:
        assert k["lean_konflikt"] is None or k["lean_konflikt"] in tw, k["lean_konflikt"]
    for n in dane["normy"].values():
        assert n["lean"]["nazwa"] in defs, n["id"]
