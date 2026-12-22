"""Straze przed falszywie zielona ustawa (przeglad PR #116, Refs #105)."""
import hashlib
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parent.parent))
import tekst_aktualny as T  # noqa: E402
import tekst_u as U  # noqa: E402


def test_tekst_po_nakladce_musi_byc_na_dysku(tmp_path):
    f = tmp_path / "2020_1.txt"
    f.write_text("po zmianie", encoding="utf-8")
    sha = hashlib.sha256("po zmianie".encode()).hexdigest()
    assert T.tekst_po_nakladce(tmp_path, "DU/2020/1", sha)
    f.write_text("baza", encoding="utf-8")
    assert not T.tekst_po_nakladce(tmp_path, "DU/2020/1", sha)
    assert not T.tekst_po_nakladce(tmp_path, "DU/2020/1", None)


def test_stary_html_tj_nie_udaje_nowego():
    zr = {"html_tj": {"DU/2000/1"}, "html_tj_kat": Path("x"), "lawcodex_meta": {}, "lexifina_meta": {}}
    ogl = {"DU/2000/1": "2000-01-01", "DU/2026/9": "2026-09-01"}
    zrodla = lambda tj: [k["zrodlo"] for k in T.kandydaci("DU/2000/1", "DU/2026/9", ogl, {**zr, "tj_index": {"DU/2000/1": {"tj": tj}}}, None)]
    assert zrodla("DU/2026/9") == ["html_tj"] and zrodla("DU/2020/5") == []


def test_porazka_odczytu_u_przywraca_nowele_z_naglowka_do_nalozenia():
    d = {"baza": "DU/2000/1", "dowod": "naglowek_u", "naglowek_u_zgodny": True, "nowele": {"DU/2026/5": "naglowek_u"}, "do_nalozenia": []}
    kand = [{"zrodlo": "lawcodex", "baza": "DU/2000/1", "data_wersji": "2000-01-01"}]
    w, _ = T.zastosuj_dowod({}, d, kand, {"DU/2000/1": "2000-01-01"}, ("lawcodex",), {"blad": "naglowek_u_nieodswiezony"})
    assert not w["czy_aktualny"] and w["do_nalozenia"] == ["DU/2026/5"]


def test_uchylenie_z_minionej_daty_w_samych_kwadratowych():
    t = "Art. 36. [1. Uchylony przepis dawny.]"
    uw = ["Uchylenie ust. 1 w art. 36 wejdzie w życie z dn. 30.03.2020 r."]
    b = U._Brzmienia(t, uw, "2026-12-19")
    b("Art. 36. Wstęp.")
    b(t)
    assert b.nierozstrzygniete == {"[1Uchylonyprzepisdawny]"}


def test_recznie_rozstrzygniete_uchylenie_wycina_przepis_takze_przez_kilka_artykulow():
    uw = ["Przepis uchylający art. 12-13 wejdzie w życie z dn. 1.09.2017 r."]
    b = U._Brzmienia("[Art. 12. Dawny przepis.\nArt. 13. Dawny.]", uw, "2026-12-19", [{"art": "12", "poczatek": "Art. 12.", "wersja": "nowe"}])
    assert [b(w) for w in ("Art. 11. Zostaje.", "[Art. 12. Dawny przepis.", "Art. 13. Dawny.]", "Art. 14. Zostaje.")] == \
        ["Art. 11. Zostaje.", "", "", "Art. 14. Zostaje."]
    assert not b.nierozstrzygniete


def test_uchylony_artykul_bez_uwagi_na_marginesie_wymaga_rozstrzygniecia():
    t = "[Art. 10. art. 10 skreślony z dn. 1.01.2004 r. Dawny przepis.]"  # DU/1996/189: uwaga w tekscie, nie na marginesie
    b = U._Brzmienia(t, [], "2026-12-19")
    b(t)
    assert len(b.nierozstrzygniete) == 1


def test_nawias_wzoru_zostaje():
    t = "Opłata w [zł/MWh lub euro/MWh] wynosi 5."
    b = U._Brzmienia(t, [], "2026-12-19")
    assert b(t) == t and not b.nierozstrzygniete


def test_przyszle_uchylenie_zostaje_w_mocy():
    t = "[Art. 5. Przepis jeszcze obowiązuje.]"
    b = U._Brzmienia(t, ["Przepis uchylający art. 5 wejdzie w życie z dn. 18.02.2027 r."], "2026-12-19")
    assert b(t) == "Art. 5. Przepis jeszcze obowiązuje." and not b.nierozstrzygniete


