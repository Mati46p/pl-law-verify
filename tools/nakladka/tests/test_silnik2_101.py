"""Silnik nakladki, runda 2: cytat inline po dwukropku, kwalifikatory odmiany (Refs #101)."""
import sys
from pathlib import Path

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import polecenia as P  # noqa: E402


def wezel(tekst, dzieci=(), uid="x"):
    return {"id": uid, "rodzaj": "pint", "etykieta": "1", "tekst": tekst, "dzieci": list(dzieci), "cytaty": []}


def parsuj(tekst, scope=()):
    ctx = P.Ctx({})
    P.przetworz(wezel(tekst), scope, ctx)
    return ctx.ops, [n["powod"] for n in ctx.nierozp]


def test_otrzymuje_brzmienie_z_dwukropkiem_przed_cytatem_inline():
    ops, bl = parsuj("w art. 607s § 5 otrzymuje brzmienie: „§ 5. Wykonanie kary odbywa się według przepisów prawa polskiego.”;")
    assert bl == [] and len(ops) == 1 and ops[0]["typ"] == "zastap_jednostke"
    assert ops[0]["cel"] == (("art", "607s"), ("ust", "5"))
    assert ops[0]["tresc"][0][:2] == ("ust", "5")


def test_uzyte_w_roznych_przypadkach_zamiana_wyrazow_w_wielu_celach():
    ops, bl = parsuj("użyty w art. 51b, w art. 51f w ust. 2, w różnej liczbie i przypadku, wyraz „wojewoda” zastępuje się "
                     "użytymi w odpowiedniej liczbie i przypadku wyrazami „marszałek województwa”.")
    assert bl == [] and [o["cel"] for o in ops] == [(("art", "51b"),), (("art", "51f"), ("ust", "2"))]
    assert ops[0]["typ"] == "zamien_wyrazy" and ops[0]["szukaj"] == "wojewoda" and ops[0]["zamien"] == "marszałek województwa"


def test_zdanie_wstepne_to_wprowadzenie_do_wyliczenia():
    w = wezel("w ust. 2 zdanie wstępne otrzymuje brzmienie:")
    w["cytaty"] = [[("tekst", "Nowe zdanie wstępne, w którym:")]]
    ctx = P.Ctx({})
    P.przetworz(w, (("art", "5"),), ctx)
    assert [o["typ"] for o in ctx.ops] == ["zastap_wprowadzenie"] and ctx.ops[0]["cel"] == (("art", "5"), ("ust", "2"))
    ops, bl = parsuj("w ust. 5 w zdaniu wstępnym wyrazy „A” zastępuje się wyrazami „B”")
    assert bl == [] and ops[0]["typ"] == "zamien_wyrazy" and ops[0]["wiersz"] == "pierwszy"


def test_interpunkcja_po_lit_srednik_przecinek_i_dodaje_lit():
    ops, bl = parsuj("w art. 4 w ust. 1 w pkt 1 po lit. d średnik zastępuje się przecinkiem i dodaje lit. e w brzmieniu:")
    assert bl == ["brak_cytatu"]  # sama interpunkcja zostaje, brak cytatu lit. e (w teście nie ma węzła cytatu)
    assert ops[0]["typ"] == "interpunkcja" and ops[0]["cel"] == (("art", "4"), ("ust", "1"), ("pkt", "1"), ("lit", "d"))
    assert (ops[0]["z"], ops[0]["do"]) == (";", ",")


def test_dodaje_sie_przecinek_bez_na_koncu_i_skresla_przecinek_i_uchyla():
    ops, bl = parsuj("w art. 4a w ust. 5 w pkt 6 dodaje się przecinek i dodaje się pkt 7 w brzmieniu:")
    assert ops and ops[0]["typ"] == "interpunkcja" and ops[0]["do"] == ","
    ops, bl = parsuj("w art. 15l w pkt 4 w lit. d skreśla się przecinek i uchyla się lit. e.")
    assert bl == [] and [o["typ"] for o in ops] == ["interpunkcja", "uchyl"]
    assert (ops[0]["z"], ops[0]["do"]) == (",", "") and ops[1]["cel"][-1] == ("lit", "e")


def test_skresla_sie_przecinek_i_wyrazy_oraz_po_wyrazach_przecinek_i_wyrazy():
    ops, bl = parsuj("w art. 411 w pkt 3 skreśla się przecinek i wyrazy „chyba że wygasło”;")
    assert bl == [] and ops[0]["typ"] == "skresl_wyrazy" and ops[0]["szukaj"] == ", chyba że wygasło"
    ops, bl = parsuj("w art. 103 w ust. 2 po wyrazach „art. 64” dodaje się przecinek oraz wyrazy „art. 64a albo art. 64b”;")
    assert bl == [] and ops[0]["typ"] == "zamien_wyrazy" and ops[0]["zamien"] == "art. 64, art. 64a albo art. 64b"


def test_etykiety_liter_z_nawiasem():
    ops, bl = parsuj("w ust. 2 w pkt 2 skreśla się lit. a).")
    assert bl == [] and ops[0]["typ"] == "usun" and ops[0]["cel"] == (("ust", "2"), ("pkt", "2"), ("lit", "a"))
    ops, bl = parsuj("w ust. 4 w pkt 1 w lit. a) i b) wyrazy „400 000 zł” zastępuje się wyrazami „250 000 euro”;")
    assert bl == [] and [o["cel"][-1] for o in ops] == [("lit", "a"), ("lit", "b")]


def test_brakujace_albo_sklejone_w_przed_brzmieniu():
    for t in ("po art. 34 dodaje się art. 34a i art. 34b brzmieniu:", "po art. 8 dodaje się art. 8a-8e wbrzmieniu:",
              "po art. 34 dodaje się art. 34a w brzmieniu:"):
        w = wezel(t)
        w["cytaty"] = [[("jednostka", {"id": "c", "rodzaj": "arti", "etykieta": "34a", "tekst": "Treść.", "dzieci": [], "cytaty": []})]]
        ctx = P.Ctx({})
        P.przetworz(w, (), ctx)
        assert ctx.nierozp == [] and ctx.ops and ctx.ops[0]["typ"] == "dodaj_po", t
