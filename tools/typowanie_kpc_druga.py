"""Reczne typowanie norm: KPC, postepowanie zabezpieczajace (art. 730-752^6), tekst jednolity DU/2026/468.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/kpc_probka.json (Refs #57). Typowana od zera z tekstu jednostek,
bez zagladania do pierwszego typowania (tools/typowanie_kpc.py); format jak tools/typowanie_ord_druga.py.
Naglowek-wprowadzenie bez wlasnej tresci (art. 736 par. 1 "zawierac:") nie dostaje normy.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
"""

PLIK = "kpc_zabezpieczenie_druga.json"
KATALOG = "data/norms_druga"
HTML = "samples/kpc_tj_art730-752.html"
PREFIKS = "kpc"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
SAD, REF, OG = "inny:sad", "inny:referendarz_sadowy", "inny:ogol_adresatow"
STR, UPR, OBW = "inny:strona_lub_uczestnik_postepowania", "inny:uprawniony", "inny:obowiazany"
KOM = "inny:komornik"

N("art. 730 § 2", "Sąd może udzielić zabezpieczenia przed wszczęciem postępowania lub w jego toku", SAD, KO, "udzielenie_zabezpieczenia_przed_wszczeciem_lub_w_toku")
N("art. 730 § 2", "dopuszczalne jest udzielenie zabezpieczenia tylko wtedy, jeżeli ma ono na celu zabezpieczenie roszczenia o świadczenie, którego termin spełnienia jeszcze nie nastąpił", SAD, ZA,
  "udzielenie_zabezpieczenia_po_uzyskaniu_tytulu_wykonawczego", "uprawniony_uzyskal_tytul_wykonawczy termin_spelnienia_swiadczenia_nastapil")
N("art. 730^1 § 1", "Udzielenia zabezpieczenia może żądać każda strona lub uczestnik postępowania, jeżeli uprawdopodobni roszczenie oraz interes prawny w udzieleniu zabezpieczenia", STR, UP,
  "zadanie_udzielenia_zabezpieczenia", "uprawdopodobnienie_roszczenia uprawdopodobnienie_interesu_prawnego")
N("art. 730^1 § 2", "Interes prawny w udzieleniu zabezpieczenia istnieje wtedy, gdy brak zabezpieczenia uniemożliwi lub poważnie utrudni wykonanie zapadłego w sprawie orzeczenia", OG, DE,
  "interes_prawny_w_udzieleniu_zabezpieczenia", "brak_zabezpieczenia_uniemozliwi_lub_utrudni_wykonanie_orzeczenia_lub_osiagniecie_celu_postepowania")
N("art. 732", "Zabezpieczenie udzielane jest na wniosek", SAD, ZA, "udzielenie_zabezpieczenia_bez_wniosku", "brak_wniosku postepowanie_nie_moze_byc_wszczete_z_urzedu")
N("art. 732", "a w wypadkach, w których postępowanie może być wszczęte z urzędu – także z urzędu", SAD, KO, "udzielenie_zabezpieczenia_z_urzedu", "postepowanie_moze_byc_wszczete_z_urzedu", p="srednia")
N("art. 733 § 1", "sąd wyznacza termin, w którym pismo wszczynające postępowanie powinno być wniesione pod rygorem upadku zabezpieczenia", SAD, OB,
  "wyznaczenie_terminu_na_wniesienie_pisma_wszczynajacego_postepowanie", "udzielenie_zabezpieczenia_przed_wszczeciem_postepowania")
N("art. 733 § 1", "Termin ten nie może przekraczać dwóch tygodni", SAD, ZA, "wyznaczenie_terminu_dluzszego_niz_dwa_tygodnie", "udzielenie_zabezpieczenia_przed_wszczeciem_postepowania")
N("art. 735^1 § 1", "postanowienie w przedmiocie udzielenia zabezpieczenia może wydać także referendarz sądowy", REF, KO, "wydanie_postanowienia_o_zabezpieczeniu_roszczen_pienieznych",
  "zabezpieczenie_roszczenia_pienieznego_z_transakcji_handlowej powod_zada_zabezpieczenia")
