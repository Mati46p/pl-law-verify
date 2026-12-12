"""Reczne typowanie norm: ustawa o podatku dochodowym od osob fizycznych, obowiazki platnikow (art. 41-42g), tekst jednolity DU/2026/592.
PIERWSZE typowanie (Refs #57), format jak tools/typowanie_prd.py i typowanie_ord.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
Konwencja: "jest obowiazany", "przekazuje", "sklada" = obowiazek; "nie jest obowiazany" / "nie stosuje sie" = definicja z `wyj` na norme
zasadnicza (wyjatek od obowiazku jako definicja, brak pary); organ "moze" = kompetencja; skutki prawne (wygasa, odpowiada) = definicja.
Wyliczenia (pkt, lit.) wystepujace tylko jako warunki wstepu sa zebrane w warunkach normy ze wstepu.
"""

PLIK = "pit_obowiazki_platnikow.json"
HTML = "samples/pit_tj_art41-42.html"
PREFIKS = "pit"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
PL, POD, ORG, OG = "platnik", "podatnik", "organ_podatkowy", "inny:ogol_adresatow"
MF, SN, EM, WN, PP, KJ, PEL, ZS, RA = ("inny:minister_finansow", "inny:spolka_nieruchomosciowa", "inny:emitent_obligacji", "inny:wnioskodawca",
                                      "inny:przedstawiciel_podatkowy", "inny:kierownik_jednostki", "inny:pelnomocnik", "inny:zarzadca_sukcesyjny",
                                      "inny:podmiot_prowadzacy_rachunki_papierow_wartosciowych")
ZAL = "wyplata_swiadczenia_z_art_13_pkt_2_i_4_9_lub_art_18_na_rzecz_podatnika_z_art_3_ust_1"
ZRY = "wyplata_naleznosci_podlegajacych_zryczaltowanemu_podatkowi"
POW = "wyplaty_na_rzecz_podmiotu_powiazanego_przekraczaja_2_mln_zl_w_roku_podatkowym"

# --- art. 41: pobor zaliczek i zryczaltowanego podatku ---
N("art. 41 § 1", "są obowiązane jako płatnicy pobierać, z zastrzeżeniem ust. 4, zaliczki na podatek dochodowy", PL, OB, "pobieranie_zaliczek_na_podatek_dochodowy", f"{ZAL} brak_zryczaltowanego_podatku_z_ust_4")
N("art. 41 § 1b", "Do poboru zaliczek, o których mowa w ust. 1, przepis art. 32 ust. 6 stosuje się odpowiednio", PL, DE, "stosowanie_art_32_ust_6_do_zaliczek_z_art_41_ust_1", "pobor_zaliczek_z_art_41_ust_1")
N("art. 41 § 2", "Płatnicy nie są obowiązani do poboru zaliczek od należności z tytułów, o których mowa w art. 13 pkt 2 i 8, jeżeli podatnik złoży oświadczenie, że wykonywane przez niego usługi wchodzą w zakres prowadzonej działalności gospodarczej", PL, DE,
  "brak_obowiazku_poboru_zaliczek_od_naleznosci_z_art_13_pkt_2_i_8", "naleznosc_z_art_13_pkt_2_lub_8 oswiadczenie_podatnika_o_uslugach_w_ramach_dzialalnosci_gospodarczej", wyj=["art. 41 § 1"])
N("art. 41 § 2a", "Płatnicy nie są obowiązani do poboru zryczałtowanego podatku dochodowego od należności, o których mowa w art. 29, pod warunkiem udokumentowania miejsca zamieszkania podatnika", PL, DE,
  "brak_obowiazku_poboru_zryczaltowanego_podatku_od_naleznosci_zagranicznego_zakladu", "naleznosc_z_art_29 udokumentowane_miejsce_zamieszkania_podatnika certyfikat_rezydencji oswiadczenie_na_pismie_o_zwiazku_z_dzialalnoscia_zakladu", wyj=["art. 41 § 4"])
N("art. 41 § 2b", "powinno zawierać dane identyfikacyjne podatnika prowadzącego działalność poprzez położony na terytorium Rzeczypospolitej Polskiej zagraniczny zakład", POD, OB,
  "zawarcie_w_oswiadczeniu_danych_identyfikacyjnych_podatnika", "oswiadczenie_z_art_41_ust_2a", p="srednia", u="Adresat zdania nieokreslony; oswiadczenie sklada podatnik.")
N("art. 41 § 4", "są obowiązani pobierać zryczałtowany podatek dochodowy od dokonywanych wypłat (świadczeń) lub stawianych do dyspozycji podatnika pieniędzy lub wartości pieniężnych", PL, OB,
  "pobieranie_zryczaltowanego_podatku_dochodowego", f"{ZRY} brak_wylaczen_z_ust_4d_5_10_12_21")
N("art. 41 § 4aa", "płatnik jest obowiązany do dochowania należytej staranności", PL, OB, "dochowanie_nalezytej_starannosci_przy_weryfikacji_warunkow_stawki_zwolnienia_lub_niepobrania",
  "weryfikacja_warunkow_obnizonej_stawki_zwolnienia_lub_niepobrania_podatku")
N("art. 41 § 4ab", "są obowiązane jako płatnicy pobierać zryczałtowany podatek dochodowy, o którym mowa w art. 30a ust. 1 pkt 4", PL, OB, "pobieranie_ryczaltu_od_wyplat_z_zyskow_opodatkowanych_ryczaltem_od_dochodow_spolek",
  "spolka_wyplacajaca_podzielone_zyski_z_okresu_ryczaltu_od_dochodow_spolek")
N("art. 41 § 4c", "jest obowiązana, jako płatnik, pobierać zryczałtowany podatek dochodowy, o którym mowa w art. 30a ust. 1 pkt 4, od dochodu określonego odpowiednio w art. 24 ust. 5 pkt 7–8", PL, OB,
  "pobieranie_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8", "spolka_nabywajaca_udzialy_w_drodze_wymiany_lub_przejmujaca_lub_nowo_zawiazana_lub_powstala_z_przeksztalcenia")