def test_nawias_wzoru_zlamany_na_wiersze_nie_jest_znakiem_wersji():
    w = [("oblicza się według wzoru:", 70), ("ZOr = [", 70), ("P − G − O", 90), ("× H] × W", 90), ("Art. 6. <2. Nowe.>", 70)]  # DU/2007/343 art. 5
    wiersze, naprawy = U.domknij_nawiasy(w)
    b = U._Brzmienia("\n".join(x for x, _ in wiersze), [], "2026-12-19")
    assert not naprawy and [b(x) for x, _ in wiersze[:4]] == [x for x, _ in w[:4]]


def test_reczny_nawias_formularza_zostaje_obok_znakow_wersji():
    t = "Art. 4. <1) nowe.>\nArt. 12. Cena [zł/GJ] i dalej."
    b = U._Brzmienia(t, ["Nowe pkt 1 w art. 4 wejdzie w życie z dn. 11.01.2027 r."], "2026-12-19", [{"art": "12", "poczatek": "", "wersja": "nawias"}])
    assert [b(w) for w in t.split("\n")] == ["Art. 4.", "Art. 12. Cena [zł/GJ] i dalej."]


def test_data_w_uwadze_bez_z_dniem():
    assert U.daty_dopiskow(["Dodany art. 28c wejdzie w życie 19.05.2028 r. (Dz. U. z 2026 r. poz. 187)."]) == [({"28c"}, "2028-05-19")]
    uw = "Dodany pkt 2a w art. 3 wejdzie w życie z dniem określonym w komunikacie, o którym mowa w art. 17 ustawy z dn. 21.11.2025 r. o zmianie ustawy (Dz. U. poz. 1794)."
    assert U.daty_dopiskow([uw]) == []


def test_nowela_ogloszona_po_pobraniu_metadanych():
    import dowod_aktualnosci as D
    meta = {"ELI": "DU/2000/1", "references": {}}
    def ocen(wejscie, uwagi="", akt="DU/2000/1", przepis=None):
        o = {"DU/2026/9": {"ogloszona": "2026-12-14", "wejscie": wejscie, "uwagi": uwagi, "zmienia": ["DU/2000/1"]}}
        return D.ocen_akt(meta, akt, "2026-12-19", set(), {}, {}, przepis, o)
    assert ocen("2026-12-15")["do_nalozenia"] == ["DU/2026/9"]
    assert ocen("2027-01-01")["dowod"] == "brak_nowel"
    assert ocen("2027-01-02", "art. 1-3 wchodzą w życie z dniem 19 grudnia 2026 r.")["do_nalozenia"] == ["DU/2026/9"]
    assert not ocen("2026-12-15", przepis={"DU/2026/9": {"obowiazuje_dla": []}})["do_nalozenia"]
    assert not ocen("2026-12-15", akt="DU/2000/2")["nowele"]


def test_zakres_artykulow_literowanych_w_uwadze():
    assert U.zakres_artykulow("93", "93b") == {"93", "93a", "93b"}
    assert {"83z", "83za", "83zg"} <= U.zakres_artykulow("83t", "83zg") and "83zh" not in U.zakres_artykulow("83t", "83zg")
    assert {"5", "6", "8"} <= U.zakres_artykulow("5", "8") and "8a" not in U.zakres_artykulow("5", "8")
    arty, data = U.daty_dopiskow(["Dodane art. 92b\ufffe92d wejdą w życie z dn. 10.01.2030 r. (Dz. U. z 2026 r. poz. 644)."])[0]
    assert arty == {"92b", "92c", "92d"} and data == "2030-01-10"


def test_jednostka_miary_w_nawiasie_obok_znakow_wersji():
    t = "Art. 4. <1) nowe.>\nArt. 12. Cena [zł/GJ] i ilość [GJ], stawka [%] oraz [gCO2eq/MJ].\nArt. 13. Stawka [zł/GJ] <zł/MWh>."
    b = U._Brzmienia(t, ["Nowe pkt 1 w art. 4 i zmiana w art. 13 wejdzie w życie z dn. 11.01.2027 r."], "2026-12-19")
    assert [b(w) for w in t.split("\n")] == ["Art. 4.", "Art. 12. Cena [zł/GJ] i ilość [GJ], stawka [%] oraz [gCO2eq/MJ].", "Art. 13. Stawka zł/GJ ."]
    assert not b.bez_daty
