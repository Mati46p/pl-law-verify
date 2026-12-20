"""Poprawki miernika weryfikacja_nakladki (Refs #101): odciecie nowel, nowelizacje cudzych ustaw, skreslony, wyrok TK/pusty parse."""
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import weryfikacja_nakladki as W  # noqa: E402
from jednostki import Tekst  # noqa: E402


def test_nowela_wchodzaca_pozniej_jest_w_tj(monkeypatch):
    # 2001/18: nowela DU/2019/1593 wchodzi 2019-09-23, ale ogloszona przed obwieszczeniem t.j. 2019-09-11
    ta, tb, z = "DU/2001/18", "DU/2019/1800", "DU/2019/1593"
    monkeypatch.setattr(W, "zrodla", lambda *a, **k: {ta: Path("a"), tb: Path("b")})
    meta = {"references": {"Akty zmieniajace": [{"id": z, "date": "2019-09-23"}]}}
    ogl = {tb: "2019-09-11", z: "2019-08-30"}
    assert W.pary_aktu(ta, meta, ogl, {}) == [(ta, tb, [z])]


def test_nowela_ogloszona_po_obwieszczeniu_odcieta():
    assert W.ogloszona_przed("DU/2019/1593", "2019-09-11", {"DU/2019/1593": "2019-09-12"}) is False
    assert W.ogloszona_przed("DU/2019/1593", "2019-09-11", {"DU/2019/1593": "2019-09-11"}) is True
    assert W.ogloszona_przed("DU/2019/1593", None, {}) is True


def test_artykul_zmieniajacy_inna_ustawe_pomijany():
    assert W.zmienia_inna_ustawe("W ustawie z dnia 5 maja 2000 r. o X (Dz. U. poz. 1) wprowadza się następujące zmiany:")
    assert not W.zmienia_inna_ustawe("Ustawa określa zasady.")
    a = Tekst("Art. 1. Pierwszy.\nArt. 2. W ustawie z dnia 5 maja 2000 r. o X wprowadza się następujące zmiany:\n")
    b = Tekst("Art. 1. Pierwszy.\n")
    r = W.porownaj(a, b)
    assert r["jednostek"] == 1 and r["zgodnosc"] == 1.0
    # prawdziwy nadmiar (zwykly artykul, ktorego t.j. nie ma) nadal liczony
    a2 = Tekst("Art. 1. Pierwszy.\nArt. 2. Drugi.\n")
    assert W.porownaj(a2, b)["klasy"].get("nadmiarowa") == 1
    # art. zmieniajacy, ktory t.j. MA, jest porownywany normalnie
    c = Tekst("Art. 1. Pierwszy.\nArt. 2. W ustawie z dnia 5 maja 2000 r. o X wprowadza się następujące zmiany:\n")
    d = Tekst("Art. 1. Pierwszy.\nArt. 2. Inny tekst.\n")
    assert W.porownaj(c, d)["jednostek"] == 2


def test_skreslony_to_uchylony():
    assert W.klasa_roznicy("(skreślony)", "(uchylony)") != "rozna:uchylona_a_tj_nie"
    a = Tekst("Art. 1. Pierwszy.\nArt. 2. (skreślony)\n")
    b = Tekst("Art. 1. Pierwszy.\nArt. 2. (uchylony)\n")
    r = W.porownaj(a, b)
    assert not any(k.startswith("rozna:uchylona") or k.startswith("rozna:nie_uchylona") for k in r["klasy"])
    assert W.klasa_roznicy("tekst", "(uchylony)") == "rozna:nie_uchylona_a_tj_uchylona"


def test_wyrok_tk_i_pusty_parse_pominiete(tmp_path):
    pusty = tmp_path / "pusty.html"
    pusty.write_text("<html><script>var tree = ];</script></html>", encoding="utf-8")
    assert W.powod_pominiecia_tekstu(pusty) == "pusty_parse_bazy"
    tk = tmp_path / "tk.html"
    tk.write_text('<h1><span class="head-type">Wyrok Trybunału</span></h1><script>tree=[]</script>', encoding="utf-8")
    assert W.powod_pominiecia_tekstu(tk) == "pusty_parse_bazy"
    tk2 = tmp_path / "tk2.html"
    tk2.write_text('<h1><span class="head-type">Wyrok Trybunału Konstytucyjnego</span></h1><p>sentencja</p>', encoding="utf-8")
    assert W.powod_pominiecia_tekstu(tk2) == "wyrok_tk_bez_artykulow"
    ok = tmp_path / "ok.html"
    ok.write_text('<h1><span class="head-type">Ustawa</span></h1><script>var tree = [{"a":1}];</script>', encoding="utf-8")
    assert W.powod_pominiecia_tekstu(ok) is None
    res = W.para("DU/1/1", None, "DU/1/1", "DU/2/2", [], {"DU/1/1": pusty, "DU/2/2": ok})
    assert res["pominieta"] == "pusty_parse_bazy"
