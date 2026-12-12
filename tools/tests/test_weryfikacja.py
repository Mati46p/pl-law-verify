import json
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import export_prawo  # noqa: E402
import weryfikacja  # noqa: E402


def _wpis(i, w, uz="x"):
    return {"id_usterki": i, "werdykt": w, "uzasadnienie": uz, "cytat": "c", "kto": "t", "data": "2026-12-11"}


def _rejestr(tmp, wpisy):
    k = tmp / "weryfikacja"
    k.mkdir()
    (k / "a.jsonl").write_text("".join(json.dumps(x) + "\n" for x in wpisy), encoding="utf-8")
    return weryfikacja.wczytaj_rejestr(k)


def test_wczytaj_brak_katalogu_i_ostatni_wygrywa(tmp_path):
    assert weryfikacja.wczytaj_rejestr(tmp_path / "nie_ma") == {}
    r = _rejestr(tmp_path, [_wpis("a", "watpliwa"), _wpis("a", "potwierdzona")])
    assert r["a"]["werdykt"] == "potwierdzona"


def test_nieznany_werdykt_to_blad(tmp_path):
    with pytest.raises(ValueError):
        _rejestr(tmp_path, [_wpis("a", "chyba")])


def _faults():
    base = {"eli": "DU/2001/1", "kategoria": "prawo", "twierdzenie": "", "cytat": "x", "link": "l"}
    return [{**base, "przepis": "art. 1", "rodzaj": "odeslanie_do_uchylonego", "zrodlo": "dowod_lean", "twierdzenie": "T.dead_faults"},
            {**base, "przepis": "art. 2", "rodzaj": "id_zdublowany", "zrodlo": "mechaniczne"}]


def test_filtr_odczytu_potwierdzona_watpliwa_brak(tmp_path):
    # `zrodlo` wniosku liczy zrodlo_wniosku(u): odczyt trzeba wymusic, bo biezace rodzaje go nie emituja
    wn = [{"id": "i1", "zrodlo": "odczyt"}, {"id": "i2", "zrodlo": "odczyt"}, {"id": "i3", "zrodlo": "odczyt"},
          {"id": "i4", "zrodlo": "dowod_lean"}, {"id": "i5", "zrodlo": "mechaniczne"}]
    r = _rejestr(tmp_path, [_wpis("i1", "potwierdzona"), _wpis("i2", "watpliwa", "niejasne")])
    zostaja, odrz = weryfikacja.filtruj_odczyt(wn, r)
    assert [w["id"] for w in zostaja] == ["i1", "i4", "i5"]
    assert [w["id"] for w in odrz] == ["i2", "i3"]
    assert weryfikacja.uwaga_przesiewu({"id": "i2"}, r) == "niejasne"
    assert weryfikacja.uwaga_przesiewu({"id": "i1"}, r) is None


def test_zbuduj_wnioski_filtruje_odczyt(tmp_path, monkeypatch):
    monkeypatch.setitem(export_prawo.ZRODLO_RODZAJU, "id_zdublowany", "odczyt")
    monkeypatch.setattr(export_prawo, "zrodlo_wniosku",
                        lambda u: ("odczyt", None) if u["rodzaj"] == "id_zdublowany" else ("dowod_lean", u["twierdzenie"]))
    f = _faults() + [{**_faults()[1], "przepis": "art. 3"}, {**_faults()[1], "przepis": "art. 4"}]
    ids = {u["przepis"]: export_prawo.id_wniosku(u) for u in f}
    r = _rejestr(tmp_path, [_wpis(ids["art. 2"], "potwierdzona"), _wpis(ids["art. 3"], "watpliwa", "uwaga")])
    watpliwe, licz = [], {}
    wn, zr = export_prawo.zbuduj_wnioski(f, [], rejestr=r, watpliwe=watpliwe, liczniki=licz)
    assert sorted(w["przepis"] for w in wn + zr) == ["art. 1", "art. 2"]  # art. 3 watpliwe, art. 4 bez wpisu
    assert [w["przepis"] for w in watpliwe] == ["art. 3"] and watpliwe[0]["uwaga_przesiewu"] == "uwaga"
    assert licz == {"odczyt_przed": 3, "odczyt_po": 1}


def test_bez_odczytu_filtr_nic_nie_zmienia():
    wn1, zr1 = export_prawo.zbuduj_wnioski(_faults(), [])
    wn2, zr2 = export_prawo.zbuduj_wnioski(_faults(), [], rejestr={"zly": _wpis("zly", "odrzucona")})
    assert (wn1, zr1) == (wn2, zr2) and len(wn1) == 2


def test_werdykt_z_usterek_mapowanie():
    assert weryfikacja.werdykt_z_usterek({"werdykt": "usterka"}) == "potwierdzona"
    assert weryfikacja.werdykt_z_usterek({"werdykt": "usterka pozorna"}) == "odrzucona"
    assert weryfikacja.werdykt_z_usterek({"werdykt": "błąd parsera"}) == "odrzucona"
    with pytest.raises(ValueError):
        weryfikacja.werdykt_z_usterek({"werdykt": "cos"})


def test_rejestr_w_repo_laduje_sie():
    r = weryfikacja.wczytaj_rejestr()
    linie = sum(len(p.read_text(encoding="utf-8").splitlines()) for p in weryfikacja.KATALOG.glob("*.jsonl"))
    assert linie == 171 and len(r) == 169  # 120 usterek + 51 werdyktow Z3; dwie usterki maja po dwa zgodne werdykty (rozne odeslania w jednym cytacie)
    assert {w["werdykt"] for w in r.values()} <= set(weryfikacja.WERDYKTY)


def test_eksport_statystyki_odczytu(tmp_path):
    wej = tmp_path / "results"
    wej.mkdir()
    (wej / "faults.json").write_text(json.dumps(_faults()), encoding="utf-8")
    out = tmp_path / "out"
    export_prawo.eksportuj(wej, out, korzen=tmp_path)
    st = json.loads((out / "indeks.json").read_text(encoding="utf-8"))["statystyki"]
    assert (st["odczytPrzedFiltrem"], st["odczytPoFiltrze"], st["odczytWatpliwe"]) == (0, 0, 0)
    assert json.loads((out / "wnioski.json").read_text(encoding="utf-8"))["watpliweOdczyty"] == []
