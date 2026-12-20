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