N("art. 41 § 4ca", "jest obowiązana jako płatnik pobierać zryczałtowany podatek dochodowy, o którym mowa w art. 30a ust. 1 pkt 13", PL, OB, "pobieranie_ryczaltu_przez_spolke_niebedaca_osoba_prawna", "spolka_niebedaca_osoba_prawna")
N("art. 41 § 4d", "pobierają, jako płatnicy, podmioty prowadzące rachunki papierów wartościowych dla podatników", RA, OB, "pobieranie_ryczaltu_od_dywidend_i_odsetek_zapisanych_na_rachunkach_papierow_wartosciowych",
  "dochod_uzyskany_w_polsce_zwiazany_z_papierami_zapisanymi_na_rachunku wyplata_za_posrednictwem_podmiotu_prowadzacego_rachunek", u="Zdanie pierwsze; rozszerzenie zdania drugiego pominiete.")
N("art. 41 § 4da", "są obowiązane do przekazania podmiotom prowadzącym te rachunki informacji o występowaniu pomiędzy nimi a podatnikiem powiązań", OG, OB,
  "przekazanie_informacji_o_powiazaniach_i_przekroczeniu_kwoty_co_najmniej_7_dni_przed_wyplata", "wyplata_za_posrednictwem_rachunkow_papierow_wartosciowych_lub_zbiorczych", p="srednia", u="Adresat: podmioty dokonujace wyplat.")
N("art. 41 § 4da", "są obowiązane do jej aktualizacji przed dokonaniem wypłaty w przypadku wystąpienia zmiany okoliczności objętych tą informacją", OG, OB,
  "aktualizacja_informacji_o_powiazaniach_przed_wyplata", "przekazana_informacja_o_powiazaniach zmiana_okolicznosci_objetych_informacja", p="srednia")
N("art. 41 § 4e", "obowiązane są jako płatnicy pobierać zryczałtowany podatek dochodowy, o którym mowa w art. 30a ust. 1 pkt 4", PL, OB, "pobieranie_ryczaltu_przez_spolki_z_art_5a_pkt_28_lit_c", "spolka_z_art_5a_pkt_28_lit_c")
N("art. 41 § 4f", "jest obowiązana wpłacić na rachunek właściwego urzędu skarbowego, jako płatnik, zaliczkę na podatek od dochodu z tego tytułu w wysokości 19 %, w terminie do 20. dnia miesiąca następującego po miesiącu, w którym powstał dochód", SN, OB,
  "wplata_zaliczki_19_proc_od_zbycia_udzialow_w_spolce_nieruchomosciowej", "zbycie_udzialow_lub_praw_w_spolce_nieruchomosciowej zbywca_zagraniczny przedmiot_zbycia_co_najmniej_5_proc")
N("art. 41 § 4g", "jest obowiązana wpłacić zaliczkę na podatek w terminie do 20. dnia miesiąca następującego po miesiącu", SN, OB,
  "wplata_zaliczki_od_kolejnych_zbyc_w_ciagu_12_miesiecy", "kilka_transakcji_zbycia_przez_jeden_podmiot_w_12_miesiacach suma_zbytych_praw_przekroczyla_prog_5_proc", u="Zdanie drugie; zdanie pierwsze rozszerza ust. 4f.")
N("art. 41 § 4h", "zaliczkę na podatek, o której mowa w ust. 4f, ustala się w wysokości 19 % wartości rynkowej zbywanych udziałów", SN, DE, "zaliczka_19_proc_wartosci_rynkowej_przy_braku_informacji_o_kwocie_transakcji",
  "brak_informacji_o_kwocie_transakcji_zbycia")
N("art. 41 § 4i", "jest obowiązany przed terminem, o którym mowa w ust. 4f i ust. 4g zdaniu drugim, przekazać płatnikowi kwotę zaliczki na podatek", POD, OB, "przekazanie_platnikowi_kwoty_zaliczki_przed_terminem_wplaty", "zaliczka_z_art_41_ust_4f_lub_4g")
N("art. 41 § 4i", "płatnik jest obowiązany przesłać podatnikowi informację o wpłaconej zaliczce na podatek sporządzoną według ustalonego wzoru", PL, OB, "przeslanie_podatnikowi_informacji_o_wplaconej_zaliczce", "termin_wplaty_zaliczki_na_rachunek_urzedu_skarbowego")
N("art. 41 § 5", "płatnicy, o których mowa w ust. 4, pobierają zryczałtowany podatek dochodowy w terminie 14 dni od dnia uprawomocnienia się postanowienia sądu rejestrowego", PL, OB,
  "pobranie_ryczaltu_w_14_dni_od_podwyzszenia_kapitalu", "dochod_przeznaczony_na_podwyzszenie_kapitalu_zakladowego_lub_funduszu_udzialowego", p="srednia", u="Terminy alternatywne (rejestracja albo uchwala) w jednej czynnosci.")
N("art. 41 § 7", "podatnik jest obowiązany wpłacić płatnikowi kwotę zaliczki lub należnego zryczałtowanego podatku przed udostępnieniem wygranej (nagrody) lub świadczenia", POD, OB,
  "wplata_platnikowi_zaliczki_lub_ryczaltu_przed_udostepnieniem_swiadczenia_niepienieznego", "przedmiot_wygranej_nagrody_lub_swiadczenia_z_art_30_art_13_lub_art_18_nie_sa_pieniedzmi")
N("art. 41 § 7a", "przy obliczaniu zryczałtowanego podatku za poszczególne miesiące przyjmuje się ich wartość przypadającą na jeden miesiąc", PL, DE, "przyjecie_wartosci_miesiecznej_swiadczenia_za_okres_dluzszy_niz_miesiac",
  "swiadczenie_lub_mienie_z_art_20_ust_1g_niepieniezne swiadczenie_za_okres_dluzszy_niz_miesiac")
N("art. 41 § 7b", "podatnik jest obowiązany wpłacić płatnikowi kwotę należnego zryczałtowanego podatku w terminie do 10. dnia miesiąca następującego po miesiącu", POD, OB,
  "wplata_platnikowi_ryczaltu_do_10_dnia_miesiaca", "swiadczenie_lub_mienie_z_art_20_ust_1g_niepieniezne")
