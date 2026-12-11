"""Reczne typowanie norm: Kodeks pracy, dzial szosty "Czas pracy" (art. 128-151^18), tekst jednolity DU/2026/1245.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/kp_probka.json (Refs #41). Typowana od zera, bez wgladu w pierwsze typowanie (tools/typowanie_kp.py).

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kp_czas_pracy_druga.json"
KATALOG = "data/norms_druga"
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
N("art. 129 § 4 pkt 2", "w porozumieniu z pracownikiem ustali czas niezbędny do wykonania powierzonych zadań", PD, UP, "niesporzadzanie_rozkladu_czasu_pracy", "ustalenie_czasu_na_zadania_w_porozumieniu_z_pracownikiem", p="srednia", u="Wstep: pracodawca nie ma obowiazku sporzadzac rozkladu; przeslanka to zadaniowy sposob ustalenia czasu.")
N("art. 130 § 2", "obniża wymiar czasu pracy o 8 godzin", ST, DE, "obnizenie_wymiaru_czasu_pracy_o_swieto", "swieto_w_okresie_rozliczeniowym swieto_nie_w_niedziele")
N("art. 132 § 2 pkt 1", "pracowników zarządzających w imieniu pracodawcy zakładem pracy", PR, DE, "wylaczenie_odpoczynku_dobowego", "pracownik_zarzadzajacy_zakladem_pracy", u="Wstep: przepis o 11 h odpoczynku dobowego (par. 1) nie dotyczy.")
N("art. 133 § 4", "odpoczynek, o którym mowa w § 1 i 2, może przypadać w innym dniu niż niedziela", PD, UP, "wyznaczenie_odpoczynku_tygodniowego_w_innym_dniu_niz_niedziela", "dozwolona_praca_w_niedziele")
N("art. 134 § 1 pkt 3", "pracownik ma prawo do kolejnej przerwy w pracy trwającej co najmniej 15 minut", PR, UP, "kolejna_przerwa_w_pracy_15_minut", "dobowy_wymiar_czasu_pracy_dluzszy_niz_16_godzin")
N("art. 134 § 2", "wlicza się do czasu pracy", ST, DE, "wliczenie_przerw_do_czasu_pracy", "przerwa_z_art_134_par_1")
N("art. 136 § 1", "może być stosowany system równoważnego czasu pracy", PD, UP, "stosowanie_rownowaznego_czasu_pracy", "praca_przy_dozorze_urzadzen_lub_czesciowym_pogotowiu")
N("art. 138 § 1", "może być stosowany system czasu pracy, w którym jest dopuszczalne przedłużenie czasu pracy do 43 godzin przeciętnie na tydzień", PD, UP, "stosowanie_systemu_czasu_pracy_w_ruchu_ciaglym", "praca_nie_moze_byc_wstrzymana_ze_wzgledu_na_technologie")
N("art. 138 § 1", "pracownikowi przysługuje dodatek do wynagrodzenia", PR, UP, "dodatek_za_godziny_powyzej_8_na_dobe", "praca_w_przedluzonym_wymiarze_czasu_pracy_w_ruchu_ciaglym godzina_pracy_powyzej_8_na_dobe")
N("art. 139 § 2", "Systemu przerywanego czasu pracy nie stosuje się do pracownika objętego systemem czasu pracy", PD, ZA, "stosowanie_przerywanego_czasu_pracy_do_pracownika_w_innym_systemie", "pracownik_objety_systemem_art_135_138_143_144")
N("art. 139 § 4", "system przerywanego czasu pracy może być stosowany na podstawie umowy o pracę", PD, UP, "stosowanie_przerywanego_czasu_pracy_na_podstawie_umowy", "pracodawca_osoba_fizyczna_w_rolnictwie_i_hodowli brak_zakladowej_organizacji_zwiazkowej")
N("art. 139 § 4", "Pracownikowi przysługuje wynagrodzenie za czas przerwy", PR, UP, "wynagrodzenie_za_czas_przerwy", "przerywany_czas_pracy_na_podstawie_umowy wynagrodzenie_wynika_z_umowy_o_prace")
N("art. 140", "może być stosowany system zadaniowego czasu pracy", PD, UP, "stosowanie_zadaniowego_czasu_pracy", "uzasadnienie_rodzajem_pracy_organizacja_lub_miejscem_pracy")
N("art. 140", "Pracodawca, po porozumieniu z pracownikiem, ustala czas niezbędny do wykonania powierzonych zadań", PD, OB, "ustalenie_czasu_niezbednego_do_wykonania_zadan", "zadaniowy_czas_pracy porozumienie_z_pracownikiem")
N("art. 142^1 § 1 pkt 3", "o wykonywanie pracy w systemie czasu pracy, o którym mowa w art. 139, lub rozkładzie czasu pracy", PD, OB, "uwzglednienie_wniosku_rodzica_o_system_lub_rozklad_czasu_pracy", "wniosek_pracownika_rodzica wniosek_w_postaci_papierowej_lub_elektronicznej dziecko_z_orzeczeniem_lub_opinia_z_lit_a_lub_b", p="srednia", u="Wstep par. 1: pracodawca jest obowiazany uwzglednic wniosek; lit. a i b to przeslanki dotyczace dziecka.")
N("art. 145 § 2", "Wykaz prac, o których mowa w § 1, ustala pracodawca", PD, OB, "ustalenie_wykazu_prac_uciazliwych_lub_szkodliwych", "po_konsultacji_z_pracownikami_i_opinii_lekarza")
N("art. 146", "Praca zmianowa jest dopuszczalna bez względu na stosowany system czasu pracy", PD, UP, "stosowanie_pracy_zmianowej", "", p="srednia")
N("art. 148", "nie może przekraczać 8 godzin", PD, ZA, "przekroczenie_8_godzin_czasu_pracy", "system_art_135_138_143_144 pracownik_z_pkt_1_do_3", p="srednia", u="Tekst jednostki zlepiony z punktami 1-3; warunki z punktow.")
N("art. 148", "Pracownik zachowuje prawo do wynagrodzenia za czas nieprzepracowany", PR, UP, "zachowanie_wynagrodzenia_za_czas_nieprzepracowany", "zmniejszenie_wymiaru_czasu_pracy_do_8_godzin")
N("art. 148^1 § 6", "stosuje się odpowiednio art. 186^4", ST, DE, "stosowanie_odpowiednie_art_186_4", "pracownik_z_par_1_zwolnienie_z_powodu_sily_wyzszej")
N("art. 150 § 1", "Systemy i rozkłady czasu pracy oraz przyjęte okresy rozliczeniowe czasu pracy ustala się w układzie zbiorowym pracy lub w regulaminie pracy albo w obwieszczeniu", PD, OB, "ustalenie_systemow_rozkladow_i_okresow_rozliczeniowych", "", p="srednia", u="Strona bierna; adresat pracodawca. Kolejnosc zrodel (uklad, regulamin, obwieszczenie) wedlug braku ukladu lub obowiazku regulaminu.")
N("art. 150 § 2", "może stosować okres rozliczeniowy czasu pracy, o którym mowa w art. 135 § 2 i 3", PD, UP, "stosowanie_okresu_rozliczeniowego_z_art_135", "brak_zakladowej_organizacji_zwiazkowej_lub_brak_zgody_organizacji_na_zmiane_systemow", u="Dwa alternatywne warunki scalone w jeden identyfikator.")
N("art. 150 § 2", "po uprzednim zawiadomieniu właściwego okręgowego inspektora pracy", PD, OB, "zawiadomienie_okregowego_inspektora_pracy", "stosowanie_okresu_rozliczeniowego_z_art_135")
N("art. 150 § 3 pkt 2", "w porozumieniu zawieranym z przedstawicielami pracowników, wyłonionymi w trybie przyjętym u danego pracodawcy", PD, OB, "ustalenie_przedluzenia_okresu_rozliczeniowego_w_porozumieniu_z_przedstawicielami", "przedluzenie_okresu_rozliczeniowego_lub_rozklad_art_140_1 brak_zakladowych_organizacji_zwiazkowych", p="srednia")
N("art. 150 § 7", "stosuje się odpowiednio art. 104^3", ST, DE, "stosowanie_odpowiednie_art_104_3_do_obwieszczenia", "obwieszczenie_z_par_1")
N("art. 151 § 2^1", "Nie stanowi pracy w godzinach nadliczbowych czas odpracowania zwolnienia od pracy", ST, DE, "odpracowanie_zwolnienia_nie_jest_nadgodzinami", "zwolnienie_na_wniosek_pracownika_w_postaci_papierowej_lub_elektronicznej zwolnienie_dla_spraw_osobistych")
N("art. 151 § 2^1", "Odpracowanie zwolnienia od pracy nie może naruszać prawa pracownika do odpoczynku", PD, ZA, "naruszenie_odpoczynku_przy_odpracowaniu_zwolnienia", "odpracowanie_zwolnienia_od_pracy")
N("art. 151 § 5", "Strony ustalają w umowie o pracę dopuszczalną liczbę godzin pracy ponad określony w umowie wymiar czasu pracy", ST, OB, "ustalenie_w_umowie_dopuszczalnej_liczby_godzin_ponad_wymiar", "pracownik_w_niepelnym_wymiarze_czasu_pracy")
N("art. 151^1 § 1 pkt 1 lit. c", "w dniu wolnym od pracy udzielonym pracownikowi w zamian za pracę w niedzielę lub w święto", PR, UP, "dodatek_100_procent_za_nadgodziny", "praca_w_godzinach_nadliczbowych nadgodziny_w_dniu_wolnym_udzielonym_w_zamian_za_niedziele_lub_swieto", u="Wstep par. 1 i pkt 1: oprocz normalnego wynagrodzenia przysluguje dodatek 100 %.")
N("art. 151^1 § 1 pkt 2", "50 % wynagrodzenia – za pracę w godzinach nadliczbowych przypadających w każdym innym dniu", PR, UP, "dodatek_50_procent_za_nadgodziny", "praca_w_godzinach_nadliczbowych brak_przeslanki_dodatku_100_procent", u="Wstep par. 1: oprocz normalnego wynagrodzenia.")
N("art. 151^5 § 1", "Pracodawca może zobowiązać pracownika do pozostawania poza normalnymi godzinami pracy w gotowości do wykonywania pracy", PD, UP, "zobowiazanie_pracownika_do_dyzuru", "")
N("art. 151^5 § 2", "Czasu dyżuru nie wlicza się do czasu pracy", ST, DE, "niewliczanie_dyzuru_do_czasu_pracy", "dyzur brak_wykonywania_pracy_podczas_dyzuru")
N("art. 151^5 § 2", "Czas pełnienia dyżuru nie może naruszać prawa pracownika do odpoczynku", PD, ZA, "naruszenie_odpoczynku_przez_dyzur", "dyzur")
N("art. 151^5 § 3", "pracownikowi przysługuje czas wolny od pracy w wymiarze odpowiadającym długości dyżuru", PR, UP, "czas_wolny_za_dyzur", "dyzur brak_dyzuru_w_domu")
N("art. 151^5 § 3", "w razie braku możliwości udzielenia czasu wolnego – wynagrodzenie wynikające z jego osobistego zaszeregowania", PR, UP, "wynagrodzenie_za_dyzur", "dyzur brak_dyzuru_w_domu brak_mozliwosci_udzielenia_czasu_wolnego")
N("art. 151^5 § 4", "nie stosuje się do pracowników zarządzających w imieniu pracodawcy zakładem pracy", PR, DE, "wylaczenie_odpoczynku_i_czasu_wolnego_za_dyzur", "pracownik_zarzadzajacy_zakladem_pracy", u="Wylacza par. 2 zdanie drugie i par. 3.")
N("art. 151^6 § 2", "Przepis § 1 stosuje się odpowiednio w razie nawiązania stosunku pracy w trakcie okresu rozliczeniowego", ST, DE, "stosowanie_odpowiednie_dodatku_przy_nawiazaniu_stosunku_pracy", "nawiazanie_stosunku_pracy_w_trakcie_okresu_rozliczeniowego")
N("art. 151^10 pkt 4", "przy niezbędnych remontach", PD, UP, "praca_w_niedziele_i_swieta", "praca_przy_niezbednych_remontach")
N("art. 151^10 pkt 9 lit. c", "gastronomii", PD, UP, "praca_w_niedziele_i_swieta", "prace_konieczne_ze_wzgledu_na_uzytecznosc_spoleczna_i_potrzeby_ludnosci praca_w_gastronomii")
N("art. 151^10 pkt 9 lit. e", "jednostkach gospodarki komunalnej", PD, UP, "praca_w_niedziele_i_swieta", "prace_konieczne_ze_wzgledu_na_uzytecznosc_spoleczna_i_potrzeby_ludnosci praca_w_jednostkach_gospodarki_komunalnej")
N("art. 151^10 pkt 9 lit. g", "jednostkach organizacyjnych pomocy społecznej oraz jednostkach organizacyjnych wspierania rodziny i systemu pieczy zastępczej zapewniających całodobową opiekę", PD, UP, "praca_w_niedziele_i_swieta", "prace_konieczne_ze_wzgledu_na_uzytecznosc_spoleczna_i_potrzeby_ludnosci praca_w_jednostkach_pomocy_spolecznej_i_pieczy_zastepczej_z_calodobowa_opieka")
N("art. 151^10 pkt 11 lit. a", "polegających na świadczeniu usług z wykorzystaniem środków komunikacji elektronicznej", PD, UP, "praca_w_niedziele_i_swieta", "prace_swiadczenia_uslug_elektronicznych_odbieranych_poza_terytorium_rp dni_z_art_151_9_sa_dniami_pracy_u_odbiorcy_uslugi")
N("art. 151^11 § 1 pkt 2", "w zamian za pracę w święto – w ciągu okresu rozliczeniowego", PD, OB, "zapewnienie_dnia_wolnego_za_prace_w_swieto", "praca_w_swieto praca_w_przypadkach_art_151_10_pkt_1_9_i_11")
N("art. 151^11 § 2", "pracownikowi przysługuje dzień wolny od pracy do końca okresu rozliczeniowego", PR, UP, "dzien_wolny_do_konca_okresu_rozliczeniowego_za_niedziele", "praca_w_niedziele brak_mozliwosci_wykorzystania_dnia_wolnego_w_terminie_6_dni")
N("art. 151^11 § 2", "dodatek do wynagrodzenia w wysokości określonej w art. 151^1 § 1 pkt 1, za każdą godzinę pracy w niedzielę", PR, UP, "dodatek_za_godzine_pracy_w_niedziele", "praca_w_niedziele brak_mozliwosci_wykorzystania_dnia_wolnego_w_terminie_6_dni brak_mozliwosci_udzielenia_dnia_wolnego_do_konca_okresu_rozliczeniowego")
N("art. 151^12", "Pracownik pracujący w niedziele powinien korzystać co najmniej raz na 4 tygodnie z niedzieli wolnej od pracy", PR, UP, "niedziela_wolna_raz_na_4_tygodnie", "praca_w_niedziele brak_systemu_czasu_pracy_art_144", p="srednia", u="Wyjatek zdanie drugie wlaczony do warunkow.")
