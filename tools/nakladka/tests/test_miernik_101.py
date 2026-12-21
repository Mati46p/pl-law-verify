"""Poprawki miernika weryfikacja_nakladki (Refs #101): odciecie nowel, nowelizacje cudzych ustaw, skreslony, wyrok TK/pusty parse."""
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parents[2]
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import weryfikacja_nakladki as W  # noqa: E402
from jednostki import Tekst  # noqa: E402


def test_nowela_bez_obwieszczenia_odcieta_wg_dnia_stanu(monkeypatch):
    # brak czytelnego obwieszczenia: wejscie w zycie po dniu t.j. (2019-09-11) = poza para, wejscie przed = w parze
    ta, tb, z1, z2 = "DU/2001/18", "DU/2019/1800", "DU/2019/1593", "DU/2019/1500"
    monkeypatch.setattr(W, "zrodla", lambda *a, **k: {ta: Path("a"), tb: Path("b")})
    meta = {"references": {"Akty zmieniajace": [{"id": z1, "date": "2019-09-23"}, {"id": z2, "date": "2019-09-01"}]}}
    ogl = {tb: "2019-09-11", z1: "2019-08-30", z2: "2019-08-20"}
    assert W.pary_aktu(ta, meta, ogl, {}) == [(ta, tb, [z2])]


def _obwieszczenie(tmp_path, tresc):
    f = tmp_path / "tj.html"
    f.write_text("<html><body>Tresc obwieszczenia 1. Na podstawie art. 16 ust. 1 ogloszenia (Dz. U. z 2019 r. poz. 1) "
                 + tresc + " Zalacznik - Tekst jednolity ustawy</body></html>", encoding="utf-8")
    return f


def test_obwieszczenie_pkt1_i_dzien_stanu(tmp_path):
    f = _obwieszczenie(tmp_path, "ogloszono jednolity tekst ustawy (Dz. U. z 2022 r. poz. 1599), z uwzglednieniem zmian wprowadzonych "
                       "1) ustawa (Dz. U. poz. 1617), 2) ustawa (Dz. U. poz. 1688) oraz zmian wynikajacych z przepisow "
                       "ogloszonych przed dniem 30 sierpnia 2023 r. 2. Tekst jednolity nie obejmuje art. 6 ustawy (Dz. U. poz. 1617), ktory stanowi: ...")
    i = W.obwieszczenie(str(f))
    assert i["stan"] == "2023-08-30" and i["uwzglednione"] == {(None, "1617"), (None, "1688")}
    assert W.obwieszczenie(str(tmp_path / "brak.html")) is None


def test_nowela_z_pkt1_wchodzi_mimo_pozniejszego_wejscia_a_spoza_pkt1_nie(tmp_path):
    f = _obwieszczenie(tmp_path, "z uwzglednieniem zmian wprowadzonych 1) ustawa (Dz. U. poz. 1617) oraz zmian wynikajacych z przepisow "
                       "ogloszonych przed dniem 30 sierpnia 2023 r.")
    t, w1, w2 = "DU/2023/2048", "DU/2023/1617", "DU/2023/1700"
    wej = {w1: "2023-08-31", w2: "2023-09-02"}
    ogl = {t: "2023-09-04"}
    W.obwieszczenie.cache_clear()
    assert W.w_tj(w1, t, wej, ogl, {t: f}) is True
    assert W.w_tj(w2, t, wej, ogl, {t: f}) is False


def test_nowela_pominieta_przez_baze_trafia_do_pary_nastepnej(monkeypatch):
    # z wchodzi w zycie po stanie t.j. B (poza para A-B), ale przed stanem t.j. C: ma byc w parze B-C
    a, b, c, z = "DU/2000/1", "DU/2010/1", "DU/2012/1", "DU/2009/5"
    monkeypatch.setattr(W, "zrodla", lambda *x, **k: {a: Path("a"), b: Path("b"), c: Path("c")})
    meta = {"references": {"Akty zmieniajace": [{"id": z, "date": "2010-06-01"}]}}
    ogl = {b: "2010-03-01", c: "2012-03-01", z: "2009-12-01"}
    assert W.pary_aktu(a, meta, ogl, {}) == [(a, b, []), (b, c, [z])]


def test_redakcja_tj_nie_bedace_i_procent():
    assert W.redakcja_tj("osoby nie będące stroną", "osoby niebędące stroną")
    assert W.redakcja_tj("co najmniej 50 % głosów", "co najmniej 50% głosów")
    assert W.redakcja_tj("osoby będące stroną", "osoby niebędące stroną") is None
    pr, dow = W.przyczyna("DU/1/1", (("art", "1"),), "kwota 50 % dochodu", "kwota 50% dochodu", {}, set(), [], [], False)
    assert pr == "dane_redakcja_tj" and dow and "dane_redakcja_tj" in W.PRZYCZYNY and pr not in W.BLEDY_SILNIKA


def test_cel_aktu_przekazuje_akt_gdy_sygnatura_pozwala(monkeypatch):
    wywolania = []
    monkeypatch.setattr(W.P, "cel_z_tytulu", lambda tytul, akt=None: wywolania.append((tytul, akt)) or "cel")
    assert W.cel_aktu("DU/1/1", "tytul") == "cel" and wywolania == [("tytul", "DU/1/1")]
    monkeypatch.setattr(W.P, "cel_z_tytulu", lambda tytul: "stary")
    assert W.cel_aktu("DU/1/1", "tytul") == "stary"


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