N("art. 41 § 7b", "Wpłatę tę uznaje się za podatek pobrany przez płatnika", OG, DE, "uznanie_wplaty_podatnika_za_podatek_pobrany_przez_platnika", "wplata_ryczaltu_przez_podatnika_z_art_41_ust_7b")
N("art. 41 § 8", "jest obowiązany wpłacić płatnikowi kwotę należnego zryczałtowanego podatku dochodowego przed terminem określonym w art. 42 ust. 1", POD, OB,
  "wplata_platnikowi_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8_i_art_30a_ust_1_pkt_13", "dochod_z_art_24_ust_5_pkt_7_8_lub_art_30a_ust_1_pkt_13")
N("art. 41 § 9", "płatnik pobiera zryczałtowany podatek dochodowy na zasadach określonych w art. 29 bez względu na to, czy podatnik ma miejsce zamieszkania na terytorium Rzeczypospolitej Polskiej", PL, OB,
  "pobranie_ryczaltu_na_zasadach_art_29_niezaleznie_od_miejsca_zamieszkania", f"{ZRY} uzyskany_certyfikat_rezydencji")
N("art. 41 § 9a", "płatnik przy poborze podatku uwzględnia ten certyfikat przez okres kolejnych dwunastu miesięcy od dnia jego wydania", PL, OB,
  "uwzglednienie_certyfikatu_rezydencji_bez_okresu_waznosci_przez_12_miesiecy", "certyfikat_rezydencji_bez_okresu_waznosci")
N("art. 41 § 9b", "podatnik jest obowiązany do niezwłocznego udokumentowania miejsca zamieszkania dla celów podatkowych nowym certyfikatem rezydencji", POD, OB,
  "udokumentowanie_zmiany_miejsca_zamieszkania_nowym_certyfikatem", "zmiana_miejsca_zamieszkania_w_ciagu_12_miesiecy_od_wydania_certyfikatu")
N("art. 41 § 9c", "odpowiedzialność za niepobranie podatku przez płatnika lub pobranie podatku w wysokości niższej od należnej ponosi podatnik", POD, DE,
  "odpowiedzialnosc_podatnika_za_niepobranie_lub_zanizenie_podatku", "niedopelnienie_obowiazku_z_art_41_ust_9b")
N("art. 41 § 9d", "przepisy ust. 9a i 9c nie mają zastosowania od dnia, w którym płatnik uzyskał ten dokument", PL, DE,
  "wylaczenie_art_41_ust_9a_i_9c_po_uzyskaniu_dokumentu_o_zmianie_miejsca_zamieszkania", "dokument_platnika_wskazuje_zmiane_miejsca_zamieszkania_w_12_miesiacach niedopelnienie_obowiazku_z_art_41_ust_9b", wyj=["art. 41 § 9a", "art. 41 § 9c"])
N("art. 41 § 9e", "Miejsce zamieszkania podatnika dla celów podatkowych może zostać potwierdzone kopią certyfikatu rezydencji", POD, UP, "potwierdzenie_miejsca_zamieszkania_kopia_certyfikatu",
  "informacje_z_kopii_nie_budza_uzasadnionych_watpliwosci")
N("art. 41 § 10", "Podatek pobiera się w dniu przekazania należności z danego tytułu do dyspozycji posiadacza rachunku zbiorczego", OG, OB, "pobranie_podatku_w_dniu_przekazania_naleznosci_posiadaczowi_rachunku_zbiorczego",
  "papiery_wartosciowe_na_rachunkach_zbiorczych", p="srednia", u="Adresat: podmiot prowadzacy rachunek zbiorczy (platnik wg zdania pierwszego).")
N("art. 41 § 11", "Płatnicy przy obliczaniu zaliczki nie stosują kosztów uzyskania przychodów określonych w art. 22 ust. 9 pkt 1–3, jeżeli podatnik złoży płatnikowi sporządzony na piśmie wniosek o rezygnację z ich stosowania", PL, OB,
  "niestosowanie_kosztow_uzyskania_z_art_22_ust_9_pkt_1_3", "pisemny_wniosek_podatnika_o_rezygnacje_z_kosztow")
N("art. 41 § 12", "płatnik jest obowiązany pobierać zryczałtowany podatek dochodowy, stosując stawki podatku określone w art. 29 ust. 1 pkt 1 i art. 30a ust. 1 od nadwyżki ponad kwotę 2 000 000 zł", PL, OB,
  "pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji", f"{POW} brak_opinii_o_stosowaniu_preferencji")
N("art. 41 § 12a", "rozumie się podmioty powiązane w rozumieniu art. 23m ust. 1 pkt 4", OG, DE, "podmioty_powiazane_wg_art_23m_ust_1_pkt_4", "podmiot_powiazany_z_art_41_ust_12")
N("art. 41 § 12b", "Przepisu ust. 12 nie stosuje się w zakresie określonym w opinii o stosowaniu preferencji", PL, DE, "wylaczenie_art_41_ust_12_w_zakresie_opinii_o_stosowaniu_preferencji", "opinia_o_stosowaniu_preferencji_z_art_41d", wyj=["art. 41 § 12"])
N("art. 41 § 12c", "przepis ust. 12 stosuje się odpowiednio", PL, DE, "stosowanie_art_41_ust_12_do_naleznosci_niezakwalifikowanych_bez_przyczyn_ekonomicznych",
  "wyplata_naleznosci_niezakwalifikowanej_bez_uzasadnionych_przyczyn_ekonomicznych_do_art_29_lub_30a")
N("art. 41 § 12d", "ustalenia przekroczenia kwoty oraz występowania powiązań, o których mowa w ust. 12, dokonuje podmiot prowadzący rachunki papierów wartościowych albo rachunki zbiorcze", RA, OB,
  "ustalenie_przekroczenia_kwoty_i_powiazan_z_ust_12", "przypadek_z_ust_4d_lub_10")
N("art. 41 § 13", "wypłacone należności przelicza się na złote według kursu średniego waluty obcej ogłaszanego przez Narodowy Bank Polski z ostatniego dnia roboczego poprzedzającego dzień wypłaty", PL, DE,
  "przeliczenie_naleznosci_w_walucie_obcej_wg_kursu_nbp_z_dnia_poprzedzajacego_wyplate", "wyplata_w_walucie_obcej")
