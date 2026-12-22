"""Polecenia na calych rozdzialach/dzialach, czesc wspolna wyliczen, zdania, dopiski na koncu jednostki, etykiety i zakresy (Refs #101).
Polecenia z realnych nowel; teksty bazowe skrocone."""
import sys
from pathlib import Path

import pytest

AQ = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(AQ.parent))
sys.path.insert(0, str(AQ))
import aplikator  # noqa: E402
import eli  # noqa: E402
import odmiana  # noqa: E402
import polecenia as P  # noqa: E402
import struktura  # noqa: E402
from jednostki import Tekst  # noqa: E402


def _wezel(tekst, cytaty=(), dzieci=()):
    return {"id": "arti_1-pint_1", "rodzaj": "pint", "etykieta": "1", "tekst": tekst, "cytaty": [list(cytaty)] if cytaty else [], "dzieci": list(dzieci)}


def _j(rodzaj, et, tekst="", dzieci=()):
    return ("jednostka", {"id": f"{rodzaj}_{et}", "rodzaj": rodzaj, "etykieta": et, "tekst": tekst, "cytaty": [], "dzieci": [d[1] for d in dzieci]})


def _ops(tekst, cytaty=(), dzieci=()):
    ctx = P.Ctx({})
    P.przetworz(_wezel(tekst, cytaty, dzieci), (), ctx)
    return ctx


def _naloz(T, tekst, cytaty=(), dzieci=()):
    """Bledy parsera i aplikatora po nalozeniu jednego polecenia."""
    ctx = _ops(tekst, cytaty, dzieci)
    return [n["powod"] for n in ctx.nierozp] + [b for b in (aplikator.zastosuj(T, op) for op in ctx.ops) if b]


def _arty(T):
    return [u.sciezka[0][1] for u in T.jednostki if len(u.sciezka) == 1]


ID = {"1": "bran_I-chpt_1-arti_1", "2": "bran_I-chpt_2-arti_2", "3": "bran_II-chpt_1-arti_3", "4": "bran_II-chpt_1-arti_4",
      "5": "bran_II-chpt_2-arti_5", "6": "bran_III-arti_6"}


def _baza():
    return Tekst("".join(f"Art. {k}. Tresc {k}.\n" for k in ID), struktura.z_eli([{"etykieta": k, "id": v} for k, v in ID.items()]))


# --- struktura ---
@pytest.mark.parametrize("a,b", [("IIIa", "iiia"), ("X", "dziesiątym"), ("VI_1", "VI^1"), ("PIERWSZA", "pierwszej"), ("XIIIA", "xiiia"), ("IV", "4")])
def test_kanon_rowne(a, b):
    assert struktura.kanon(a) == struktura.kanon(b)


def test_kanon_rozne():
    assert len({struktura.kanon(x) for x in ("I", "Ia", "II", "V", "VI", "VI^1", "WSTĘPNY")}) == 7


def test_uchylenie_rozdzialu_usuwa_jego_artykuly():
    T = _baza()
    assert _naloz(T, "w dziale II uchyla się rozdział 1;") == []
    assert _arty(T) == ["1", "2", "5", "6"]


def test_uchylenie_zakresu_i_listy():
    T = _baza()
    assert _naloz(T, "uchyla się dział I i II;") == []
    assert _arty(T) == ["6"]


def test_rozdzial_niejednoznaczny_albo_nieznany_nie_zmienia_tekstu():
    T = _baza()
    przed = T.tekst()
    assert _naloz(T, "uchyla się rozdział 1;") == ["struktura_niejednoznaczna"]
    assert _naloz(T, "uchyla się rozdział 7;") == ["struktura_nie_znaleziona"]
    assert T.tekst() == przed


def test_nowe_brzmienie_rozdzialu():
    T = _baza()
    cyt = [_j("chpt", "1", dzieci=[_j("arti", "3", "Nowa 3."), _j("arti", "3a", "Nowa 3a.")])]
    assert _naloz(T, "w dziale II rozdział 1 otrzymuje brzmienie:", cyt) == []
    assert _arty(T) == ["1", "2", "3", "3a", "5", "6"] and "Nowa 3a." in T.tekst()
    assert _naloz(T, "w dziale II uchyla się rozdział 1;") == []  # artykuly z cytatu naleza do rozdzialu 1
    assert _arty(T) == ["1", "2", "5", "6"]


