import csv
import json
import pathlib
import sys

import pytest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import export_dowody  # noqa: E402
import rodziny  # noqa: E402

# Fixture w kodzie: rodzaje z TYP_RODZINA (rodziny.py), zeby przejsc przez to samo mapowanie co main().
WIERSZE = [
    {"eli": "DU/1932/236", "przepis": "art. 3 lit. d", "cytat": "zażółć gęślą jaźń", "link": "https://example.org/1",
     "twierdzenie": "PlLaw.Acts.DU_1932_236.faults_broken", "kategoria": "niepewne",
     "rodzaj": "odeslanie_do_uchylonego", "aktualnosc": "tj_nieaktualny", "do_weryfikacji": True},
    {"eli": "DU/1997/554", "przepis": "art. 12", "cytat": "treść", "link": "https://example.org/2",
     "twierdzenie": "PlLaw.Acts.DU_1997_554.faults_dup", "kategoria": "zrodlo",
     "rodzaj": "id_zdublowany", "aktualnosc": "aktualny_tj", "tekst": "drzewo_hf"},
    {"eli": "DU/2004/1", "przepis": "art. 7", "cytat": "\"cudzysłów\", przecinek", "link": "https://example.org/3",
     "twierdzenie": "PlLaw.Acts.DU_2004_1.faults_sprzecz", "kategoria": "prawo",
     "rodzaj": "sprzecznosc", "aktualnosc": "pierwotny_bez_zmian"},
]


def _z_rodzina():
    return [{**w, "rodzina": rodziny.rodzina(w["rodzaj"])} for w in WIERSZE]


def _csv_wiersze(sciezka):
    with open(sciezka, encoding="utf-8-sig", newline="") as f:
        return list(csv.DictReader(f))


def _jsonl_wiersze(sciezka):
    with open(sciezka, encoding="utf-8") as f:
        return [json.loads(linia) for linia in f if linia.strip()]


def test_jsonl_ma_tyle_wierszy_co_csv(tmp_path):
    csv_path, _, jsonl_path, _ = export_dowody.zapisz_faults(_z_rodzina(), str(tmp_path))
    assert len(_jsonl_wiersze(jsonl_path)) == len(_csv_wiersze(csv_path)) == len(WIERSZE)


def test_jsonl_ma_te_same_kolumny_i_wartosci(tmp_path):
    csv_path, _, jsonl_path, _ = export_dowody.zapisz_faults(_z_rodzina(), str(tmp_path))
    csv_rows = _csv_wiersze(csv_path)
    jsonl_rows = _jsonl_wiersze(jsonl_path)
    for c, j in zip(csv_rows, jsonl_rows):
        assert set(j) == set(csv_rows[0])
        assert j["rodzina"] == c["rodzina"]
        assert j["cytat"] == c["cytat"]


def test_jsonl_bez_escapowania_znakow_polskich(tmp_path):
    _, _, jsonl_path, _ = export_dowody.zapisz_faults(_z_rodzina(), str(tmp_path))
    with open(jsonl_path, encoding="utf-8") as f:
        surowy = f.read()
    assert "zażółć gęślą jaźń" in surowy
    assert "\\u017c" not in surowy


def test_rodzina_w_kazdym_wierszu(tmp_path):
    csv_path, _, jsonl_path, _ = export_dowody.zapisz_faults(_z_rodzina(), str(tmp_path))
    for r in _jsonl_wiersze(jsonl_path):
        assert r["rodzina"] in rodziny.RODZINY


def test_parquet_ma_tyle_wierszy_co_csv(tmp_path):
    pq = pytest.importorskip("pyarrow.parquet")
    csv_path, _, _, parquet_path = export_dowody.zapisz_faults(_z_rodzina(), str(tmp_path))
    assert parquet_path is not None
    assert pq.read_table(parquet_path).num_rows == len(_csv_wiersze(csv_path)) == len(WIERSZE)