N("art. 41 § 14", "domniemywa się, że przekroczyła ona kwotę, o której mowa w ust. 12", PL, DE, "domniemanie_przekroczenia_kwoty_2_mln_zl", "niemozliwosc_ustalenia_lacznej_kwoty_wyplat")
N("art. 41 § 15", "Przepisu ust. 12 nie stosuje się, jeżeli płatnik złożył oświadczenie, że:", PL, DE, "wylaczenie_art_41_ust_12_po_zlozeniu_oswiadczenia_platnika",
  "platnik_posiada_dokumenty_dla_zastosowania_stawki_zwolnienia_lub_niepobrania po_weryfikacji_brak_wiedzy_o_okolicznosciach_wykluczajacych_preferencje zlozone_oswiadczenie_platnika_z_art_41_ust_15",
  wyj=["art. 41 § 12"], u="Pkt 1 i 2 zebrane jako warunki.")
N("art. 41 § 16", "składa kierownik jednostki w rozumieniu art. 3 ust. 1 pkt 6 ustawy o rachunkowości", KJ, OB, "zlozenie_oswiadczenia_z_ust_15_przez_kierownika_jednostki", "oswiadczenie_z_art_41_ust_15")
N("art. 41 § 16", "nie jest dopuszczalne złożenie tego oświadczenia przez pełnomocnika", PEL, ZA, "zlozenie_oswiadczenia_z_ust_15_przez_pelnomocnika", "oswiadczenie_z_art_41_ust_15")
N("art. 41 § 17", "płatnik jest obowiązany złożyć do organu podatkowego wskazanego w art. 44f ust. 15, niepóźniej niż ostatniego dnia drugiego miesiąca następującego po miesiącu, w którym doszło do przekroczenia kwoty", PL, OB,
  "zlozenie_oswiadczenia_z_ust_15_w_terminie_do_konca_drugiego_miesiaca", "przekroczenie_kwoty_2_mln_zl_z_ust_12 chec_skorzystania_z_wylaczenia_ust_12")
N("art. 41 § 20", "płatnik może nie stosować przepisu ust. 12 do ostatniego dnia roku podatkowego, w którym złożył to oświadczenie", PL, UP,
  "pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji", f"{POW} zlozone_oswiadczenie_z_ust_15 dalsze_wyplaty_na_rzecz_tego_samego_podatnika_w_roku_podatkowym", wyj=["art. 41 § 12"],
  u="Uprawnienie tej samej czynnosci co obowiazek z ust. 12: pozorna_wyjatek.")
N("art. 41 § 21", "płatnik, w terminie do ostatniego dnia miesiąca następującego po zakończeniu roku podatkowego, o którym mowa w tym przepisie, składa oświadczenie do organu podatkowego", PL, OB,
  "zlozenie_oswiadczenia_o_dalszych_wyplatach_do_konca_miesiaca_po_roku_podatkowym", "skorzystanie_z_ust_20 posiadanie_dokumentow_w_momencie_dalszych_wyplat po_weryfikacji_brak_wiedzy_o_okolicznosciach_wykluczajacych_preferencje")
N("art. 41 § 22", "płatnik, w terminie, o którym mowa w tym przepisie, wpłaca podatek, który byłby należny przy zastosowaniu ust. 12, wraz z odsetkami za zwłokę", PL, OB,
  "wplata_podatku_z_ust_12_wraz_z_odsetkami_za_zwloke", "niemozliwosc_zlozenia_oswiadczenia_z_ust_21_z_powodu_niespelnienia_warunkow")
N("art. 41 § 23", "stosuje się odpowiednio przepis ust. 16", PL, DE, "stosowanie_art_41_ust_16_do_oswiadczenia_z_ust_21", "oswiadczenie_z_art_41_ust_21")
N("art. 41 § 24", "Płatnicy nie są obowiązani do poboru podatku od odsetek lub dyskonta, w tym w przypadku, o którym mowa w ust. 12, od:", PL, DE,
  "brak_obowiazku_poboru_podatku_od_odsetek_lub_dyskonta_od_listow_zastawnych_i_obligacji", "odsetki_lub_dyskonto_od_listow_zastawnych_lub_obligacji_spelniajacych_warunki_pkt_2", wyj=["art. 41 § 4", "art. 41 § 12"],
  p="srednia", u="Pkt 1 (listy zastawne) i pkt 2 (obligacje, lit. a-b) zebrane w jednym warunku.")
N("art. 41 § 24a", "Niepobranie podatku w przypadku, o którym mowa w ust. 24 pkt 2, następuje pod warunkiem złożenia przez emitenta do organu podatkowego", EM, OB,
  "zlozenie_oswiadczenia_o_nalezytej_starannosci_w_poinformowaniu_podmiotow_powiazanych", "niepobranie_podatku_od_obligacji_z_ust_24_pkt_2", p="srednia", u="Warunek niepobrania typowany jako obowiazek emitenta.")
N("art. 41 § 24a", "Zdania pierwszego nie stosuje się do Skarbu Państwa będącego emitentem obligacji", EM, DE, "wylaczenie_obowiazku_oswiadczenia_dla_skarbu_panstwa_jako_emitenta", "emitentem_obligacji_jest_skarb_panstwa", wyj=["art. 41 § 24a#1"])
N("art. 41 § 24b", "składa się jednokrotnie w stosunku do danej emisji obligacji, niepóźniej niż do dnia wypłaty odsetek lub dyskonta od tych obligacji", EM, OB,
  "zlozenie_oswiadczenia_z_ust_24a_jednokrotnie_do_dnia_wyplaty", "emisja_obligacji_z_ust_24_pkt_2")
N("art. 41 § 24c", "emitent jest obowiązany potwierdzić złożenie oświadczenia, o którym mowa w ust. 24a", EM, OB, "potwierdzenie_zlozenia_oswiadczenia_z_ust_24a", "zadanie_platnika_z_ust_4d_lub_10")
N("art. 41 § 27", "składa się w postaci elektronicznej odpowiadającej strukturze logicznej dostępnej w Biuletynie Informacji Publicznej", OG, OB, "skladanie_oswiadczen_z_ust_15_21_24a_w_postaci_elektronicznej", "oswiadczenie_z_art_41_ust_15_21_lub_24a")
N("art. 41 § 28", "określi, w drodze rozporządzenia, sposób przesyłania oświadczeń", MF, OB, "okreslenie_rozporzadzeniem_sposobu_przesylania_oswiadczen_elektronicznie", "oswiadczenia_z_art_41_ust_15_21_24a")
N("art. 41 § 29", "może określić, w drodze rozporządzenia, grupy podatników, grupy płatników lub czynności, w przypadku których zostanie wyłączone lub ograniczone stosowanie ust. 12", MF, KO,
  "wylaczenie_lub_ograniczenie_rozporzadzeniem_stosowania_art_41_ust_12", "spelnione_warunki_do_niepobrania_podatku_stawki_lub_zwolnienia")
