"""Niezmiennik refleksji Lean (Refs #65): liczba usterek i petli w results/ nie zmienia sie.

`results/niezmiennik_usterek.json` to zdjecie liczb sprzed refleksji (cykle, ExtActs, kontrakt eksportu).
Test porownuje je z biezacymi results/{graph,faults,ext_faults,diagnostics}.json. Swiadoma zmiana danych
(nowy przebieg build_all) wymaga odswiezenia zdjecia: `python tests/test_niezmiennik_usterek.py --zapisz`.
Dodatkowo: Cycles.lean ma tyle skladowych, ile petli w graph.json (refleksja niczego nie gubi).
"""
import collections
import json
import os
import re
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
ZDJECIE = os.path.join(KORZEN, "results", "niezmiennik_usterek.json")


def wczytaj(rel):
    with open(os.path.join(KORZEN, rel), encoding="utf-8") as f:
        return json.load(f)


def liczby() -> dict:
    graf = wczytaj("results/graph.json")
    usterki = [u for u in wczytaj("results/faults.json") if u.get("kategoria") != "regula"]
    ext = wczytaj("results/ext_faults.json")
    diag = wczytaj("results/diagnostics.json")
    return {
        "graf": {k: len(graf.get(k, [])) for k in ("cycles", "cycles_odeslania", "cycles_zmiany")},
        "graf_stats_cykle": graf.get("stats", {}).get("cykle"),
        "faults": len(usterki),
        "faults_wg_rodzaju": dict(sorted(collections.Counter(u.get("rodzaj") for u in usterki).items(), key=lambda kv: str(kv[0]))),
        "ext_faults": len(ext),
        "ext_faults_wg_statusu": dict(sorted(collections.Counter(u.get("status") for u in ext).items(), key=lambda kv: str(kv[0]))),
        "diagnostics_zrodla": diag.get("usterki_zrodla_wg_rodzaju", {}),
        "diagnostics_prawa": diag.get("usterki_prawa_wg_rodzaju", {}),
    }


def test_liczby_usterek_i_cykli_jak_przed_refleksja():
    with open(ZDJECIE, encoding="utf-8") as f:
        przed = json.load(f)
    assert liczby() == przed


def test_cycles_lean_ma_tyle_skladowych_co_graf():
    sciezka = os.path.join(KORZEN, "PlLaw", "Cycles.lean")
    with open(sciezka, encoding="utf-8") as f:
        zrodlo = f.read()
    graf = wczytaj("results/graph.json")
    lean = collections.Counter(m.group(1) for m in re.finditer(r"^noncomputable def (odeslania|zmiany|petle)_\d+ ", zrodlo, re.M))
    if "cycles_odeslania" in graf or "cycles_zmiany" in graf:
        assert lean["odeslania"] == len(graf.get("cycles_odeslania", []))
        assert lean["zmiany"] == len(graf.get("cycles_zmiany", []))
    else:
        assert lean["petle"] == len(graf.get("cycles", []))
    assert "sorry" not in zrodlo and "native_decide" not in zrodlo


def test_ext_acts_ma_jedno_twierdzenie_sprawdzarki_na_akt():
    """Sprawdzarka `extCheck` (PlLaw/Ext.lean) jest jedna; kazdy akt ma `ext_valid` i jego wnioski."""
    kat = os.path.join(KORZEN, "PlLaw", "ExtActs")
    for nazwa in sorted(os.listdir(kat)):
        with open(os.path.join(kat, nazwa), encoding="utf-8") as f:
            zrodlo = f.read()
        assert zrodlo.count("theorem ext_valid ") == 1, nazwa
        assert "extCheck status okRefs faults = true" in zrodlo, nazwa
        assert "sorry" not in zrodlo and "native_decide" not in zrodlo, nazwa


if __name__ == "__main__":
    if "--zapisz" in sys.argv:
        with open(ZDJECIE, "w", encoding="utf-8", newline="\n") as f:
            json.dump(liczby(), f, ensure_ascii=False, indent=1)
            f.write("\n")
        print("zapisano", ZDJECIE)
