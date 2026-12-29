"""Poprawki odczytu po kontroli 100 (Refs #123)."""
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))

import parse_act  # noqa: E402
import przeterminowanie  # noqa: E402
from tekst_do_html import konwertuj  # noqa: E402


def _parsuj(tmp_path, tekst):
    f = tmp_path / "a.html"
    f.write_text(konwertuj(tekst), encoding="utf-8")
    return parse_act.parsuj(str(f))


def _wewn(tmp_path, tekst):
    return [(o["art"], o["ust"], o["pkt"], o["lit"]) for o in _parsuj(tmp_path, tekst)["odeslania"]]


def _ids(tmp_path, tekst):
    return [j["id"] for j in _parsuj(tmp_path, tekst)["jednostki"]]


def test_zepsute_1a_w_wyliczeniu_nie_ucina_nazwy_aktu(tmp_path):
    w = _wewn(tmp_path, "Art. 1. Nie stosuje się przepisów art. 13 ust. 1, la, 4 i 8– 11 oraz art. 17 ust. 3a ustawy z dnia 8 grudnia 2006 r. o wsparciu.")
    assert ("13", "1", None, None) not in w


def test_oraz_rozdzialow_po_wylaczeniu(tmp_path):
    w = _wewn(tmp_path, "Art. 1. Stosuje się przepisy art. 12 i rozdziału 11 – z wyłączeniem art. 200, oraz rozdziałów 21–23 ustawy z dnia 29 sierpnia 1997 r. – Ordynacja podatkowa.")
    assert ("12", None, None, None) not in w


def test_wylaczenie_po_w_tym_rozporzadzeniu(tmp_path):
    w = _wewn(tmp_path, "Art. 1. Stosuje się środki z rozporządzenia Rady (WE) nr 765/2006, na zasadach określonych w tym rozporządzeniu, z wyłączeniem art. 1fb, art. 1fc i art. 7;")
    assert w == []


def test_wyjatek_przed_nazwa_ustawy(tmp_path):
    w = _wewn(tmp_path, "Art. 5. Stosuje się, z wyjątkiem art. 10 i art. 18, ustawę z dnia 25 września 1981 r. o przedsiębiorstwach.")
    assert w == []


def test_akt_dopiero_w_punkcie(tmp_path):
    w = _wewn(tmp_path, "Art. 21a. Kontroluje podmioty, o których mowa w art. 13 ust. 2:\n1) lit. c oraz ust. 5 rozporządzenia 2019/4;")
    assert ("13", "2", None, None) not in w


def test_numer_z_litera_l_przekreslone(tmp_path):
    assert ("106ł", None, None, None) in _wewn(tmp_path, "Art. 1. Stosuje się art. 106ł.")


def test_kwota_po_myslniku(tmp_path):
    w = _wewn(tmp_path, "Art. 1. Refundacja, o której mowa w art. 18 – 306 000 000,00 zł;")
    assert [x[0] for x in w] == ["18"]


def test_ustepy_doklejone_do_punktu(tmp_path):
    ids = _ids(tmp_path, "Art. 13.\n1. Informacje dotyczące:\n1) zmian;\n2) działań. 2. Pracodawca przekazuje. 3. Pracodawca informuje.")
    assert {"arti_13-para_2", "arti_13-para_3"} <= set(ids)


def test_litery_wprost_pod_ustepem(tmp_path):
    ids = _ids(tmp_path, "Art. 129g.\n1. Ujawnianie naruszeń:\na) prędkości,\nb) sygnałów.")
    assert {"arti_129g-para_1-lett_a", "arti_129g-para_1-lett_b"} <= set(ids)


def test_niedomkniety_cudzyslow_definicji(tmp_path):
    ids = _ids(tmp_path, "Art. 8a.\n1. Zgodnie z rozporządzeniem, zwanym dalej „rozporządzeniem nr 1272/2008;\n2. Dalej.")
    assert "arti_8a-para_2" in ids


def test_nowy_artykul_po_uchylonym_o_tym_samym_numerze(tmp_path):
    j = _parsuj(tmp_path, "### Art. 31a. (uchylony)\nRozdział 4a Ochrona\n### Art. 31a.\n1. Rzecz może zostać objęta ochroną.")["jednostki"]
    assert not any(x["uchylona"] for x in j)
    assert [x["id"] for x in j] == ["arti_31a", "arti_31a-para_1"]


def _terminy(jednostki):
    return [u["adres"] for u in przeterminowanie.przeterminowane_jednostek(jednostki, "DU/1/1")]


def _j(i, t, u=False):
    return {"id": i, "tekst": t, "uchylona": u}


def test_termin_przepisu_uchylanej_ustawy():
    assert _terminy([_j("arti_82", "1. Traci moc ustawa z dnia 6 lipca 1995 r. o PKP, z wyjątkiem art. 46a, który obowiązuje do dnia 31 grudnia 2000 r.")]) == []
    assert _terminy([_j("arti_69", "Art. 69. Traci moc ustawa z dnia 9 maja 1991 r. o zatrudnianiu, z tym że:"),
                     _j("arti_69-pint_1", "1) art. 4 obowiązuje do dnia 31 grudnia 1998 r.;")]) == []


def test_termin_wlasnego_przepisu_zostaje():
    assert _terminy([_j("arti_5", "Art. 5. Art. 3 obowiązuje do dnia 31 grudnia 1998 r.")]) == ["arti_5"]


def test_budzet_na_rok():
    assert _terminy([_j("arti_33", "2. Budżety uchwalone na 1990 r. przez rady obowiązują do dnia 31 grudnia 1990 r.")]) == []


def test_termin_przepisu_juz_uchylonego():
    assert _terminy([_j("arti_153", "Art. 153. (utracił moc)", True),
                     _j("arti_164", "Art. 164. Przepisy art. 153 obowiązują do dnia 31 grudnia 2021 r.")]) == []


def test_powtorzony_numer_bez_uchylenia_nie_gubi_tekstu():
    h = konwertuj("### Art. 1. Pierwszy.\n### Art. 2. Pierwotny.\n### Art. 2. Drugi wiersz.\nDalszy ciąg.\n### Art. 3. Trzeci.\n")
    art2 = h[h.index('id="arti_2"'):h.index('id="arti_3"')]
    assert "Drugi wiersz" in art2.split("</div>")[0] and "<p>" not in art2


def test_skrot_przed_numerem_nie_zaczyna_ustepu():
    h = konwertuj("### Art. 1.\n1. Opłaty:\n1) ustala się zgodnie z tab. 2. Stawki podano niżej;\n2) inne.\n")
    assert 'id="arti_1-para_2"' not in h