def test_dodanie_dzialow_z_rozdzialami_i_kontekst_z_polecenia_nadrzednego():
    T = _baza()
    cyt = [_j("bran", "IIa", dzieci=[_j("chpt", "1", dzieci=[_j("arti", "5a", "A.")]), _j("chpt", "2", dzieci=[_j("arti", "5b", "B.")])]),
           _j("bran", "IIb", dzieci=[_j("arti", "5c", "C.")])]
    assert _naloz(T, "po dziale II dodaje się działy IIa i IIb w brzmieniu:", cyt) == []
    assert _arty(T) == ["1", "2", "3", "4", "5", "5a", "5b", "5c", "6"]
    ctx = _ops("w dziale IIa:", dzieci=[_wezel("uchyla się rozdział 1,")])
    assert [aplikator.zastosuj(T, o) for o in ctx.ops] == [None] and "5a" not in _arty(T) and "5b" in _arty(T)
    assert ctx.kontekst == []


def test_dodanie_artykulu_ktory_istnieje_jest_bledem_a_uchylonego_nie():
    cyt = [_j("chpt", "2a", dzieci=[_j("arti", "5", "Nowa.")])]
    T = _baza()
    assert _naloz(T, "w dziale II po rozdziale 2 dodaje się rozdział 2a w brzmieniu:", cyt) == ["artykul_juz_istnieje"]
    T = Tekst(_baza().tekst().replace("Tresc 5.", "(uchylony)"), dict(_baza().struktura))
    assert _naloz(T, "w dziale II po rozdziale 2 dodaje się rozdział 2a w brzmieniu:", cyt) == []
    assert "Art. 5. Nowa." in T.tekst() and "uchylony" not in T.tekst()


def test_zawiniete_odeslanie_w_cytacie_dzialu_nie_jest_nowym_artykulem():
    T = _baza()
    cyt = [_j("bran", "IIa", dzieci=[_j("arti", "5a", "Stosuje sie art. 2 i 3,"), _j("arti", "6", ", art. 7 oraz art. 8.")])]
    assert _naloz(T, "po dziale II dodaje się dział IIa w brzmieniu:", cyt) == []
    assert _arty(T) == ["1", "2", "3", "4", "5", "5a", "6"]
    assert "Stosuje sie art. 2 i 3, art. 6, art. 7 oraz art. 8." in T.tekst()


def test_struktura_z_naglowkow_tekstu():
    T = Tekst("## DZIAŁ I – Ogolne\nArt. 1. a.\n### Rozdział 2\nArt. 2. b.\n## DZIAŁ II\nArt. 3. c.\n")
    assert _naloz(T, "uchyla się rozdział 2;") == []
    assert _arty(T) == ["1", "3"]


@pytest.mark.parametrize("t", ["w dziale III tytuł rozdziału 1 otrzymuje brzmienie:", "nazwa tytułu VI otrzymuje brzmienie:",
                               "po art. 5 dodaje się oznaczenie i tytuł rozdziału 2a w brzmieniu:", "tytuł ustawy otrzymuje brzmienie:",
                               "do tytułu ustawy dodaje się odnośnik nr 1 w brzmieniu:", "w tytule rozdziału 9 po wyrazie „A” dodaje się wyrazy „i b”;"])
def test_same_naglowki_nie_zmieniaja_jednostek(t):
    ctx = _ops(t, [("tekst", "Nowy tytul")])
    assert not ctx.nierozp and {o["typ"] for o in ctx.ops} == {"zmiana_naglowka"}


# --- etykiety i zakresy ---
@pytest.mark.parametrize("txt,wynik", [("6-6b", ["6", "6a", "6b"]), ("44zx-44zz", ["44zx", "44zy", "44zz"]), ("36^4-36^6", ["36^4", "36^5", "36^6"]),
                                       ("h, i oraz j", ["h", "i", "j"]), ("g-i", ["g", "h", "i"]), ("ba-bc", ["ba", "bb", "bc"]), ("i", ["i"]), ("3-5", ["3", "4", "5"])])
def test_rozwin_liste(txt, wynik):
    assert P.rozwin_liste(txt) == wynik


@pytest.mark.parametrize("t,etykiety", [("po lit. b dodaje się lit. ba i bb w brzmieniu:", ["ba", "bb"]), ("po lit. z dodaje się lit. za w brzmieniu:", ["za"]),
                                        ("po § 1 dodaje się § 1 a i 1 b w brzmieniu:", ["1a", "1b"]), ("po art. 479^31 dodaje się art. 479^31a w brzmieniu:", ["479^31a"]),
                                        ("po art. 37 dodaje się art. 37a-art. 37c w brzmieniu:", ["37a", "37b", "37c"]),
                                        ("po art. 15zzf dodaje się art. 15zzf1iart. 15zzf2 w brzmieniu:", ["15zzf^1", "15zzf^2"])])
