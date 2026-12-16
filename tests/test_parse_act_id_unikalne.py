"""Id jednostek unikalne w akcie (Refs #77): dubel surowego id z ISAP dostaje sufiks ~k, usterka zrodla zostaje."""
import os
import sys

KORZEN = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
sys.path.insert(0, os.path.join(KORZEN, "tools"))
import parse_act  # noqa: E402


def jedn(jid, tekst, rodzaj="pint"):
    return (f'<div class="unit unit_{rodzaj} pro-text false" id="{jid}"><div class="unit-inner">'
            f'<div CLASS="pro-text">{tekst}</div></div></div>')


def parsuj(tmp_path, *jednostki):
    p = tmp_path / "a.html"
    p.write_text("<html><body>" + "".join(jednostki) + "</body></html>", encoding="utf-8")
    return parse_act.parsuj(str(p))


def test_dubel_w_tresci_ma_unikalne_id_i_usterke(tmp_path):
    w = parsuj(tmp_path, jedn("arti_8", "Art. 8. x", "arti"), jedn("arti_8-pint_1", "1) a"), jedn("arti_8-pint_1", "1) b"))
    ids = [j["id"] for j in w["jednostki"]]
    assert ids == ["arti_8", "arti_8-pint_1", "arti_8-pint_1~2"]
    assert [(u["rodzaj"], u["id_html"]) for u in w["usterki_zrodla"] if u["rodzaj"] == "id_zdublowany"] == [
        ("id_zdublowany", "arti_8-pint_1")]


def test_none_bez_numeru_nie_zlewa_sie(tmp_path):
    w = parsuj(tmp_path, jedn("none_", "Czesc ogolna", "none"), jedn("none_", "Czesc szczegolna", "none"))
    assert len({j["id"] for j in w["jednostki"]}) == 2
