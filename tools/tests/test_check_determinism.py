"""check_determinism: czasy budowy w diagnostics.json nie sa niedeterminizmem, reszta pliku jest."""
import json
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
from check_determinism import sumy  # noqa: E402


def zapisz(kat, build, bez_tekstu, bledy=()):
    d = {"bez_tekstu": bez_tekstu, "lean": {"bledy": list(bledy), "build": build}}
    (kat / "diagnostics.json").write_text(json.dumps(d), encoding="utf-8")
    return sumy(kat)


def test_tylko_czasy_budowy_sa_pomijane(tmp_path):
    a = zapisz(tmp_path, {"najdluzszy_s": 1.2}, [])
    assert zapisz(tmp_path, {"najdluzszy_s": 9.9}, []) == a
    assert zapisz(tmp_path, {"najdluzszy_s": 1.2}, ["DU/2000/1"]) != a
    assert zapisz(tmp_path, {"najdluzszy_s": 1.2}, [], ["blad"]) != a
