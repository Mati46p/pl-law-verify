"""Odczyt tekstu ujednoliconego (tools/tekst_u.py) i dowod aktualnosci (tools/dowod_aktualnosci.py), Refs #70."""
import sys
from pathlib import Path

import pytest

sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
import dowod_aktualnosci as DA  # noqa: E402
import tekst_u as U  # noqa: E402


def dziel(wiersze, x=71.0):
    p, out = U._Podzial(), ["Art. 1."]
    for w in wiersze:
        t, xx = w if isinstance(w, tuple) else (w, x)
        if not p.nowa(t, xx, out[-1]):
            out[-1] += " " + t
        else:
            out.append(t)
    return out[1:]


@pytest.mark.parametrize("adn, akty", [
    ("Opracowano na podstawie: t.j. Dz. U. z 2026 r. poz. 662, 912, 1273.", {"DU/2026/662", "DU/2026/912", "DU/2026/1273"}),
    ("Opracowano na podstawie: Dz. U. z 1936 r. Nr 30, poz. 240, z 1945 r. Nr 48, poz. 271 i 273.",
     {"DU/1936/240", "DU/1945/271", "DU/1945/273"}),
    ("Dz.U. 1993 Nr 28 poz. 127, 1994 Nr 86 poz. 405, Nr 87 poz. 406", {"DU/1993/127", "DU/1994/405", "DU/1994/406"}),
    ("", set())])
def test_naglowek(adn, akty):
    assert U.naglowek(adn) == akty


def test_zlamany_adres_i_wiek_nie_sa_jednostka():
    w = ["1. Przepis ustawy (Dz. U. poz.", "769) stosuje się do osoby, która ukończyła", "13. roku życia.", "2. Drugi ustęp."]
    assert dziel(w) == ["1. Przepis ustawy (Dz. U. poz. 769) stosuje się do osoby, która ukończyła 13. roku życia.", "2. Drugi ustęp."]


def test_czesc_wspolna_nie_jest_tiretem():
    assert dziel(["1) pierwszy,", "2) drugi", "\u2013 uwzględniając potrzebę."]) == ["1) pierwszy,", "2) drugi \u2013 uwzględniając potrzebę."]


def test_litera_po_oraz():
    assert dziel(["1) punkt:", "a) jedno oraz", "b) drugie"]) == ["1) punkt:", "a) jedno oraz", "b) drugie"]


def test_zalacznik_konczy_podzial_na_jednostki():
    p = U._Podzial()
    p.nowa("1. Ustęp.", 71, "Art. 110.")
    p.nowa("Załącznik nr 1", 71, "Koniec.")
    assert p.zalacznik


BRZ = "Art. 36. [1. Stare brzmienie.] <1. Nowe brzmienie.> 2. Bez zmian."
UWAGA = ["Nowe brzmienie ust. 1 w art. 36", "wejdzie w życie z", "dn. 30.03.2027 r.", "(Dz. U. z 2026 r.", "poz. 1273)."]


def test_brzmienie_wg_daty():
    assert U._Brzmienia(BRZ, UWAGA, "2026-12-22")(BRZ) == "Art. 36. 1. Stare brzmienie. 2. Bez zmian."
    assert U._Brzmienia(BRZ, UWAGA, "2027-03-30")(BRZ) == "Art. 36. 1. Nowe brzmienie. 2. Bez zmian."


def test_zmiana_zalezna_od_zdarzenia_jest_przyszla():
    b = U._Brzmienia(BRZ, ["Nowe brzmienie ust. 1 w art. 36 wejdzie w życie z dniem uruchomienia systemu"], "2026-12-22")
    assert b(BRZ) == "Art. 36. 1. Stare brzmienie. 2. Bez zmian." and not b.nierozstrzygniete


def test_mieszane_daty_bez_artykulu_sa_nierozstrzygniete():
    b = U._Brzmienia(BRZ, UWAGA + ["Nowe brzmienie art. 5 wejdzie w życie z dn. 1.01.2020 r.", "Nowe brzmienie art. 36 wejdzie w życie z dn. 1.02.2020 r."],
                     "2026-12-22")
    b(BRZ)
    assert b.nierozstrzygniete == {"art. 36"}


def test_nierownosc_nie_jest_nawiasem_wersji():
    t = "gęstość <0,2 t/m^3 lub > 0,2 t/m^3"
    assert U._Brzmienia(t, [], "2026-12-22")(t) == t