def test_nowe_etykiety(t, etykiety):
    ctx = P.Ctx({})
    P.przetworz(_wezel(t, [("tekst", "x")]), (("art", "9"),) if "art." not in t else (), ctx)
    assert not ctx.nierozp and ctx.ops[0]["etykiety"] == etykiety


def test_litera_przed_przyimkiem_nie_wciaga_przyimka():
    assert P.tokeny("w lit. a i w pkt 2")[0][0][2] == ["a"]
    ctx = P.Ctx({})
    P.przetworz(_wezel("w lit. a wyrazy „x” zastępuje się wyrazami „y”,"), (("art", "1"), ("pkt", "1")), ctx)
    assert not ctx.nierozp and ctx.ops[0]["cel"][-1] == ("lit", "a")


def test_zakres_znany_dopiero_z_cytatu_i_cytat_z_oznaczeniem_artykulu():
    ctx = _ops("w art. 75 ust. 3-5 otrzymują brzmienie:", [_j("pass", x, "T" + x) for x in ("3", "3a", "4", "5")])
    assert [o["cel"][-1][1] for o in ctx.ops] == ["3", "3a", "4", "5"]
    ctx = _ops("w art. 75 ust. 1 i 2 otrzymują brzmienie:", [_j("arti", "75", dzieci=[_j("pass", "1", "A"), _j("pass", "2", "B")])])
    assert [o["tresc"][0][2] for o in ctx.ops] == ["A", "B"]


def test_cytat_w_zdaniu_polecenia_i_cytat_w_cytacie():
    ctx = _ops("w art. 3 ust. 7 i 8 otrzymują brzmienie: „7. Pierwszy. 8. Drugi.”;")
    assert [(o["cel"][-1][1], o["tresc"][0][2]) for o in ctx.ops] == [("7", "Pierwszy."), ("8", "Drugi.")]
    ctx = _ops("w art. 4 wyrazy „ustawy, zwanej dalej „Kodeksem pracy” „ zastępuje się wyrazami „Kodeksu”;")
    assert (ctx.ops[0]["szukaj"], ctx.ops[0]["zamien"]) == ("ustawy, zwanej dalej „Kodeksem pracy”", "Kodeksu")


# --- czesc wspolna, zdania, dopiski ---
WYL = "Art. 1.\n1. Minister okresli: - majac na uwadze koszty.\n1) a,\n2) b\n2. Pierwsze. Drugie. Trzecie.\n3. Kwota 5 zl.\n"


def test_czesc_wspolna():
    T = Tekst(WYL)
    assert _naloz(T, "w art. 1 w ust. 1 część wspólna otrzymuje brzmienie:", [_j("tire", "1", "biorac pod uwage czas.")]) == []
    assert "1. Minister okresli: - biorac pod uwage czas." in T.tekst() and "2) b" in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 1 w części wspólnej wyraz „czas” zastępuje się wyrazem „termin”;") == []
    assert "biorac pod uwage termin." in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 2 część wspólna otrzymuje brzmienie:", [("tekst", "x")]) == ["czesc_wspolna_nie_znaleziona"]


def test_czesc_wspolna_dotyczy_tylko_swojego_miejsca():
    ctx = _ops("w art. 5 w ust. 7 oraz w art. 11 w ust. 2 w części wspólnej wyrazy „a” zastępuje się wyrazami „b”;")
    assert [(o["cel"][0][1], o.get("wiersz")) for o in ctx.ops] == [("5", None), ("11", "koncowka")]


def test_tiret_w_cytacie_jako_lista_xenum():
    h = ('<div class="unit unit_arti" id="arti_1"><div class="unit-inner"><div data-template="xText">w art. 5 w § 1 część wspólna otrzymuje brzmienie:</div>'
         '<div class="cite-box"><div class="cite-body"><ul data-template="xEnum"><li><div>&nbsp;-&nbsp;</div><div><div>'
         '<div data-template="xText">orzeczenie podlega wykonaniu.</div></div></div></li></ul></div></div></div></div>')
    ctx = P.Ctx({})
    P.przetworz(eli.parsuj(h)[0], (), ctx)
    assert (ctx.ops[0]["typ"], ctx.ops[0]["tekst"]) == ("koncowka_zastap", "orzeczenie podlega wykonaniu.")


