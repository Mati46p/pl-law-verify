# -*- coding: utf-8 -*-
"""Swieze ustawy bez wpisu w data/lists wchodza do tekstu aktualnego z metadanych acts (Refs #105)."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import tekst_aktualny


def test_uzupelnia_ustawe_spoza_wykazu(tmp_path):
    (tmp_path / "2026").mkdir()
    meta = {"ELI": "DU/2026/1686", "type": "Ustawa", "status": "obowiązujący", "announcementDate": "2026-11-19", "title": "T"}
    (tmp_path / "2026" / "1686.json").write_text(json.dumps(meta), encoding="utf-8")
    (tmp_path / "2026" / "1.json").write_text(json.dumps({**meta, "ELI": "DU/2026/1", "status": "uchylony"}), encoding="utf-8")
    ustawy, ogl = {"DU/2026/9": {}}, {}
    assert tekst_aktualny.uzupelnij_z_acts(tmp_path, ustawy, ogl) == ["DU/2026/1686"]
    assert ogl == {"DU/2026/1686": "2026-11-19"} and "DU/2026/1" not in ustawy


def test_filtr_status_data_json_rok(tmp_path):
    meta = {"type": "Ustawa", "status": "obowiązujący", "announcementDate": "2026-01-01"}
    for rok, poz, m in [("2026", "1", {**meta, "status": None}), ("2026", "2", {k: v for k, v in meta.items() if k != "announcementDate"}),
                        ("1900", "3", meta), ("2026", "4", meta)]:
        (tmp_path / rok).mkdir(exist_ok=True)
        (tmp_path / rok / f"{poz}.json").write_text(json.dumps({**m, "ELI": f"DU/{rok}/{poz}"}), encoding="utf-8")
    (tmp_path / "2026" / "5.json").write_text("{uszkodzony", encoding="utf-8")
    assert tekst_aktualny.uzupelnij_z_acts(tmp_path, {}, {}, 1918) == ["DU/2026/4"]
