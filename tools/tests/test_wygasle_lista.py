import sys
import pathlib

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parent.parent))
from wygasle_lista import adres_z_id, ostatnia_data, zloz  # noqa: E402


def _o(przepis, ocena="tak", powod="Dotyczył tylko 2019 r.", koniec="2019-12-31", eli="DU/2018/1"):
    return {"id": przepis, "eli": eli, "przepis": przepis, "data_konca": koniec, "cytat": "c " + przepis, "ocena": ocena, "powod": powod}


def _z(przepis, eli="DU/2010/9", werdykt="trafne", rodzaj="przeterminowany"):
    return {"id": "z" + przepis, "eli": eli, "przepis": przepis, "rodzaj": rodzaj, "werdykt": werdykt, "powod": "p", "dowod": "d"}


def test_punkty_jednego_ustepu_to_jeden_wpis():
    [w] = zloz([_o("art. 5 ust. 1 pkt 1"), _o("art. 5 ust. 1 pkt 2", powod="Dotyczył tylko 2020 r.", koniec="2020-12-31"),
                _o("art. 5 ust. 1 pkt 3", "nie", None)], [])
    assert w["przepis"] == "art. 5 ust. 1 pkt 1, 2" and w["data_konca"] == "2020-12-31"
    assert w["powod"] == "Wszystkie okresy podane w tych punktach minęły, ostatni w 2020 r."


def test_adres_nie_szerszy_niz_ocenione_litery():
    adres = lambda *p: zloz([_o("art. 68c ust. 2 " + x) for x in p], [])[0]["przepis"]
    assert adres("pkt 1 lit. a", "pkt 2 lit. a", "pkt 2 lit. b") == "art. 68c ust. 2 pkt 1 lit. a, pkt 2 lit. a, b"
    assert adres("pkt 1 lit. a", "pkt 1") == "art. 68c ust. 2 pkt 1"
    assert adres("pkt 1", "pkt 2 lit. a", "pkt 3") == "art. 68c ust. 2 pkt 1, pkt 2 lit. a, pkt 3"


def test_osobne_ustepy_zostaja_osobno_i_w_kolejnosci_liczbowej():
    assert [w["przepis"] for w in zloz([_o("art. 10"), _o("art. 2 ust. 1"), _o("art. 2 ust. 1a")], [])] == ["art. 2 ust. 1", "art. 2 ust. 1a", "art. 10"]


def test_starsza_ocena_uzupelnia_ale_nie_przebija_nowej():
    lista = zloz([_o("art. 7 ust. 2", "nie", None, eli="DU/2010/9")], [_z("arti_7-para_2"), _z("arti_8"), _z("arti_9", werdykt="pozorne"), _z("art. 3", rodzaj="uznany_niezgodny")])
    assert [w["przepis"] for w in lista] == ["art. 8"]


def test_adres_z_id():
    assert adres_z_id("arti_66-para_2b-pint_1") == "art. 66 ust. 2b pkt 1"
    assert adres_z_id("chpt_5-para_46-pass_1") == "§ 46 ust. 1" and adres_z_id("§ 3 ust. 1") == "§ 3 ust. 1"


def test_data_z_powodu():
    assert ostatnia_data("od 1 stycznia 2005 r. tylko do 31 grudnia 2006 r.") == "2006-12-31" and ostatnia_data("dawno temu") is None
    assert ostatnia_data("tylko do końca 2006 r.") == "2006-12-31" and ostatnia_data("w latach 1999-2001, więc") == "2001-12-31"


def test_link_z_numerem_dziennika(tmp_path):
    from export_prawo import adresy_isap
    (tmp_path / "2004").mkdir()
    (tmp_path / "2004" / "567.json").write_text('{"address": "WDU20040600567"}', encoding="utf-8")
    assert adresy_isap({"DU/2004/567", "DU/2004/1"}, tmp_path) == {"DU/2004/567": "https://isap.sejm.gov.pl/isap.nsf/DocDetails.xsp?id=WDU20040600567"}
