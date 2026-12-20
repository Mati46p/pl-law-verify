"""Silnik nakladki: ogon tytulu, konstrukcje strukturalne, sklejone etykiety (Refs #101)."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402

CEL_FUNDUSZE = {"data": "27 maja 2004",
                "ogon": "o funduszach inwestycyjnych i zarządzaniu alternatywnymi funduszami inwestycyjnymi"}


def test_dawny_tytul_ustawy_z_adresem_publikacyjnym():
    s = "w ustawie z dnia 27 maja 2004 r. o funduszach inwestycyjnych (dz. u. nr 146, poz. 1546, z późn. zm.) w art. 5 skreśla się ust. 2"
    reszta, znal = P.usun_naglowek(s, CEL_FUNDUSZE)
    assert znal and reszta == "w art. 5 skreśla się ust. 2"


def test_dawny_tytul_inna_ustawa_z_ta_sama_data_nie_pasuje():
    s = "w ustawie z dnia 27 maja 2004 r. o rachunkowości (dz. u. nr 1, poz. 2) w art. 5 skreśla się ust. 2"
    assert P.usun_naglowek(s, CEL_FUNDUSZE) == (s, False)


def test_prefiks_tytulu_bez_adresu_nie_wystarcza():
    s = "w ustawie z dnia 27 maja 2004 r. o funduszach inwestycyjnych kapitałowych w art. 5 skreśla się ust. 2"
    assert P.usun_naglowek(s, CEL_FUNDUSZE)[1] is False


def test_tytul_o_zmianie_bez_tolerancji():
    cel = {"data": "1 stycznia 2000", "ogon": "o zmianie ustawy - kodeks cywilny oraz ustawy - prawo dewizowe"}
    s = "w ustawie z dnia 1 stycznia 2000 r. o zmianie ustawy - kodeks cywilny (dz. u. nr 1, poz. 2) w art. 5 skreśla się ust. 2"
    assert P.usun_naglowek(s, cel)[1] is False


def test_kodeks_karny_nie_jest_kodeksem_karnym_wykonawczym():
    cel = {"data": "6 czerwca 1997", "ogon": "- kodeks karny wykonawczy."}
    s = "w ustawie z dnia 6 czerwca 1997 r. - kodeks karny (dz. u. nr 88, poz. 553) w art. 5 skreśla się ust. 2"
    assert P.usun_naglowek(s, {"data": cel["data"], "ogon": "kodeks karny wykonawczy"})[1] is False


# --- konstrukcje strukturalne ---
def wezel(tekst, dzieci=(), cytaty=(), uid="x"):
    return {"id": uid, "rodzaj": "pint", "etykieta": "1", "tekst": tekst, "dzieci": list(dzieci), "cytaty": list(cytaty)}


def jedn(rodzaj, etyk, tekst, dzieci=()):
    return ("jednostka", {"id": "c", "rodzaj": rodzaj, "etykieta": etyk, "tekst": tekst, "dzieci": list(dzieci), "cytaty": []})


def parsuj(w, scope=()):
    ctx = P.Ctx({})
    P.przetworz(w, scope, ctx)
    return ctx.ops, [n["powod"] for n in ctx.nierozp]


def zastosuj_wszystko(T, ops):
    return [aplikator.zastosuj(T, op) for op in ops]


def sciezki(T):
    return [("/".join(f"{k}:{v}" for k, v in u.sciezka)) for u in T.jednostki]


def test_po_rozdziale_dodaje_sie_rozdzial_wstawia_artykuly_wg_numerow():
    T = Tekst("Art. 39o. Stary.\nArt. 40. Dalej.\n")
    art39p = jedn("arti", "39p", "", dzieci=[jedn("pass", "1", "Pierwszy ustep.")[1]])[1]
    chpt = jedn("chpt", "6a", "", dzieci=[art39p, jedn("arti", "39q", "Nowy 39q.")[1]])
    w = wezel("po rozdziale 6 dodaje się rozdział 6a w brzmieniu:", cytaty=[[chpt]])
    ops, bl = parsuj(w)
    assert bl == [] and len(ops) == 1 and ops[0]["tryb"] == "sort"
    assert zastosuj_wszystko(T, ops) == [None]
    assert sciezki(T) == ["art:39o", "art:39p", "art:39p/ust:1", "art:39q", "art:40"]


def test_tytul_rozdzialu_otrzymuje_brzmienie_nie_zmienia_jednostek():
    T = Tekst("Art. 1. Tekst.\n")
    ops, bl = parsuj(wezel("tytuł rozdziału 4 otrzymuje brzmienie: „Gospodarka finansowa Zasobu”;"))
    assert bl == [] and [o["typ"] for o in ops] == ["zmiana_naglowka"]
    assert zastosuj_wszystko(T, ops) == [None] and T.linie == ["Art. 1. Tekst."]


def test_skreslenie_naglowka_rozdzialu_i_dodanie_artykulu():
    T = Tekst("Art. 2a. Stary.\nArt. 3. Dalej.\n")
    w = wezel("po art. 2a skreśla się wyrazy „Rozdział 2 Agencja Nieruchomości Rolnych” i dodaje się art. 2b w brzmieniu:",
              cytaty=[[jedn("arti", "2b", "Nowy 2b.")]])
    ops, bl = parsuj(w)
    assert bl == [] and [o["typ"] for o in ops] == ["zmiana_naglowka", "dodaj_po"]
    zastosuj_wszystko(T, ops)
    assert sciezki(T) == ["art:2a", "art:2b", "art:3"]


def test_oznaczenie_tresci_art_z_pkt_jako_ust_1_i_pkt_11b_po_11a():
    T = Tekst("Art. 5. Dochodami są:\n1) pierwszy;\n11a) jedenasty a;\n12) dwunasty.\n")
    w = wezel("dotychczasową treść oznacza się jako ust. 1 oraz po pkt 11a dodaje się pkt 11b w brzmieniu:",
              cytaty=[[jedn("pint", "11b", "jedenasty b;")]])
    ops, bl = parsuj(w, (("art", "5"),))
    assert bl == [] and [o["typ"] for o in ops] == ["oznacz_tresc", "dodaj_po"]
    assert zastosuj_wszystko(T, ops) == [None, None]
    assert sciezki(T) == ["art:5", "art:5/ust:1", "art:5/ust:1/pkt:1", "art:5/ust:1/pkt:11a", "art:5/ust:1/pkt:11b",
                          "art:5/ust:1/pkt:12"]
    assert T.linie[1] == "1. Dochodami są:"


def test_dotychczasowa_tresc_art_n_oznacza_sie_jako_ust_1_i_dodaje_ust_2():
    T = Tekst("Art. 36. Stara tresc.\nArt. 37. Dalej.\n")
    w = wezel("dotychczasową treść art. 36 oznacza się jako ust. 1 i dodaje się ust. 2 w brzmieniu:",
              cytaty=[[jedn("pass", "2", "Nowy ustep.")]])
    ops, bl = parsuj(w)
    assert bl == [] and [o["typ"] for o in ops] == ["oznacz_tresc", "dodaj_po"]
    assert zastosuj_wszystko(T, ops) == [None, None]
    assert sciezki(T) == ["art:36", "art:36/ust:1", "art:36/ust:2", "art:37"]


def test_oznaczenie_i_zmiana_wyrazow_w_ustepie_tym():
    T = Tekst("Art. 7. Decyzja decyzji urzędu.\n")
    ops, bl = parsuj(wezel("w art. 7 dotychczasową treść oznacza się jako ust. 1 i w ustępie tym po wyrazie „decyzji” dodaje się wyraz „Prezesa”,"))
    assert bl == [] and [o["typ"] for o in ops] == ["oznacz_tresc", "zamien_wyrazy"]
    assert ops[1]["cel"] == (("art", "7"), ("ust", "1"))
    assert zastosuj_wszystko(T, ops) == [None, None]
    assert "decyzji Prezesa urzędu" in T.tekst()


def test_oznaczenie_art_z_ustepami_nadal_nieobslugiwane():
    T = Tekst("Art. 5.\n1. A.\n2. B.\n")
    ops, bl = parsuj(wezel("w art. 5 dotychczasową treść oznacza się jako ust. 1"))
    assert aplikator.zastosuj(T, ops[0]) == "oznaczenie_nieobslugiwane"
