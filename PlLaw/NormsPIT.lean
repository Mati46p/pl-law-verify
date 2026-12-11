import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/pit_obowiazki_platnikow.json. Nie edytować ręcznie.

Podmioty: 0=inny:emitent_obligacji, 1=inny:kierownik_jednostki, 2=inny:minister_finansow, 3=inny:ogol_adresatow, 4=inny:pelnomocnik, 5=inny:podmiot_prowadzacy_rachunki_papierow_wartosciowych, 6=inny:przedstawiciel_podatkowy, 7=inny:spolka_nieruchomosciowa, 8=inny:wnioskodawca, 9=inny:zarzadca_sukcesyjny, 10=organ_podatkowy, 11=platnik, 12=podatnik
-/

namespace PlLaw.PIT

open Modalnosc

/-- art. 41 § 1: pobieranie_zaliczek_na_podatek_dochodowy (czynnosc 25) -/
def n_pit_41_1 : Norma :=
  { id := 0, podmiot := 11, modalnosc := obowiazek, czynnosc := 25,
    warunki := [110], bez := [131], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1b: stosowanie_art_32_ust_6_do_zaliczek_z_art_41_ust_1 (czynnosc 60) -/
def n_pit_41_1b : Norma :=
  { id := 1, podmiot := 11, modalnosc := definicja, czynnosc := 60,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 2: brak_obowiazku_poboru_zaliczek_od_naleznosci_z_art_13_pkt_2_i_8 (czynnosc 2) -/
def n_pit_41_2 : Norma :=
  { id := 2, podmiot := 11, modalnosc := definicja, czynnosc := 2,
    warunki := [17, 36], bez := [], wyjatkiOd := [0],
    szczegolnaWobec := [] }
/-- art. 41 § 2a: brak_obowiazku_poboru_zryczaltowanego_podatku_od_naleznosci_zagranicznego_zakladu (czynnosc 3) -/
def n_pit_41_2a : Norma :=
  { id := 3, podmiot := 11, modalnosc := definicja, czynnosc := 3,
    warunki := [18, 84, 0, 35], bez := [], wyjatkiOd := [5],
    szczegolnaWobec := [] }
/-- art. 41 § 2b: zawarcie_w_oswiadczeniu_danych_identyfikacyjnych_podatnika (czynnosc 102) -/
def n_pit_41_2b : Norma :=
  { id := 4, podmiot := 12, modalnosc := obowiazek, czynnosc := 102,
    warunki := [40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4: pobieranie_zryczaltowanego_podatku_dochodowego (czynnosc 27) -/
def n_pit_41_4 : Norma :=
  { id := 5, podmiot := 11, modalnosc := obowiazek, czynnosc := 27,
    warunki := [106], bez := [104], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4aa: dochowanie_nalezytej_starannosci_przy_weryfikacji_warunkow_stawki_zwolnienia_lub_niepobrania (czynnosc 4) -/
def n_pit_41_4aa : Norma :=
  { id := 6, podmiot := 11, modalnosc := obowiazek, czynnosc := 4,
    warunki := [94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4ab: pobieranie_ryczaltu_od_wyplat_z_zyskow_opodatkowanych_ryczaltem_od_dochodow_spolek (czynnosc 22) -/
def n_pit_41_4ab : Norma :=
  { id := 7, podmiot := 11, modalnosc := obowiazek, czynnosc := 22,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4c: pobieranie_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8 (czynnosc 19) -/
def n_pit_41_4c : Norma :=
  { id := 8, podmiot := 11, modalnosc := obowiazek, czynnosc := 19,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4ca: pobieranie_ryczaltu_przez_spolke_niebedaca_osoba_prawna (czynnosc 23) -/
def n_pit_41_4ca : Norma :=
  { id := 9, podmiot := 11, modalnosc := obowiazek, czynnosc := 23,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4d: pobieranie_ryczaltu_od_dywidend_i_odsetek_zapisanych_na_rachunkach_papierow_wartosciowych (czynnosc 20) -/
def n_pit_41_4d : Norma :=
  { id := 10, podmiot := 5, modalnosc := obowiazek, czynnosc := 20,
    warunki := [6, 112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4da: przekazanie_informacji_o_powiazaniach_i_przekroczeniu_kwoty_co_najmniej_7_dni_przed_wyplata (czynnosc 39) -/
def n_pit_41_4da : Norma :=
  { id := 11, podmiot := 3, modalnosc := obowiazek, czynnosc := 39,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4da: aktualizacja_informacji_o_powiazaniach_przed_wyplata (czynnosc 0) -/
def n_pit_41_4da__2 : Norma :=
  { id := 12, podmiot := 3, modalnosc := obowiazek, czynnosc := 0,
    warunki := [63, 129], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4e: pobieranie_ryczaltu_przez_spolki_z_art_5a_pkt_28_lit_c (czynnosc 24) -/
def n_pit_41_4e : Norma :=
  { id := 13, podmiot := 11, modalnosc := obowiazek, czynnosc := 24,
    warunki := [76], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4f: wplata_zaliczki_19_proc_od_zbycia_udzialow_w_spolce_nieruchomosciowej (czynnosc 82) -/
def n_pit_41_4f : Norma :=
  { id := 14, podmiot := 7, modalnosc := obowiazek, czynnosc := 82,
    warunki := [122, 123, 61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4g: wplata_zaliczki_od_kolejnych_zbyc_w_ciagu_12_miesiecy (czynnosc 83) -/
def n_pit_41_4g : Norma :=
  { id := 15, podmiot := 7, modalnosc := obowiazek, czynnosc := 83,
    warunki := [14, 78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4h: zaliczka_19_proc_wartosci_rynkowej_przy_braku_informacji_o_kwocie_transakcji (czynnosc 101) -/
def n_pit_41_4h : Norma :=
  { id := 16, podmiot := 7, modalnosc := definicja, czynnosc := 101,
    warunki := [], bez := [12], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4i: przekazanie_platnikowi_kwoty_zaliczki_przed_terminem_wplaty (czynnosc 40) -/
def n_pit_41_4i : Norma :=
  { id := 17, podmiot := 12, modalnosc := obowiazek, czynnosc := 40,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 4i: przeslanie_podatnikowi_informacji_o_wplaconej_zaliczce (czynnosc 45) -/
def n_pit_41_4i__2 : Norma :=
  { id := 18, podmiot := 11, modalnosc := obowiazek, czynnosc := 45,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 5: pobranie_ryczaltu_w_14_dni_od_podwyzszenia_kapitalu (czynnosc 31) -/
def n_pit_41_5 : Norma :=
  { id := 19, podmiot := 11, modalnosc := obowiazek, czynnosc := 31,
    warunki := [5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7: wplata_platnikowi_zaliczki_lub_ryczaltu_przed_udostepnieniem_swiadczenia_niepienieznego (czynnosc 80) -/
def n_pit_41_7 : Norma :=
  { id := 20, podmiot := 12, modalnosc := obowiazek, czynnosc := 80,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7a: przyjecie_wartosci_miesiecznej_swiadczenia_za_okres_dluzszy_niz_miesiac (czynnosc 53) -/
def n_pit_41_7a : Norma :=
  { id := 21, podmiot := 11, modalnosc := definicja, czynnosc := 53,
    warunki := [79, 81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7b: wplata_platnikowi_ryczaltu_do_10_dnia_miesiaca (czynnosc 78) -/
def n_pit_41_7b : Norma :=
  { id := 22, podmiot := 12, modalnosc := obowiazek, czynnosc := 78,
    warunki := [79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 7b: uznanie_wplaty_podatnika_za_podatek_pobrany_przez_platnika (czynnosc 73) -/
def n_pit_41_7b__2 : Norma :=
  { id := 23, podmiot := 3, modalnosc := definicja, czynnosc := 73,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 8: wplata_platnikowi_ryczaltu_od_dochodu_z_art_24_ust_5_pkt_7_8_i_art_30a_ust_1_pkt_13 (czynnosc 79) -/
def n_pit_41_8 : Norma :=
  { id := 24, podmiot := 12, modalnosc := obowiazek, czynnosc := 79,
    warunki := [7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9: pobranie_ryczaltu_na_zasadach_art_29_niezaleznie_od_miejsca_zamieszkania (czynnosc 30) -/
def n_pit_41_9 : Norma :=
  { id := 25, podmiot := 11, modalnosc := obowiazek, czynnosc := 30,
    warunki := [106, 93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9a: uwzglednienie_certyfikatu_rezydencji_bez_okresu_waznosci_przez_12_miesiecy (czynnosc 68) -/
def n_pit_41_9a : Norma :=
  { id := 26, podmiot := 11, modalnosc := obowiazek, czynnosc := 68,
    warunki := [1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9b: udokumentowanie_zmiany_miejsca_zamieszkania_nowym_certyfikatem (czynnosc 64) -/
def n_pit_41_9b : Norma :=
  { id := 27, podmiot := 12, modalnosc := obowiazek, czynnosc := 64,
    warunki := [128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9c: odpowiedzialnosc_podatnika_za_niepobranie_lub_zanizenie_podatku (czynnosc 15) -/
def n_pit_41_9c : Norma :=
  { id := 28, podmiot := 12, modalnosc := definicja, czynnosc := 15,
    warunki := [19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 9d: wylaczenie_art_41_ust_9a_i_9c_po_uzyskaniu_dokumentu_o_zmianie_miejsca_zamieszkania (czynnosc 94) -/
def n_pit_41_9d : Norma :=
  { id := 29, podmiot := 11, modalnosc := definicja, czynnosc := 94,
    warunki := [8, 19], bez := [], wyjatkiOd := [26, 28],
    szczegolnaWobec := [] }
/-- art. 41 § 9e: potwierdzenie_miejsca_zamieszkania_kopia_certyfikatu (czynnosc 35) -/
def n_pit_41_9e : Norma :=
  { id := 30, podmiot := 12, modalnosc := uprawnienie, czynnosc := 35,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 10: pobranie_podatku_w_dniu_przekazania_naleznosci_posiadaczowi_rachunku_zbiorczego (czynnosc 29) -/
def n_pit_41_10 : Norma :=
  { id := 31, podmiot := 3, modalnosc := obowiazek, czynnosc := 29,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 11: niestosowanie_kosztow_uzyskania_z_art_22_ust_9_pkt_1_3 (czynnosc 8) -/
def n_pit_41_11 : Norma :=
  { id := 32, podmiot := 11, modalnosc := obowiazek, czynnosc := 8,
    warunki := [42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12: pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji (czynnosc 21) -/
def n_pit_41_12 : Norma :=
  { id := 33, podmiot := 11, modalnosc := obowiazek, czynnosc := 21,
    warunki := [115], bez := [32], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12a: podmioty_powiazane_wg_art_23m_ust_1_pkt_4 (czynnosc 33) -/
def n_pit_41_12a : Norma :=
  { id := 34, podmiot := 3, modalnosc := definicja, czynnosc := 33,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12b: wylaczenie_art_41_ust_12_w_zakresie_opinii_o_stosowaniu_preferencji (czynnosc 93) -/
def n_pit_41_12b : Norma :=
  { id := 35, podmiot := 11, modalnosc := definicja, czynnosc := 93,
    warunki := [31], bez := [], wyjatkiOd := [33],
    szczegolnaWobec := [] }
/-- art. 41 § 12c: stosowanie_art_41_ust_12_do_naleznosci_niezakwalifikowanych_bez_przyczyn_ekonomicznych (czynnosc 61) -/
def n_pit_41_12c : Norma :=
  { id := 36, podmiot := 11, modalnosc := definicja, czynnosc := 61,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 12d: ustalenie_przekroczenia_kwoty_i_powiazan_z_ust_12 (czynnosc 65) -/
def n_pit_41_12d : Norma :=
  { id := 37, podmiot := 5, modalnosc := obowiazek, czynnosc := 65,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 13: przeliczenie_naleznosci_w_walucie_obcej_wg_kursu_nbp_z_dnia_poprzedzajacego_wyplate (czynnosc 43) -/
def n_pit_41_13 : Norma :=
  { id := 38, podmiot := 11, modalnosc := definicja, czynnosc := 43,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 14: domniemanie_przekroczenia_kwoty_2_mln_zl (czynnosc 5) -/
def n_pit_41_14 : Norma :=
  { id := 39, podmiot := 11, modalnosc := definicja, czynnosc := 5,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 15: wylaczenie_art_41_ust_12_po_zlozeniu_oswiadczenia_platnika (czynnosc 92) -/
def n_pit_41_15 : Norma :=
  { id := 40, podmiot := 11, modalnosc := definicja, czynnosc := 92,
    warunki := [45, 50, 125], bez := [], wyjatkiOd := [33],
    szczegolnaWobec := [] }
/-- art. 41 § 16: zlozenie_oswiadczenia_z_ust_15_przez_kierownika_jednostki (czynnosc 107) -/
def n_pit_41_16 : Norma :=
  { id := 41, podmiot := 1, modalnosc := obowiazek, czynnosc := 107,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 16: zlozenie_oswiadczenia_z_ust_15_przez_pelnomocnika (czynnosc 108) -/
def n_pit_41_16__2 : Norma :=
  { id := 42, podmiot := 4, modalnosc := zakaz, czynnosc := 108,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 17: zlozenie_oswiadczenia_z_ust_15_w_terminie_do_konca_drugiego_miesiaca (czynnosc 109) -/
def n_pit_41_17 : Norma :=
  { id := 43, podmiot := 11, modalnosc := obowiazek, czynnosc := 109,
    warunki := [64, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 20: pobieranie_ryczaltu_od_nadwyzki_ponad_2_mln_zl_z_pominieciem_preferencji (czynnosc 21) -/
def n_pit_41_20 : Norma :=
  { id := 44, podmiot := 11, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [115, 126, 3], bez := [], wyjatkiOd := [33],
    szczegolnaWobec := [] }
/-- art. 41 § 21: zlozenie_oswiadczenia_o_dalszych_wyplatach_do_konca_miesiaca_po_roku_podatkowym (czynnosc 105) -/
def n_pit_41_21 : Norma :=
  { id := 45, podmiot := 11, modalnosc := obowiazek, czynnosc := 105,
    warunki := [70, 58, 50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 22: wplata_podatku_z_ust_12_wraz_z_odsetkami_za_zwloke (czynnosc 81) -/
def n_pit_41_22 : Norma :=
  { id := 46, podmiot := 11, modalnosc := obowiazek, czynnosc := 81,
    warunki := [22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 23: stosowanie_art_41_ust_16_do_oswiadczenia_z_ust_21 (czynnosc 62) -/
def n_pit_41_23 : Norma :=
  { id := 47, podmiot := 11, modalnosc := definicja, czynnosc := 62,
    warunki := [39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 24: brak_obowiazku_poboru_podatku_od_odsetek_lub_dyskonta_od_listow_zastawnych_i_obligacji (czynnosc 1) -/
def n_pit_41_24 : Norma :=
  { id := 48, podmiot := 11, modalnosc := definicja, czynnosc := 1,
    warunki := [29], bez := [], wyjatkiOd := [5, 33],
    szczegolnaWobec := [] }
/-- art. 41 § 24a: zlozenie_oswiadczenia_o_nalezytej_starannosci_w_poinformowaniu_podmiotow_powiazanych (czynnosc 106) -/
def n_pit_41_24a : Norma :=
  { id := 49, podmiot := 0, modalnosc := obowiazek, czynnosc := 106,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 24a: wylaczenie_obowiazku_oswiadczenia_dla_skarbu_panstwa_jako_emitenta (czynnosc 98) -/
def n_pit_41_24a__2 : Norma :=
  { id := 50, podmiot := 0, modalnosc := definicja, czynnosc := 98,
    warunki := [10], bez := [], wyjatkiOd := [49],
    szczegolnaWobec := [] }
/-- art. 41 § 24b: zlozenie_oswiadczenia_z_ust_24a_jednokrotnie_do_dnia_wyplaty (czynnosc 110) -/
def n_pit_41_24b : Norma :=
  { id := 51, podmiot := 0, modalnosc := obowiazek, czynnosc := 110,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 24c: potwierdzenie_zlozenia_oswiadczenia_z_ust_24a (czynnosc 36) -/
def n_pit_41_24c : Norma :=
  { id := 52, podmiot := 0, modalnosc := obowiazek, czynnosc := 36,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 27: skladanie_oswiadczen_z_ust_15_21_24a_w_postaci_elektronicznej (czynnosc 54) -/
def n_pit_41_27 : Norma :=
  { id := 53, podmiot := 3, modalnosc := obowiazek, czynnosc := 54,
    warunki := [38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 28: okreslenie_rozporzadzeniem_sposobu_przesylania_oswiadczen_elektronicznie (czynnosc 17) -/
def n_pit_41_28 : Norma :=
  { id := 54, podmiot := 2, modalnosc := obowiazek, czynnosc := 17,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 29: wylaczenie_lub_ograniczenie_rozporzadzeniem_stosowania_art_41_ust_12 (czynnosc 96) -/
def n_pit_41_29 : Norma :=
  { id := 55, podmiot := 2, modalnosc := kompetencja, czynnosc := 96,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a: pobieranie_zaliczek_wedlug_wyzszej_stawki_ze_skali_na_wniosek_podatnika (czynnosc 26) -/
def n_pit_41a_0 : Norma :=
  { id := 56, podmiot := 11, modalnosc := obowiazek, czynnosc := 26,
    warunki := [97, 46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41b: odjecie_od_dochodu_kwoty_zwrotow_nienaleznych_swiadczen (czynnosc 9) -/
def n_pit_41b_0 : Norma :=
  { id := 57, podmiot := 11, modalnosc := obowiazek, czynnosc := 9,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 1: ustanowienie_przedstawiciela_podatkowego (czynnosc 66) -/
def n_pit_41c_1 : Norma :=
  { id := 58, podmiot := 7, modalnosc := obowiazek, czynnosc := 66,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 2: mozliwosc_bycia_przedstawicielem_podatkowym (czynnosc 6) -/
def n_pit_41c_2 : Norma :=
  { id := 59, podmiot := 3, modalnosc := definicja, czynnosc := 6,
    warunki := [68, 87], bez := [118, 59], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 3: ustanowienie_przedstawiciela_umowa_w_formie_pisemnej (czynnosc 67) -/
def n_pit_41c_3 : Norma :=
  { id := 60, podmiot := 7, modalnosc := obowiazek, czynnosc := 67,
    warunki := [89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 4: wykonywanie_obowiazkow_platnika_z_art_41_ust_4f_w_imieniu_spolki (czynnosc 89) -/
def n_pit_41c_4 : Norma :=
  { id := 61, podmiot := 6, modalnosc := obowiazek, czynnosc := 89,
    warunki := [89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 5: solidarna_odpowiedzialnosc_przedstawiciela_za_zobowiazanie_rozliczane_w_imieniu_spolki (czynnosc 55) -/
def n_pit_41c_5 : Norma :=
  { id := 62, podmiot := 6, modalnosc := definicja, czynnosc := 55,
    warunki := [130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 6: wylaczenie_obowiazku_przedstawiciela_dla_spolek_opodatkowanych_w_ue_lub_ewg (czynnosc 99) -/
def n_pit_41c_6 : Norma :=
  { id := 63, podmiot := 7, modalnosc := definicja, czynnosc := 99,
    warunki := [33], bez := [], wyjatkiOd := [58],
    szczegolnaWobec := [] }
/-- art. 41c § 7: podleganie_karze_pieniezne_za_nieustanowienie_przedstawiciela (czynnosc 32) -/
def n_pit_41c_7 : Norma :=
  { id := 64, podmiot := 7, modalnosc := definicja, czynnosc := 32,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 7: nalozenie_decyzja_kary_pienieznej_do_1_mln_zl (czynnosc 7) -/
def n_pit_41c_7__2 : Norma :=
  { id := 65, podmiot := 10, modalnosc := kompetencja, czynnosc := 7,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 9: odwolanie_od_decyzji_o_nalozeniu_kary_do_dyrektora_izby (czynnosc 16) -/
def n_pit_41c_9 : Norma :=
  { id := 66, podmiot := 7, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 1: wydanie_opinii_o_stosowaniu_preferencji (czynnosc 84) -/
def n_pit_41d_1 : Norma :=
  { id := 67, podmiot := 10, modalnosc := obowiazek, czynnosc := 84,
    warunki := [98, 103], bez := [65], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 2: zlozenie_wniosku_o_opinie_w_postaci_elektronicznej (czynnosc 111) -/
def n_pit_41d_2 : Norma :=
  { id := 68, podmiot := 8, modalnosc := obowiazek, czynnosc := 111,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 1: odmowa_wydania_opinii_przy_niespelnieniu_warunkow_umowy (czynnosc 12) -/
def n_pit_41d_3p1 : Norma :=
  { id := 69, podmiot := 10, modalnosc := definicja, czynnosc := 12,
    warunki := [26], bez := [], wyjatkiOd := [67],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 2: odmowa_wydania_opinii_przy_watpliwosciach_co_do_dokumentacji (czynnosc 14) -/
def n_pit_41d_3p2 : Norma :=
  { id := 70, podmiot := 10, modalnosc := definicja, czynnosc := 14,
    warunki := [92], bez := [], wyjatkiOd := [67],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 3: odmowa_wydania_opinii_przy_przypuszczeniu_unikania_opodatkowania (czynnosc 13) -/
def n_pit_41d_3p3 : Norma :=
  { id := 71, podmiot := 10, modalnosc := definicja, czynnosc := 13,
    warunki := [91], bez := [], wyjatkiOd := [67],
    szczegolnaWobec := [] }
/-- art. 41d § 3 pkt 4: odmowa_wydania_opinii_przy_braku_rzeczywistej_dzialalnosci_w_kraju_siedziby (czynnosc 11) -/
def n_pit_41d_3p4 : Norma :=
  { id := 72, podmiot := 10, modalnosc := definicja, czynnosc := 11,
    warunki := [90], bez := [], wyjatkiOd := [67],
    szczegolnaWobec := [] }
/-- art. 41d § 4: wniesienie_skargi_na_odmowe_wydania_opinii (czynnosc 77) -/
def n_pit_41d_4 : Norma :=
  { id := 73, podmiot := 8, modalnosc := uprawnienie, czynnosc := 77,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 4: pouczenie_wnioskodawcy_o_prawie_do_skargi (czynnosc 37) -/
def n_pit_41d_4__2 : Norma :=
  { id := 74, podmiot := 10, modalnosc := obowiazek, czynnosc := 37,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 5: wydanie_opinii_w_terminie_6_miesiecy_od_wplywu_wniosku (czynnosc 85) -/
def n_pit_41d_5 : Norma :=
  { id := 75, podmiot := 10, modalnosc := obowiazek, czynnosc := 85,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 6: wniesienie_oplaty_2000_zl_w_terminie_7_dni (czynnosc 76) -/
def n_pit_41d_6 : Norma :=
  { id := 76, podmiot := 8, modalnosc := obowiazek, czynnosc := 76,
    warunki := [124], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 6: pozostawienie_wniosku_bez_rozpatrzenia_przy_braku_oplaty (czynnosc 38) -/
def n_pit_41d_6__2 : Norma :=
  { id := 77, podmiot := 10, modalnosc := definicja, czynnosc := 38,
    warunki := [], bez := [95], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 7: poinformowanie_organu_o_istotnej_zmianie_okolicznosci_w_14_dni (czynnosc 34) -/
def n_pit_41d_7 : Norma :=
  { id := 78, podmiot := 8, modalnosc := obowiazek, czynnosc := 34,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 8 pkt 1: wygasniecie_opinii_po_36_miesiacach (czynnosc 86) -/
def n_pit_41d_8p1 : Norma :=
  { id := 79, podmiot := 10, modalnosc := definicja, czynnosc := 86,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 8 pkt 2: wygasniecie_opinii_po_poinformowaniu_o_zmianie_okolicznosci (czynnosc 87) -/
def n_pit_41d_8p2 : Norma :=
  { id := 80, podmiot := 10, modalnosc := definicja, czynnosc := 87,
    warunki := [86, 100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 8 pkt 3: wygasniecie_opinii_z_dniem_ustania_spelniania_warunkow_umowy (czynnosc 88) -/
def n_pit_41d_8p3 : Norma :=
  { id := 81, podmiot := 10, modalnosc := definicja, czynnosc := 88,
    warunki := [54, 99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 10: wlasciwosc_naczelnika_urzedu_wedlug_miejsca_zamieszkania_podatnika (czynnosc 74) -/
def n_pit_41d_10 : Norma :=
  { id := 82, podmiot := 10, modalnosc := definicja, czynnosc := 74,
    warunki := [77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 11: okreslenie_rozporzadzeniem_sposobu_przesylania_wniosku_o_opinie (czynnosc 18) -/
def n_pit_41d_11 : Norma :=
  { id := 83, podmiot := 2, modalnosc := obowiazek, czynnosc := 18,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41d § 12: odmienne_okreslenie_rozporzadzeniem_wlasciwosci_miejscowej_w_sprawach_opinii (czynnosc 10) -/
def n_pit_41d_12 : Norma :=
  { id := 84, podmiot := 2, modalnosc := kompetencja, czynnosc := 10,
    warunki := [88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1: przekazanie_pobranych_zaliczek_i_ryczaltu_do_20_dnia_miesiaca (czynnosc 41) -/
def n_pit_42_1 : Norma :=
  { id := 85, podmiot := 11, modalnosc := obowiazek, czynnosc := 41,
    warunki := [47, 52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1a: przeslanie_rocznych_deklaracji_do_konca_stycznia (czynnosc 52) -/
def n_pit_42_1a : Norma :=
  { id := 86, podmiot := 11, modalnosc := obowiazek, czynnosc := 52,
    warunki := [47, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2 pkt 1: przeslanie_podatnikowi_z_art_3_ust_1_i_urzedowi_imiennej_informacji_o_dochodzie (czynnosc 46) -/
def n_pit_42_2p1 : Norma :=
  { id := 87, podmiot := 11, modalnosc := obowiazek, czynnosc := 46,
    warunki := [48, 55], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2 pkt 2: przeslanie_podatnikowi_z_art_3_ust_2a_i_urzedowi_imiennej_informacji_do_konca_lutego (czynnosc 47) -/
def n_pit_42_2p2 : Norma :=
  { id := 88, podmiot := 11, modalnosc := obowiazek, czynnosc := 47,
    warunki := [48, 56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 3: zlozenie_informacji_z_ust_2_pkt_2_w_dniu_zaprzestania_dzialalnosci (czynnosc 104) -/
def n_pit_42_3 : Norma :=
  { id := 89, podmiot := 11, modalnosc := obowiazek, czynnosc := 104,
    warunki := [121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 4: sporzadzenie_i_przeslanie_imiennej_informacji_w_14_dni_od_wniosku_podatnika (czynnosc 56) -/
def n_pit_42_4 : Norma :=
  { id := 90, podmiot := 11, modalnosc := obowiazek, czynnosc := 56,
    warunki := [43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 5: sporzadzenie_informacji_o_swiadczeniach_zwolnionych_z_art_21_ust_1_pkt_46_148_152_154 (czynnosc 57) -/
def n_pit_42_5 : Norma :=
  { id := 91, podmiot := 11, modalnosc := obowiazek, czynnosc := 57,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 6: sporzadzenie_informacji_z_ust_2_pkt_2_przy_niepobraniu_podatku_na_podstawie_umowy (czynnosc 59) -/
def n_pit_42_6 : Norma :=
  { id := 92, podmiot := 11, modalnosc := obowiazek, czynnosc := 59,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 8: wylaczenie_obowiazkow_informacyjnych_wobec_osob_uprawnionych_z_rachunkow_zbiorczych_o_nieujawnionej_tozsamosci (czynnosc 97) -/
def n_pit_42_8 : Norma :=
  { id := 93, podmiot := 11, modalnosc := definicja, czynnosc := 97,
    warunki := [108, 83], bez := [], wyjatkiOd := [87, 88, 89, 90, 91, 92],
    szczegolnaWobec := [] }
/-- art. 42 § 9: zawiadomienie_o_wartosci_i_rodzaju_wyplat_bez_poboru_podatku_powyzej_progu (czynnosc 103) -/
def n_pit_42_9 : Norma :=
  { id := 94, podmiot := 11, modalnosc := obowiazek, czynnosc := 103,
    warunki := [115, 114], bez := [132], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 9a: wylaczenie_zawiadomienia_z_ust_9_przy_kwocie_do_500_tys_zl (czynnosc 100) -/
def n_pit_42_9a : Norma :=
  { id := 95, podmiot := 11, modalnosc := definicja, czynnosc := 100,
    warunki := [16], bez := [], wyjatkiOd := [94],
    szczegolnaWobec := [] }
/-- art. 42 § 10: zlozenie_zawiadomienia_z_ust_9_do_20_dnia_miesiaca (czynnosc 112) -/
def n_pit_42_10 : Norma :=
  { id := 96, podmiot := 11, modalnosc := obowiazek, czynnosc := 112,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42a § 1: sporzadzenie_informacji_o_wyplatach_z_art_20_ust_1_przy_braku_obowiazku_poboru (czynnosc 58) -/
def n_pit_42a_1 : Norma :=
  { id := 97, podmiot := 11, modalnosc := obowiazek, czynnosc := 58,
    warunki := [107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42a § 2: stosowanie_art_42a_ust_1_do_rolnika_wyplacajacego_wynagrodzenie_za_pomoc_przy_zbiorach (czynnosc 63) -/
def n_pit_42a_2 : Norma :=
  { id := 98, podmiot := 3, modalnosc := definicja, czynnosc := 63,
    warunki := [67], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 1: pobor_zaliczki_od_swiadczen_z_art_12_wyplacanych_za_zaklad_pracy (czynnosc 28) -/
def n_pit_42e_1 : Norma :=
  { id := 99, podmiot := 11, modalnosc := obowiazek, czynnosc := 28,
    warunki := [109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 2 pkt 1: uwzglednienie_kosztow_uzyskania_przy_obliczaniu_zaliczki_z_art_42e (czynnosc 69) -/
def n_pit_42e_2p1 : Norma :=
  { id := 100, podmiot := 11, modalnosc := obowiazek, czynnosc := 69,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 2 pkt 2: uwzglednienie_skladek_na_ubezpieczenie_spoleczne_przy_obliczaniu_zaliczki_z_art_42e (czynnosc 71) -/
def n_pit_42e_2p2 : Norma :=
  { id := 101, podmiot := 11, modalnosc := obowiazek, czynnosc := 71,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 4: przekazanie_zaliczek_z_art_42e_do_20_dnia_miesiaca (czynnosc 42) -/
def n_pit_42e_4 : Norma :=
  { id := 102, podmiot := 11, modalnosc := obowiazek, czynnosc := 42,
    warunki := [53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 5: przeslanie_rocznej_deklaracji_z_art_42e_do_konca_stycznia (czynnosc 51) -/
def n_pit_42e_5 : Norma :=
  { id := 103, podmiot := 11, modalnosc := obowiazek, czynnosc := 51,
    warunki := [49, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42e § 6: przeslanie_podatnikowi_i_urzedowi_imiennych_informacji_z_art_42e (czynnosc 44) -/
def n_pit_42e_6 : Norma :=
  { id := 104, podmiot := 11, modalnosc := obowiazek, czynnosc := 44,
    warunki := [49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 1: uznanie_przedsiebiorstwa_w_spadku_za_platnika (czynnosc 72) -/
def n_pit_42f_1 : Norma :=
  { id := 105, podmiot := 3, modalnosc := definicja, czynnosc := 72,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 2: wykonywanie_obowiazkow_z_art_42a_przez_przedsiebiorstwo_w_spadku (czynnosc 91) -/
def n_pit_42f_2 : Norma :=
  { id := 106, podmiot := 3, modalnosc := obowiazek, czynnosc := 91,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 3: wykonywanie_obowiazkow_przedsiebiorstwa_w_spadku_przez_zarzadce_sukcesyjnego (czynnosc 90) -/
def n_pit_42f_3 : Norma :=
  { id := 107, podmiot := 9, modalnosc := obowiazek, czynnosc := 90,
    warunki := [62, 116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 4: uwzglednienie_kwot_od_poczatku_roku_podatkowego_w_deklaracjach_przedsiebiorstwa_w_spadku (czynnosc 70) -/
def n_pit_42f_4 : Norma :=
  { id := 108, podmiot := 11, modalnosc := obowiazek, czynnosc := 70,
    warunki := [69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42f § 5: wylaczenie_art_42f_gdy_zmarly_byl_wspolnikiem_spolki_cywilnej (czynnosc 95) -/
def n_pit_42f_5 : Norma :=
  { id := 109, podmiot := 3, modalnosc := definicja, czynnosc := 95,
    warunki := [127], bez := [], wyjatkiOd := [105, 106, 107, 108],
    szczegolnaWobec := [] }
/-- art. 42f § 7: wlasciwosc_urzedu_skarbowego_dla_przedsiebiorstwa_w_spadku (czynnosc 75) -/
def n_pit_42f_7 : Norma :=
  { id := 110, podmiot := 3, modalnosc := definicja, czynnosc := 75,
    warunki := [62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 1 pkt 1: przeslanie_rocznego_obliczenia_podatku_urzedowi_do_konca_stycznia (czynnosc 50) -/
def n_pit_42g_1p1 : Norma :=
  { id := 111, podmiot := 11, modalnosc := obowiazek, czynnosc := 50,
    warunki := [44, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 1 pkt 2: przeslanie_rocznego_obliczenia_podatku_podatnikowi_do_konca_lutego (czynnosc 49) -/
def n_pit_42g_1p2 : Norma :=
  { id := 112, podmiot := 11, modalnosc := obowiazek, czynnosc := 49,
    warunki := [44, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42g § 2: przeslanie_rocznego_obliczenia_i_informacji_w_dniu_zaprzestania_dzialalnosci (czynnosc 48) -/
def n_pit_42g_2 : Norma :=
  { id := 113, podmiot := 11, modalnosc := obowiazek, czynnosc := 48,
    warunki := [120], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: PIT, obowiazki platnikow (art. 41-42g) (kolejność jak w data/norms/pit_obowiazki_platnikow.json). -/
def normyKC : List Norma :=
  [n_pit_41_1,
   n_pit_41_1b,
   n_pit_41_2,
   n_pit_41_2a,
   n_pit_41_2b,
   n_pit_41_4,
   n_pit_41_4aa,
   n_pit_41_4ab,
   n_pit_41_4c,
   n_pit_41_4ca,
   n_pit_41_4d,
   n_pit_41_4da,
   n_pit_41_4da__2,
   n_pit_41_4e,
   n_pit_41_4f,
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
   n_pit_41_9c,
   n_pit_41_9d,
   n_pit_41_9e,
   n_pit_41_10,
   n_pit_41_11,
   n_pit_41_12,
   n_pit_41_12a,
   n_pit_41_12b,
   n_pit_41_12c,
   n_pit_41_12d,
   n_pit_41_13,
   n_pit_41_14,
   n_pit_41_15,
   n_pit_41_16,
   n_pit_41_16__2,
   n_pit_41_17,
   n_pit_41_20,
   n_pit_41_21,
   n_pit_41_22,
   n_pit_41_23,
   n_pit_41_24,
   n_pit_41_24a,
   n_pit_41_24a__2,
   n_pit_41_24b,
   n_pit_41_24c,
   n_pit_41_27,
   n_pit_41_28,
   n_pit_41_29,
   n_pit_41a_0,
   n_pit_41b_0,
   n_pit_41c_1,
   n_pit_41c_2,
   n_pit_41c_3,
   n_pit_41c_4,
   n_pit_41c_5,
   n_pit_41c_6,
   n_pit_41c_7,
   n_pit_41c_7__2,
   n_pit_41c_9,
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
   n_pit_41d_8p2,
   n_pit_41d_8p3,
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
   n_pit_42_9a,
   n_pit_42_10,
   n_pit_42a_1,
   n_pit_42a_2,
   n_pit_42e_1,
   n_pit_42e_2p1,
   n_pit_42e_2p2,
   n_pit_42e_4,
   n_pit_42e_5,
   n_pit_42e_6,
   n_pit_42f_1,
   n_pit_42f_2,
   n_pit_42f_3,
   n_pit_42f_4,
   n_pit_42f_5,
   n_pit_42f_7,
   n_pit_42g_1p1,
   n_pit_42g_1p2,
   n_pit_42g_2]

end PlLaw.PIT
