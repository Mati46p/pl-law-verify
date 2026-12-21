"""Narzedzie diagnoza_nakladki (Refs #101): podprzyczyny rozbieznosci "nieustalona"."""
import sys
from pathlib import Path

TOOLS = Path(__file__).resolve().parents[1]
sys.path.insert(0, str(TOOLS))
sys.path.insert(0, str(TOOLS / "nakladka"))
import diagnoza_nakladki as D  # noqa: E402

K = (("art", "5"), ("ust", "2"))
K2 = (("art", "5"), ("ust", "3"))
TEKST = "podatnik sklada deklaracje w terminie trzydziestu dni od dnia powstania obowiazku"


def test_id_przesuniete_tresc_t_j_pod_innym_id():
    a = {K2: TEKST, K: "inna tresc ust drugiego"}
    b = {K: TEKST, K2: "zupelnie nowa tresc ustepu trzeciego"}
    assert "pod art:5/ust:3" in D.id_przesuniete(K, a[K], b[K], a, b)


def test_id_przesuniete_nie_gdy_tresc_zgodna_w_obu():
    a = {K: "x y z", K2: TEKST}
    b = {K: TEKST, K2: TEKST}  # ten sam tekst legalnie dwa razy: k2 zgodna, wiec nie przesuniecie
    assert D.id_przesuniete(K, a[K], b[K], a, b) is None


def test_id_przesuniete_krotka_tresc_pomijana():
    a = {K2: "(uchylony)"}
    assert D.id_przesuniete(K, None, "(uchylony)", a, {}) is None


def test_odczyt_tj_przypis():
    assert D.odczyt_tj("tekst ustawy 12) dalej", "tekst ustawy dalej")


def test_odczyt_tj_pisownia_nie_jest_przypisem():
    assert "pisowni" in D.odczyt_tj("nie karany", "niekarany")


def test_odczyt_tj_sklejone_jednostki():
    d = D.odczyt_tj("podatnik placi podatek", "podatnik placi podatek 3) organ wydaje decyzje")
    assert d and "sklejone" in d


def test_odczyt_tj_ucieta_tresc():
    d = D.odczyt_tj("podatnik placi podatek oraz", "podatnik placi podatek oraz odsetki")
    assert d and "ucieta" in d


def test_odczyt_tj_dopisane_zdanie_nie_jest_odczytem():
    assert D.odczyt_tj("podatnik placi podatek", "podatnik placi podatek oraz odsetki od dnia wymagalnosci") is None


def test_baza_inna_wersja_tresc_w_innym_tj():
    slow = {"DU/2000/1": {K: "nowy"}, "DU/2005/2": {K: "stary"}, "DU/2010/3": {K: "nowy"}, "DU/2015/4": {K: "nowy"}}
    lan = list(slow)
    assert "DU/2000/1" in D.baza_inna_wersja(K, "stary", "nowy", slow, lan, "DU/2005/2", "DU/2010/3", ["DU/2008/9"], None)
    slow["DU/2000/1"] = {K: "stary"}
    d = D.baza_inna_wersja(K, "stary", "nowy", slow, lan, "DU/2005/2", "DU/2010/3", ["DU/2008/9"], [])
    assert d is None  # pozniejszy t.j. to nie dowod


def test_baza_inna_wersja_baza_zmieniona_bez_nowel():
    slow = {"DU/2000/1": {K: "przed"}, "DU/2005/2": {K: "baza"}, "DU/2010/3": {K: "nowy"}}
    d = D.baza_inna_wersja(K, "baza", "nowy", slow, list(slow), "DU/2005/2", "DU/2010/3", ["DU/2008/9"], [])
    assert d and "nie ma noweli" in d


def test_baza_inna_wersja_para_bez_nowel_i_brak_dowodu():
    slow = {"DU/2000/1": {K: "a"}, "DU/2010/3": {K: "b"}}
    assert "nie ma zadnej noweli" in D.baza_inna_wersja(K, "a", "b", slow, list(slow), "DU/2000/1", "DU/2010/3", [], None)
    assert D.baza_inna_wersja(K, "a", "b", slow, list(slow), "DU/2000/1", "DU/2010/3", ["DU/2005/1"], None) is None