def test_zdania():
    T = Tekst(WYL)
    assert _naloz(T, "w art. 1 w ust. 2 zdanie drugie i trzecie otrzymują brzmienie:", [("tekst", "Nowe.")]) == []
    assert "2. Pierwsze. Nowe." in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 2 na końcu dodaje się zdanie: „Ostatnie.”;") == []
    assert _naloz(T, "w art. 1 w ust. 2 po zdaniu pierwszym dodaje się zdanie w brzmieniu:", [("tekst", "Wstawione.")]) == []
    assert "2. Pierwsze. Wstawione. Nowe. Ostatnie." in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 2 w zdaniu trzecim skreśla się wyraz „Nowe”;") == []
    # w jednostce z punktami "na koncu" nie jest koncem jej pierwszego wiersza
    assert _naloz(T, "w art. 1 w ust. 1 na końcu dodaje się zdanie: „X.”;") == ["zdanie_nieobslugiwane"]


def test_dopisek_na_koncu():
    T = Tekst("Art. 1.\n1. Tresc z art. 2.\n2. Lista:\n1) a,\n2) b.\n")
    assert _naloz(T, "w art. 1 w ust. 1 na końcu dodaje się wyrazy „i 2a”,") == []
    assert "1. Tresc z art. 2 i 2a." in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 1 kropkę zastępuje się przecinkiem i dodaje się wyrazy „z zastrzeżeniem ust. 2.”;") == []
    assert "i 2a, z zastrzeżeniem ust. 2." in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 2 w pkt 2 kropkę zastępuje się przecinkiem i dodaje się wyraz „lub”,") == []
    assert "2) b, lub\n" in T.tekst()
    assert _naloz(T, "w art. 1 w ust. 2 na końcu dodaje się wyrazy „x”,") == ["koniec_nieobslugiwany"]


def test_zdjecie_oznaczenia_ustepu():
    T = Tekst("Art. 1.\n1. Tresc:\n1) a;\n2) b.\n2. Druga.\nArt. 2. Inny.\n")
    assert _naloz(T, "w art. 1 uchyla się ust. 2 oraz oznaczenie ust. 1;") == []
    assert T.tekst() == "Art. 1. Tresc:\n1) a;\n2) b.\nArt. 2. Inny.\n"


# --- kilka zmian w jednym poleceniu ---
def test_druga_zmiana_dziala_we_wszystkich_miejscach_pierwszej():
    ctx = _ops("w art. 5 w ust. 1 i 2 wyrazy „a” zastępuje się wyrazami „b” oraz wyrazy „c” zastępuje się wyrazami „d”;")
    assert [(o["cel"][-1][1], o["szukaj"]) for o in ctx.ops] == [("1", "a"), ("2", "a"), ("1", "c"), ("2", "c")]


def test_zamiany_lancuchowe_dzialaja_na_tekst_wyjsciowy():
    # DU/2021/54, art. 64c ust. 5: IV -> III oraz III -> II
    T = Tekst("Art. 1. Zezwolenie kategorii IV uprawnia jak zezwolenie kategorii III.\n")
    assert _naloz(T, "w art. 1 wyrazy „kategorii IV” zastępuje się wyrazami „kategorii III” oraz wyrazy „kategorii III” zastępuje się wyrazami „kategorii II”;") == []
    assert T.tekst() == "Art. 1. Zezwolenie kategorii III uprawnia jak zezwolenie kategorii II.\n"


def test_kropka_po_ostatniej_literze_punktu():
    T = Tekst("Art. 1. Lista:\n1) a:\na) x,\nb) y.\n")
    assert _naloz(T, "w art. 1 w pkt 1 kropkę zastępuje się średnikiem i dodaje się pkt 2 w brzmieniu:", [_j("pint", "2", "z.")]) == []
    assert T.tekst() == "Art. 1. Lista:\n1) a:\na) x,\nb) y;\n2) z.\n"


@pytest.mark.skipif(not odmiana.dostepna(), reason="brak Morfeusza")
def test_odmiana_obok_formy_z_polecenia_i_na_poczatku_zdania():
    T = Tekst("Art. 1.\n1. Prezes powiadamia. O decyzji prezesa informuje prezes.\n")
    assert _naloz(T, "użyty w art. 1 w ust. 1 w różnych przypadkach wyraz „prezes” zastępuje się użytymi w odpowiednich przypadkach wyrazami „dyrektor sądu”;") == []
    assert "1. Dyrektor sądu powiadamia. O decyzji dyrektora sądu informuje dyrektor sądu." in T.tekst()


