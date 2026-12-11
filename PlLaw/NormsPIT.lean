import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/pit_obowiazki_platnikow.json. Nie edytować ręcznie.

Podmioty: 0=inny:emitent_obligacji, 1=inny:kierownik_jednostki, 2=inny:minister_finansow, 3=inny:ogol_adresatow, 4=inny:pelnomocnik, 5=inny:podmiot_prowadzacy_rachunki_papierow_wartosciowych, 6=inny:przedstawiciel_podatkowy, 7=inny:spolka_nieruchomosciowa, 8=inny:wnioskodawca, 9=inny:zarzadca_sukcesyjny, 10=organ_podatkowy, 11=platnik, 12=podatnik
-/

namespace PlLaw.PIT

open Modalnosc

/-- art. 41 § 1: pobieranie_zaliczek_na_podatek_dochodowy (czynnosc 21) -/
def n_pit_41_1 : Norma :=
  { id := 0, podmiot := 11, modalnosc := obowiazek, czynnosc := 21,
    warunki := [97], bez := [115], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1b: stosowanie_art_32_ust_6_do_zaliczek_z_art_41_ust_1 (czynnosc 54) -/
def n_pit_41_1b : Norma :=
  { id := 1, podmiot := 11, modalnosc := definicja, czynnosc := 54,
    warunki := [43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 2: brak_obowiazku_poboru_zaliczek_od_naleznosci_z_art_13_pkt_2_i_8 (czynnosc 2) -/
def n_pit_41_2 : Norma :=
  { id := 2, podmiot := 11, modalnosc := definicja, czynnosc := 2,
    warunki := [14, 30], bez := [], wyjatkiOd := [0],
    szczegolnaWobec := [] }
/-- art. 41 § 2a: brak_obowiazku_poboru_zryczaltowanego_podatku_od_naleznosci_zagranicznego_zakladu (czynnosc 3) -/
def n_pit_41_2a : Norma :=
  { id := 3, podmiot := 11, modalnosc := definicja, czynnosc := 3,
    warunki := [15, 74, 0, 29], bez := [], wyjatkiOd := [4],
    szczegolnaWobec := [] }
/-- art. 41 § 4: pobieranie_zryczaltowanego_podatku_dochodowego (czynnosc 23) -/
def n_pit_41_4 : Norma :=
  { id := 4, podmiot := 11, modalnosc := obowiazek, czynnosc := 23,
    warunki := [93], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4aa: dochowanie_nalezytej_starannosci_przy_weryfikacji_warunkow_stawki_zwolnienia_lub_niepobrania (czynnosc 4) -/
def n_pit_41_4aa : Norma :=
  { id := 5, podmiot := 11, modalnosc := obowiazek, czynnosc := 4,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4ab: pobieranie_ryczaltu_od_wyplat_z_zyskow_opodatkowanych_ryczaltem_od_dochodow_spolek (czynnosc 18) -/
def n_pit_41_4ab : Norma :=
  { id := 6, podmiot := 11, modalnosc := obowiazek, czynnosc := 18,
    warunki := [65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4c: pobieranie_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8 (czynnosc 15) -/
def n_pit_41_4c : Norma :=
  { id := 7, podmiot := 11, modalnosc := obowiazek, czynnosc := 15,
    warunki := [62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4ca: pobieranie_ryczaltu_przez_spolke_niebedaca_osoba_prawna (czynnosc 19) -/
def n_pit_41_4ca : Norma :=
  { id := 8, podmiot := 11, modalnosc := obowiazek, czynnosc := 19,
    warunki := [63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4d: pobieranie_ryczaltu_od_dywidend_i_odsetek_zapisanych_na_rachunkach_papierow_wartosciowych (czynnosc 16) -/
def n_pit_41_4d : Norma :=
  { id := 9, podmiot := 5, modalnosc := obowiazek, czynnosc := 16,
    warunki := [5, 98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4da: przekazanie_informacji_o_powiazaniach_i_przekroczeniu_kwoty_co_najmniej_7_dni_przed_wyplata (czynnosc 35) -/
def n_pit_41_4da : Norma :=
  { id := 10, podmiot := 3, modalnosc := obowiazek, czynnosc := 35,
    warunki := [99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4da: aktualizacja_informacji_o_powiazaniach_przed_wyplata (czynnosc 0) -/
def n_pit_41_4da__2 : Norma :=
  { id := 11, podmiot := 3, modalnosc := obowiazek, czynnosc := 0,
    warunki := [53, 113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4e: pobieranie_ryczaltu_przez_spolki_z_art_5a_pkt_28_lit_c (czynnosc 20) -/
def n_pit_41_4e : Norma :=
  { id := 12, podmiot := 11, modalnosc := obowiazek, czynnosc := 20,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4g: wplata_zaliczki_od_kolejnych_zbyc_w_ciagu_12_miesiecy (czynnosc 74) -/
def n_pit_41_4g : Norma :=
  { id := 13, podmiot := 7, modalnosc := obowiazek, czynnosc := 74,
    warunki := [12, 68], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4h: zaliczka_19_proc_wartosci_rynkowej_przy_braku_informacji_o_kwocie_transakcji (czynnosc 87) -/
def n_pit_41_4h : Norma :=
  { id := 14, podmiot := 7, modalnosc := definicja, czynnosc := 87,
    warunki := [], bez := [10], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4i: przekazanie_platnikowi_kwoty_zaliczki_przed_terminem_wplaty (czynnosc 36) -/
def n_pit_41_4i : Norma :=
  { id := 15, podmiot := 12, modalnosc := obowiazek, czynnosc := 36,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4i: przeslanie_podatnikowi_informacji_o_wplaconej_zaliczce (czynnosc 40) -/
def n_pit_41_4i__2 : Norma :=
  { id := 16, podmiot := 11, modalnosc := obowiazek, czynnosc := 40,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 5: pobranie_ryczaltu_w_14_dni_od_podwyzszenia_kapitalu (czynnosc 27) -/
def n_pit_41_5 : Norma :=
  { id := 17, podmiot := 11, modalnosc := obowiazek, czynnosc := 27,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7: wplata_platnikowi_zaliczki_lub_ryczaltu_przed_udostepnieniem_swiadczenia_niepienieznego (czynnosc 72) -/
def n_pit_41_7 : Norma :=
  { id := 18, podmiot := 12, modalnosc := obowiazek, czynnosc := 72,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7a: przyjecie_wartosci_miesiecznej_swiadczenia_za_okres_dluzszy_niz_miesiac (czynnosc 48) -/
def n_pit_41_7a : Norma :=
  { id := 19, podmiot := 11, modalnosc := definicja, czynnosc := 48,
    warunki := [69, 71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7b: wplata_platnikowi_ryczaltu_do_10_dnia_miesiaca (czynnosc 70) -/
def n_pit_41_7b : Norma :=
  { id := 20, podmiot := 12, modalnosc := obowiazek, czynnosc := 70,
    warunki := [69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7b: uznanie_wplaty_podatnika_za_podatek_pobrany_przez_platnika (czynnosc 65) -/
def n_pit_41_7b__2 : Norma :=
  { id := 21, podmiot := 3, modalnosc := definicja, czynnosc := 65,
    warunki := [88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 8: wplata_platnikowi_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8_i_art_30a_ust_1_pkt_13 (czynnosc 71) -/
def n_pit_41_8 : Norma :=
  { id := 22, podmiot := 12, modalnosc := obowiazek, czynnosc := 71,
    warunki := [6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9: pobranie_ryczaltu_na_zasadach_art_29_niezaleznie_od_miejsca_zamieszkania (czynnosc 26) -/
def n_pit_41_9 : Norma :=
  { id := 23, podmiot := 11, modalnosc := obowiazek, czynnosc := 26,
    warunki := [93, 82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9a: uwzglednienie_certyfikatu_rezydencji_bez_okresu_waznosci_przez_12_miesiecy (czynnosc 61) -/
def n_pit_41_9a : Norma :=
  { id := 24, podmiot := 11, modalnosc := obowiazek, czynnosc := 61,
    warunki := [1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9b: udokumentowanie_zmiany_miejsca_zamieszkania_nowym_certyfikatem (czynnosc 58) -/
def n_pit_41_9b : Norma :=
  { id := 25, podmiot := 12, modalnosc := obowiazek, czynnosc := 58,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9d: wylaczenie_art_41_ust_9a_i_9c_po_uzyskaniu_dokumentu_o_zmianie_miejsca_zamieszkania (czynnosc 82) -/
def n_pit_41_9d : Norma :=
  { id := 26, podmiot := 11, modalnosc := definicja, czynnosc := 82,
    warunki := [7, 16], bez := [], wyjatkiOd := [24],
    szczegolnaWobec := [] }
/-- art. 41 § 9e: potwierdzenie_miejsca_zamieszkania_kopia_certyfikatu (czynnosc 31) -/
def n_pit_41_9e : Norma :=
  { id := 27, podmiot := 12, modalnosc := uprawnienie, czynnosc := 31,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 10: pobranie_podatku_w_dniu_przekazania_naleznosci_posiadaczowi_rachunku_zbiorczego (czynnosc 25) -/
def n_pit_41_10 : Norma :=
  { id := 28, podmiot := 3, modalnosc := obowiazek, czynnosc := 25,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 11: niestosowanie_kosztow_uzyskania_z_art_22_ust_9_pkt_1_3 (czynnosc 7) -/
def n_pit_41_11 : Norma :=
  { id := 29, podmiot := 11, modalnosc := obowiazek, czynnosc := 7,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12: pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji (czynnosc 17) -/
def n_pit_41_12 : Norma :=
  { id := 30, podmiot := 11, modalnosc := obowiazek, czynnosc := 17,
    warunki := [101], bez := [27], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12a: podmioty_powiazane_wg_art_23m_ust_1_pkt_4 (czynnosc 29) -/
def n_pit_41_12a : Norma :=
  { id := 31, podmiot := 3, modalnosc := definicja, czynnosc := 29,
    warunki := [48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12b: wylaczenie_art_41_ust_12_w_zakresie_opinii_o_stosowaniu_preferencji (czynnosc 81) -/
def n_pit_41_12b : Norma :=
  { id := 32, podmiot := 11, modalnosc := definicja, czynnosc := 81,
    warunki := [26], bez := [], wyjatkiOd := [30],
    szczegolnaWobec := [] }
/-- art. 41 § 12c: stosowanie_art_41_ust_12_do_naleznosci_niezakwalifikowanych_bez_przyczyn_ekonomicznych (czynnosc 55) -/
def n_pit_41_12c : Norma :=
  { id := 33, podmiot := 11, modalnosc := definicja, czynnosc := 55,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12d: ustalenie_przekroczenia_kwoty_i_powiazan_z_ust_12 (czynnosc 59) -/
def n_pit_41_12d : Norma :=
  { id := 34, podmiot := 5, modalnosc := obowiazek, czynnosc := 59,
    warunki := [56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 15: wylaczenie_art_41_ust_12_po_zlozeniu_oswiadczenia_platnika (czynnosc 80) -/
def n_pit_41_15 : Norma :=
  { id := 35, podmiot := 11, modalnosc := definicja, czynnosc := 80,
    warunki := [37, 42, 109], bez := [], wyjatkiOd := [30],
    szczegolnaWobec := [] }
/-- art. 41 § 16: zlozenie_oswiadczenia_z_ust_15_przez_kierownika_jednostki (czynnosc 91) -/
def n_pit_41_16 : Norma :=
  { id := 36, podmiot := 1, modalnosc := obowiazek, czynnosc := 91,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 16: zlozenie_oswiadczenia_z_ust_15_przez_pelnomocnika (czynnosc 92) -/
def n_pit_41_16__2 : Norma :=
  { id := 37, podmiot := 4, modalnosc := zakaz, czynnosc := 92,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 17: zlozenie_oswiadczenia_z_ust_15_w_terminie_do_konca_drugiego_miesiaca (czynnosc 93) -/
def n_pit_41_17 : Norma :=
  { id := 38, podmiot := 11, modalnosc := obowiazek, czynnosc := 93,
    warunki := [54, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 20: pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji (czynnosc 17) -/
def n_pit_41_20 : Norma :=
  { id := 39, podmiot := 11, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [101, 110, 3], bez := [], wyjatkiOd := [30],
    szczegolnaWobec := [] }
/-- art. 41 § 21: zlozenie_oswiadczenia_o_dalszych_wyplatach_do_konca_miesiaca_po_roku_podatkowym (czynnosc 90) -/
def n_pit_41_21 : Norma :=
  { id := 40, podmiot := 11, modalnosc := obowiazek, czynnosc := 90,
    warunki := [60, 49, 42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 22: wplata_podatku_z_ust_12_wraz_z_odsetkami_za_zwloke (czynnosc 73) -/
def n_pit_41_22 : Norma :=
  { id := 41, podmiot := 11, modalnosc := obowiazek, czynnosc := 73,
    warunki := [18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 23: stosowanie_art_41_ust_16_do_oswiadczenia_z_ust_21 (czynnosc 56) -/
def n_pit_41_23 : Norma :=
  { id := 42, podmiot := 11, modalnosc := definicja, czynnosc := 56,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 24: brak_obowiazku_poboru_podatku_od_odsetek_lub_dyskonta_od_listow_zastawnych_i_obligacji (czynnosc 1) -/
def n_pit_41_24 : Norma :=
  { id := 43, podmiot := 11, modalnosc := definicja, czynnosc := 1,
    warunki := [24], bez := [], wyjatkiOd := [4, 30],
    szczegolnaWobec := [] }
/-- art. 41 § 24b: zlozenie_oswiadczenia_z_ust_24a_jednokrotnie_do_dnia_wyplaty (czynnosc 94) -/
def n_pit_41_24b : Norma :=
  { id := 44, podmiot := 0, modalnosc := obowiazek, czynnosc := 94,
    warunki := [8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 24c: potwierdzenie_zlozenia_oswiadczenia_z_ust_24a (czynnosc 32) -/
def n_pit_41_24c : Norma :=
  { id := 45, podmiot := 0, modalnosc := obowiazek, czynnosc := 32,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 29: wylaczenie_lub_ograniczenie_rozporzadzeniem_stosowania_art_41_ust_12 (czynnosc 84) -/
def n_pit_41_29 : Norma :=
  { id := 46, podmiot := 2, modalnosc := kompetencja, czynnosc := 84,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a: pobieranie_zaliczek_wedlug_wyzszej_stawki_ze_skali_na_wniosek_podatnika (czynnosc 22) -/
def n_pit_41a_0 : Norma :=
  { id := 47, podmiot := 11, modalnosc := obowiazek, czynnosc := 22,
    warunki := [86, 38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41b: odjecie_od_dochodu_kwoty_zwrotow_nienaleznych_swiadczen (czynnosc 8) -/
def n_pit_41b_0 : Norma :=
  { id := 48, podmiot := 11, modalnosc := obowiazek, czynnosc := 8,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 1: ustanowienie_przedstawiciela_podatkowego (czynnosc 60) -/
def n_pit_41c_1 : Norma :=
  { id := 49, podmiot := 7, modalnosc := obowiazek, czynnosc := 60,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 2: mozliwosc_bycia_przedstawicielem_podatkowym (czynnosc 5) -/
def n_pit_41c_2 : Norma :=
  { id := 50, podmiot := 3, modalnosc := definicja, czynnosc := 5,
    warunki := [58, 76], bez := [104, 50], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 4: wykonywanie_obowiazkow_platnika_z_art_41_ust_4f_w_imieniu_spolki (czynnosc 78) -/
def n_pit_41c_4 : Norma :=
  { id := 51, podmiot := 6, modalnosc := obowiazek, czynnosc := 78,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 5: solidarna_odpowiedzialnosc_przedstawiciela_za_zobowiazanie_rozliczane_w_imieniu_spolki (czynnosc 49) -/
def n_pit_41c_5 : Norma :=
  { id := 52, podmiot := 6, modalnosc := definicja, czynnosc := 49,
    warunki := [114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 6: wylaczenie_obowiazku_przedstawiciela_dla_spolek_opodatkowanych_w_ue_lub_ewg (czynnosc 86) -/
def n_pit_41c_6 : Norma :=
  { id := 53, podmiot := 7, modalnosc := definicja, czynnosc := 86,
    warunki := [28], bez := [], wyjatkiOd := [49],
    szczegolnaWobec := [] }
/-- art. 41c § 7: podleganie_karze_pieniezne_za_nieustanowienie_przedstawiciela (czynnosc 28) -/
def n_pit_41c_7 : Norma :=
  { id := 54, podmiot := 7, modalnosc := definicja, czynnosc := 28,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 7: nalozenie_decyzja_kary_pienieznej_do_1_mln_zl (czynnosc 6) -/
def n_pit_41c_7__2 : Norma :=
  { id := 55, podmiot := 10, modalnosc := kompetencja, czynnosc := 6,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 1: wydanie_opinii_o_stosowaniu_preferencji (czynnosc 75) -/
def n_pit_41d_1 : Norma :=
  { id := 56, podmiot := 10, modalnosc := obowiazek, czynnosc := 75,
    warunki := [87, 90], bez := [55], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 2: zlozenie_wniosku_o_opinie_w_postaci_elektronicznej (czynnosc 95) -/
def n_pit_41d_2 : Norma :=
  { id := 57, podmiot := 8, modalnosc := obowiazek, czynnosc := 95,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 1: odmowa_wydania_opinii_przy_niespelnieniu_warunkow_umowy (czynnosc 11) -/
def n_pit_41d_3p1 : Norma :=
  { id := 58, podmiot := 10, modalnosc := definicja, czynnosc := 11,
    warunki := [21], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 2: odmowa_wydania_opinii_przy_watpliwosciach_co_do_dokumentacji (czynnosc 13) -/
def n_pit_41d_3p2 : Norma :=
  { id := 59, podmiot := 10, modalnosc := definicja, czynnosc := 13,
    warunki := [81], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 3: odmowa_wydania_opinii_przy_przypuszczeniu_unikania_opodatkowania (czynnosc 12) -/
def n_pit_41d_3p3 : Norma :=
  { id := 60, podmiot := 10, modalnosc := definicja, czynnosc := 12,
    warunki := [80], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 4: odmowa_wydania_opinii_przy_braku_rzeczywistej_dzialalnosci_w_kraju_siedziby (czynnosc 10) -/
def n_pit_41d_3p4 : Norma :=
  { id := 61, podmiot := 10, modalnosc := definicja, czynnosc := 10,
    warunki := [79], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 41d § 4: wniesienie_skargi_na_odmowe_wydania_opinii (czynnosc 69) -/
def n_pit_41d_4 : Norma :=
  { id := 62, podmiot := 8, modalnosc := uprawnienie, czynnosc := 69,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 4: pouczenie_wnioskodawcy_o_prawie_do_skargi (czynnosc 33) -/
def n_pit_41d_4__2 : Norma :=
  { id := 63, podmiot := 10, modalnosc := obowiazek, czynnosc := 33,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 5: wydanie_opinii_w_terminie_6_miesiecy_od_wplywu_wniosku (czynnosc 76) -/
def n_pit_41d_5 : Norma :=
  { id := 64, podmiot := 10, modalnosc := obowiazek, czynnosc := 76,
    warunki := [89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 6: wniesienie_oplaty_2000_zl_w_terminie_7_dni (czynnosc 68) -/
def n_pit_41d_6 : Norma :=
  { id := 65, podmiot := 8, modalnosc := obowiazek, czynnosc := 68,
    warunki := [108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 6: pozostawienie_wniosku_bez_rozpatrzenia_przy_braku_oplaty (czynnosc 34) -/
def n_pit_41d_6__2 : Norma :=
  { id := 66, podmiot := 10, modalnosc := definicja, czynnosc := 34,
    warunki := [], bez := [84], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 7: poinformowanie_organu_o_istotnej_zmianie_okolicznosci_w_14_dni (czynnosc 30) -/
def n_pit_41d_7 : Norma :=
  { id := 67, podmiot := 8, modalnosc := obowiazek, czynnosc := 30,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 8 pkt 1: wygasniecie_opinii_po_36_miesiacach (czynnosc 77) -/
def n_pit_41d_8p1 : Norma :=
  { id := 68, podmiot := 10, modalnosc := definicja, czynnosc := 77,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 10: wlasciwosc_naczelnika_urzedu_wedlug_miejsca_zamieszkania_podatnika (czynnosc 66) -/
def n_pit_41d_10 : Norma :=
  { id := 69, podmiot := 10, modalnosc := definicja, czynnosc := 66,
    warunki := [67], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 11: okreslenie_rozporzadzeniem_sposobu_przesylania_wniosku_o_opinie (czynnosc 14) -/
def n_pit_41d_11 : Norma :=
  { id := 70, podmiot := 2, modalnosc := obowiazek, czynnosc := 14,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 12: odmienne_okreslenie_rozporzadzeniem_wlasciwosci_miejscowej_w_sprawach_opinii (czynnosc 9) -/
def n_pit_41d_12 : Norma :=
  { id := 71, podmiot := 2, modalnosc := kompetencja, czynnosc := 9,
    warunki := [77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1: przekazanie_pobranych_zaliczek_i_ryczaltu_do_20_dnia_miesiaca (czynnosc 37) -/
def n_pit_42_1 : Norma :=
  { id := 72, podmiot := 11, modalnosc := obowiazek, czynnosc := 37,
    warunki := [39, 44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1a: przeslanie_rocznych_deklaracji_do_konca_stycznia (czynnosc 47) -/
def n_pit_42_1a : Norma :=
  { id := 73, podmiot := 11, modalnosc := obowiazek, czynnosc := 47,
    warunki := [39, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2 pkt 1: przeslanie_podatnikowi_z_art_3_ust_1_i_urzedowi_imiennej_informacji_o_dochodzie (czynnosc 41) -/
def n_pit_42_2p1 : Norma :=
  { id := 74, podmiot := 11, modalnosc := obowiazek, czynnosc := 41,
    warunki := [40, 46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2 pkt 2: przeslanie_podatnikowi_z_art_3_ust_2a_i_urzedowi_imiennej_informacji_do_konca_lutego (czynnosc 42) -/
def n_pit_42_2p2 : Norma :=
  { id := 75, podmiot := 11, modalnosc := obowiazek, czynnosc := 42,
    warunki := [40, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 3: zlozenie_informacji_z_ust_2_pkt_2_w_dniu_zaprzestania_dzialalnosci (czynnosc 89) -/
def n_pit_42_3 : Norma :=
  { id := 76, podmiot := 11, modalnosc := obowiazek, czynnosc := 89,
    warunki := [107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 4: sporzadzenie_i_przeslanie_imiennej_informacji_w_14_dni_od_wniosku_podatnika (czynnosc 50) -/
def n_pit_42_4 : Norma :=
  { id := 77, podmiot := 11, modalnosc := obowiazek, czynnosc := 50,
    warunki := [35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 5: sporzadzenie_informacji_o_swiadczeniach_zwolnionych_z_art_21_ust_1_pkt_46_148_152_154 (czynnosc 51) -/
def n_pit_42_5 : Norma :=
  { id := 78, podmiot := 11, modalnosc := obowiazek, czynnosc := 51,
    warunki := [70], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 6: sporzadzenie_informacji_z_ust_2_pkt_2_przy_niepobraniu_podatku_na_podstawie_umowy (czynnosc 53) -/
def n_pit_42_6 : Norma :=
  { id := 79, podmiot := 11, modalnosc := obowiazek, czynnosc := 53,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 8: wylaczenie_obowiazkow_informacyjnych_wobec_osob_uprawnionych_z_rachunkow_zbiorczych_o_nieujawnionej_tozsamosci (czynnosc 85) -/
def n_pit_42_8 : Norma :=
  { id := 80, podmiot := 11, modalnosc := definicja, czynnosc := 85,
    warunki := [95, 73], bez := [], wyjatkiOd := [74, 75, 76, 77, 78, 79],
    szczegolnaWobec := [] }
/-- art. 42 § 9: zawiadomienie_o_wartosci_i_rodzaju_wyplat_bez_poboru_podatku_powyzej_progu (czynnosc 88) -/
def n_pit_42_9 : Norma :=
  { id := 81, podmiot := 11, modalnosc := obowiazek, czynnosc := 88,
    warunki := [101, 100], bez := [116], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 10: zlozenie_zawiadomienia_z_ust_9_do_20_dnia_miesiaca (czynnosc 96) -/
def n_pit_42_10 : Norma :=
  { id := 82, podmiot := 11, modalnosc := obowiazek, czynnosc := 96,
    warunki := [19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42a § 1: sporzadzenie_informacji_o_wyplatach_z_art_20_ust_1_przy_braku_obowiazku_poboru (czynnosc 52) -/
def n_pit_42a_1 : Norma :=
  { id := 83, podmiot := 11, modalnosc := obowiazek, czynnosc := 52,
    warunki := [94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42a § 2: stosowanie_art_42a_ust_1_do_rolnika_wyplacajacego_wynagrodzenie_za_pomoc_przy_zbiorach (czynnosc 57) -/
def n_pit_42a_2 : Norma :=
  { id := 84, podmiot := 3, modalnosc := definicja, czynnosc := 57,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 1: pobor_zaliczki_od_swiadczen_z_art_12_wyplacanych_za_zaklad_pracy (czynnosc 24) -/
def n_pit_42e_1 : Norma :=
  { id := 85, podmiot := 11, modalnosc := obowiazek, czynnosc := 24,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 2 pkt 1: uwzglednienie_kosztow_uzyskania_przy_obliczaniu_zaliczki_z_art_42e (czynnosc 62) -/
def n_pit_42e_2p1 : Norma :=
  { id := 86, podmiot := 11, modalnosc := obowiazek, czynnosc := 62,
    warunki := [22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 4: przekazanie_zaliczek_z_art_42e_do_20_dnia_miesiaca (czynnosc 38) -/
def n_pit_42e_4 : Norma :=
  { id := 87, podmiot := 11, modalnosc := obowiazek, czynnosc := 38,
    warunki := [45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 5: przeslanie_rocznej_deklaracji_z_art_42e_do_konca_stycznia (czynnosc 46) -/
def n_pit_42e_5 : Norma :=
  { id := 88, podmiot := 11, modalnosc := obowiazek, czynnosc := 46,
    warunki := [41, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 6: przeslanie_podatnikowi_i_urzedowi_imiennych_informacji_z_art_42e (czynnosc 39) -/
def n_pit_42e_6 : Norma :=
  { id := 89, podmiot := 11, modalnosc := obowiazek, czynnosc := 39,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 1: uznanie_przedsiebiorstwa_w_spadku_za_platnika (czynnosc 64) -/
def n_pit_42f_1 : Norma :=
  { id := 90, podmiot := 3, modalnosc := definicja, czynnosc := 64,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 3: wykonywanie_obowiazkow_przedsiebiorstwa_w_spadku_przez_zarzadce_sukcesyjnego (czynnosc 79) -/
def n_pit_42f_3 : Norma :=
  { id := 91, podmiot := 9, modalnosc := obowiazek, czynnosc := 79,
    warunki := [52, 102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 4: uwzglednienie_kwot_od_poczatku_roku_podatkowego_w_deklaracjach_przedsiebiorstwa_w_spadku (czynnosc 63) -/
def n_pit_42f_4 : Norma :=
  { id := 92, podmiot := 11, modalnosc := obowiazek, czynnosc := 63,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 5: wylaczenie_art_42f_gdy_zmarly_byl_wspolnikiem_spolki_cywilnej (czynnosc 83) -/
def n_pit_42f_5 : Norma :=
  { id := 93, podmiot := 3, modalnosc := definicja, czynnosc := 83,
    warunki := [111], bez := [], wyjatkiOd := [90, 91, 92],
    szczegolnaWobec := [] }
/-- art. 42f § 7: wlasciwosc_urzedu_skarbowego_dla_przedsiebiorstwa_w_spadku (czynnosc 67) -/
def n_pit_42f_7 : Norma :=
  { id := 94, podmiot := 3, modalnosc := definicja, czynnosc := 67,
    warunki := [52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 1 pkt 1: przeslanie_rocznego_obliczenia_podatku_urzedowi_do_konca_stycznia (czynnosc 45) -/
def n_pit_42g_1p1 : Norma :=
  { id := 95, podmiot := 11, modalnosc := obowiazek, czynnosc := 45,
    warunki := [36, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 1 pkt 2: przeslanie_rocznego_obliczenia_podatku_podatnikowi_do_konca_lutego (czynnosc 44) -/
def n_pit_42g_1p2 : Norma :=
  { id := 96, podmiot := 11, modalnosc := obowiazek, czynnosc := 44,
    warunki := [36, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 2: przeslanie_rocznego_obliczenia_i_informacji_w_dniu_zaprzestania_dzialalnosci (czynnosc 43) -/
def n_pit_42g_2 : Norma :=
  { id := 97, podmiot := 11, modalnosc := obowiazek, czynnosc := 43,
    warunki := [106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: PIT, obowiazki platnikow (art. 41-42g) (kolejność jak w data/norms/pit_obowiazki_platnikow.json). -/
def normyKC : List Norma :=
  [n_pit_41_1,
   n_pit_41_1b,
   n_pit_41_2,
   n_pit_41_2a,
   n_pit_41_4,
   n_pit_41_4aa,
   n_pit_41_4ab,
   n_pit_41_4c,
   n_pit_41_4ca,
   n_pit_41_4d,
   n_pit_41_4da,
   n_pit_41_4da__2,
   n_pit_41_4e,
   n_pit_41_4g,
   n_pit_41_4h,
   n_pit_41_4i,
   n_pit_41_4i__2,
   n_pit_41_5,
   n_pit_41_7,
   n_pit_41_7a,
   n_pit_41_7b,
   n_pit_41_7b__2,
   n_pit_41_8,
   n_pit_41_9,
   n_pit_41_9a,
   n_pit_41_9b,
   n_pit_41_9d,
   n_pit_41_9e,
   n_pit_41_10,
   n_pit_41_11,
   n_pit_41_12,
   n_pit_41_12a,
   n_pit_41_12b,
   n_pit_41_12c,
   n_pit_41_12d,
   n_pit_41_15,
   n_pit_41_16,
   n_pit_41_16__2,
   n_pit_41_17,
   n_pit_41_20,
   n_pit_41_21,
   n_pit_41_22,
   n_pit_41_23,
   n_pit_41_24,
   n_pit_41_24b,
   n_pit_41_24c,
   n_pit_41_29,
   n_pit_41a_0,
   n_pit_41b_0,
   n_pit_41c_1,
   n_pit_41c_2,
   n_pit_41c_4,
   n_pit_41c_5,
   n_pit_41c_6,
   n_pit_41c_7,
   n_pit_41c_7__2,
   n_pit_41d_1,
   n_pit_41d_2,
   n_pit_41d_3p1,
   n_pit_41d_3p2,
   n_pit_41d_3p3,
   n_pit_41d_3p4,
   n_pit_41d_4,
   n_pit_41d_4__2,
   n_pit_41d_5,
   n_pit_41d_6,
   n_pit_41d_6__2,
   n_pit_41d_7,
   n_pit_41d_8p1,
   n_pit_41d_10,
   n_pit_41d_11,
   n_pit_41d_12,
   n_pit_42_1,
   n_pit_42_1a,
   n_pit_42_2p1,
   n_pit_42_2p2,
   n_pit_42_3,
   n_pit_42_4,
   n_pit_42_5,
   n_pit_42_6,
   n_pit_42_8,
   n_pit_42_9,
   n_pit_42_10,
   n_pit_42a_1,
   n_pit_42a_2,
   n_pit_42e_1,
   n_pit_42e_2p1,
   n_pit_42e_4,
   n_pit_42e_5,
   n_pit_42e_6,
   n_pit_42f_1,
   n_pit_42f_3,
   n_pit_42f_4,
   n_pit_42f_5,
   n_pit_42f_7,
   n_pit_42g_1p1,
   n_pit_42g_1p2,
   n_pit_42g_2]

end PlLaw.PIT