def test_nowe_gramy_odsiewa_baze_i_wynik():
    b = "organ wydaje decyzje administracyjna w terminie miesiaca"
    assert len(D.nowe_gramy("organ wydaje decyzje", b, set())) == 4
    assert D.nowe_gramy("organ wydaje decyzje", b, D.gramy(D.slowa(b))) == []


def _nowela(tmp_path, nazwa, tresc):
    f = tmp_path / f"{nazwa}.html"
    f.write_text(f"<html><body><p>{tresc}</p></body></html>", encoding="utf-8")
    return f


def test_sklasyfikuj_reszte_para_spoza_pary_i_brak(tmp_path, monkeypatch):
    nowe = "w ustawie dodaje sie przepis o brzmieniu kierownik urzedu wydaje zaswiadczenie niezwlocznie"
    pliki = {"DU/2008/1": _nowela(tmp_path, "w_parze", "inny tekst o niczym zupelnie innym"),
             "DU/2009/2": _nowela(tmp_path, "spoza", nowe)}
    monkeypatch.setattr(D, "sciezka", lambda z: pliki.get(z))
    monkeypatch.setattr(D, "polecenie_dla", lambda z, k, cel: "polecenie rozpoznane: test")
    poz = [{"k": K, "a": None, "b": nowe, "ta": "DU/2000/1", "tb": "DU/2010/3", "nowele_pary": {"DU/2008/1"}, "gramy": D.nowe_gramy(None, nowe, set())},
           {"k": K2, "a": "x", "b": "dwa slowa", "ta": "DU/2000/1", "tb": "DU/2010/3", "nowele_pary": set(), "gramy": []}]
    wyn = []
    D.sklasyfikuj_reszte(poz, list(pliki), None, wyn)
    assert wyn[0][1] == "nowela_spoza_pary" and "miedzy_odcieta" in wyn[0][2] and wyn[0][3] == "DU/2009/2"
    assert wyn[1][1] == "brak_dowodu"


def test_sklasyfikuj_reszte_nowela_w_parze_wygrywa(tmp_path, monkeypatch):
    nowe = "kierownik urzedu wydaje zaswiadczenie niezwlocznie po zlozeniu wniosku"
    pliki = {"DU/2008/1": _nowela(tmp_path, "a", nowe), "DU/2009/2": _nowela(tmp_path, "b", nowe)}
    monkeypatch.setattr(D, "sciezka", lambda z: pliki.get(z))
    monkeypatch.setattr(D, "polecenie_dla", lambda z, k, cel: "polecenie rozpoznane: test")
    poz = [{"k": K, "a": None, "b": nowe, "ta": "DU/2000/1", "tb": "DU/2010/3", "nowele_pary": {"DU/2008/1"}, "gramy": D.nowe_gramy(None, nowe, set())}]
    wyn = []
    D.sklasyfikuj_reszte(poz, list(pliki), None, wyn)
    assert wyn[0][1] == "nowela_w_parze_niezastosowana" and wyn[0][3] == "DU/2008/1"


def test_zbierz_udzialy_top_i_zgodnosc():
    w = [{"akt": "DU/2000/1", "razem": 3, "miernik_nieustalona": 3, "podprzyczyny": {"brak_dowodu": 2, "odczyt_tj": 1}, "noweli": [], "probki": {"odczyt_tj": [("k1", {"x": 1})]}},
         {"akt": "DU/2001/2", "razem": 1, "miernik_nieustalona": 1, "podprzyczyny": {"brak_dowodu": 1}, "noweli": [["nowela_spoza_pary", "DU/1999/9", 1]], "probki": {}}]
    pom = {"akty": [{"akt": "DU/2000/1", "przyczyny": {"nieustalona": 3}}, {"akt": "DU/2001/2", "przyczyny": {"nieustalona": 1}}]}
    o = D.zbierz(w, 5, pom)
    assert o["podsumowanie"]["podprzyczyny"]["brak_dowodu"] == {"liczba": 3, "udzial": 0.75}
    assert o["top20_aktow"][0]["akt"] == "DU/2000/1" and o["zgodnosc_z_pomiarem"]["akty_z_roznica"] == []
    assert o["probki"]["odczyt_tj"] == [{"x": 1}]
