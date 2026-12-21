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
