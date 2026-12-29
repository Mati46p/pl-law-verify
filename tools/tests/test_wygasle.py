"""Testy tools/wygasle.py na zmyslonych zdaniach (Refs #126)."""
import datetime
import pathlib
import sys

import pytest

sys.path.insert(0, str(pathlib.Path(__file__).resolve().parents[1]))

import wygasle as w  # noqa: E402

D = datetime.date


def koniec(tekst, wejscie=D(2004, 5, 1), rok=2004):
    a = w.analizuj(tekst, wejscie, rok)
    return a and a[0]


@pytest.mark.parametrize("tekst,data", [
    ("W okresie od dnia 1 maja 2004 r. do dnia 30 kwietnia 2009 r. stawka wynosi 3%.", D(2009, 4, 30)),
    ("W latach 2007-2013 gmina otrzymuje dotację.", D(2013, 12, 31)),
    ("W latach 2007 i 2008 opłaty nie pobiera się.", D(2008, 12, 31)),
    ("W 2020 r. limit wydatków wynosi 5 mln zł.", D(2020, 12, 31)),
    ("W 2009 i 2010 r. dotacji nie udziela się.", D(2010, 12, 31)),
    ("Dodatek za rok 2008 wypłaca się w marcu.", D(2008, 12, 31)),
    ("W roku szkolnym 2017/2018 egzaminu nie przeprowadza się.", D(2018, 8, 31)),
    ("W roku akademickim 2017/2018 stosuje się przepisy dotychczasowe.", D(2018, 9, 30)),
    ("W roku budżetowym 2017 limit wynosi 100.", D(2017, 12, 31)),
    ("W roku podatkowym 2017/2018 ulga przysługuje w połowie.", D(2018, 12, 31)),
    ("Organ może do dnia 30 czerwca 2012 r. wydawać zezwolenia.", D(2012, 6, 30)),
    ("Zwolnienie obowiązuje do końca 2011 r.", D(2011, 12, 31)),
    ("Zwolnienie obowiązuje do końca czerwca 2011 r.", D(2011, 6, 30)),
    ("Zezwolenie przedłuża się, nie dłużej niż do dnia 31.12.2010 r.", D(2010, 12, 31)),
    ("Dotychczasowe przepisy zachowują moc do dnia 1 lipca 2006 r.", D(2006, 7, 1)),
    ("Zachowują moc do czasu wydania nowych, jednak nie dłużej niż przez 12 miesięcy od dnia wejścia w życie niniejszej ustawy.",
     D(2005, 5, 1)),
    ("Opłaty nie pobiera się przez okres 6 miesięcy od dnia wejścia w życie ustawy.", D(2004, 11, 1)),
    ("Wniosek składa się w terminie dwóch lat od dnia wejścia w życie ustawy.", D(2006, 5, 1)),
    ("Wniosek składa się nie później niż w dniu 30 września 2005 r.", D(2005, 9, 30)),
    ("Stawka wynosi: w okresie od stycznia do marca 2015 r. – 2 zł.", D(2015, 3, 31)),
    ("Ustawa traci moc z dniem 31 grudnia 2010 r.", D(2010, 12, 31)),
    ("W roku wejścia w życie ustawy plan sporządza minister.", D(2004, 12, 31)),
    ("8) 2024 r. – 20,6 mln zł;", D(2024, 12, 31)),
    ("Kongres odbędzie się w dniach 19–21 lutego 2023 r. w Toruniu.", D(2023, 2, 28)),
    ("Odszkodowanie wypłaca się nie później jednakże niż w dniu 31 maja 2009 r.", D(2009, 5, 31)),
    ("Od 2005 r. do 2008 r. kwota rośnie co roku.", D(2008, 12, 31)),
])
def test_postacie(tekst, data):
    assert koniec(tekst) == data


def test_najpozniejsza_data_decyduje():
    assert koniec("W 2008 r. stawka wynosi 1, a do dnia 30 czerwca 2010 r. stawka wynosi 2.") == D(2010, 6, 30)
    assert koniec("W 2008 r. stawka wynosi 1, a do dnia 30 czerwca 2030 r. stawka wynosi 2.") is None


