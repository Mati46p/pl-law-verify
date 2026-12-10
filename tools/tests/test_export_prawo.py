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
    return w


def test_eksport_i_schematy(wejscie, tmp_path):
    jsonschema = pytest.importorskip("jsonschema")
    out = tmp_path / "out"
    assert export_prawo.eksportuj(wejscie, out)[:2] == (2, 2)
    for nazwa in ("indeks", "wnioski", "graf"):
        jsonschema.validate(json.loads((out / f"{nazwa}.json").read_text(encoding="utf-8")), _schemat(nazwa))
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