N("art. 735^1 § 1", "Referendarz sądowy nie może podejmować czynności zastrzeżonych dla sądu, o których mowa w art. 751", REF, ZA, "podejmowanie_czynnosci_zastrzezonych_dla_sadu_z_art_751", "czynnosc_zastrzezona_dla_sadu_art_751")
N("art. 736 § 2", "należy nadto zwięźle przedstawić przedmiot sprawy", STR, OB, "przedstawienie_przedmiotu_sprawy_we_wniosku_o_zabezpieczenie", "wniosek_o_zabezpieczenie_zlozony_przed_wszczeciem_postepowania")
N("art. 736 § 5", "wniosek powinien zawierać ponadto informację, czy toczy lub toczyło się postępowanie w przedmiocie unieważnienia prawa wyłącznego albo oświadczenie strony lub uczestnika postępowania o braku wiedzy o takim postępowaniu", STR, OB,
  "zawarcie_informacji_o_postepowaniu_o_uniewaznienie_prawa_wylacznego", "sprawa_z_art_479_89")
N("art. 737", "Wniosek o udzielenie zabezpieczenia podlega rozpoznaniu bezzwłocznie, niepóźniej jednak niż w terminie tygodnia od dnia jego wpływu do sądu", SAD, OB,
  "rozpoznanie_wniosku_o_zabezpieczenie_w_terminie_tygodnia", "wplyw_wniosku_o_zabezpieczenie")
N("art. 737", "chyba że przepis szczególny stanowi inaczej", SAD, DE, "wyjatek_od_terminu_tygodnia_przy_przepisie_szczegolnym", "przepis_szczegolny_stanowi_inaczej", p="srednia")
N("art. 737", "należy ją wyznaczyć tak, aby rozprawa mogła odbyć się w terminie miesięcznym od dnia wpływu wniosku", SAD, OB, "wyznaczenie_rozprawy_w_terminie_miesiaca_od_wplywu_wniosku", "ustawa_przewiduje_rozpoznanie_wniosku_na_rozprawie")
N("art. 739 § 1", "Wykonanie postanowienia o udzieleniu zabezpieczenia sąd może uzależnić od złożenia przez uprawnionego kaucji", SAD, KO, "uzaleznienie_wykonania_zabezpieczenia_od_kaucji", "postanowienie_o_udzieleniu_zabezpieczenia")
N("art. 739 § 1", "Z kaucji tej będzie przysługiwało obowiązanemu lub, stosownie do okoliczności, innym osobom dotkniętym wykonaniem postanowienia o zabezpieczeniu pierwszeństwo zaspokojenia przed innymi należnościami zaraz po kosztach egzekucyjnych", OBW, UP,
  "pierwszenstwo_zaspokojenia_z_kaucji", "zlozenie_kaucji_przez_uprawnionego")
N("art. 741 § 2", "Zażalenie na postanowienie sądu pierwszej instancji rozpoznaje sąd drugiej instancji", SAD, OB, "rozpoznanie_zazalenia_na_postanowienie_sadu_pierwszej_instancji", "zazalenie_na_postanowienie_sadu_pierwszej_instancji")
N("art. 741 § 2", "Na postanowienie sądu drugiej instancji przysługuje zażalenie do innego składu tego sądu", STR, UP, "zazalenie_do_innego_skladu_na_postanowienie_sadu_drugiej_instancji", "postanowienie_sadu_drugiej_instancji")
N("art. 741 § 3", "Sąd może uchylić zaskarżone postanowienie tylko gdy zachodzi nieważność postępowania", SAD, ZA, "uchylenie_zaskarzonego_postanowienia_bez_niewaznosci", "brak_niewaznosci_postepowania")
N("art. 742 § 1", "Obowiązany może w każdym czasie żądać uchylenia lub zmiany prawomocnego postanowienia, którym udzielono zabezpieczenia", OBW, UP, "zadanie_uchylenia_lub_zmiany_postanowienia_o_zabezpieczeniu", "odpadniecie_lub_zmiana_przyczyny_zabezpieczenia")
N("art. 742 § 1", "Jeżeli obowiązany złoży na rachunek depozytowy Ministra Finansów sumę zabezpieczenia żądaną przez uprawnionego we wniosku o udzielenie zabezpieczenia, zabezpieczenie upada", OBW, DE,
  "upadek_zabezpieczenia_po_zlozeniu_sumy_na_rachunek_depozytowy", "zlozenie_sumy_zabezpieczenia_zadanej_przez_uprawnionego")
