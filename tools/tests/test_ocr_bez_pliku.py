# -*- coding: utf-8 -*-
"""Akt z OCR skanu, bez pliku tekstu w ISAP: wchodzi do zrodel (Refs #105)."""
import json
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import zrodla_tekstu


def test_zrodla_dla_ext_bierze_ocr_aktu_bez_html(tmp_path):
    d = tmp_path / "data"
    (d / "ocr_uklad" / "2008_59").mkdir(parents=True)
    (d / "ocr_uklad" / "2008_59" / "p-1.txt").write_text("USTAWA\nArt. 1. Tresc ustawy.\nArt. 2. Druga.\n", encoding="utf-8")
    (d / "acts" / "2008").mkdir(parents=True)
    (d / "acts" / "2008" / "59.json").write_text(json.dumps({"ELI": "DU/2008/59", "type": "Ustawa"}), encoding="utf-8")
    (d / "ocr_uklad" / "2009_1").mkdir()  # bez metadanych: pomijany
    (d / "ocr_uklad" / "2009_1" / "p-1.txt").write_text("x", encoding="utf-8")
    (d / "ocr_uklad" / "2000_5").mkdir()  # rozporzadzenie: poza zakresem ustaw (#105)
    (d / "ocr_uklad" / "2000_5" / "p-1.txt").write_text("x", encoding="utf-8")
    (d / "acts" / "2000").mkdir()
    (d / "acts" / "2000" / "5.json").write_text(json.dumps({"ELI": "DU/2000/5", "type": "Rozporządzenie"}), encoding="utf-8")
    assert zrodla_tekstu.ocr_bez_pliku_tekstu(d, set()) == ["2008_59"]
    assert zrodla_tekstu.ocr_bez_pliku_tekstu(d, {"2008_59"}) == []
    tmp = tmp_path / "t"
    tmp.mkdir()
    w = zrodla_tekstu.zrodla_dla_ext(tmp_path, d, tmp)
    assert "2008_59" in w and "Art" in w["2008_59"].read_text(encoding="utf-8")
