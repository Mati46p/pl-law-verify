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