N("art. 41a", "na wniosek podatnika obliczają i pobierają w ciągu roku zaliczki na podatek dochodowy, stosując zamiast najniższej stawki określonej w skali, o której mowa w art. 27 ust. 1, wyższą stawkę podatkową", PL, OB,
  "pobieranie_zaliczek_wedlug_wyzszej_stawki_ze_skali_na_wniosek_podatnika", "wniosek_podatnika_o_wyzsza_stawke_zaliczki platnik_z_art_32_35_lub_art_41_ust_1")
N("art. 41b", "przy ustalaniu wysokości podatku (zaliczek) płatnicy, o których mowa w art. 32, 33, 35 i 41, odejmują od dochodu kwotę dokonanych zwrotów, łącznie z pobranym podatkiem (zaliczką)", PL, OB,
  "odjecie_od_dochodu_kwoty_zwrotow_nienaleznych_swiadczen", "zwrot_nienaleznie_pobranych_swiadczen_ktore_zwiekszyly_dochod")

# --- art. 41c: przedstawiciel podatkowy spolki nieruchomosciowej ---
N("art. 41c § 1", "jest obowiązana ustanowić przedstawiciela podatkowego", SN, OB, "ustanowienie_przedstawiciela_podatkowego", "spolka_nieruchomosciowa_bez_siedziby_i_zarzadu_w_polsce")
N("art. 41c § 2", "Przedstawicielem podatkowym może być osoba fizyczna, osoba prawna lub jednostka organizacyjna niemająca osobowości prawnej, jeżeli spełnia łącznie następujące warunki:", OG, DE,
  "mozliwosc_bycia_przedstawicielem_podatkowym", "siedziba_zarzad_lub_miejsce_zamieszkania_w_polsce brak_zaleglosci_ponad_3_proc_przez_24_miesiace brak_prawomocnego_skazania_za_przestepstwo_skarbowe_przez_24_miesiace uprawnienie_do_doradztwa_podatkowego_lub_prowadzenia_ksiag",
  u="Pkt 1-4 zebrane jako warunki laczne.")
N("art. 41c § 3", "Przedstawiciela podatkowego ustanawia się w drodze umowy zawartej w formie pisemnej", SN, OB, "ustanowienie_przedstawiciela_umowa_w_formie_pisemnej", "ustanowienie_przedstawiciela_podatkowego", p="srednia")
N("art. 41c § 4", "Przedstawiciel podatkowy wykonuje w imieniu i na rzecz spółki nieruchomościowej, dla której został ustanowiony, obowiązki płatnika, o których mowa w art. 41 ust. 4f", PP, OB,
  "wykonywanie_obowiazkow_platnika_z_art_41_ust_4f_w_imieniu_spolki", "ustanowienie_przedstawiciela_podatkowego")
N("art. 41c § 5", "odpowiada solidarnie ze spółką nieruchomościową za zobowiązanie podatkowe", PP, DE, "solidarna_odpowiedzialnosc_przedstawiciela_za_zobowiazanie_rozliczane_w_imieniu_spolki", "zobowiazanie_rozliczane_przez_przedstawiciela_w_imieniu_spolki")
N("art. 41c § 6", "Przepisów ust. 1–5 nie stosuje się do spółek nieruchomościowych podlegających w państwie członkowskim Unii Europejskiej lub w innym państwie należącym do Europejskiego Obszaru Gospodarczego opodatkowaniu podatkiem dochodowym od całości swoich dochodów", SN, DE,
  "wylaczenie_obowiazku_przedstawiciela_dla_spolek_opodatkowanych_w_ue_lub_ewg", "opodatkowanie_od_calosci_dochodow_w_panstwie_ue_lub_ewg", wyj=["art. 41c § 1"])
N("art. 41c § 7", "spółka nieruchomościowa podlega karze pieniężnej", SN, DE, "podleganie_karze_pieniezne_za_nieustanowienie_przedstawiciela", "niedopelnienie_obowiazku_z_art_41c_ust_1")
N("art. 41c § 7", "Karę pieniężną nakłada naczelnik urzędu skarbowego właściwy dla podatnika, w drodze decyzji, w wysokości do 1 000 000 zł", ORG, KO, "nalozenie_decyzja_kary_pienieznej_do_1_mln_zl", "niedopelnienie_obowiazku_z_art_41c_ust_1")
N("art. 41c § 9", "od decyzji w sprawie nałożenia kary pieniężnej przysługuje odwołanie do dyrektora izby administracji skarbowej", SN, UP, "odwolanie_od_decyzji_o_nalozeniu_kary_do_dyrektora_izby", "decyzja_o_nalozeniu_kary_pieniezne_z_art_41c_ust_7")

# --- art. 41d: opinia o stosowaniu preferencji ---
N("art. 41d § 1", "wydaje opinię o stosowaniu przez płatnika stawki podatku wynikającej z właściwej umowy o unikaniu podwójnego opodatkowania albo niepobraniu podatku zgodnie z taką umową", ORG, OB,
  "wydanie_opinii_o_stosowaniu_preferencji", "wniosek_podatnika_platnika_lub_podmiotu_wyplacajacego wykazanie_spelnienia_warunkow_zastosowania_umowy brak_przeslanki_odmowy_z_ust_3")
N("art. 41d § 2", "Wniosek o wydanie opinii o stosowaniu preferencji składa się w postaci elektronicznej", WN, OB, "zlozenie_wniosku_o_opinie_w_postaci_elektronicznej", "wniosek_o_wydanie_opinii_o_stosowaniu_preferencji")
N("art. 41d § 3 pkt 1", "niespełnienia przez podatnika warunków zastosowania umowy o unikaniu podwójnego opodatkowania", ORG, DE, "odmowa_wydania_opinii_przy_niespelnieniu_warunkow_umowy",
  "niespelnienie_przez_podatnika_warunkow_zastosowania_umowy", wyj=["art. 41d § 1"])