N("art. 742 § 1", "Przepis art. 754^1 § 3 stosuje się odpowiednio", OG, DE, "odpowiednie_stosowanie_art_754_1_3", "upadek_zabezpieczenia_przez_zlozenie_sumy", p="srednia")
N("art. 742 § 2", "Przed wydaniem postanowienia w przedmiocie uchylenia lub ograniczenia zabezpieczenia sąd wysłucha uprawnionego", SAD, OB, "wysluchanie_uprawnionego_przed_uchyleniem_lub_ograniczeniem_zabezpieczenia", "postanowienie_o_uchyleniu_lub_ograniczeniu_zabezpieczenia")
N("art. 742 § 3", "Wniesienie zażalenia na postanowienie uchylające lub zmieniające postanowienie o udzieleniu zabezpieczenia wstrzymuje wykonanie postanowienia", OG, DE, "wstrzymanie_wykonania_przez_zazalenie", "zazalenie_na_postanowienie_uchylajace_lub_zmieniajace_zabezpieczenie")
N("art. 743 § 1", "do wykonania tego postanowienia stosuje się odpowiednio przepisy o postępowaniu egzekucyjnym", OG, DE, "odpowiednie_stosowanie_przepisow_o_egzekucji", "postanowienie_o_zabezpieczeniu_podlega_wykonaniu_w_drodze_egzekucji")
N("art. 743 § 1", "sąd nadaje postanowieniu o udzieleniu zabezpieczenia klauzulę wykonalności z urzędu", SAD, OB, "nadanie_klauzuli_wykonalnosci_z_urzedu", "postanowienie_o_zabezpieczeniu_podlega_wykonaniu_w_drodze_egzekucji")
N("art. 743 § 1", "przepisy art. 773 i art. 774 nie mają zastosowania, z wyjątkiem wypadków przewidzianych w art. 751", OG, DE, "wylaczenie_art_773_i_774_przy_zbiegu_zabezpieczen", "zbieg_zabezpieczenia_sadu_i_organu_administracyjnego")
N("art. 743 § 3", "sąd nadaje mu klauzulę wykonalności albo przewodniczący zaopatruje je we wzmiankę o wykonalności, po złożeniu kaucji", SAD, OB, "nadanie_klauzuli_wykonalnosci_po_zlozeniu_kaucji", "wykonanie_uzaleznione_od_kaucji zlozenie_kaucji")
N("art. 744 § 2", "Zabezpieczenie upada również, gdy zostało udzielone przed wszczęciem postępowania, jeżeli uprawniony nie wystąpił we wszczętym postępowaniu w sprawie o całość roszczenia lub też wystąpił o roszczenia inne niż to, które zostało zabezpieczone", OG, DE,
  "upadek_zabezpieczenia_udzielonego_przed_wszczeciem_postepowania", "uprawniony_nie_wystapil_o_calosc_roszczenia_lub_wystapil_o_inne_roszczenie")
