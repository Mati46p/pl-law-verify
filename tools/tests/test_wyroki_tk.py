import json
import os
import pathlib
import sys
import tempfile

sys.path.insert(0, os.path.join(os.path.dirname(__file__), ".."))
import gen_lean  # noqa: E402
import rodziny  # noqa: E402
import export_prawo  # noqa: E402
import wyroki_tk  # noqa: E402

TYTUL = "Ustawa z dnia 6 czerwca 1997 r. - Kodeks testowy"
KLUCZE = {wyroki_tk.klucz_aktu(TYTUL): "DU/1997/1"}


def sentencja(tresc: str) -> str:
    return f"<div>Trybunał Konstytucyjny orzeka: {tresc} Pokaż całość</div>"


def test_klucz_aktu():
    assert wyroki_tk.klucz_aktu(TYTUL) == ("1997-06-06", ("kodeks", "testowy"))


def test_wyrok_niezgodny_z_utrata_po_miesiacach():
    s = sentencja("I Art. 2 ust. 1 pkt 3 ustawy z dnia 6 czerwca 1997 r. - Kodeks testowy ( Dz. U. Nr 1, poz. 1 ) "
                  "jest niezgodny z art. 2 Konstytucji. II Przepis traci moc z upływem 12 (dwunastu) miesięcy od dnia "
                  "ogłoszenia wyroku w Dzienniku Ustaw.")
    wpisy, pom = wyroki_tk.z_wyroku(s, "2005-03-31", KLUCZE, "2026-12-11")
    assert [w["adres"] for w in wpisy] == [(("art", "2"), ("ust", "1"), ("pkt", "3"))]
    assert wpisy[0]["utrata_mocy"] == "2006-03-31" and wpisy[0]["eli"] == "DU/1997/1"


def test_zgodny_i_nie_jest_niezgodny_pomijane():
    s = sentencja("1. Art. 5 ustawy z dnia 6 czerwca 1997 r. - Kodeks testowy jest zgodny z art. 2 Konstytucji. "
                  "2. Art. 6 ustawy z dnia 6 czerwca 1997 r. - Kodeks testowy nie jest niezgodny z art. 2 Konstytucji.")
    assert wyroki_tk.z_wyroku(s, "2005-03-31", KLUCZE, "2026-12-11")[0] == []


def test_kombinacja_w_zwiazku_z_i_akt_obcy_pomijane():
    s = sentencja("1. Art. 5 w związku z art. 6 ustawy z dnia 6 czerwca 1997 r. - Kodeks testowy jest niezgodny z art. 2 Konstytucji. "
                  "2. Art. 7 ustawy z dnia 1 stycznia 1990 r. - Inny akt jest niezgodny z art. 2 Konstytucji.")
    w, pom = wyroki_tk.z_wyroku(s, "2005-03-31", KLUCZE, "2026-12-11")
    assert w == [] and pom


def test_utrata_mocy_zrozumiala_albo_pomijamy():
    d, _ = wyroki_tk.utrata_mocy("Przepis traci moc po upływie 6 miesięcy od dnia ogłoszenia", "2010-01-31")
    assert d == "2010-07-31"
    assert wyroki_tk.utrata_mocy("traci moc w terminie określonym przez ustawodawcę", "2010-01-31")[0] is None


HTML = (
    '<div class="unit unit_arti pro-text" id="arti_1"><div>Art. 1. Zgodnie z art. 2 oraz art. 3.</div></div>'
    '<div class="unit unit_arti pro-text" id="arti_2"><div>Art. 2. Tekst.</div></div>'
    '<div class="unit unit_arti pro-text" id="arti_3"><div>Art. 3. Tekst.</div></div>'
)


def _gen(held):
    with tempfile.TemporaryDirectory() as d:
        p = os.path.join(d, "a.html")
        open(p, "w", encoding="utf-8").write(HTML)
        out = []
        kod, *_ = gen_lean.generuj_pelny(p, "DU/1997/1", "T", held=held, held_out=out)
    return kod, out