N("art. 41d § 3 pkt 2", "istnienia uzasadnionych wątpliwości co do zgodności ze stanem rzeczywistym dołączonej do wniosku dokumentacji lub oświadczenia podatnika", ORG, DE, "odmowa_wydania_opinii_przy_watpliwosciach_co_do_dokumentacji",
  "uzasadnione_watpliwosci_co_do_zgodnosci_dokumentacji_lub_oswiadczenia_o_rzeczywistym_wlascicielu", wyj=["art. 41d § 1"])
N("art. 41d § 3 pkt 3", "istnienia uzasadnionego przypuszczenia wydania decyzji z zastosowaniem art. 119a Ordynacji podatkowej lub środków ograniczających umowne korzyści", ORG, DE, "odmowa_wydania_opinii_przy_przypuszczeniu_unikania_opodatkowania",
  "uzasadnione_przypuszczenie_wydania_decyzji_z_art_119a_op_lub_srodkow_ograniczajacych_korzysci", wyj=["art. 41d § 1"])
N("art. 41d § 3 pkt 4", "istnienia uzasadnionego przypuszczenia, że podatnik, o którym mowa w art. 3 ust. 2a, nie prowadzi rzeczywistej działalności gospodarczej w kraju siedziby tego podatnika dla celów podatkowych", ORG, DE,
  "odmowa_wydania_opinii_przy_braku_rzeczywistej_dzialalnosci_w_kraju_siedziby", "uzasadnione_przypuszczenie_braku_rzeczywistej_dzialalnosci_podatnika_z_art_3_ust_2a", wyj=["art. 41d § 1"])
N("art. 41d § 4", "przysługuje prawo wniesienia skargi do sądu administracyjnego", WN, UP, "wniesienie_skargi_na_odmowe_wydania_opinii", "odmowa_wydania_opinii_o_stosowaniu_preferencji")
N("art. 41d § 4", "O prawie tym organ podatkowy informuje wnioskodawcę w pouczeniu do odmowy wydania opinii o stosowaniu preferencji", ORG, OB, "pouczenie_wnioskodawcy_o_prawie_do_skargi", "odmowa_wydania_opinii_o_stosowaniu_preferencji")
N("art. 41d § 5", "Opinię o stosowaniu preferencji wydaje się bez zbędnej zwłoki, niepóźniej niż w terminie 6 miesięcy od dnia wpływu wniosku do organu podatkowego", ORG, OB, "wydanie_opinii_w_terminie_6_miesiecy_od_wplywu_wniosku", "wplyw_wniosku_o_wydanie_opinii")
N("art. 41d § 6", "Wniosek o wydanie opinii o stosowaniu preferencji podlega opłacie w wysokości 2000 zł wpłacanej na rachunek organu podatkowego, w terminie 7 dni od dnia złożenia wniosku", WN, OB,
  "wniesienie_oplaty_2000_zl_w_terminie_7_dni", "zlozenie_wniosku_o_opinie", u="Skutek: pozostawienie wniosku bez rozpatrzenia (w tym samym zdaniu).")
N("art. 41d § 6", "pod rygorem pozostawienia wniosku bez rozpatrzenia", ORG, DE, "pozostawienie_wniosku_bez_rozpatrzenia_przy_braku_oplaty", "brak_wniesienia_oplaty_w_terminie_7_dni", p="srednia")
N("art. 41d § 7", "wnioskodawca, w terminie 14 dni od dnia, w którym dowiedział się lub przy zachowaniu należytej staranności powinien się dowiedzieć, że doszło do tej zmiany, informuje o tym organ podatkowy", WN, OB,
  "poinformowanie_organu_o_istotnej_zmianie_okolicznosci_w_14_dni", "istotna_zmiana_okolicznosci_majaca_wplyw_na_spelnienie_warunkow_umowy")
N("art. 41d § 8 pkt 1", "z upływem 36 miesięcy od dnia jej wydania", ORG, DE, "wygasniecie_opinii_po_36_miesiacach", "uplyw_36_miesiecy_od_wydania_opinii")
N("art. 41d § 8 pkt 2", "ostatniego dnia miesiąca następującego po miesiącu, w którym upłynął termin, o którym mowa w ust. 7", ORG, DE, "wygasniecie_opinii_po_poinformowaniu_o_zmianie_okolicznosci",
  "uplyw_terminu_z_ust_7 wnioskodawca_poinformowal_organ_o_istotnej_zmianie")
N("art. 41d § 8 pkt 3", "z dniem, w którym podatnik, którego dotyczy ta opinia, przestał spełniać warunki zastosowania umowy o unikaniu podwójnego opodatkowania", ORG, DE, "wygasniecie_opinii_z_dniem_ustania_spelniania_warunkow_umowy",
  "podatnik_przestal_spelniac_warunki_umowy wnioskodawca_nie_poinformowal_organu")
N("art. 41d § 10", "Organem podatkowym właściwym w sprawach wydawania opinii o stosowaniu preferencji jest naczelnik urzędu skarbowego właściwy według miejsca zamieszkania podatnika", ORG, DE, "wlasciwosc_naczelnika_urzedu_wedlug_miejsca_zamieszkania_podatnika", "sprawa_wydania_opinii_o_stosowaniu_preferencji")
N("art. 41d § 11", "określi, w drodze rozporządzenia, sposób przesyłania wniosku o wydanie opinii o stosowaniu preferencji za pomocą środków komunikacji elektronicznej", MF, OB, "okreslenie_rozporzadzeniem_sposobu_przesylania_wniosku_o_opinie", "wniosek_o_wydanie_opinii_o_stosowaniu_preferencji")
N("art. 41d § 12", "może określić, w drodze rozporządzenia, właściwość miejscową organów podatkowych w tych sprawach w sposób odmienny niż określony w ust. 10", MF, KO, "odmienne_okreslenie_rozporzadzeniem_wlasciwosci_miejscowej_w_sprawach_opinii", "usprawnienie_postepowania_w_sprawach_opinii")