@pytest.mark.parametrize("t, wyn", [
    ("Art. 94\u201396. (pominięte)", ["Art. 94. (pominięte)", "Art. 95. (pominięte)", "Art. 96. (pominięte)"]),
    ("2\u20133) (uchylone)", ["2) (uchylone)", "3) (uchylone)"]), ("a\u2013c) (uchylone)", ["a) (uchylone)", "b) (uchylone)", "c) (uchylone)"]),
    ("Art. 12\u201318c. (uchylone)", ["Art. 12. (uchylone)", "Art. 18c. (uchylone)"]),
    ("2\u20133 dni robocze.", ["2\u20133 dni robocze."])])
def test_zakres_jednostek(t, wyn):
    assert U.rozwin_zakres(t) == wyn


def test_indeks_w_nawiasie_nie_jest_brzmieniem():
    t = "Art. 4[1]. Tekst <nowy>."
    assert "4[1]" in U._Brzmienia(t, UWAGA, "2026-12-22")(t)


def test_zgubiony_nawias_domkniety_przed_nastepna_jednostka():
    w = [("<§ 4. Nowe brzmienie", 97.0), ("dalszy ciąg.", 71.0), ("§ 5. Inny przepis.", 97.0), ("[§ 6. Stare.]", 97.0)]
    out, naprawy = U.domknij_nawiasy(w)
    assert out[1][0] == "dalszy ciąg.>" and out[2:] == w[2:] and len(naprawy) == 1


def test_stara_mapa_znakow():
    assert U.popraw_znaki("ß 1. Związek baptystûw ñgminaî") == "§ 1. Związek baptystów \u201egmina\u201d"


META = {"references": {"Inf. o tekście jednolitym": [{"id": "DU/2020/100"}],
                       "Akty zmieniające": [{"id": "DU/2019/5", "date": "2019-02-01"}, {"id": "DU/2021/7", "date": "2021-02-01"},
                                            {"id": "DU/2022/8", "date": "2022-02-01"}, {"id": "DU/2026/9", "date": "2027-01-01"}]}}
OGL = {"DU/2020/100": "2020-01-15"}
PRZYSZLE = {"DU/2026/9": {"obowiazuje_dla": ["DU/2000/2"]}}


def test_nowela_z_pozniejsza_data_wymaga_przeczytanego_przepisu_koncowego():
    """DU/2026/1585: ELI podaje 2027-01-01, a czesc zmian weszla z dniem ogloszenia."""
    pary = {"DU/2021/7": "powiazanie_bez_zmiany", "DU/2022/8": "powiazanie_bez_zmiany"}
    assert DA.ocen_akt(META, "DU/2000/1", "2026-12-22", set(), pary, OGL)["do_nalozenia"] == ["DU/2026/9"]
    assert DA.ocen_akt(META, "DU/2000/2", "2026-12-22", set(), pary, OGL, PRZYSZLE)["do_nalozenia"] == ["DU/2026/9"]
    r = DA.ocen_akt(META, "DU/2000/1", "2026-12-22", set(), pary, OGL, PRZYSZLE)
    assert r["do_nalozenia"] == [] and r["dowod"] is None and r["odlozone_nieznane"]
    assert DA.ocen_akt(META, "DU/2000/1", "2026-12-22", set(), pary, OGL, PRZYSZLE, tj_przeczytany="DU/2020/100")["dowod"] == "powiazanie_bez_zmiany"


def test_sam_tj_nie_dowodzi_ze_odlozone_zmiany_weszly():
    """#120: obwieszczenie zostawia uchylenia i nowe brzmienia z pozniejsza data w przypisie."""
    meta = {"references": {"Inf. o tekście jednolitym": [{"id": "DU/2020/100"}]}}
    assert DA.ocen_akt(meta, "DU/2000/1", "2026-12-22", set(), {}, {})["dowod"] is None
    assert DA.ocen_akt(meta, "DU/2000/1", "2026-12-22", {"DU/2020/100"}, {}, {})["dowod"] == "naglowek_u"
    assert DA.ocen_akt(meta, "DU/2000/1", "2026-12-22", set(), {}, {}, tj_przeczytany="DU/2019/5")["dowod"] is None
    assert DA.ocen_akt({}, "DU/2000/1", "2026-12-22", set(), {}, {})["dowod"] == "brak_nowel"


def test_brzmienie_bez_uwagi_na_marginesie():
    dop = ["Dodany art. 61a wejdzie w życie z dn. 1.09.2026 r. (Dz. U. z 2026 r. poz. 781)."]
    t = "Art. 14. termin [60 dni]<120 dni> od dnia. [A]<B>"
    b = U._Brzmienia(t, dop, "2026-12-19")
    assert b(t) == "Art. 14. termin 60 dni od dnia. A" and b.bez_daty == {"14"}
    b = U._Brzmienia(t, dop, "2026-12-19", [{"art": "14", "poczatek": "120 dni", "wersja": "nowe"}, {"art": "14", "poczatek": "60 dni", "wersja": "nowe"}])
    assert b(t) == "Art. 14. termin 120 dni od dnia. A"
    b = U._Brzmienia("<Art. 61a. nowy>", dop, "2026-12-19")
    b("Art. 61. x")
    b("<Art. 61a. nowy>")
    assert not b.bez_daty


