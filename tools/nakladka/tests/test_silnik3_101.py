"""Silnik nakladki, runda 3: zamiana wyrazow w calej ustawie i w wielu miejscach z kwalifikatorami (Refs #101)."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import polecenia as P  # noqa: E402
from jednostki import Tekst  # noqa: E402


def parsuj(tekst, scope=()):
    ctx = P.Ctx({})
    P.przetworz({"id": "x", "rodzaj": "pint", "etykieta": "1", "tekst": tekst, "dzieci": [], "cytaty": []}, scope, ctx)
    return ctx.ops, [n["powod"] for n in ctx.nierozp]


def test_zamiana_w_calej_ustawie_z_odmiana():
    ops, bl = parsuj("użyte w ustawie w różnych przypadkach wyrazy „Minister Pracy” zastępuje się odpowiednio "
                     "użytymi w tych samych przypadkach wyrazami „Minister Rodziny”.")
    assert bl == [] and len(ops) == 1 and ops[0]["cel"] == () and ops[0]["typ"] == "zamien_wyrazy"
    assert (ops[0]["szukaj"], ops[0]["zamien"]) == ("Minister Pracy", "Minister Rodziny")


def test_skreslenie_w_calej_ustawie():
    ops, bl = parsuj("skreśla się użyte w ustawie wyrazy „lub świadectw”;")
    assert bl == [] and ops[0]["typ"] == "skresl_wyrazy" and ops[0]["cel"] == ()


def test_wiele_miejsc_z_kwalifikatorami_dziedziczy_zakres():
    ops, bl = parsuj("w art. 6 w ust. 2 we wprowadzeniu do wyliczenia, w art. 8 w ust. 5 w zdaniu drugim, "
                     "w art. 9 w ust. 4 i 6 wyrazy „a b” zastępuje się wyrazami „c d”.")
    assert bl == []
    assert [(o["typ"], o["cel"]) for o in ops] == [
        ("zamien_wyrazy", (("art", "6"), ("ust", "2"))), ("zdanie_wyrazy", (("art", "8"), ("ust", "5"))),
        ("zamien_wyrazy", (("art", "9"), ("ust", "4"))), ("zamien_wyrazy", (("art", "9"), ("ust", "6")))]
    assert ops[0]["wiersz"] == "pierwszy" and ops[1]["nr"] == 2
    ops, bl = parsuj("w art. 25 w ust. 4 w zdaniu drugim i w ust. 6 w zdaniu drugim oraz w art. 41 w ust. 5 w zdaniu drugim "
                     "wyrazy „a” zastępuje się wyrazami „c”.")
    assert bl == [] and [o["cel"] for o in ops] == [(("art", "25"), ("ust", "4")), (("art", "25"), ("ust", "6")), (("art", "41"), ("ust", "5"))]


TEKST = "\n".join(["Art. 1. Minister Pracy wydaje akt.", "Art. 2. Minister Pracy wydaje, w którym:", "1) Minister Pracy kontroluje;"])


def test_aplikator_cala_ustawa_i_wprowadzenie():
    T = Tekst(TEKST)
    assert aplikator.zastosuj(T, {"typ": "zamien_wyrazy", "cel": (), "szukaj": "Minister Pracy", "zamien": "Minister Rodziny"}) is None
    assert all("Minister Rodziny" in w for w in T.linie) and not any("Minister Pracy" in w for w in T.linie)
    T = Tekst(TEKST)
    op = {"typ": "zamien_wyrazy", "cel": (("art", "2"),), "szukaj": "Minister Pracy", "zamien": "X", "wiersz": "pierwszy"}
    assert aplikator.zastosuj(T, op) is None
    assert "X" in T.linie[1] and "Minister Pracy" in T.linie[2]


def test_uchylenie_lit_i_i_interpunkcja_z_uchyleniem():
    sc = (("art", "5"), ("ust", "1"))
    ops, bl = parsuj("w pkt 3 uchyla się lit. i;", sc)
    assert bl == [] and ops[0]["cel"][-1] == ("lit", "i")
    ops, bl = parsuj("w pkt 6 średnik zastępuje się kropką i uchyla się pkt 7-10,", sc)
    assert bl == [] and [o["typ"] for o in ops] == ["interpunkcja"] + ["uchyl"] * 4


def test_tytul_przeredagowany_ta_sama_data():
    cel = {"data": "5 sierpnia 2015", "ogon": "o rozpatrywaniu reklamacji przez podmioty rynku finansowego, o Rzeczniku Finansowym i o Funduszu Edukacji Finansowej"}
    ok = "w ustawie z dnia 5 sierpnia 2015 r. o rozpatrywaniu reklamacji przez podmioty rynku finansowego i o rzeczniku finansowym (dz. u. poz. 1348) w art. 20 ust. 4 otrzymuje brzmienie:"
    assert P.usun_naglowek(ok, cel) == ("w art. 20 ust. 4 otrzymuje brzmienie:", True)
    inna = "w ustawie z dnia 5 sierpnia 2015 r. o nadzorze makroostrożnościowym nad systemem finansowym (dz. u. poz. 1934) w art. 14 ust. 2 otrzymuje brzmienie:"
    assert P.usun_naglowek(inna, cel)[1] is False
