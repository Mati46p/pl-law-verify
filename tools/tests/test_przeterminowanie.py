import datetime
import pathlib
import sys

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))
import przeterminowanie as pz  # noqa: E402

DZIS = datetime.date(2026, 12, 11)


def daty(tekst):
    return [d.isoformat() for d, _c, _w in pz.trafienia(tekst, DZIS)]


def test_traci_moc_z_dniem():
    assert daty("Art. 5. Ustawa traci moc z dniem 1 lipca 2021 r.") == ["2021-07-01"]
    assert daty("Art. 5. Przepis art. 7a traci moc z dniem 1 lipca 2021 r.") == []  # konczy sie art. 7a, nie art. 5 (#123)


def test_traca_moc_w_dniu_data_numeryczna():
    assert daty("Przepis ust. 3 traci moc w dniu 31.12.2020 r.") == ["2020-12-31"]


def test_obowiazuje_do_dnia():
    assert daty("2. Przepisy art. 14-19 obowiązują do dnia 31 grudnia 2006 r.") == ["2006-12-31"]


def test_stosuje_sie_do():
    assert daty("Przepis stosuje się do 30 czerwca 1998 r.") == ["1998-06-30"]


def test_zachowuja_moc_do_dnia():
    assert daty("Ustawa zachowuje moc do dnia 30 września 2019 r.") == ["2019-09-30"]
    assert daty("Dotychczasowe przepisy zachowują moc do dnia 30 września 2019 r.") == []  # termin dawnych przepisow (#123)


def test_pozostaje_w_mocy():
    assert daty("Rozporządzenie pozostaje w mocy do dnia 31 marca 2011 r.") == ["2011-03-31"]


def test_do_dnia_na_poczatku_zdania():
    assert daty("Art. 9. Do dnia 31 grudnia 2015 r. stosuje się przepisy dotychczasowe.") == ["2015-12-31"]


def test_w_latach():
    assert daty("W latach 2010-2013 stosuje się zasady określone w art. 169.") == ["2013-12-31"]


def test_w_latach_bez_czasownika_nie():
    assert daty("Wynagrodzenia obowiązujące w latach 1995-2018 oraz informacja o nich.") == []


def test_w_latach_przyszlosc_nie():
    assert daty("W latach 2026-2030 stosuje się zasady określone w art. 3.") == []


def test_data_przyszla_i_dzisiejsza_nie():
    assert daty("Przepis traci moc z dniem 1 stycznia 2030 r.") == []
    assert daty("Przepis traci moc z dniem 11 grudnia 2026 r.") == []


def test_wejscie_w_zycie_nie():
    assert daty("Ustawa wchodzi w życie z dniem 1 stycznia 2000 r. i obowiązuje do dnia 1 stycznia 2001 r.") == []
    assert daty("Przepis wchodzi w życie z dniem 1 stycznia 2020 r.") == []


def test_termin_dla_organu_nie():
    assert daty("Wojewoda składa sprawozdanie w terminie do dnia 31 marca 2019 r.") == []
    assert daty("Wniosek stosuje się nie później niż do dnia 5 maja 2012 r.") == []
    assert daty("Podmiot przekazuje informację do dnia 15 marca 2018 r.") == []


def test_jednostka_uchylona_nie():
    assert daty("Art. 5. (uchylony) traci moc z dniem 1 lipca 2021 r.") == []
    j = [{"id": "a", "tekst": "Przepis traci moc z dniem 1 lipca 2021 r.", "uchylona": True}]
    assert pz.przeterminowane_jednostek(j, "DU/2000/1", DZIS) == []


def test_nowelizacja_cudzego_aktu_nie():
    assert daty("W art. 4 ust. 2 otrzymuje brzmienie: „Przepis traci moc z dniem 1 lipca 2021 r.”") == []


def test_rekord_wyniku():
    j = [{"id": "chpt_I-arti_2", "tekst": "Art. 2. Przepis traci moc z dniem 1 lipca 2021 r.", "uchylona": False}]
    w = pz.przeterminowane_jednostek(j, "DU/2000/1", DZIS)
    assert w == [{"akt": "DU/2000/1", "adres": "chpt_I-arti_2", "cytat": "Art. 2. Przepis traci moc z dniem 1 lipca 2021 r.",
                  "data_konca": "2021-07-01", "rodzaj": "przeterminowany", "rodzina": "nieaktualne",
                  "zrodlo": "mechaniczne"}]


def test_duplikat_jednostki_i_daty_raz():
    j = [{"id": "x", "tekst": "Ustawa traci moc z dniem 1 lipca 2021 r. Ustawa traci moc z dniem 1 lipca 2021 r.", "uchylona": False}]
    assert len(pz.przeterminowane_jednostek(j, "DU/2000/1", DZIS)) == 1


def test_wykluczenia_z_probki():
    assert daty("Sił Zbrojnych w latach 2001-2006 (Dz. U. Nr 76, poz. 804) stosuje się art. 3.") == []
    assert daty("dzieci urodzonych w latach 2003-2005 nie stosuje się art. 16.") == []
    assert daty("na okres od dnia 1 stycznia 2013 r. do dnia 31 grudnia 2020 r. stosuje się przepisy art. 5.") == []
