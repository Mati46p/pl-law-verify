import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import export_prawo  # noqa: E402

SCHEMA = Path(__file__).resolve().parent.parent.parent / "schema" / "prawo"


def _zapis(p, obj):
    p.write_text(json.dumps(obj, ensure_ascii=False), encoding="utf-8")


def _schemat(nazwa):
    return json.loads((SCHEMA / f"{nazwa}.schema.json").read_text(encoding="utf-8"))


@pytest.fixture
def wejscie(tmp_path):
    w = tmp_path / "results"
    w.mkdir()
    ust = lambda eli, przepis, cytat: {"eli": eli, "przepis": przepis, "cytat": cytat, "link": "https://x/",
                                       "twierdzenie": "t", "kategoria": "prawo",
                                       "rodzaj": "odeslanie_do_nieistniejacej_jednostki"}
    _zapis(w / "faults.json", [ust("DU/2001/1382", "art. 2", "art. 30 ust. 5"),
                               ust("DU/1999/5", "art. 1", "art. 9")])
    _zapis(w / "werdykty_usterek.json", [
        {"stem": "2001_1382", "przepis": "art. 2", "odeslanie": "art. 30 ust. 5", "werdykt": "blad parsera",
         "typ": "obcy_akt_zmieniany", "uwaga": "u"}])
    _zapis(w / "graph.json", {"nodes": [{"id": "DU/2001/1382", "typ": "akt", "etykieta": "Ustawa X"},
                                        {"id": "DU/1999/5", "typ": "akt", "etykieta": "DU/1999/5"}],
                              "edges": [{"src": "DU/2001/1382", "dst": "DU/1999/5", "typ": "zmienia"}]})
    _zapis(w / "norm_candidates.json", [
        {"a": "kc-1", "b": "kc-2", "klasa": "pozorna_wyjatek", "czynnosc": "c", "podmiot": "strony",
         "modalnosci": ["uprawnienie", "zakaz"], "przepisy": ["art. 1", "art. 2"], "cytaty": ["x", "y"],
         "model": {"p": True, "q": False}}])
    d = tmp_path / "data" / "acts" / "2001"
    d.mkdir(parents=True)
    _zapis(d / "1382.json", {"ELI": "DU/2001/1382", "title": "Ustawa z dnia 1 stycznia 2001 r. - Kodeks cywilny."})
    k = tmp_path / "data" / "acts" / "1964"
    k.mkdir()
    _zapis(k / "93.json", {"ELI": "DU/1964/93", "title": "Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny."})
    return w


def _korzen(tmp_path):
    k = tmp_path / "repo"
    (k / "PlLaw" / "Acts").mkdir(parents=True)
    (k / "PlLaw" / "Acts" / "DU_2001_1382.lean").write_text("--", encoding="utf-8")
    return k


def test_eksport_i_schematy(wejscie, tmp_path):
    jsonschema = pytest.importorskip("jsonschema")
    out = tmp_path / "out"
    assert export_prawo.eksportuj(wejscie, out, korzen=_korzen(tmp_path))[:2] == (2, 2)
    for nazwa in ("indeks", "wnioski", "graf", "sprzecznosci"):
        jsonschema.validate(json.loads((out / f"{nazwa}.json").read_text(encoding="utf-8")), _schemat(nazwa))
    jsonschema.validate(json.loads((out / "akty_nazwy.json").read_text(encoding="utf-8")), _schemat("akty_nazwy"))
    pliki = sorted(out.glob("akt_*.json"))
    assert [p.name for p in pliki] == ["akt_DU_1999_5.json", "akt_DU_2001_1382.json"]
    for p in pliki:
        jsonschema.validate(json.loads(p.read_text(encoding="utf-8")), _schemat("akt"))
    akt = json.loads((out / "akt_DU_2001_1382.json").read_text(encoding="utf-8"))
    assert akt["tytul"] == "Ustawa X" and akt["wnioski"][0]["werdykt"] == "blad parsera"
    assert json.loads((out / "akt_DU_1999_5.json").read_text(encoding="utf-8"))["tytul"] is None


def test_id_stabilne(wejscie, tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    export_prawo.eksportuj(wejscie, a)
    export_prawo.eksportuj(wejscie, b)
    assert (a / "wnioski.json").read_text(encoding="utf-8") == (b / "wnioski.json").read_text(encoding="utf-8")


def test_brak_wejscia(tmp_path):
    out = tmp_path / "out"
    assert export_prawo.eksportuj(tmp_path / "nic", out) == (0, 0, 0, 0)
    assert json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["wnioski"] == []


def test_plik_lean(wejscie, tmp_path):
    out = tmp_path / "out"
    export_prawo.eksportuj(wejscie, out, korzen=_korzen(tmp_path))
    hash_c = json.loads((out / "indeks.json").read_text(encoding="utf-8"))["zrodlo"]["commit"]
    w = {x["eli"]: x for x in json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["wnioski"]}
    if hash_c == "nieznany":
        assert w["DU/2001/1382"]["plik_lean"] is None
    else:
        assert w["DU/2001/1382"]["plik_lean"] == (
            f"https://github.com/Mati46p/pl-law-verify/blob/{hash_c}/PlLaw/Acts/DU_2001_1382.lean")
    assert w["DU/1999/5"]["plik_lean"] is None  # brak pliku .lean


def test_url_lean_z_commitem(tmp_path):
    k = _korzen(tmp_path)
    assert export_prawo.url_lean("DU/2001/1382", "abc", k).endswith("/blob/abc/PlLaw/Acts/DU_2001_1382.lean")
    assert export_prawo.url_lean("DU/1999/5", "abc", k) is None
    assert export_prawo.url_lean("../x", "abc", k) is None


def test_sprzecznosci_i_nazwy(wejscie, tmp_path):
    a, b = tmp_path / "a", tmp_path / "b"
    export_prawo.eksportuj(wejscie, a)
    export_prawo.eksportuj(wejscie, b)
    assert (a / "sprzecznosci.json").read_text(encoding="utf-8") == (b / "sprzecznosci.json").read_text(encoding="utf-8")
    s = json.loads((a / "sprzecznosci.json").read_text(encoding="utf-8"))["sprzecznosci"]
    assert len(s) == 1 and s[0]["eli"] == "DU/1964/93" and s[0]["model_z3"] == {"p": True, "q": False}
    assert json.loads((a / "indeks.json").read_text(encoding="utf-8"))["statystyki"]["sprzecznosci"] == 1
    nazwy = {n["eli"]: n for n in json.loads((a / "akty_nazwy.json").read_text(encoding="utf-8"))}
    assert nazwy["DU/1964/93"]["skroty"] == ["KC"] and nazwy["DU/2001/1382"]["skroty"] == ["KC"]
    assert nazwy["DU/1999/5"]["skroty"] == []


def test_skroty():
    assert export_prawo.skroty_dla("Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny.") == ["KK"]
    assert export_prawo.skroty_dla("Ustawa z dnia 10 września 1999 r. - Kodeks karny skarbowy.") == []
    assert export_prawo.skroty_dla("Ustawa z dnia 1 maja 2000 r. o zmianie ustawy - Kodeks pracy") == []
