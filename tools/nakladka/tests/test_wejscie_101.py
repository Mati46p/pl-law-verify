"""Wyjatki od ogolnej daty wejscia noweli w zycie (Refs #101)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[2]))
sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import weryfikacja_nakladki as W  # noqa: E402
import nakladka as N  # noqa: E402
import polecenia as P  # noqa: E402
import wejscie as J  # noqa: E402


def _w(t, ogl="2018-02-09", dzieci=()):
    n = {"id": "arti_9", "tekst": t, "dzieci": [{"id": "x", "tekst": d, "dzieci": []} for d in dzieci]}
    return {"/".join(f"{a}{b}" for a, b in s): d for s, d in J.wyjatki([n], ogl)}


def test_lista_jednostek_i_kilka_dat():
    assert _w("Ustawa wchodzi w życie z dniem 1 stycznia 2019 r., z wyjątkiem:",
              dzieci=["art. 1 pkt 1, 2, pkt 7 lit. a tiret pierwsze, lit. b i lit. c tiret drugie oraz art. 7, które wchodzą w życie z dniem następującym po dniu ogłoszenia;",
                      "art. 1 pkt 19 i pkt 26 lit. b, które wchodzą w życie po upływie 14 dni od dnia ogłoszenia;",
                      "art. 9 ust. 5, który wchodzi w życie po upływie 3 miesięcy od dnia ogłoszenia."]) == {
        "art1/pkt1": "2018-02-10", "art1/pkt2": "2018-02-10", "art1/pkt7/lita/tir1": "2018-02-10", "art1/pkt7/litb": "2018-02-10",
        "art1/pkt7/litc/tir2": "2018-02-10", "art7": "2018-02-10", "art1/pkt19": "2018-02-24", "art1/pkt26/litb": "2018-02-24",
        "art9/ust5": "2018-05-10"}


def test_zakresy_i_litera_i():
    assert _w("Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem art. 13 pkt 1-3 i 6 oraz art. 20-22, które wchodzą w życie z dniem 1 kwietnia 2022 r.").keys() == {
        "art13/pkt1", "art13/pkt2", "art13/pkt3", "art13/pkt6", "art20", "art21", "art22"}
    assert _w("Ustawa wchodzi w życie z dniem ogłoszenia, z tym że art. 1 pkt 1 lit. h, i oraz j wchodzi w życie z dniem 1 kwietnia 2022 r.").keys() == {
        "art1/pkt1/lith", "art1/pkt1/liti", "art1/pkt1/litj"}


def test_ostatni_punkt_listy_ma_litery():
    assert _w("Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem art. 1 pkt 1 i 2 lit. a, które wchodzą w życie z dniem 1 maja 2020 r.").keys() == {
        "art1/pkt1", "art1/pkt2/lita"}


def test_wyjatek_po_dacie_ktorej_nie_znamy():
    assert _w("Ustawa wchodzi w życie z dniem określonym w komunikacie, z wyjątkiem art. 2, który wchodzi w życie z dniem uruchomienia systemu; "
              "art. 5 pkt 1, który wchodzi w życie z dniem jej ogłoszenia.") == {"art5/pkt1": "2018-02-09"}


def test_wyjatki_z_html_jak_z_calego_tekstu():
    a = '<div class="unit unit_arti pro-text" id="arti_{0}"><h3>Art.&nbsp;{0}.</h3><div class="unit-inner"><div data-template="xText">{1}</div></div></div>'
    h = "<div>" + a.format(1, "Zmiany.") + a.format(2, "Ustawa wchodzi w życie z&nbsp;dniem ogłoszenia, z&nbsp;wyjątkiem art.&nbsp;1, który wchodzi w życie z dniem 1&nbsp;maja 2019&nbsp;r.") + "</div>"
    assert J.wyjatki_z_html(h, "2018-02-09") == [((("art", "1"),), "2019-05-01")]
    assert J.wyjatki_z_html(h.replace("wchodzi", "obowiązuje"), "2018-02-09") == []


def _tj(monkeypatch, info, wyj=(), wejscie="2019-01-01"):
    a, b, c, z = "DU/2010/1", "DU/2018/1", "DU/2020/1", "DU/2017/9"
    monkeypatch.setattr(W, "obwieszczenie", lambda f: info.get(f))
    monkeypatch.setattr(W, "wyjatki_noweli", lambda *x: wyj)
    zr = {t: t for t in (a, b, c)}
    ogl = {a: "2010-01-10", z: "2017-12-01", b: "2018-01-10", c: "2020-01-10"}
    return [W.kroki_pary(x, y, {z: wejscie}, ogl, zr) for x, y in ((a, b), (b, c))]


def test_nowela_z_pkt1_dodaje_od_razu_a_uchyla_w_swoim_dniu(monkeypatch):
    i = {"DU/2018/1": {"stan": "2017-12-20", "uwzglednione": {("2017", "9")}}}
    z = "DU/2017/9"
    assert _tj(monkeypatch, i) == [[(z, None, frozenset({True}))], [(z, None, frozenset({False}))]]


def test_nowela_spoza_pkt1_czeka_w_calosci(monkeypatch):
    i = {"DU/2018/1": {"stan": "2017-12-20", "uwzglednione": {("2016", "3")}}}
    assert _tj(monkeypatch, i) == [[], [("DU/2017/9", None, frozenset({True, False}))]]


def test_przepis_z_wlasna_data_przed_stanem_wchodzi_wczesniej_niz_reszta(monkeypatch):
    p = _tj(monkeypatch, {"DU/2018/1": {"stan": "2017-12-20", "uwzglednione": {("2017", "9")}}}, ((((("art", "2"),), "2018-01-05")),))
    oba = frozenset({True, False})
    assert p == [[("DU/2017/9", "2018-01-05", oba), ("DU/2017/9", None, frozenset({True}))], [("DU/2017/9", None, frozenset({False}))]]


def test_wyjatek_noweli_spoza_pkt1_nie_wchodzi_przed_nia(monkeypatch):
    p = _tj(monkeypatch, {"DU/2018/1": {"stan": "2017-12-20", "uwzglednione": {("2016", "3")}}}, ((((("art", "2"),), "2017-12-02")),))
    oba = frozenset({True, False})
    assert p == [[], [("DU/2017/9", "2017-12-02", oba), ("DU/2017/9", None, oba)]]


def test_nowela_wymieniona_w_poprzednim_tj_dalej_sie_liczy(monkeypatch):
    # t.j. 2018 wymienia nowele, t.j. 2020 juz nie; jej wyjatek (2019-06-01) obowiazuje w 2020, choc reszta dopiero od 2025
    i = {"DU/2018/1": {"stan": "2017-12-20", "uwzglednione": {("2017", "9")}}, "DU/2020/1": {"stan": "2019-12-20", "uwzglednione": {("2019", "3")}}}
    p = _tj(monkeypatch, i, ((((("art", "2"),), "2019-06-01")),), wejscie="2025-01-01")
    assert p[1] == [("DU/2017/9", "2019-06-01", frozenset({False}))]


def test_data_przesunieta_w_przepisie_z_ustepami():
    n = {"id": "arti_2", "etykieta": "2", "rodzaj": "arti", "naglowek": "Art. 2.", "cytaty": [], "tekst": "", "dzieci": [
        {"id": f"arti_2-pass_{i}", "etykieta": str(i), "rodzaj": "pass", "naglowek": "", "cytaty": [], "dzieci": [], "tekst": t} for i, t in
        ((1, "Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem:"), (2, "art. 1, który wchodzi w życie z dniem 1 maja 2019 r."))]}

    class Plik:
        def read_text(self, **k):
            return ('<div class="unit unit_arti" id="arti_1"><h3>Art.&nbsp;1.</h3><div class="unit-inner"><div data-template="xText">W ustawie z dnia 5 stycznia 2018 r. '
                    'o testach (Dz. U. poz. 9) w art. 2 w ust. 2 wyrazy „1 maja 2019 r.” zastępuje się wyrazami „1 maja 2021 r.”.</div></div></div>')
    w = J.po_zmianach([n], P.cel_z_tytulu("Ustawa z dnia 5 stycznia 2018 r. o testach"), [Plik()])
    assert J.wyjatki(w, "2018-02-09") == [((("art", "1"),), "2021-05-01")]


def test_ogloszenie_w_dzienniku_ustaw_to_ogloszenie_ustawy():
    p = "Ustawa wchodzi w życie z dniem 1 maja 2020 r., z wyjątkiem art. 2, który wchodzi w życie "
    assert _w(p + "z dniem ogłoszenia w Dzienniku Ustaw.") == {"art2": "2018-02-09"}
    assert _w(p + "po upływie 30 dni od dnia ogłoszenia, o którym mowa w art. 3, komunikatu ministra.") == {}


def test_data_przesunieta_pozniejsza_ustawa(tmp_path):
    a = '<div class="unit unit_arti pro-text" id="arti_{0}"><h3>Art.&nbsp;{0}.</h3><div class="unit-inner"><div data-template="xText">{1}</div></div></div>'
    h = a.format(2, "Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem art. 1, który wchodzi w życie z dniem 1 maja 2019 r.")
    f = tmp_path / "y.html"
    f.write_text(a.format(1, "W ustawie z dnia 5 stycznia 2018 r. o testach (Dz. U. poz. 9) w art. 2 wyrazy „1 maja 2019 r.” zastępuje się wyrazami „1 maja 2021 r.”."), encoding="utf-8")
    cel = P.cel_z_tytulu("Ustawa z dnia 5 stycznia 2018 r. o testach")
    assert J.wyjatki_z_html(h, "2018-02-09", cel, [f]) == [((("art", "1"),), "2021-05-01")]
    assert J.wyjatki_z_html(h, "2018-02-09") == [((("art", "1"),), "2019-05-01")]


def test_operacje_wg_daty_i_rodzaju_kazda_raz(monkeypatch):
    zrobione = []
    monkeypatch.setattr(N.polecenia, "wyciagnij", lambda w, c: (
        [{"typ": "uchyl", "cel": (("art", "2"),), "zrodlo": "arti_1-pint_1"}, {"typ": "dodaj_po", "cel": (("art", "3"),), "zrodlo": "arti_1-pint_2"}],
        [{"jednostka": "arti_1-pint_3", "powod": "nowy_cel_nieczytelny", "tekst": "dodaje się coś"},
         {"jednostka": "arti_1-pint_4", "powod": "cel_nieczytelny", "tekst": "uchyla się coś"}]))
    monkeypatch.setattr(N.aplikator, "zastosuj", lambda T, op: zrobione.append(op["typ"]))
    wyj = [((("art", "1"), ("pkt", "1")), "2030-01-01")]

    def krok(f):
        zrobione.clear()
        r = N.nakladaj(None, None, None, "DU/2020/1", [], wyj, f)
        return list(zrobione), [b["jednostka"][-1] for b in r["bledy"]]
    assert krok(lambda d, dod: d is None and dod) == (["dodaj_po"], ["3"])
    assert krok(lambda d, dod: d is None and not dod) == ([], ["4"])
    assert krok(lambda d, dod: d == "2030-01-01") == (["uchyl"], [])
    assert krok(lambda d, dod: d is None or d <= "2026-12-22") == (["dodaj_po"], ["3", "4"])  # tekst na dzis (uruchom.py)
    assert krok(None) == (["uchyl", "dodaj_po"], ["3", "4"])


def test_wielka_litera_i_jeden_miesiac():
    assert _w("Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem art. 5A, który wchodzi w życie po upływie 1 miesiąca od dnia ogłoszenia.") == {"art5a": "2018-03-10"}
    assert J.sciezka_id("arti_5A-pint_2") == (("art", "5a"), ("pkt", "2"))
    assert J.sciezka_id("arti_22_1") == (("art", "22^1"),)


def test_nie_zgadujemy():
    p = "Ustawa wchodzi w życie z dniem ogłoszenia, z wyjątkiem "
    assert _w(p + "art. 2, który wchodzi w życie z dniem określonym w komunikacie.") == {}
    assert _w(p + "art. 1 pkt 6 w zakresie art. 27e ust. 1, które wchodzą w życie z dniem 1 maja 2020 r.") == {}
    assert _w(p + "art. 1 pkt 4, pkt 6 w zakresie art. 27e ust. 1, które wchodzą w życie z dniem 1 maja 2020 r.") == {"art1/pkt4": "2020-05-01"}
    assert _w(p + "art. 6 ust. 3, art. 10 ust. 2 ustawy zmienianej w art. 15, które wchodzą w życie z dniem 1 maja 2020 r.") == {}
    assert _w(p + "art. 1 pkt 31, który wchodzi w życie z dniem następującym po dniu ogłoszenia w Dzienniku Urzędowym komunikatu ministra.") == {}
    assert _w(p + "art. 2, który wchodzi w życie po upływie 30 dni od dnia ogłoszenia obwieszczenia.") == {}
    assert _w(p + "rozdziału 3, który wchodzi w życie z dniem 1 maja 2020 r.") == {}
    assert _w("Ustawa wchodzi w życie po upływie 14 dni od dnia ogłoszenia.") == {}
    assert _w(p + "art. 2, który wchodzi w życie po upływie 30 dni od dnia ogłoszenia.", ogl=None) == {}


def test_data_operacji_najdokladniejszy_wyjatek():
    w = [((("art", "1"),), "2020-01-01"), ((("art", "1"), ("pkt", "2")), "2021-01-01")]
    assert J.data_operacji("chpt_1-arti_1-pint_2-lett_b", w) == "2021-01-01"
    assert J.data_operacji("arti_1-pint_20", w) == "2020-01-01"
    assert J.data_operacji("arti_10-pint_2", w) is None