@pytest.mark.parametrize("tekst", [
    "Stosuje się przepisy ustawy z dnia 5 maja 2008 r. o drogach.",
    "Stosuje się przepisy o drogach (Dz. U. z 2017 r. poz. 5 i 7).",
    "Przepisy ogłoszono w Dz. U. z 2017 r. poz. 5.",
    "Ustawa wchodzi w życie z dniem 1 stycznia 2005 r.",
    "Art. 5. (uchylony)",
    "Świadczenie przysługuje od dnia 1 stycznia 2005 r.",
    "Stawka wynosi: w 2008 r. – 5%, od 2009 r. – 7%.",
    "Świadczenie przysługuje osobom urodzonym przed dniem 1 stycznia 1949 r.",
    "Świadczenie przysługuje osobom urodzonym w latach 1949-1960.",
    "Zezwolenia wydane do dnia 31 grudnia 2005 r. pozostają ważne.",
    "Okres służby w latach 1944-1956 nie podlega zaliczeniu.",
    "W 2008 r. i w latach następnych dotacja wynosi 5.",
    "Stosuje się przepisy w brzmieniu obowiązującym do dnia 31 grudnia 2008 r.",
    "Ustawa określa zasady ustawy z dnia 1 lutego 2005 r. o planie rozwoju w latach 2004-2006.",
    "Organ wydaje decyzję w terminie 30 dni od dnia złożenia wniosku.",
    "Opłata wynosi od 100 do 2000 zł.",
    "Przepisy art. 5 stosuje się po raz pierwszy do dotacji udzielanych na rok 2019.",
    "Opłatę pobiera się po upływie 14 dni od dnia wejścia w życie ustawy.",
    "Minister właściwy do spraw dróg wyda rozporządzenie w terminie 3 miesięcy od dnia wejścia w życie ustawy.",
    "Uprawnienie powstaje z dniem 1 maja 2004 r.",
])
def test_wykluczenia(tekst):
    assert koniec(tekst) is None


def test_okres_sprzed_aktu_to_opis_przeszlosci():
    assert koniec("Rozlicza się nadpłaty powstałe w 1995 r.", rok=2004) is None


def test_adres():
    assert w.adres("chpt_1-arti_5-para_2-pint_1") == "art. 5 ust. 2 pkt 1"
    assert w.adres("arti_5-para_2", "§ 2. Tekst") == "art. 5 § 2"
    assert w.adres("arti_12") == "art. 12"


def test_kandydaci_aktu():
    j = [{"id": "arti_1", "tekst": "Art. 1.", "uchylona": False},
         {"id": "arti_1-para_1", "tekst": "1. Ustala się limity:", "uchylona": False},
         {"id": "arti_1-para_1-pint_1", "tekst": "1) w 2010 r. – 5 zł;", "uchylona": False},
         {"id": "arti_2", "tekst": "Art. 2. (uchylony)", "uchylona": True},
         {"id": "arti_2-para_1", "tekst": "1. W 2010 r. limit wynosi 1.", "uchylona": False}]
    k = w.kandydaci_aktu(j, "DU/2009/1", "Ustawa", D(2009, 1, 1), 2009)
    assert [x["przepis"] for x in k] == ["art. 1 ust. 1 pkt 1"]
    assert k[0]["kontekst"] == "Art. 1. 1. Ustala się limity:"
    assert len(k[0]["id"]) == 12 and k[0]["data_konca"] == "2010-12-31"


def test_harmonogram_z_przyszla_pozycja_odpada():
    def j(n, t):
        return {"id": f"arti_1-pint_{n}", "tekst": t, "uchylona": False}
    trwa = [j(1, "1) 2020 r. – 5 zł;"), j(2, "2) 2029 r. – 7 zł;")]
    minal = [j(1, "1) 2020 r. – 5 zł;"), j(2, "2) 2021 r. – 7 zł;")]
    assert w.kandydaci_aktu(trwa, "DU/2019/1", "U", None, 2019) == []
    assert len(w.kandydaci_aktu(minal, "DU/2019/1", "U", None, 2019)) == 2


def test_od_w_opisie_czesci_nie_przedluza():
    assert koniec("Zwolnienie stosuje się do dnia 31 grudnia 2014 r.; podatek pobiera się od części przypadającej na okres od dnia 1 stycznia 2015 r.") == D(2014, 12, 31)


def test_pomijane_tytuly():
    assert w.pomijany("Ustawa z dnia 1 maja 2008 r. o zmianie ustawy o drogach.") == "zmieniajaca"
    assert w.pomijany("Ustawa budżetowa na rok 2008 z dnia 1 stycznia 2008 r.") == "budzetowa"
    assert w.pomijany("Ustawa z dnia 1 maja 2008 r. o drogach oraz o zmianie niektórych ustaw.") is None