def test_dowod_kazda_nowela_osobno():
    r = DA.ocen_akt(META, "DU/2000/1", "2026-12-22", {"DU/2020/100", "DU/2021/7"}, {"DU/2022/8": "powiazanie_bez_zmiany"}, OGL, PRZYSZLE)
    assert r["nowele"] == {"DU/2021/7": "naglowek_u", "DU/2022/8": "bez_zmiany", "DU/2026/9": "przyszla"} and r["dowod"] == "naglowek_u"


@pytest.mark.parametrize("wynik", ["wskazana", "nie_wiadomo"])
def test_watpliwosc_to_brak_dowodu(wynik):
    r = DA.ocen_akt(META, "DU/2000/1", "2026-12-22", {"DU/2020/100", "DU/2021/7"}, {"DU/2022/8": wynik}, OGL, PRZYSZLE)
    assert r["dowod"] is None and r["do_nalozenia"] == ["DU/2022/8"]


def test_naglowek_starszej_bazy_nie_dowodzi():
    r = DA.ocen_akt(META, "DU/2000/1", "2026-12-22", {"DU/2010/50", "DU/2021/7", "DU/2022/8"}, {}, OGL, PRZYSZLE)
    assert r["dowod"] is None and len(r["do_nalozenia"]) == 2


def test_naglowek_rozdzialu_nie_wchodzi_do_artykulu():
    from tekst_do_html import konwertuj
    h = konwertuj("Art. 1. Tekst.\nDZIAŁ Xa Udostępnianie informacji\nArt. 2. Dalej.\n")
    assert ">Art. 1. Tekst.</div>" in h and "<p>DZIAŁ Xa Udostępnianie informacji</p>" in h


def test_dalszy_ciag_przypisu_na_nastepnej_stronie():
    w = [{"roz": 12.0, "x": 71, "zn0": 12.0, "z": []}, {"roz": 10.0, "x": 71, "zn0": 10.0, "z": []}, {"roz": 10.0, "x": 493, "zn0": 10.0, "z": []}]
    assert U._przypisy(w, 12.0) == set() and U._przypisy(w, 12.0, True) == {1}


def test_numeracja_wraca_po_cytacie():
    w = ["1) dodaje się pkt 4 i 5 w brzmieniu:", "\u201e4) dyrektywę A;", "5) dyrektywę B.\u201d;", "2) w art. 2:", "a) uchyla się pkt 3,"]
    assert dziel(w) == w


def test_numer_po_wycietym_brzmieniu_i_odeslanie_na_koncu_wiersza():
    p = U._Podzial()
    p.ost = {"ust": (5, "")}
    p.opuszczona("<1)informacji uzyskanych;>")
    assert p.nowa("2) wyroku sądu;", 57, "5. Starosta wysyła informację na podstawie:")
    p.ost = {"ust": (3, "")}
    assert not p.nowa("§ 7. Przepisy stosuje się.", 57, "w sposób określony w art. 312")
    assert p.nowa("§ 4. Przepisów nie stosuje się.", 82, "stosuje się odpowiednio.")


def test_znaki_wzorow_i_indeks():
    assert U.popraw_znaki("\ud835\udc3e\ud835\udc60 = 2, art. 312^1stosuje się") == "Ks = 2, art. 312^1 stosuje się"


def test_nawias_wzoru_i_jednostka_miary_nie_sa_brzmieniem():
    t = "wzór: [(P \u2013 Po) \u2013 (K \u2013 Am)] \u00d7 30 % oraz masa [t] i energia [MJ] <nowe>"
    assert U._Brzmienia(t, UWAGA, "2026-12-22")(t) == t.replace(" <nowe>", "")


def test_wstawka_obowiazujacej_czesci():
    r = [{"art": "56", "wstaw": ["### Art. 56a."], "wstaw_przed": "Rozdzia\u0142 9 "}]
    assert U.wstaw_czesci(["a", "Rozdzia\u0142 9 Kary"], r) == ["a", "### Art. 56a.", "Rozdzia\u0142 9 Kary"]
    with pytest.raises(ValueError):
        U.wstaw_czesci(["a"], r)