N("art. 745 § 2", "obowiązany może w terminie dwóch tygodni od upływu tego terminu złożyć wniosek o przyznanie mu kosztów", OBW, UP, "zlozenie_wniosku_o_przyznanie_kosztow_w_dwa_tygodnie", "zabezpieczenie_przed_wszczeciem_postepowania uprawniony_nie_zachowal_terminu_do_wszczecia")
N("art. 745 § 2", "W tym terminie wniosek taki może zgłosić uprawniony, jeżeli nie wytoczył sprawy dlatego, że obowiązany zaspokoił jego roszczenie", UPR, UP, "zlozenie_wniosku_o_przyznanie_kosztow_przez_uprawnionego", "nie_wytoczono_sprawy_bo_obowiazany_zaspokoil_roszczenie")
N("art. 746 § 1^1", "termin, o którym mowa w § 1, rozpoczyna bieg w dniu prawomocnego zakończenia postępowania wywołanego jej wniesieniem", OG, DE, "poczatek_biegu_terminu_przy_skardze_kasacyjnej", "wniesienie_skargi_kasacyjnej")
N("art. 746 § 2", "Uprawnieni, którzy łącznie uzyskali zabezpieczenie, ponoszą solidarną odpowiedzialność za wyrządzoną szkodę", UPR, OB, "solidarna_odpowiedzialnosc_za_szkode", "kilku_uprawnionych_lacznie_uzyskalo_zabezpieczenie")
N("art. 747 pkt 2", "obciążenie nieruchomości obowiązanego hipoteką przymusową", OG, DE, "zabezpieczenie_przez_hipoteke_przymusowa", "zabezpieczenie_roszczen_pienieznych")
N("art. 747 pkt 3", "ustanowienie zakazu zbywania lub obciążania nieruchomości, która nie ma urządzonej księgi wieczystej lub której księga wieczysta zaginęła lub uległa zniszczeniu", OG, DE, "zabezpieczenie_przez_zakaz_zbywania_nieruchomosci_bez_ksiegi", "nieruchomosc_bez_ksiegi_wieczystej_lub_ksiega_zaginela")
N("art. 747 pkt 5", "ustanowienie zakazu zbywania spółdzielczego własnościowego prawa do lokalu", OG, DE, "zabezpieczenie_przez_zakaz_zbywania_spoldzielczego_prawa_do_lokalu", "zabezpieczenie_roszczen_pienieznych")
N("art. 750", "Zabezpieczenie nie może obejmować rzeczy, wierzytelności i praw, z których egzekucja jest wyłączona", OG, ZA, "objecie_zabezpieczeniem_skladnikow_wylaczonych_z_egzekucji", "egzekucja_ze_skladnika_wylaczona")
N("art. 751 § 2", "Sprzedaż rzeczy wymienionych w § 1 powinna nastąpić niezwłocznie, według przepisów o sprzedaży w trybie egzekucji z ruchomości", KOM, OB, "niezwloczna_sprzedaz_rzeczy_z_par_1", "zajecie_rzeczy_z_art_751_1")
N("art. 751 § 3", "Na wniosek obowiązanego sąd rejonowy może po wysłuchaniu uprawnionego polecić komornikowi sprzedaż każdej zajętej ruchomości, wierzytelności lub prawa", SAD, KO, "polecenie_komornikowi_sprzedazy_zajetego_skladnika", "wniosek_obowiazanego wysluchanie_uprawnionego")
N("art. 751 § 4", "Cenę uzyskaną ze sprzedaży składa się na rachunek depozytowy Ministra Finansów na zabezpieczenie roszczeń uprawnionego", KOM, OB, "zlozenie_ceny_na_rachunek_depozytowy", "sprzedaz_zajetego_skladnika", p="srednia")
N("art. 752 § 1", "Zajęte ruchomości nie mogą być oddane pod dozór uprawnionemu", OG, ZA, "oddanie_zajetych_ruchomosci_pod_dozor_uprawnionego", "zajecie_ruchomosci_w_ramach_zabezpieczenia")
N("art. 752 § 1", "Zajęte pieniądze składa się na rachunek depozytowy Ministra Finansów", OG, OB, "zlozenie_zajetych_pieniedzy_na_rachunek_depozytowy", "zajecie_pieniedzy", p="srednia")
N("art. 752 § 1", "zajęte papiery wartościowe sąd składa w banku", SAD, OB, "zlozenie_zajetych_papierow_wartosciowych_w_banku", "zajecie_papierow_wartosciowych")
N("art. 752^1 § 1", "obowiązany w terminie trzech miesięcy od dnia zajęcia może zlecić ich sprzedaż", OBW, UP, "zlecenie_sprzedazy_instrumentow_finansowych_w_trzy_miesiace", "zabezpieczenie_przez_zajecie_praw_z_instrumentow_finansowych")
N("art. 752^1 § 1", "Sumę uzyskaną ze sprzedaży umieszcza się na rachunku depozytowym Ministra Finansów", OG, OB, "umieszczenie_sumy_ze_sprzedazy_na_rachunku_depozytowym", "sprzedaz_instrumentow_finansowych_zleconna_przez_obowiazanego", p="srednia")
N("art. 752^1 § 1", "Obowiązany może także zlecić, by znajdujące się na rachunku sumy pieniężne zostały wpłacone na rachunek depozytowy Ministra Finansów", OBW, UP, "zlecenie_wplaty_sum_pienieznych_na_rachunek_depozytowy", "zabezpieczenie_przez_zajecie_praw_z_instrumentow_finansowych")
N("art. 752^1 § 2", "Przepisu § 1 nie stosuje się do rachunku zbiorczego", OG, DE, "wylaczenie_par_1_dla_rachunku_zbiorczego", "rachunek_zbiorczy", wyj=("art. 752^1 § 1",))
N("art. 752^2 § 1", "sąd na wniosek obowiązanego złożony w terminie tygodniowym od dnia doręczenia mu postanowienia o zabezpieczeniu określa, jakie kwoty można pobierać na bieżące wypłaty wynagrodzeń za pracę", SAD, OB,
  "okreslenie_kwot_na_biezace_wyplaty_i_koszty_dzialalnosci", "zajecie_rachunku_bankowego_przedsiebiorcy_lub_rolnika wniosek_obowiazanego_w_terminie_tygodnia")