# --- po przegladzie: nic nie moze zniknac ani trafic w zle miejsce po cichu ---
@pytest.mark.parametrize("t", ["przed art. 5 dodaje się wyrazy „Rozdział 2 Nowy”;", "po art. 5 dodaje się tytuł rozdziału 3 i art. 5a w brzmieniu:",
                               "w tytule rozdziału 2 wyraz „a” zastępuje się wyrazem „b” oraz w art. 6 wyraz „Tresc” zastępuje się wyrazem „X”;",
                               "w art. 5 na końcu skreśla się wyraz „Tresc”;"])
def test_nieobslugiwane_zglasza_blad_i_nie_zmienia_tekstu(t):
    T = _baza()
    przed = T.tekst()
    assert _naloz(T, t, [_j("arti", "5a", "N.")] if "brzmieniu" in t else ()) != []
    assert T.tekst() == przed


def test_nowy_artykul_nalezy_do_wskazanego_rozdzialu():
    T = _baza()
    assert _naloz(T, "w dziale II po art. 4 w rozdziale 2 dodaje się art. 4a w brzmieniu:", [_j("arti", "4a", "N.")]) == []
    assert _naloz(T, "w dziale II uchyla się rozdział 1;") == []
    assert _arty(T) == ["1", "2", "4a", "5", "6"]


def test_blad_struktury_nie_zostawia_czesciowej_zmiany():
    T = _baza()
    przed = T.tekst()
    cyt = [_j("chpt", "1", dzieci=[_j("arti", "3", "N."), _j("arti", "0a", "Z.")])]
    assert _naloz(T, "w dziale II rozdział 1 otrzymuje brzmienie:", cyt) == ["cel_nie_znaleziony"]
    assert T.tekst() == przed


def test_przyimek_nie_jest_litera():
    assert P.tokeny("lit. a i na początku")[0][0][2] == ["a"]
    assert P.tokeny("lit. a, w obu")[0][0][2] == ["a"]


@pytest.mark.parametrize("t,wynik", [("rozdziały 3a i 3b", ["3a", "3b"]), ("rozdział ii i iii", ["II", "III"]), ("dział i i ii", ["I", "II"]), ("działy ii, iii oraz i", ["II", "III", "I"]),
                                     ("dział i", ["I"]), ("dział v i vi", ["V", "VI"]), ("rozdział 2, rozdział 4 i dział i", ["2", "4", "I"])])
def test_spojnik_i_to_nie_rozdzial_pierwszy(t, wynik):
    # DU/2015/478: "uchyla się rozdziały 3a i 3b" usuwalo tez rozdzial 1 Prawa energetycznego
    assert [(a, b) for _, a, b in P._lista_strukturalna(t)] == [(struktura.kanon(x),) * 2 for x in wynik]


def test_zakres_strukturalny():
    assert P._lista_strukturalna("rozdziały i-iii i 5a-5c") == [("chpt", struktura.kanon("I"), struktura.kanon("III")), ("chpt", struktura.kanon("5a"), struktura.kanon("5c"))]


def test_obcy_artykul_w_cytacie_nie_trafia_do_tekstu():
    T = _baza()
    assert _naloz(T, "art. 3 otrzymuje brzmienie:", [_j("arti", "3", "Nowa."), _j("arti", "694^1", "Obca.")]) == ["obcy_artykul_w_cytacie"]
    assert "Nowa." in T.tekst() and "Obca." not in T.tekst()
    assert _naloz(T, "po art. 5 dodaje się art. 5a w brzmieniu:", [_j("arti", "5a", "N."), _j("arti", "2", "Obca.")]) == ["obcy_artykul_w_cytacie"]
    assert _arty(T) == ["1", "2", "3", "4", "5", "5a", "6"]


def test_artykul_w_cytacie_ustepu_to_blad_bez_zmiany_tekstu():
    T = _baza()
    przed = T.tekst()
    assert _naloz(T, "w art. 3 ust. 1 otrzymuje brzmienie:", [_j("pass", "1", "Nowa."), _j("arti", "694^1", "Obca.")]) == ["obcy_artykul_w_cytacie"]
    assert T.tekst() == przed


def test_etykieta_z_litera_po_indeksie():
    h = '<div class="unit unit_arti" id="arti_479_30_a"><h3>Art. 479<sup>30a</sup>.</h3><div class="unit-inner"><div data-template="xText">Tresc.</div></div></div>'
    arty = eli.artykuly(eli.parsuj(h))
    assert arty[0]["etykieta"] == "479^30a"
    assert _arty(Tekst(eli.do_linii(arty))) == ["479^30a"]