def test_gen_held_usterki_i_twierdzenie():
    h = [{"adres": "art. 2", "wyrok": "DU/2005/1", "sygnatura": "K 1/04", "utrata_mocy": "2005-03-31",
          "data_ogloszenia": "2005-03-31", "cytat": "x"},
         {"adres": "art. 99", "wyrok": "DU/2005/1", "utrata_mocy": "2005-03-31"}]  # nieistniejacy: pomijany
    kod, out = _gen(h)
    assert "  held := [" in kod and "theorem held_faults" in kod
    assert [o["rodzaj"] for o in out] == ["uznany_niezgodny", "odeslanie_do_niezgodnego"]
    assert out[0]["przepis"] == "art. 2" and out[1]["przepis"] == "art. 1"
    assert out[0]["dopasowanie"]["zrodlo"] == "mechaniczne"
    assert "theorem sound_or_faults : act.sound" in kod  # held nie psuje Act.sound


def test_gen_bez_held_bez_zmian():
    kod, out = _gen(None)
    assert out == [] and "held" not in kod


def test_rodziny_i_zrodlo():
    for t in ("uznany_niezgodny", "odeslanie_do_niezgodnego"):
        assert rodziny.rodzina(t) == "nieaktualne"
        assert export_prawo.ZRODLO_RODZAJU[t] == "mechaniczne"


def test_gen_wyrok_w_zakresie_nie_trafia_do_held():
    h = [{"adres": "art. 2", "wyrok": "DU/2005/1", "sygnatura": "K 1/04", "utrata_mocy": "2005-03-31",
          "data_ogloszenia": "2005-03-31", "cytat": "x", "w_zakresie": True}]
    kod, out = _gen(h)
    assert "held" not in kod and "held_faults" not in kod
    assert [o["rodzaj"] for o in out] == ["niezgodny_w_zakresie"]
    assert out[0]["przepis"] == "art. 2" and out[0]["dopasowanie"]["w_zakresie"] is True
    assert rodziny.rodzina("niezgodny_w_zakresie") == "nieaktualne"
    assert "niezgodny_w_zakresie" not in export_prawo.ZRODLO_RODZAJU  # zrodlo=mechaniczne
    assert export_prawo.zrodlo_wniosku({"rodzaj": "niezgodny_w_zakresie", "twierdzenie": ""}) == ("mechaniczne", None)


def _adresy(tresc):
    w, _ = wyroki_tk.z_wyroku(sentencja(tresc), "2005-03-31", KLUCZE, "2026-12-11")
    return [wyroki_tk.adres_tekst(x["adres"]) for x in w]


AKT = "ustawy z dnia 6 czerwca 1997 r. - Kodeks testowy"


def test_przepis_tylko_przywolany_nie_jest_podmiotem():
    assert _adresy(f"Art. 7 {AKT}, rozumiany tak, że podstawę decyzji z art. 102 ust. 1 pkt 4 i 5 {AKT} stanowi "
                   f"informacja, dodany przez art. 2 {AKT}, do dnia wejścia w życie art. 5 pkt 2 {AKT}, "
                   "jest niezgodny z art. 2 Konstytucji.") in ([], ["art. 7"])
    assert _adresy(f"Art. 9zf {AKT} jest niezgodny z art. 2 Konstytucji.") == ["art. 9zf"]
    assert _adresy(f"Przepis o którym mowa w art. 3 i art. 4 {AKT} jest niezgodny z art. 2 Konstytucji.") == []


def test_indeks_gorny():
    assert _adresy(f"Art. 130 § 2<SUP>1</SUP> {AKT} jest niezgodny z art. 32 Konstytucji.") == ["art. 130 ust. 2^1"]


def test_litera_w_adresie():
    assert _adresy(f"Art. 1 ust. 3 pkt 1 lit. b {AKT} jest niezgodny z art. 2 Konstytucji.") == [
        "art. 1 ust. 3 pkt 1 lit. b"]
    assert _adresy(f"Art. 1 pkt 1 lit. a i c {AKT} są niezgodne z art. 2 Konstytucji.") == [
        "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. c"]


def test_skutek_w_przywolanym_i_kodeks_bez_daty():
    assert _adresy(f"Art. 1 ustawy powołanej w punkcie 1 w zakresie, w jakim w art. 27 ust. 3 {AKT} (Dz. U. poz. 1) wyłącza udział, "
                   "jest niezgodny z art. 2 Konstytucji.") == ["art. 27 ust. 3"]
    assert _adresy("Art. 299 § 1 ustawy - Kodeks testowy w zakresie, w jakim pomija, jest niezgodny z art. 2 "
                   "Konstytucji.") == ["art. 299 ust. 1"]