# --- art. 42-42g: przekazywanie podatku, deklaracje, informacje ---
N("art. 42 § 1", "przekazują kwoty pobranych zaliczek na podatek oraz kwoty zryczałtowanego podatku w terminie do 20 dnia miesiąca następującego po miesiącu, w którym pobrano zaliczki (podatek)", PL, OB,
  "przekazanie_pobranych_zaliczek_i_ryczaltu_do_20_dnia_miesiaca", "platnik_z_art_41 pobranie_zaliczek_lub_ryczaltu")
N("art. 42 § 1a", "są obowiązani przesłać do urzędu skarbowego, przy pomocy którego naczelnik urzędu skarbowego właściwy według miejsca zamieszkania płatnika wykonuje swoje zadania", PL, OB,
  "przeslanie_rocznych_deklaracji_do_konca_stycznia", "platnik_z_art_41 koniec_roku_podatkowego")
N("art. 42 § 2 pkt 1", "imienne informacje o wysokości dochodu, o którym mowa w art. 41 ust. 1, sporządzone według ustalonego wzoru", PL, OB,
  "przeslanie_podatnikowi_z_art_3_ust_1_i_urzedowi_imiennej_informacji_o_dochodzie", "platnik_z_art_42_ust_1 podatnik_z_art_3_ust_1")
N("art. 42 § 2 pkt 2", "w terminie do końca lutego roku następującego po roku podatkowym – imienne informacje sporządzone według ustalonego wzoru", PL, OB,
  "przeslanie_podatnikowi_z_art_3_ust_2a_i_urzedowi_imiennej_informacji_do_konca_lutego", "platnik_z_art_42_ust_1 podatnik_z_art_3_ust_2a")
N("art. 42 § 3", "informacje te płatnik składa niepóźniej niż w dniu zaprzestania prowadzenia działalności", PL, OB, "zlozenie_informacji_z_ust_2_pkt_2_w_dniu_zaprzestania_dzialalnosci", "zaprzestanie_dzialalnosci_przed_terminem_zlozenia_informacji")
N("art. 42 § 4", "płatnik, w terminie 14 dni od dnia złożenia tego wniosku, jest obowiązany do sporządzenia i przesłania podatnikowi oraz urzędowi skarbowemu", PL, OB,
  "sporzadzenie_i_przeslanie_imiennej_informacji_w_14_dni_od_wniosku_podatnika", "pisemny_wniosek_podatnika_z_art_3_ust_2a")
N("art. 42 § 5", "Informacje, o których mowa w ust. 2 pkt 1, sporządzają i przekazują również podmioty, o których mowa w art. 41, dokonujące świadczeń, o których mowa w art. 21 ust. 1 pkt 46, 148 i 152–154", PL, OB,
  "sporzadzenie_informacji_o_swiadczeniach_zwolnionych_z_art_21_ust_1_pkt_46_148_152_154", "swiadczenie_z_art_21_ust_1_pkt_46_148_lub_152_154")
N("art. 42 § 6", "Informacje, o których mowa w ust. 2 pkt 2, sporządzają i przekazują również podmioty, o których mowa w art. 41, gdy na podstawie umowy o unikaniu podwójnego opodatkowania lub ustawy nie są obowiązane do poboru podatku", PL, OB,
  "sporzadzenie_informacji_z_ust_2_pkt_2_przy_niepobraniu_podatku_na_podstawie_umowy", "niepobranie_podatku_na_podstawie_umowy_o_unikaniu_podwojnego_opodatkowania_lub_ustawy")
N("art. 42 § 8", "przepisów ust. 2–6 nie stosuje się w zakresie dotyczącym takich podatników", PL, DE, "wylaczenie_obowiazkow_informacyjnych_wobec_osob_uprawnionych_z_rachunkow_zbiorczych_o_nieujawnionej_tozsamosci",
  "wyplata_naleznosci_z_art_30a_ust_1_pkt_2_2a_4_lub_5_osobom_uprawnionym_z_rachunku_zbiorczego tozsamosc_nieujawniona_platnikowi", wyj=["art. 42 § 2 pkt 1", "art. 42 § 2 pkt 2", "art. 42 § 3", "art. 42 § 4", "art. 42 § 5", "art. 42 § 6"])
N("art. 42 § 9", "płatnik jest obowiązany zawiadomić o wartości i rodzaju dokonanych wypłat (świadczeń) lub postawionych do dyspozycji pieniędzy lub wartości pieniężnych w roku podatkowym", PL, OB,
  "zawiadomienie_o_wartosci_i_rodzaju_wyplat_bez_poboru_podatku_powyzej_progu", f"{POW} wyplaty_bez_poboru_podatku_na_podstawie_art_41_ust_2a brak_zwolnienia_z_art_42_ust_9a")
N("art. 42 § 9a", "Zawiadomienia, o którym mowa w ust. 9, nie składa się, jeżeli kwota wypłaconych należności, od których zgodnie z art. 41 ust. 2a nie został pobrany podatek, nie przekroczyła w roku podatkowym obowiązującym u wypłacającego te należności kwoty 500 000 zł", PL, DE,
  "wylaczenie_zawiadomienia_z_ust_9_przy_kwocie_do_500_tys_zl", "kwota_niepobranego_podatku_na_podstawie_art_41_ust_2a_nie_przekroczyla_500_tys_zl", wyj=["art. 42 § 9"])
N("art. 42 § 10", "Zawiadomienie, o którym mowa w ust. 9, jest składane do naczelnika urzędu skarbowego właściwego w sprawach opodatkowania osób zagranicznych, w terminie do 20 dnia miesiąca następującego po miesiącu", PL, OB,
  "zlozenie_zawiadomienia_z_ust_9_do_20_dnia_miesiaca", "niepobranie_podatku_na_podstawie_art_41_ust_2a")