def test_ustawa_biegnie_dalej_po_zalaczniku_z_cytatu():
    p = U._Podzial()
    w = ["Art. 5.", "W ustawie dodaje się załącznik w brzmieniu nadanym niniejszą ustawą.", "Załącznik nr 2", "1) wykaz", "Art. 1.", "Art. 6.", "Traci moc art. 3."]
    stan, poprz = [], "Koniec."
    for x in w:
        p.nowa(x, 71.0, poprz)
        stan.append(p.zalacznik)
        poprz = x if x[-1] in ".:" else x + "."
    assert stan[2:] == [True, True, True, False, False]
    assert not p.zalacznik and p.art == 6


def test_cyfra_przypisu_przed_artykulem():
    w = [("wejścia w życie.", 71.0), ("3", 71.0), ("Art. 76.", 71.0), ("w art. 5 ust.", 71.0), ("2", 71.0), ("i art. 7.", 71.0), ("wchodzi w życie.", 71.0), ("1Art. 80.", 71.0)]
    assert [t for t, _ in U.bez_cyfr_przypisu(w)] == ["wejścia w życie.", "Art. 76.", "w art. 5 ust.", "2", "i art. 7.", "wchodzi w życie.", "Art. 80."]


def test_znak_konca_po_spacji_na_koncu_wiersza():
    t = "[2a. Dane mogą być udostępniane.] <2a. Dane udostępnia się. >\n3. Reszta."
    r = [{"art": None, "poczatek": "", "wersja": "nowe"}]
    assert U._Brzmienia(t, UWAGA, "2026-12-22", r)(t) == "2a. Dane udostępnia się. 3. Reszta."
    assert not U._NAWIAS.search("gdy a > b oraz c")


def test_przerwa_miedzy_segmentami_wiersza_to_spacja():
    def seg(t, x):
        return [(c, 12.0, x + 6.0 * i, 100.0) for i, c in enumerate(t)]
    w = U._wiersze([seg("art.47", 50.0), seg("i7art", 92.0)])
    assert U._tekst_wiersza(w[0], 12.0) == "art.47 i7art"
    w = U._wiersze([seg("art.47", 50.0), seg("i7art", 86.0)])
    assert U._tekst_wiersza(w[0], 12.0) == "art.47i7art"


def test_mapa_znakow_z_u_daszkiem():
    assert U.popraw_znaki("ÑArt. 5. ktÛrych osÛb.”;") == "„Art. 5. których osób.”;"
    assert U.popraw_znaki("zło¿enia") == "złożenia"


def test_wzor_w_przyszlym_przepisie_nie_konczy_go():
    w = [(t, 50.0) for t in ("Art. 1. Stary.", "<Art. 2. Wzór [(a + b) opis] i dalej.", "Art. 3. Przyszły.>", "Art. 4. [dawne] <nowe>.")]
    w, naprawy = U.domknij_nawiasy(U.wewnetrzne_nawiasy(w))
    b = U._Brzmienia("\n".join(t for t, _ in w), ["Dodane art. 2 i 3 oraz art. 4 wejdą w życie z dn. 1.01.2030 r."], "2026-12-19")
    assert naprawy == [] and [b(t) for t, _ in w] == ["Art. 1. Stary.", "", "", "Art. 4. dawne ."]
    zgubiony = [("<Art. 2. Nowy", 50.0), ("Art. 3. [dawne] <nowe>", 50.0)]
    assert U.wewnetrzne_nawiasy(zgubiony) == zgubiony
    uchylany = [("<Art. 2. Nowy.", 50.0), ("[Art. 3. Stary.]", 50.0), ("[Art. 4. Stary.]", 50.0)]
    assert U.wewnetrzne_nawiasy(uchylany) == uchylany


def test_wiersz_od_krotkiej_tresci_z_dluzszym_indeksem():
    def seg(tresc, indeks, reszta):
        z = [(c, 12.0, 57.0 + 6 * i, 605.0) for i, c in enumerate(tresc)]
        z += [(c, 8.0, z[-1][2] + 6 + 4 * i, 609.7) for i, c in enumerate(indeks)]
        return [z, [(c, 12.0, z[-1][2] + 4 + 6 * i, 605.0) for i, c in enumerate(reszta)]]
    for tresc, indeks, wynik in (("56", "25)", "56 pkt 1"), ("8)", "26)", "8) pkt 1"), ("1a", "[1].", "1a[1]. pkt 1")):
        w = U._wiersze(seg(tresc, indeks, " pkt 1"))
        assert len(w) == 1 and w[0]["roz"] == 12.0
        assert U._tekst_wiersza(w[0], 12.0) == wynik
    dolny = seg("E", "nsur", "+ x")
    dolny[0] = [q if q[1] == 12.0 else (*q[:3], 603.0) for q in dolny[0]]
    assert U._wiersze(dolny)[0]["roz"] == 8.0
