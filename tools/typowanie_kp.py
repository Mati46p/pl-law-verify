"""Reczne typowanie norm: Kodeks pracy, dzial szosty "Czas pracy" (art. 128-151^18), tekst jednolity DU/2026/1245.
PIERWSZE typowanie (Refs #41), format jak tools/typowanie_kc.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kp_czas_pracy.json"
HTML = "samples/kp_tj_art128-151.html"
PREFIKS = "kp"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
PD, PR, ST, SA = "pracodawca", "pracownik", "strony", "sąd"
ZW = "inny:zakladowa_organizacja_zwiazkowa"

# --- normy ---
UZ = "umowa_o_prace"
ZAR = "inny:pracownik_zarzadzajacy_zakladem"
OIP = "inny:okregowy_inspektor_pracy"
RAT = "akcja_ratownicza_lub_usuniecie_awarii"
NADL = "praca_w_godzinach_nadliczbowych"
NOC = "praca_w_porze_nocnej"
OG = "inny:ogol_adresatow"

N("art. 128 § 1", "Czasem pracy jest czas, w którym pracownik pozostaje w dyspozycji pracodawcy w zakładzie pracy lub w innym miejscu wyznaczonym do wykonywania pracy",
  PR, DE, "czas_pracy_to_pozostawanie_w_dyspozycji_pracodawcy", "stosunek_pracy")
N("art. 129 § 1", "Czas pracy nie może przekraczać 8 godzin na dobę i przeciętnie 40 godzin w przeciętnie pięciodniowym tygodniu pracy w przyjętym okresie rozliczeniowym nieprzekraczającym 4 miesięcy",
  PD, ZA, "przekroczenie_norm_czasu_pracy", "stosunek_pracy", szcz=["art. 135 § 1", "art. 136 § 1", "art. 137", "art. 138 § 1", "art. 143", "art. 144"],
  u="Zastrzeżenie art. 135-138, 143, 144 jako lex specialis.")
N("art. 129 § 2", "okres rozliczeniowy może być przedłużony, niewięcej jednak niż do 12 miesięcy", PD, UP, "przedluzenie_okresu_rozliczeniowego_do_12_miesiecy",
  "przyczyny_obiektywne_techniczne_lub_organizacyjne zachowanie_zasad_ochrony_bhp")
N("art. 129 § 3", "Rozkład czasu pracy danego pracownika może być sporządzony – w postaci papierowej lub elektronicznej – na okres krótszy niż okres rozliczeniowy, obejmujący jednak co najmniej 1 miesiąc",
  PD, UP, "sporzadzenie_rozkladu_na_okres_krotszy_niz_rozliczeniowy", "stosunek_pracy")
N("art. 129 § 3", "Pracodawca przekazuje pracownikowi rozkład czasu pracy co najmniej na 1 tydzień przed rozpoczęciem pracy w okresie, na który został sporządzony ten rozkład",
  PD, OB, "przekazanie_rozkladu_czasu_pracy", "sporzadzony_rozklad_czasu_pracy")
N("art. 129 § 4 pkt 1", "rozkład czasu pracy pracownika wynika z prawa pracy, obwieszczenia, o którym mowa w art. 150 § 1, albo z umowy o pracę", PD, UP, "niesporzadzanie_rozkladu_czasu_pracy",
  "rozklad_wynika_z_prawa_obwieszczenia_lub_umowy", p="srednia", u="Zwolnienie z obowiązku; cytat we wstępie, warunek z punktu.")
N("art. 129 § 4 pkt 2", "w porozumieniu z pracownikiem ustali czas niezbędny do wykonania powierzonych zadań", PD, UP, "niesporzadzanie_rozkladu_czasu_pracy",
  "ustalenie_czasu_na_zadania_w_porozumieniu_z_pracownikiem", p="srednia")
N("art. 129 § 4 pkt 2", "rozkład czasu pracy ustala pracownik", PR, KO, "ustalenie_rozkladu_czasu_pracy_przez_pracownika",
  "ustalenie_czasu_na_zadania_w_porozumieniu_z_pracownikiem", p="srednia")
N("art. 129 § 4 pkt 3", "na wniosek pracownika złożony w postaci papierowej lub elektronicznej stosuje do niego rozkłady czasu pracy, o których mowa w art. 140^1", PD, UP,
  "niesporzadzanie_rozkladu_czasu_pracy", "wniosek_pracownika_o_rozklad_z_art_140_1", p="srednia")
N("art. 129 § 4 pkt 4", "na wniosek pracownika złożony w postaci papierowej lub elektronicznej ustali mu indywidualny rozkład czasu pracy", PD, UP,
  "niesporzadzanie_rozkladu_czasu_pracy", "wniosek_pracownika_o_indywidualny_rozklad", p="srednia")
N("art. 129 § 5", "przysługuje mu wynagrodzenie w wysokości nieniższej niż minimalne wynagrodzenie za pracę", PR, UP, "wynagrodzenie_minimalne_w_miesiacu_bez_obowiazku_pracy",
  "brak_obowiazku_pracy_w_miesiacu_z_rozkladu_czasu_pracy")
N("art. 130 § 2", "Każde święto występujące w okresie rozliczeniowym i przypadające w innym dniu niż niedziela obniża wymiar czasu pracy o 8 godzin.", OG, DE,
  "obnizenie_wymiaru_czasu_pracy_o_swieto", "swieto_w_okresie_rozliczeniowym brak_swieto_w_niedziele")
N("art. 130 § 3", "ulega w tym okresie obniżeniu o liczbę godzin usprawiedliwionej nieobecności w pracy", OG, DE, "obnizenie_wymiaru_czasu_pracy_o_nieobecnosc",
  "usprawiedliwiona_nieobecnosc_w_pracy")
N("art. 131 § 1", "Tygodniowy czas pracy łącznie z godzinami nadliczbowymi nie może przekraczać przeciętnie 48 godzin w przyjętym okresie rozliczeniowym", PD, ZA,
  "przekroczenie_48_godzin_tygodniowo", "stosunek_pracy", wyj=["art. 131 § 2"])
N("art. 131 § 2", "Ograniczenie przewidziane w § 1 nie dotyczy pracowników zarządzających w imieniu pracodawcy zakładem pracy.", PD, UP, "przekroczenie_48_godzin_tygodniowo",
  "pracownik_zarzadzajacy_zakladem", p="srednia", u="Wyłączenie zastosowania zakazu, zapisane jako uprawnienie.")
N("art. 132 § 1", "Pracownikowi przysługuje w każdej dobie prawo do co najmniej 11 godzin nieprzerwanego odpoczynku", PR, UP, "odpoczynek_dobowy_11_godzin",
  "stosunek_pracy", wyj=["art. 132 § 3", "art. 136 § 2", "art. 137"])
N("art. 132 § 2 pkt 1", "pracowników zarządzających w imieniu pracodawcy zakładem pracy", PD, UP, "pominiecie_odpoczynku_dobowego", "pracownik_zarzadzajacy_zakladem", p="srednia",
  u="Wyłączenie; warunek z punktu 1.")
N("art. 132 § 2 pkt 2", "przypadków konieczności prowadzenia akcji ratowniczej w celu ochrony życia lub zdrowia ludzkiego, ochrony mienia lub środowiska albo usunięcia awarii",
  PD, UP, "pominiecie_odpoczynku_dobowego", RAT, p="srednia")
N("art. 132 § 3", "pracownikowi przysługuje, w okresie rozliczeniowym, równoważny okres odpoczynku", PR, UP, "rownowazny_okres_odpoczynku",
  "pominiecie_odpoczynku_dobowego_w_przypadku_z_art_132_2")
N("art. 133 § 1", "Pracownikowi przysługuje w każdym tygodniu prawo do co najmniej 35 godzin nieprzerwanego odpoczynku, obejmującego co najmniej 11 godzin nieprzerwanego odpoczynku dobowego",
  PR, UP, "odpoczynek_tygodniowy_35_godzin", "stosunek_pracy", wyj=["art. 133 § 2"])
N("art. 133 § 2", "tygodniowy nieprzerwany odpoczynek może obejmować mniejszą liczbę godzin, nie może być jednak krótszy niż 24 godziny", PD, UP,
  "skrocenie_odpoczynku_tygodniowego_do_24_godzin", "przypadek_z_art_132_2_lub_zmiana_zmiany_pracownika")
N("art. 133 § 3", "Odpoczynek, o którym mowa w § 1 i 2, powinien przypadać w niedzielę.", PD, OB, "odpoczynek_tygodniowy_w_niedziele", "stosunek_pracy",
  wyj=["art. 133 § 4"], p="srednia", u="„Powinien” jako obowiązek; § 4 wprost dopuszcza inny dzień.")
N("art. 133 § 3", "Niedziela obejmuje 24 kolejne godziny, poczynając od godziny 6^00 w tym dniu, chyba że u danego pracodawcy została ustalona inna godzina.",
  OG, DE, "definicja_niedzieli_dla_odpoczynku", "brak_ustalonej_innej_godziny_u_pracodawcy")
N("art. 133 § 4", "odpoczynek, o którym mowa w § 1 i 2, może przypadać w innym dniu niż niedziela", PD, UP, "odpoczynek_tygodniowy_w_inny_dzien_niz_niedziela",
  "dozwolona_praca_w_niedziele")
N("art. 134 § 1 pkt 1", "pracownik ma prawo do przerwy w pracy trwającej co najmniej 15 minut", PR, UP, "przerwa_w_pracy_15_minut", "dobowy_wymiar_czasu_pracy_co_najmniej_6_godzin")
N("art. 134 § 1 pkt 2", "pracownik ma prawo do dodatkowej przerwy w pracy trwającej co najmniej 15 minut", PR, UP, "dodatkowa_przerwa_w_pracy_15_minut",
  "dobowy_wymiar_czasu_pracy_dluzszy_niz_9_godzin")
N("art. 134 § 1 pkt 3", "pracownik ma prawo do kolejnej przerwy w pracy trwającej co najmniej 15 minut", PR, UP, "kolejna_przerwa_w_pracy_15_minut",
  "dobowy_wymiar_czasu_pracy_dluzszy_niz_16_godzin")
N("art. 134 § 2", "Przerwy, o których mowa w § 1, wlicza się do czasu pracy.", PD, OB, "wliczenie_przerw_do_czasu_pracy", "przerwa_z_art_134_1")
# --- systemy czasu pracy ---
N("art. 135 § 1", "może być stosowany system równoważnego czasu pracy, w którym jest dopuszczalne przedłużenie dobowego wymiaru czasu pracy, niewięcej jednak niż do 12 godzin, w okresie rozliczeniowym nieprzekraczającym 1 miesiąca",
  PD, UP, "stosowanie_rownowaznego_czasu_pracy_12_godzin", "uzasadnienie_rodzajem_pracy_lub_organizacja")
N("art. 135 § 1", "Przedłużony dobowy wymiar czasu pracy jest równoważony krótszym dobowym wymiarem czasu pracy w niektórych dniach lub dniami wolnymi od pracy.",
  PD, OB, "rownowazenie_przedluzonego_dobowego_wymiaru_pracy", "przedluzony_dobowy_wymiar_czasu_pracy_12_godzin", p="srednia")
N("art. 135 § 2", "okres rozliczeniowy, o którym mowa w § 1, może być przedłużony, niewięcej jednak niż do 3 miesięcy", PD, UP,
  "przedluzenie_okresu_rozliczeniowego_rownowaznego_do_3_miesiecy", "szczegolnie_uzasadniony_przypadek")
N("art. 135 § 3", "okres rozliczeniowy, o którym mowa w § 1, może być przedłużony, niewięcej jednak niż do 4 miesięcy", PD, UP,
  "przedluzenie_okresu_rozliczeniowego_rownowaznego_do_4_miesiecy", "prace_zalezne_od_pory_roku_lub_warunkow_atmosferycznych")
N("art. 136 § 1", "może być stosowany system równoważnego czasu pracy, w którym jest dopuszczalne przedłużenie dobowego wymiaru czasu pracy, niewięcej jednak niż do 16 godzin, w okresie rozliczeniowym nieprzekraczającym 1 miesiąca",
  PD, UP, "stosowanie_rownowaznego_czasu_pracy_16_godzin", "praca_przy_dozorze_urzadzen_lub_czesciowym_pogotowiu")
N("art. 136 § 2", "pracownikowi przysługuje, bezpośrednio po każdym okresie wykonywania pracy w przedłużonym dobowym wymiarze czasu pracy, odpoczynek przez czas odpowiadający co najmniej liczbie przepracowanych godzin",
  PR, UP, "odpoczynek_po_przedluzonym_wymiarze_czasu_pracy", "przedluzony_dobowy_wymiar_czasu_pracy_16_godzin")
N("art. 137", "może być stosowany system równoważnego czasu pracy, w którym jest dopuszczalne przedłużenie dobowego wymiaru czasu pracy do 24 godzin, w okresie rozliczeniowym nieprzekraczającym 1 miesiąca",
  PD, UP, "stosowanie_rownowaznego_czasu_pracy_24_godziny", "pracownik_przy_pilnowaniu_mienia_ochronie_osob_lub_w_strazy_czy_sluzbie_ratowniczej")
N("art. 138 § 1", "może być stosowany system czasu pracy, w którym jest dopuszczalne przedłużenie czasu pracy do 43 godzin przeciętnie na tydzień w okresie rozliczeniowym nieprzekraczającym 4 tygodni",
  PD, UP, "stosowanie_systemu_ruchu_ciaglego", "praca_w_ruchu_ciaglym")
N("art. 138 § 1", "Za każdą godzinę pracy powyżej 8 godzin na dobę w dniu wykonywania pracy w przedłużonym wymiarze czasu pracy pracownikowi przysługuje dodatek do wynagrodzenia",
  PR, UP, "dodatek_za_godziny_powyzej_8_w_ruchu_ciaglym", "praca_w_ruchu_ciaglym dzien_pracy_w_przedluzonym_wymiarze")
N("art. 138 § 4", "nie może przekraczać 4 godzin na każdy tydzień okresu rozliczeniowego, w którym następuje przedłużenie czasu pracy", PD, ZA,
  "przekroczenie_4_godzin_przedluzenia_tygodniowego_wymiaru", "praca_w_ruchu_ciaglym", p="srednia")
N("art. 139 § 1", "może być stosowany system przerywanego czasu pracy według z góry ustalonego rozkładu przewidującego niewięcej niż jedną przerwę w pracy w ciągu doby, trwającą niedłużej niż 5 godzin",
  PD, UP, "stosowanie_przerywanego_czasu_pracy", "uzasadnienie_rodzajem_pracy_lub_organizacja")
N("art. 139 § 1", "Przerwy nie wlicza się do czasu pracy", PD, DE, "niewliczenie_przerwy_przerywanego_czasu_do_czasu_pracy", "przerywany_czas_pracy", p="srednia")
N("art. 139 § 1", "za czas tej przerwy pracownikowi przysługuje prawo do wynagrodzenia w wysokości połowy wynagrodzenia należnego za czas przestoju",
  PR, UP, "wynagrodzenie_za_przerwe_w_przerywanym_czasie_pracy", "przerywany_czas_pracy")
N("art. 139 § 2", "Systemu przerywanego czasu pracy nie stosuje się do pracownika objętego systemem czasu pracy, o którym mowa w art. 135–138, 143 i 144.",
  PD, ZA, "stosowanie_przerywanego_czasu_pracy", "pracownik_objety_systemem_czasu_pracy_z_art_135_138_143_144", p="srednia",
  u="Ten sam napis czynności co w 139 § 1: zakaz zawęża uprawnienie.", wyj=["art. 139 § 1"])
N("art. 139 § 3", "System przerywanego czasu pracy wprowadza się w układzie zbiorowym pracy, a jeżeli u danego pracodawcy nie działa zakładowa organizacja związkowa – w porozumieniu z przedstawicielami pracowników wyłonionymi w trybie przyjętym u tego pracodawcy",
  PD, OB, "wprowadzenie_przerywanego_czasu_pracy_w_ukladzie_lub_porozumieniu", "przerywany_czas_pracy", wyj=["art. 139 § 4"], p="srednia")
N("art. 139 § 4", "system przerywanego czasu pracy może być stosowany na podstawie umowy o pracę", PD, UP, "stosowanie_przerywanego_czasu_pracy_na_podstawie_umowy",
  "pracodawca_osoba_fizyczna_rolnictwo_i_hodowla brak_zakladowej_organizacji_zwiazkowej")
N("art. 139 § 4", "Pracownikowi przysługuje wynagrodzenie za czas przerwy, o której mowa w § 1, jeżeli wynika to z umowy o pracę.", PR, UP,
  "wynagrodzenie_za_przerwe_wg_umowy", "pracodawca_osoba_fizyczna_rolnictwo_i_hodowla wynagrodzenie_za_przerwe_wynika_z_umowy")
N("art. 140", "może być stosowany system zadaniowego czasu pracy", PD, UP, "stosowanie_zadaniowego_czasu_pracy",
  "uzasadnienie_rodzajem_pracy_organizacja_lub_miejscem_pracy")
N("art. 140", "Pracodawca, po porozumieniu z pracownikiem, ustala czas niezbędny do wykonania powierzonych zadań, uwzględniając wymiar czasu pracy wynikający z norm określonych w art. 129",
  PD, OB, "ustalenie_czasu_niezbednego_do_wykonania_zadan", "zadaniowy_czas_pracy porozumienie_z_pracownikiem")
N("art. 140^1 § 1", "Rozkład czasu pracy może przewidywać różne godziny rozpoczynania pracy w dniach, które zgodnie z tym rozkładem są dla pracowników dniami pracy.",
  PD, UP, "rozklad_z_roznymi_godzinami_rozpoczecia_pracy", "stosunek_pracy")
N("art. 140^1 § 2", "Rozkład czasu pracy może przewidywać przedział czasu, w którym pracownik decyduje o godzinie rozpoczęcia pracy", PD, UP,
  "rozklad_z_przedzialem_rozpoczecia_pracy_wybieranym_przez_pracownika", "stosunek_pracy")
N("art. 140^1 § 3", "nie może naruszać prawa pracownika do odpoczynku, o którym mowa w art. 132 i 133", PD, ZA, "naruszenie_prawa_do_odpoczynku_w_rozkladzie_ruchomym",
  "rozklad_z_art_140_1")
N("art. 140^1 § 4", "ponowne wykonywanie pracy w tej samej dobie nie stanowi pracy w godzinach nadliczbowych", OG, DE, "niekwalifikowanie_ponownej_pracy_jako_nadliczbowej",
  "rozklad_z_art_140_1 ponowne_wykonywanie_pracy_w_tej_samej_dobie")
N("art. 141 § 1", "Pracodawca może wprowadzić jedną przerwę w pracy niewliczaną do czasu pracy, w wymiarze nieprzekraczającym 60 minut, przeznaczoną na spożycie posiłku lub załatwienie spraw osobistych.",
  PD, UP, "wprowadzenie_przerwy_niewliczanej_do_czasu_pracy", "stosunek_pracy")
N("art. 141 § 2", "Przerwę w pracy, o której mowa w § 1, wprowadza się w układzie zbiorowym pracy lub regulaminie pracy albo w umowie o pracę", PD, OB,
  "wprowadzenie_przerwy_niewliczanej_w_akcie_wewnetrznym", "przerwa_z_art_141_1", p="srednia")
N("art. 142", "pracodawca może ustalić indywidualny rozkład jego czasu pracy w ramach systemu czasu pracy, którym pracownik jest objęty", PD, UP,
  "ustalenie_indywidualnego_rozkladu_czasu_pracy", "wniosek_pracownika_o_indywidualny_rozklad")
N("art. 142^1 § 1 pkt 1", "pracownika – małżonka albo pracownika – rodzica dziecka w fazie prenatalnej, w przypadku ciąży powikłanej", PD, OB,
  "uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy", "wniosek_o_system_art_139_rozklad_art_140_1_lub_142 pracownik_malzonek_lub_rodzic_dziecka_prenatalnego_ciaza_powiklana",
  wyj=["art. 142^1 § 2"], p="srednia", u="Zakres wniosku w pkt 1-2 odczytany z pkt 3 i wstępu.")
N("art. 142^1 § 1 pkt 2", "pracownika – rodzica dziecka posiadającego zaświadczenie, o którym mowa w art. 4 ust. 3 ustawy z dnia 4 listopada 2016 r. o wsparciu kobiet w ciąży i rodzin", PD, OB,
  "uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy", "wniosek_o_system_art_139_rozklad_art_140_1_lub_142 pracownik_rodzic_dziecka_z_zaswiadczeniem_za_zyciem",
  wyj=["art. 142^1 § 2"], p="srednia")
N("art. 142^1 § 1 pkt 3", "pracownika – rodzica:", PD, OB, "uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy",
  "wniosek_o_system_art_139_rozklad_art_140_1_lub_142 pracownik_rodzic_dziecka_niepelnosprawnego_lub_z_orzeczeniem_potrzeby", wyj=["art. 142^1 § 2"], p="srednia",
  u="Warunek lit. a i b połączony w jeden fakt.")
N("art. 142^1 § 2", "Pracodawca może odmówić uwzględnienia wniosku, o którym mowa w § 1, jeżeli jego uwzględnienie nie jest możliwe ze względu na organizację pracy lub rodzaj pracy wykonywanej przez pracownika.",
  PD, UP, "odmowa_uwzglednienia_wniosku_o_elastyczna_organizacje_czasu_pracy", "uwzglednienie_wniosku_niemozliwe_ze_wzgledu_na_organizacje_lub_rodzaj_pracy")
N("art. 142^1 § 2", "O przyczynie odmowy uwzględnienia wniosku pracodawca informuje pracownika w postaci papierowej lub elektronicznej.", PD, OB,
  "poinformowanie_o_przyczynie_odmowy", "odmowa_uwzglednienia_wniosku_o_elastyczna_organizacje_czasu_pracy")
N("art. 142^1 § 3", "Przepisy § 1 i 2 stosuje się do pracowników, o których mowa w § 1 pkt 2 i 3, również po ukończeniu przez dziecko 18 roku życia.", PD, OB,
  "uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy", "dziecko_po_ukonczeniu_18_roku_zycia", p="srednia")
N("art. 143", "może być do niego stosowany system skróconego tygodnia pracy", PD, UP, "stosowanie_skroconego_tygodnia_pracy", "wniosek_pracownika_o_skrocony_tydzien")
N("art. 143", "jest dopuszczalne wykonywanie pracy przez pracownika przez mniej niż 5 dni w ciągu tygodnia, przy równoczesnym przedłużeniu dobowego wymiaru czasu pracy, niewięcej niż do 12 godzin, w okresie rozliczeniowym nieprzekraczającym 1 miesiąca",
  PD, UP, "przedluzenie_dobowego_wymiaru_w_skroconym_tygodniu", "skrocony_tydzien_pracy")
N("art. 144", "może być do niego stosowany system czasu pracy, w którym praca jest świadczona wyłącznie w piątki, soboty, niedziele i święta", PD, UP,
  "stosowanie_systemu_pracy_weekendowej", "wniosek_pracownika_o_system_weekendowy")
N("art. 144", "jest dopuszczalne przedłużenie dobowego wymiaru czasu pracy, niewięcej jednak niż do 12 godzin, w okresie rozliczeniowym nieprzekraczającym 1 miesiąca",
  PD, UP, "przedluzenie_dobowego_wymiaru_w_systemie_weekendowym", "system_pracy_weekendowej")
N("art. 145 § 1", "Skrócenie czasu pracy poniżej norm określonych w art. 129 § 1 dla pracowników zatrudnionych w warunkach szczególnie uciążliwych lub szczególnie szkodliwych dla zdrowia może polegać na ustanowieniu przerw w pracy wliczanych do czasu pracy albo na obniżeniu tych norm",
  PD, UP, "skrocenie_czasu_pracy_w_warunkach_szkodliwych", "praca_w_warunkach_szczegolnie_uciazliwych_lub_szkodliwych", p="srednia")
N("art. 145 § 1", "w przypadku pracy monotonnej lub pracy w ustalonym z góry tempie polega na wprowadzeniu przerw w pracy wliczanych do czasu pracy", PD, OB,
  "wprowadzenie_przerw_wliczanych_do_czasu_pracy_przy_pracy_monotonnej", "praca_monotonna_lub_w_ustalonym_tempie skrocenie_czasu_pracy_w_warunkach_szkodliwych", p="srednia")
N("art. 145 § 2", "Wykaz prac, o których mowa w § 1, ustala pracodawca po konsultacji z pracownikami lub ich przedstawicielami", PD, OB,
  "ustalenie_wykazu_prac_szkodliwych_po_konsultacji", "skrocenie_czasu_pracy_w_warunkach_szkodliwych")
N("art. 146", "Praca zmianowa jest dopuszczalna bez względu na stosowany system czasu pracy.", PD, UP, "stosowanie_pracy_zmianowej", "stosunek_pracy")
N("art. 147", "pracownikom zapewnia się łączną liczbę dni wolnych od pracy w przyjętym okresie rozliczeniowym odpowiadającą co najmniej liczbie niedziel, świąt oraz dni wolnych od pracy w przeciętnie pięciodniowym tygodniu pracy przypadających w tym okresie",
  PD, OB, "zapewnienie_liczby_dni_wolnych_odpowiadajacej_niedzielom_i_swietom", "rozklad_obejmuje_prace_w_niedziele_i_swieta")
# --- 148-150 ---
N("art. 148", "czas pracy: – nie może przekraczać 8 godzin.", PD, ZA, "przekroczenie_8_godzin_pracy_w_rownowaznym_czasie", "system_art_135_138_143_144 pracownik_z_art_148_pkt_1_2_lub_3",
  p="srednia", u="Tekst art. 148 w źródle jest ściśnięty; adresaci z pkt 1-3 złączeni w jeden warunek.")
N("art. 148", "Pracownik zachowuje prawo do wynagrodzenia za czas nieprzepracowany w związku ze zmniejszeniem z tego powodu wymiaru jego czasu pracy.", PR, UP,
  "wynagrodzenie_za_czas_nieprzepracowany_po_zmniejszeniu_wymiaru", "zmniejszenie_wymiaru_czasu_pracy_na_podstawie_art_148", p="srednia")
N("art. 148^1 § 1", "Pracownikowi przysługuje w ciągu roku kalendarzowego zwolnienie od pracy, w wymiarze 2 dni albo 16 godzin, z powodu działania siły wyższej w pilnych sprawach rodzinnych spowodowanych chorobą lub wypadkiem",
  PR, UP, "zwolnienie_od_pracy_z_powodu_sily_wyzszej", "pilna_sprawa_rodzinna_choroba_lub_wypadek niezbedna_natychmiastowa_obecnosc_pracownika")
N("art. 148^1 § 1", "W okresie tego zwolnienia od pracy pracownik zachowuje prawo do wynagrodzenia w wysokości połowy wynagrodzenia.", PR, UP,
  "polowa_wynagrodzenia_za_zwolnienie_z_powodu_sily_wyzszej", "zwolnienie_od_pracy_z_powodu_sily_wyzszej")
N("art. 148^1 § 2", "O sposobie wykorzystania w danym roku kalendarzowym zwolnienia od pracy, o którym mowa w § 1, decyduje pracownik w pierwszym wniosku", PR, KO,
  "wybor_sposobu_wykorzystania_zwolnienia_dni_lub_godziny", "pierwszy_wniosek_o_zwolnienie_w_roku", p="srednia")
N("art. 148^1 § 3", "Pracodawca jest obowiązany udzielić zwolnienia od pracy, o którym mowa w § 1, na wniosek zgłoszony przez pracownika najpóźniej w dniu korzystania z tego zwolnienia.",
  PD, OB, "udzielenie_zwolnienia_od_pracy_z_powodu_sily_wyzszej", "wniosek_pracownika_zgloszony_najpozniej_w_dniu_zwolnienia")
N("art. 148^1 § 4", "Niepełną godzinę zwolnienia od pracy zaokrągla się w górę do pełnej godziny.", PD, OB, "zaokraglenie_godziny_zwolnienia_w_gore",
  "zwolnienie_w_wymiarze_godzinowym niepelna_godzina_zwolnienia")
N("art. 149 § 1", "Pracodawca prowadzi ewidencję czasu pracy pracownika do celów prawidłowego ustalenia jego wynagrodzenia i innych świadczeń związanych z pracą.", PD, OB,
  "prowadzenie_ewidencji_czasu_pracy", "stosunek_pracy", wyj=["art. 149 § 2"])
N("art. 149 § 1", "Pracodawca udostępnia tę ewidencję pracownikowi, na jego żądanie.", PD, OB, "udostepnienie_ewidencji_czasu_pracy", "zadanie_pracownika_o_udostepnienie_ewidencji")
N("art. 149 § 2", "nie ewidencjonuje się godzin pracy", PD, ZA, "ewidencjonowanie_godzin_pracy",
  "pracownik_w_zadaniowym_czasie_pracy_zarzadzajacy_lub_z_ryczaltem_za_nadgodziny_lub_noc", p="srednia",
  u="Zakaz rozumiany jako brak obowiązku ewidencji; napis czynności zgodny z 149 § 1 tylko częściowo, stąd srednia.")
N("art. 150 § 1", "Systemy i rozkłady czasu pracy oraz przyjęte okresy rozliczeniowe czasu pracy ustala się w układzie zbiorowym pracy lub w regulaminie pracy albo w obwieszczeniu", PD, OB,
  "ustalenie_systemow_rozkladow_i_okresow_rozliczeniowych_w_akcie", "stosunek_pracy", szcz=["art. 139 § 3", "art. 139 § 4"], p="srednia",
  u="Zastrzeżenie § 2-5 oraz art. 139 § 3 i 4.")
N("art. 150 § 2", "może stosować okres rozliczeniowy czasu pracy, o którym mowa w art. 135 § 2 i 3 – po uprzednim zawiadomieniu właściwego okręgowego inspektora pracy", PD, UP,
  "stosowanie_wydluzonego_okresu_rozliczeniowego_z_art_135", "brak_zakladowej_organizacji_zwiazkowej_lub_brak_zgody_organizacji zawiadomienie_inspektora_pracy")
N("art. 150 § 2", "po uprzednim zawiadomieniu właściwego okręgowego inspektora pracy", PD, OB, "zawiadomienie_inspektora_pracy_o_okresie_rozliczeniowym",
  "brak_zakladowej_organizacji_zwiazkowej_lub_brak_zgody_organizacji stosowanie_wydluzonego_okresu_rozliczeniowego_z_art_135", p="srednia")
N("art. 150 § 3 pkt 1", "w układzie zbiorowym pracy lub w porozumieniu z zakładowymi organizacjami związkowymi", PD, OB,
  "ustalenie_przedluzenia_okresu_rozliczeniowego_i_rozkladow_art_140_1", "zakladowa_organizacja_zwiazkowa_dziala", p="srednia")
N("art. 150 § 3 pkt 2", "w porozumieniu zawieranym z przedstawicielami pracowników, wyłonionymi w trybie przyjętym u danego pracodawcy", PD, OB,
  "ustalenie_przedluzenia_okresu_rozliczeniowego_i_rozkladow_art_140_1", "brak_zakladowej_organizacji_zwiazkowej", p="srednia")
N("art. 150 § 4", "Pracodawca przekazuje kopię porozumienia w sprawie przedłużenia okresu rozliczeniowego czasu pracy, o którym mowa w § 3, właściwemu okręgowemu inspektorowi pracy w terminie 5 dni roboczych od dnia zawarcia porozumienia.",
  PD, OB, "przekazanie_kopii_porozumienia_inspektorowi_pracy", "zawarte_porozumienie_o_przedluzeniu_okresu_rozliczeniowego")
N("art. 150 § 5", "Rozkłady czasu pracy, o których mowa w art. 140^1, mogą być także stosowane na wniosek pracownika złożony w postaci papierowej lub elektronicznej", PD, UP,
  "stosowanie_rozkladow_art_140_1_na_wniosek_pracownika", "wniosek_pracownika_o_rozklad_z_art_140_1")
N("art. 150 § 6", "Zastosowanie do pracownika systemów czasu pracy, o których mowa w art. 143 i 144, następuje na podstawie umowy o pracę.", PD, OB,
  "stosowanie_systemow_art_143_144_na_podstawie_umowy", "system_czasu_pracy_art_143_lub_144", p="srednia")

# --- godziny nadliczbowe ---
N("art. 151 § 1", "Praca wykonywana ponad obowiązujące pracownika normy czasu pracy, a także praca wykonywana ponad przedłużony dobowy wymiar czasu pracy, wynikający z obowiązującego pracownika systemu i rozkładu czasu pracy, stanowi pracę w godzinach nadliczbowych.",
  OG, DE, "kwalifikacja_pracy_jako_nadliczbowej", "praca_ponad_normy_lub_ponad_przedluzony_dobowy_wymiar")
N("art. 151 § 1", "Praca w godzinach nadliczbowych jest dopuszczalna w razie:", PD, UP, "polecenie_pracy_w_godzinach_nadliczbowych", f"{RAT}", p="srednia",
  u="Wstęp § 1; warunek z pkt 1. Pkt 2 w osobnej normie.")
N("art. 151 § 1 pkt 2", "szczególnych potrzeb pracodawcy", PD, UP, "polecenie_pracy_w_godzinach_nadliczbowych", "szczegolne_potrzeby_pracodawcy", wyj=["art. 151 § 2"])
N("art. 151 § 2", "Przepisu § 1 pkt 2 nie stosuje się do pracowników zatrudnionych na stanowiskach pracy, na których występują przekroczenia najwyższych dopuszczalnych stężeń lub natężeń czynników szkodliwych dla zdrowia.",
  PD, ZA, "polecenie_pracy_w_godzinach_nadliczbowych", "szczegolne_potrzeby_pracodawcy stanowisko_z_przekroczeniem_dopuszczalnych_stezen_czynnikow_szkodliwych", p="srednia")
N("art. 151 § 2^1", "Nie stanowi pracy w godzinach nadliczbowych czas odpracowania zwolnienia od pracy, udzielonego pracownikowi, na jego wniosek złożony w postaci papierowej lub elektronicznej, w celu załatwienia spraw osobistych.",
  OG, DE, "niekwalifikowanie_odpracowania_zwolnienia_jako_nadliczbowej", "odpracowanie_zwolnienia_udzielonego_na_wniosek_pracownika")
N("art. 151 § 2^1", "Odpracowanie zwolnienia od pracy nie może naruszać prawa pracownika do odpoczynku, o którym mowa w art. 132 i 133.", PD, ZA,
  "naruszenie_prawa_do_odpoczynku_przy_odpracowaniu", "odpracowanie_zwolnienia_udzielonego_na_wniosek_pracownika")
N("art. 151 § 3", "Liczba godzin nadliczbowych przepracowanych w związku z okolicznościami określonymi w § 1 pkt 2 nie może przekroczyć dla poszczególnego pracownika 150 godzin w roku kalendarzowym.",
  PD, ZA, "przekroczenie_150_godzin_nadliczbowych_w_roku", "szczegolne_potrzeby_pracodawcy", wyj=["art. 151 § 4"])
N("art. 151 § 4", "jest dopuszczalne ustalenie innej liczby godzin nadliczbowych w roku kalendarzowym niż określona w § 3", PD, UP,
  "ustalenie_innego_limitu_godzin_nadliczbowych", "ustalenie_w_ukladzie_regulaminie_lub_umowie_o_prace")
N("art. 151 § 5", "Strony ustalają w umowie o pracę dopuszczalną liczbę godzin pracy ponad określony w umowie wymiar czasu pracy pracownika zatrudnionego w niepełnym wymiarze czasu pracy", ST, OB,
  "ustalenie_w_umowie_limitu_godzin_ponad_wymiar_niepelnoetatowy", "pracownik_w_niepelnym_wymiarze_czasu_pracy")
N("art. 151^1 § 1", "Za pracę w godzinach nadliczbowych, oprócz normalnego wynagrodzenia, przysługuje dodatek w wysokości:", PR, UP, "dodatek_za_prace_w_godzinach_nadliczbowych",
  NADL, p="srednia", u="Stawki w pkt 1 i 2 jako osobne normy.")
N("art. 151^1 § 1 pkt 1", "100 % wynagrodzenia – za pracę w godzinach nadliczbowych przypadających:", PR, UP, "dodatek_100_procent_za_nadgodziny",
  f"{NADL} nadgodziny_w_nocy_niedziele_swieta_lub_dniu_wolnym_za_prace_w_niedziele_lub_swieto", p="srednia", u="Lit. a-c połączone w jeden warunek.")
N("art. 151^1 § 1 pkt 2", "50 % wynagrodzenia – za pracę w godzinach nadliczbowych przypadających w każdym innym dniu niż określony w pkt 1.", PR, UP,
  "dodatek_50_procent_za_nadgodziny", f"{NADL} brak_nadgodziny_w_nocy_niedziele_swieta_lub_dniu_wolnym_za_prace_w_niedziele_lub_swieto")
N("art. 151^1 § 2", "Dodatek w wysokości określonej w § 1 pkt 1 przysługuje także za każdą godzinę pracy nadliczbowej z tytułu przekroczenia przeciętnej tygodniowej normy czasu pracy w przyjętym okresie rozliczeniowym",
  PR, UP, "dodatek_100_procent_za_przekroczenie_sredniej_tygodniowej_normy", "przekroczenie_przecietnej_tygodniowej_normy_w_okresie_rozliczeniowym brak_wczesniejszego_dodatku_za_te_godziny",
  wyj=["art. 151^1 § 1 pkt 1"], u="Wyjątek („chyba że”): gdy przekroczenie wynikło z nadgodzin już objętych dodatkiem z § 1.")
N("art. 151^1 § 3", "Wynagrodzenie stanowiące podstawę obliczania dodatku, o którym mowa w § 1, obejmuje wynagrodzenie pracownika wynikające z jego osobistego zaszeregowania określonego stawką godzinową lub miesięczną",
  PD, OB, "obliczenie_dodatku_z_osobistego_zaszeregowania", "dodatek_za_prace_w_godzinach_nadliczbowych", p="srednia")
N("art. 151^1 § 3", "a jeżeli taki składnik wynagrodzenia nie został wyodrębniony przy określaniu warunków wynagradzania – 60 % wynagrodzenia", PD, OB,
  "obliczenie_dodatku_z_60_procent_wynagrodzenia", "dodatek_za_prace_w_godzinach_nadliczbowych brak_wyodrebnionego_skladnika_zaszeregowania", p="srednia")
N("art. 151^1 § 4", "wynagrodzenie wraz z dodatkiem, o którym mowa w § 1, może być zastąpione ryczałtem, którego wysokość powinna odpowiadać przewidywanemu wymiarowi pracy w godzinach nadliczbowych",
  PD, UP, "zastapienie_dodatku_za_nadgodziny_ryczaltem", "pracownik_wykonujacy_stale_prace_poza_zakladem")
N("art. 151^2 § 1", "pracodawca, na wniosek pracownika złożony w postaci papierowej lub elektronicznej, może udzielić mu w tym samym wymiarze czasu wolnego od pracy", PD, UP,
  "czas_wolny_w_zamian_za_nadgodziny_na_wniosek", "wniosek_pracownika_o_czas_wolny_za_nadgodziny")
N("art. 151^2 § 2", "Udzielenie czasu wolnego w zamian za czas przepracowany w godzinach nadliczbowych może nastąpić także bez wniosku pracownika.", PD, UP,
  "czas_wolny_w_zamian_za_nadgodziny_bez_wniosku", NADL)
N("art. 151^2 § 2", "pracodawca udziela czasu wolnego od pracy, najpóźniej do końca okresu rozliczeniowego, w wymiarze o połowę wyższym niż liczba przepracowanych godzin nadliczbowych", PD, OB,
  "udzielenie_czasu_wolnego_o_polowe_wiekszego_za_nadgodziny", "czas_wolny_za_nadgodziny_bez_wniosku_pracownika")
N("art. 151^2 § 3", "pracownikowi nie przysługuje dodatek za pracę w godzinach nadliczbowych", PR, ZA, "dodatek_za_prace_w_godzinach_nadliczbowych",
  "udzielony_czas_wolny_w_zamian_za_nadgodziny", p="srednia", u="Zakres czynności zbieżny z 151^1 § 1: zakaz zawęża uprawnienie.", wyj=["art. 151^1 § 1"])
N("art. 151^3", "przysługuje w zamian inny dzień wolny od pracy udzielony pracownikowi do końca okresu rozliczeniowego, w terminie z nim uzgodnionym", PR, UP,
  "inny_dzien_wolny_za_prace_w_dniu_wolnym_z_rozkladu", "praca_w_dniu_wolnym_z_rozkladu_pieciodniowego_z_przyczyn_art_151_1")
N("art. 151^4 § 1", "Pracownicy zarządzający w imieniu pracodawcy zakładem pracy i kierownicy wyodrębnionych komórek organizacyjnych wykonują, w razie konieczności, pracę poza normalnymi godzinami pracy bez prawa do wynagrodzenia oraz dodatku z tytułu pracy w godzinach nadliczbowych",
  "inny:kierownik_komorki_lub_zarzadzajacy", OB, "praca_poza_normalnymi_godzinami_bez_dodatku", "konieczna_praca_poza_normalnymi_godzinami", wyj=["art. 151^4 § 2"])
N("art. 151^4 § 2", "przysługuje prawo do wynagrodzenia oraz dodatku z tytułu pracy w godzinach nadliczbowych w wysokości określonej w art. 151^1 § 1", "inny:kierownik_komorki", UP,
  "wynagrodzenie_i_dodatek_za_nadgodziny_w_niedziele_i_swieta", "nadgodziny_w_niedziele_lub_swieto brak_innego_dnia_wolnego_w_zamian")
N("art. 151^5 § 1", "Pracodawca może zobowiązać pracownika do pozostawania poza normalnymi godzinami pracy w gotowości do wykonywania pracy wynikającej z umowy o pracę w zakładzie pracy lub w innym miejscu wyznaczonym przez pracodawcę",
  PD, UP, "zobowiazanie_pracownika_do_dyzuru", "stosunek_pracy")
N("art. 151^5 § 2", "Czasu dyżuru nie wlicza się do czasu pracy, jeżeli podczas dyżuru pracownik nie wykonywał pracy.", OG, DE, "niewliczenie_dyzuru_do_czasu_pracy",
  "dyzur brak_wykonywania_pracy_podczas_dyzuru")
N("art. 151^5 § 2", "Czas pełnienia dyżuru nie może naruszać prawa pracownika do odpoczynku, o którym mowa w art. 132 i 133.", PD, ZA, "naruszenie_prawa_do_odpoczynku_przez_dyzur", "dyzur")
N("art. 151^5 § 3", "pracownikowi przysługuje czas wolny od pracy w wymiarze odpowiadającym długości dyżuru", PR, UP, "czas_wolny_za_dyzur",
  "dyzur brak_dyzuru_w_domu", wyj=["art. 151^5 § 4"])
N("art. 151^5 § 3", "w razie braku możliwości udzielenia czasu wolnego – wynagrodzenie wynikające z jego osobistego zaszeregowania, określonego stawką godzinową lub miesięczną", PR, UP,
  "wynagrodzenie_za_dyzur", "dyzur brak_dyzuru_w_domu brak_mozliwosci_udzielenia_czasu_wolnego_za_dyzur", wyj=["art. 151^5 § 4"])
N("art. 151^5 § 4", "Przepisu § 2 zdanie drugie oraz § 3 nie stosuje się do pracowników zarządzających w imieniu pracodawcy zakładem pracy.", PD, UP,
  "pominiecie_ograniczen_dyzuru_wobec_zarzadzajacych", "pracownik_zarzadzajacy_zakladem", p="srednia")
N("art. 151^6 § 1", "pracownikowi przysługuje, oprócz normalnego wynagrodzenia, prawo do dodatku, o którym mowa w art. 151^1 § 1", PR, UP,
  "dodatek_za_nadgodziny_przy_ustaniu_stosunku_pracy", "ustanie_stosunku_pracy_przed_koncem_okresu_rozliczeniowego praca_ponad_normy_do_dnia_ustania")
N("art. 151^6 § 2", "Przepis § 1 stosuje się odpowiednio w razie nawiązania stosunku pracy w trakcie okresu rozliczeniowego.", PR, UP,
  "dodatek_za_nadgodziny_przy_nawiazaniu_stosunku_pracy", "nawiazanie_stosunku_pracy_w_trakcie_okresu_rozliczeniowego praca_ponad_normy", p="srednia")

# --- praca w nocy ---
N("art. 151^7 § 1", "Pora nocna obejmuje 8 godzin między godzinami 21^00 a 7^00.", OG, DE, "definicja_pory_nocnej", "stosunek_pracy")
N("art. 151^7 § 2", "jest pracującym w nocy", OG, DE, "kwalifikacja_pracownika_jako_pracujacego_w_nocy",
  "rozklad_obejmuje_3_godziny_pracy_w_nocy_na_dobe_lub_czwarta_czesc_czasu_pracy_w_nocy")
N("art. 151^7 § 3", "Czas pracy pracującego w nocy nie może przekraczać 8 godzin na dobę, jeżeli wykonuje prace szczególnie niebezpieczne albo związane z dużym wysiłkiem fizycznym lub umysłowym.",
  PD, ZA, "przekroczenie_8_godzin_pracy_w_nocy", "pracownik_pracujacy_w_nocy prace_szczegolnie_niebezpieczne_lub_duzy_wysilek",
  wyj=["art. 151^7 § 5 pkt 1", "art. 151^7 § 5 pkt 2"])
N("art. 151^7 § 4", "Wykaz prac, o których mowa w § 3, określa pracodawca w porozumieniu z zakładową organizacją związkową", PD, OB,
  "okreslenie_wykazu_prac_niebezpiecznych_w_nocy", "zakladowa_organizacja_zwiazkowa_dziala", p="srednia")
N("art. 151^7 § 5 pkt 1", "pracowników zarządzających w imieniu pracodawcy zakładem pracy", PD, UP, "przekroczenie_8_godzin_pracy_w_nocy", "pracownik_zarzadzajacy_zakladem", p="srednia")
N("art. 151^7 § 5 pkt 2", "przypadków konieczności prowadzenia akcji ratowniczej w celu ochrony życia lub zdrowia ludzkiego, ochrony mienia lub środowiska albo usunięcia awarii",
  PD, UP, "przekroczenie_8_godzin_pracy_w_nocy", RAT, p="srednia")
N("art. 151^7 § 6", "pracodawca informuje właściwego okręgowego inspektora pracy o zatrudnianiu pracowników pracujących w nocy", PD, OB,
  "informowanie_inspektora_pracy_o_pracujacych_w_nocy", "wniosek_pracownika_pracujacego_w_nocy_o_poinformowanie_inspektora")
N("art. 151^8 § 1", "Pracownikowi wykonującemu pracę w porze nocnej przysługuje dodatek do wynagrodzenia za każdą godzinę pracy w porze nocnej w wysokości 20 % stawki godzinowej wynikającej z minimalnego wynagrodzenia za pracę",
  PR, UP, "dodatek_za_prace_w_porze_nocnej", NOC)
N("art. 151^8 § 2", "dodatek, o którym mowa w § 1, może być zastąpiony ryczałtem, którego wysokość odpowiada przewidywanemu wymiarowi pracy w porze nocnej", PD, UP,
  "zastapienie_dodatku_nocnego_ryczaltem", f"{NOC} praca_stale_poza_zakladem")

# --- niedziele i święta ---
N("art. 151^9 § 1", "Dniami wolnymi od pracy są niedziele i święta określone w przepisach o dniach wolnych od pracy.", OG, DE, "definicja_dni_wolnych_od_pracy", "stosunek_pracy")
N("art. 151^9 § 2", "uważa się pracę wykonywaną między godziną 6^00 w tym dniu a godziną 6^00 w następnym dniu", OG, DE, "definicja_pracy_w_niedziele_i_swieto",
  "praca_w_niedziele_i_swieta_wg_art_151_10 brak_ustalonej_innej_godziny_u_pracodawcy")
N("art. 151^10", "Praca w niedziele i święta jest dozwolona:", PD, UP, "praca_w_niedziele_i_swieta", "akcja_ratownicza_lub_usuniecie_awarii", p="srednia",
  u="Katalog pkt 1-11 rozbity na normy z warunkiem; wstęp niesie modalność, pkt 1 warunek.")
N("art. 151^10 pkt 2", "w ruchu ciągłym", PD, UP, "praca_w_niedziele_i_swieta", "praca_w_ruchu_ciaglym")
N("art. 151^10 pkt 3", "przy pracy zmianowej", PD, UP, "praca_w_niedziele_i_swieta", "praca_zmianowa")
N("art. 151^10 pkt 4", "przy niezbędnych remontach", PD, UP, "praca_w_niedziele_i_swieta", "niezbedne_remonty")
N("art. 151^10 pkt 5", "w transporcie i w komunikacji", PD, UP, "praca_w_niedziele_i_swieta", "praca_w_transporcie_i_komunikacji")
N("art. 151^10 pkt 6", "w zakładowych strażach pożarnych i w zakładowych służbach ratowniczych", PD, UP, "praca_w_niedziele_i_swieta", "praca_w_zakladowej_strazy_lub_sluzbie_ratowniczej")
N("art. 151^10 pkt 7", "przy pilnowaniu mienia lub ochronie osób", PD, UP, "praca_w_niedziele_i_swieta", "pilnowanie_mienia_lub_ochrona_osob")
N("art. 151^10 pkt 8", "w rolnictwie i hodowli", PD, UP, "praca_w_niedziele_i_swieta", "praca_w_rolnictwie_i_hodowli")
N("art. 151^10 pkt 9", "przy wykonywaniu prac koniecznych ze względu na ich użyteczność społeczną i codzienne potrzeby ludności", PD, UP, "praca_w_niedziele_i_swieta",
  "prace_konieczne_ze_wzgledu_na_uzytecznosc_spoleczna", p="srednia", u="Wyliczenie lit. b-h pominięte jako przykłady („w szczególności”).")
N("art. 151^10 pkt 10", "w stosunku do pracowników zatrudnionych w systemie czasu pracy, w którym praca jest świadczona wyłącznie w piątki, soboty, niedziele i święta", PD, UP,
  "praca_w_niedziele_i_swieta", "system_pracy_weekendowej")
N("art. 151^10 pkt 11", "przy wykonywaniu prac:", PD, UP, "praca_w_niedziele_i_swieta", "uslugi_elektroniczne_odbierane_za_granica_w_dniu_pracy_odbiorcy", p="srednia",
  u="Lit. a i b połączone w jeden fakt.")
N("art. 151^11 § 1", "pracodawca jest obowiązany zapewnić inny dzień wolny od pracy", PD, OB, "inny_dzien_wolny_za_prace_w_niedziele_lub_swieto",
  "praca_w_niedziele_i_swieta_w_przypadkach_art_151_10_pkt_1_9_i_11")
N("art. 151^11 § 1 pkt 1", "w zamian za pracę w niedzielę – w okresie 6 dni kalendarzowych poprzedzających lub następujących po takiej niedzieli", PD, OB,
  "inny_dzien_wolny_w_6_dni_od_niedzieli", "praca_w_niedziele_w_przypadkach_art_151_10", p="srednia")
N("art. 151^11 § 1 pkt 2", "w zamian za pracę w święto – w ciągu okresu rozliczeniowego", PD, OB, "inny_dzien_wolny_w_okresie_rozliczeniowym_za_swieto",
  "praca_w_swieto_w_przypadkach_art_151_10", p="srednia")
N("art. 151^11 § 2", "pracownikowi przysługuje dzień wolny od pracy do końca okresu rozliczeniowego", PR, UP, "dzien_wolny_do_konca_okresu_za_prace_w_niedziele",
  "niemozliwosc_wykorzystania_dnia_wolnego_w_6_dni praca_w_niedziele")
N("art. 151^11 § 2", "a w razie braku możliwości udzielenia dnia wolnego od pracy w tym terminie – dodatek do wynagrodzenia w wysokości określonej w art. 151^1 § 1 pkt 1, za każdą godzinę pracy w niedzielę",
  PR, UP, "dodatek_100_procent_za_prace_w_niedziele", "niemozliwosc_udzielenia_dnia_wolnego_do_konca_okresu praca_w_niedziele", p="srednia")
N("art. 151^11 § 3", "pracownikowi przysługuje dodatek do wynagrodzenia w wysokości określonej w art. 151^1 § 1 pkt 1, za każdą godzinę pracy w święto", PR, UP,
  "dodatek_100_procent_za_prace_w_swieto", "niemozliwosc_wykorzystania_dnia_wolnego_w_okresie_rozliczeniowym praca_w_swieto")
N("art. 151^11 § 4", "Do pracy w święto przypadające w niedzielę stosuje się przepisy dotyczące pracy w niedzielę.", OG, DE, "stosowanie_przepisow_o_niedzieli_do_swieta_w_niedziele",
  "swieto_przypadajace_w_niedziele", p="srednia")
N("art. 151^12", "Pracownik pracujący w niedziele powinien korzystać co najmniej raz na 4 tygodnie z niedzieli wolnej od pracy.", PD, OB, "zapewnienie_niedzieli_wolnej_raz_na_4_tygodnie",
  "pracownik_pracujacy_w_niedziele brak_system_czasu_pracy_art_144", wyj=["art. 144"])