N("art. 42a § 1", "są obowiązane sporządzić informację według ustalonego wzoru", PL, OB, "sporzadzenie_informacji_o_wyplatach_z_art_20_ust_1_przy_braku_obowiazku_poboru", "wyplata_naleznosci_z_art_20_ust_1_bez_obowiazku_poboru_zaliczki_lub_ryczaltu")
N("art. 42a § 2", "Przepis ust. 1 ma zastosowanie również do rolnika, który dokonuje wypłaty wynagrodzenia z tytułu umowy o pomocy przy zbiorach", OG, DE, "stosowanie_art_42a_ust_1_do_rolnika_wyplacajacego_wynagrodzenie_za_pomoc_przy_zbiorach", "rolnik_wyplacajacy_wynagrodzenie_z_umowy_o_pomocy_przy_zbiorach")
N("art. 42e § 1", "jest on obowiązany, jako płatnik, do poboru zaliczki na podatek, stosując do wypłacanych świadczeń najniższą stawkę podatkową określoną w skali, o której mowa w art. 27 ust. 1", PL, OB,
  "pobor_zaliczki_od_swiadczen_z_art_12_wyplacanych_za_zaklad_pracy", "wyplata_swiadczen_z_art_12_przez_organ_egzekucyjny_lub_podmiot_przejmujacy_zobowiazania_zakladu_pracy")
N("art. 42e § 2 pkt 1", "koszty uzyskania przychodu w wysokości określonej w art. 22 ust. 2 pkt 1", PL, OB, "uwzglednienie_kosztow_uzyskania_przy_obliczaniu_zaliczki_z_art_42e", "obliczanie_zaliczki_z_art_42e_ust_1")
N("art. 42e § 2 pkt 2", "składki na ubezpieczenie społeczne, o których mowa w art. 26 ust. 1 pkt 2 lit. b, potrącone w danym miesiącu", PL, OB, "uwzglednienie_skladek_na_ubezpieczenie_spoleczne_przy_obliczaniu_zaliczki_z_art_42e", "obliczanie_zaliczki_z_art_42e_ust_1")
N("art. 42e § 4", "Kwoty pobranych zaliczek na podatek płatnik przekazuje w terminie do 20 dnia miesiąca następującego po miesiącu, w którym pobrano zaliczki", PL, OB, "przekazanie_zaliczek_z_art_42e_do_20_dnia_miesiaca", "pobranie_zaliczek_z_art_42e_ust_1")
N("art. 42e § 5", "płatnik jest obowiązany przesłać do urzędu skarbowego, przy pomocy którego naczelnik urzędu skarbowego właściwy według miejsca zamieszkania płatnika wykonuje swoje zadania", PL, OB,
  "przeslanie_rocznej_deklaracji_z_art_42e_do_konca_stycznia", "platnik_z_art_42e_ust_1 koniec_roku_podatkowego")
N("art. 42e § 6", "Płatnik jest obowiązany przesłać podatnikowi oraz urzędowi skarbowemu", PL, OB, "przeslanie_podatnikowi_i_urzedowi_imiennych_informacji_z_art_42e", "platnik_z_art_42e_ust_1")
N("art. 42f § 1", "za płatnika, o którym mowa w art. 32, art. 35 ust. 1 pkt 9 i art. 41, uznaje się przedsiębiorstwo w spadku", OG, DE, "uznanie_przedsiebiorstwa_w_spadku_za_platnika", "okres_przedsiebiorstwa_w_spadku_z_art_1a_ust_2_pkt_1_lub_2")
N("art. 42f § 2", "na przedsiębiorstwie w spadku ciążą również obowiązki określone w art. 42a", OG, OB, "wykonywanie_obowiazkow_z_art_42a_przez_przedsiebiorstwo_w_spadku", "okres_przedsiebiorstwa_w_spadku_z_art_1a_ust_2_pkt_1_lub_2", p="srednia")
N("art. 42f § 3", "Obowiązki przedsiębiorstwa w spadku wykonuje zarządca sukcesyjny", ZS, OB, "wykonywanie_obowiazkow_przedsiebiorstwa_w_spadku_przez_zarzadce_sukcesyjnego", "przedsiebiorstwo_w_spadku z_ustanowiony_zarzadca_sukcesyjny")
N("art. 42f § 4", "W składanych deklaracjach i informacjach uwzględnia się kwoty dotyczące wypłaconych należności oraz dokonanych świadczeń od początku roku podatkowego", PL, OB,
  "uwzglednienie_kwot_od_poczatku_roku_podatkowego_w_deklaracjach_przedsiebiorstwa_w_spadku", "skladanie_deklaracji_i_informacji_przez_przedsiebiorstwo_w_spadku")
N("art. 42f § 5", "Przepisów ust. 1–4 nie stosuje się, w przypadku gdy zmarły przedsiębiorca był wspólnikiem spółki cywilnej", OG, DE, "wylaczenie_art_42f_gdy_zmarly_byl_wspolnikiem_spolki_cywilnej", "zmarly_przedsiebiorca_byl_wspolnikiem_spolki_cywilnej",
  wyj=["art. 42f § 1", "art. 42f § 2", "art. 42f § 3", "art. 42f § 4"])
N("art. 42f § 7", "Urzędem skarbowym właściwym dla przedsiębiorstwa w spadku jest urząd skarbowy, przy pomocy którego naczelnik urzędu skarbowego właściwy według ostatniego miejsca zamieszkania zmarłego przedsiębiorcy wykonuje swoje zadania", OG, DE,
  "wlasciwosc_urzedu_skarbowego_dla_przedsiebiorstwa_w_spadku", "przedsiebiorstwo_w_spadku")
N("art. 42g § 1 pkt 1", "urzędowi skarbowemu – w terminie do końca stycznia roku następującego po roku podatkowym", PL, OB, "przeslanie_rocznego_obliczenia_podatku_urzedowi_do_konca_stycznia", "platnik_lub_podmiot_z_art_42a koniec_roku_podatkowego")
N("art. 42g § 1 pkt 2", "podatnikowi – w terminie do końca lutego roku następującego po roku podatkowym", PL, OB, "przeslanie_rocznego_obliczenia_podatku_podatnikowi_do_konca_lutego", "platnik_lub_podmiot_z_art_42a koniec_roku_podatkowego")
N("art. 42g § 2", "obowiązek przesłania rocznego obliczenia podatku oraz informacji, o których mowa w ust. 1, jest wykonywany niepóźniej niż w dniu zaprzestania prowadzenia działalności", PL, OB,
  "przeslanie_rocznego_obliczenia_i_informacji_w_dniu_zaprzestania_dzialalnosci", "zaprzestanie_dzialalnosci_przed_terminami_z_ust_1")