N("art. 752^2 § 3", "Sumę uzyskaną z zajętego rachunku bankowego umieszcza się na rachunku depozytowym Ministra Finansów", OG, OB, "umieszczenie_sumy_z_rachunku_bankowego_na_rachunku_depozytowym", "zajecie_rachunku_bankowego_na_zabezpieczenie")
N("art. 752^2 § 3", "chyba że zabezpieczenie polega na zobowiązaniu obowiązanego do zapłaty uprawnionemu określonej sumy pieniężnej", OG, DE, "wyjatek_gdy_zabezpieczenie_polega_na_zobowiazaniu_do_zaplaty", "zabezpieczenie_przez_zobowiazanie_do_zaplaty_sumy", p="srednia")
N("art. 752^2 § 4", "Przepis § 3 stosuje się odpowiednio, gdy w ramach zabezpieczenia zajęto inne wierzytelności i prawa majątkowe", OG, DE, "odpowiednie_stosowanie_par_3_do_innych_wierzytelnosci", "zajecie_innych_wierzytelnosci_i_praw_majatkowych")
N("art. 752^3 § 1", "stanowi podstawę wpisu w księdze wieczystej ostrzeżenia o zakazie zbywania tego prawa", OG, DE, "podstawa_wpisu_ostrzezenia_o_zakazie_zbywania", "postanowienie_ustanawiajace_zakaz_zbywania_spoldzielczego_prawa_do_lokalu")
N("art. 752^3 § 2", "Sąd, który wydał postanowienie, o którym mowa w § 1, przekazuje to postanowienie sądowi dokonującemu wpisu ostrzeżenia w księdze wieczystej", SAD, OB, "przekazanie_postanowienia_sadowi_wieczystoksiegowemu", "wydanie_postanowienia_z_par_1")
N("art. 752^3 § 2", "Wpisu dokonuje się z urzędu", OG, OB, "dokonanie_wpisu_z_urzedu", "przekazanie_postanowienia_sadowi_wieczystoksiegowemu", p="srednia")
N("art. 752^4 § 1", "wykonuje się według przepisów o zarządzie w toku egzekucji z nieruchomości", OG, DE, "wykonanie_zarzadu_przymusowego_wg_przepisow_o_egzekucji_z_nieruchomosci", "zarzad_przymusowy_nad_przedsiebiorstwem_lub_gospodarstwem")
N("art. 752^4 § 2", "W toku sprawowania zarządu sąd może, za zgodą uprawnionego i obowiązanego, zezwolić na wykonywanie zarządu w inny sposób", SAD, KO, "zezwolenie_na_wykonywanie_zarzadu_w_inny_sposob", "zgoda_uprawnionego_i_obowiazanego")
N("art. 752^6 § 2", "przepis art. 1064^14 stosuje się odpowiednio", OG, DE, "odpowiednie_stosowanie_art_1064_14", "egzekucja_przez_sprzedaz_przedsiebiorstwa_objetego_zarzadem_zabezpieczajacym")
