import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kpc_zabezpieczenie.json. Nie edytować ręcznie.

Podmioty: 0=inny:malzonek_obowiazanego, 1=inny:obowiazany, 2=inny:ogol_adresatow, 3=inny:organ_wykonujacy_zabezpieczenie, 4=inny:przewodniczacy, 5=inny:referendarz_sadowy, 6=inny:sad, 7=inny:sad_prowadzacy_ksiege_wieczysta, 8=inny:spoldzielnia_mieszkaniowa, 9=inny:strona_lub_uczestnik_postepowania, 10=inny:uprawniony, 11=inny:wnioskodawca, 12=inny:zarzadca
-/

namespace PlLaw.KPC

open Modalnosc

/-- art. 730 § 1: zadanie_udzielenia_zabezpieczenia (czynnosc 98) -/
def n_kpc_730_1 : Norma :=
  { id := 0, podmiot := 2, modalnosc := uprawnienie, czynnosc := 98,
    warunki := [46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730 § 2: udzielenie_zabezpieczenia_po_uzyskaniu_tytulu_wykonawczego (czynnosc 49) -/
def n_kpc_730_2__3 : Norma :=
  { id := 1, podmiot := 6, modalnosc := zakaz, czynnosc := 49,
    warunki := [70], bez := [55], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 1: zadanie_udzielenia_zabezpieczenia_przez_strone (czynnosc 99) -/
def n_kpc_730_1_1 : Norma :=
  { id := 2, podmiot := 9, modalnosc := uprawnienie, czynnosc := 99,
    warunki := [63, 62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 1^1: uwzglednienie_prawdopodobienstwa_uniewaznienia_prawa_wylacznego (czynnosc 64) -/
def n_kpc_730_1_1_1 : Norma :=
  { id := 3, podmiot := 6, modalnosc := obowiazek, czynnosc := 64,
    warunki := [47, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 1^1: ustalenie_prawdopodobienstwa_uniewaznienia_na_podstawie_informacji_stron (czynnosc 61) -/
def n_kpc_730_1_1_1__2 : Norma :=
  { id := 4, podmiot := 6, modalnosc := obowiazek, czynnosc := 61,
    warunki := [47, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 1^1: wylaczenie_ustalenia_na_podstawie_informacji_stron (czynnosc 85) -/
def n_kpc_730_1_1_1__3 : Norma :=
  { id := 5, podmiot := 6, modalnosc := definicja, czynnosc := 85,
    warunki := [47, 22], bez := [], wyjatkiOd := [4],
    szczegolnaWobec := [] }
/-- art. 730^1 § 2: interes_prawny_w_udzieleniu_zabezpieczenia (czynnosc 9) -/
def n_kpc_730_1_2 : Norma :=
  { id := 6, podmiot := 2, modalnosc := definicja, czynnosc := 9,
    warunki := [], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 2^1: uprawdopodobnienie_interesu_prawnego_przy_transakcji_handlowej (czynnosc 59) -/
def n_kpc_730_1_2_1 : Norma :=
  { id := 7, podmiot := 2, modalnosc := definicja, czynnosc := 59,
    warunki := [37, 71, 10, 61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 3: uwzglednienie_interesow_stron_przy_wyborze_sposobu_zabezpieczenia (czynnosc 63) -/
def n_kpc_730_1_3 : Norma :=
  { id := 8, podmiot := 6, modalnosc := obowiazek, czynnosc := 63,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 730^1 § 3: obciazenie_obowiazanego_ponad_potrzebe_przy_wyborze_sposobu_zabezpieczenia (czynnosc 15) -/
def n_kpc_730_1_3__2 : Norma :=
  { id := 9, podmiot := 6, modalnosc := zakaz, czynnosc := 15,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 731: udzielenie_zabezpieczenia_zmierzajacego_do_zaspokojenia_roszczenia (czynnosc 50) -/
def n_kpc_731_0 : Norma :=
  { id := 10, podmiot := 6, modalnosc := zakaz, czynnosc := 50,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 731: udzielenie_zabezpieczenia_zmierzajacego_do_zaspokojenia_roszczenia (czynnosc 50) -/
def n_kpc_731_0__2 : Norma :=
  { id := 11, podmiot := 6, modalnosc := uprawnienie, czynnosc := 50,
    warunki := [67], bez := [], wyjatkiOd := [10],
    szczegolnaWobec := [] }
/-- art. 733 § 1: wyznaczenie_terminu_na_wniesienie_pisma_wszczynajacego_postepowanie (czynnosc 91) -/
def n_kpc_733_1 : Norma :=
  { id := 12, podmiot := 6, modalnosc := obowiazek, czynnosc := 91,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 733 § 1: wyznaczenie_terminu_przekraczajacego_dwa_tygodnie (czynnosc 92) -/
def n_kpc_733_1__2 : Norma :=
  { id := 13, podmiot := 6, modalnosc := zakaz, czynnosc := 92,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 733 § 2: wyznaczenie_terminu_przekraczajacego_dwa_tygodnie (czynnosc 92) -/
def n_kpc_733_2 : Norma :=
  { id := 14, podmiot := 6, modalnosc := uprawnienie, czynnosc := 92,
    warunki := [92, 98], bez := [], wyjatkiOd := [13],
    szczegolnaWobec := [] }
/-- art. 733 § 2: wskazanie_terminu_dluzszego_niz_szesc_miesiecy_do_roku (czynnosc 75) -/
def n_kpc_733_2__2 : Norma :=
  { id := 15, podmiot := 6, modalnosc := uprawnienie, czynnosc := 75,
    warunki := [69, 98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 734: wlasciwosc_sadu_pierwszej_instancji_do_udzielenia_zabezpieczenia (czynnosc 67) -/
def n_kpc_734_0 : Norma :=
  { id := 16, podmiot := 6, modalnosc := kompetencja, czynnosc := 67,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 734: wlasciwosc_sadu_miejsca_wykonania_zabezpieczenia (czynnosc 66) -/
def n_kpc_734_0__2 : Norma :=
  { id := 17, podmiot := 6, modalnosc := kompetencja, czynnosc := 66,
    warunki := [12, 84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 734: wlasciwosc_sadu_rejonowego_dla_m_st_warszawy (czynnosc 68) -/
def n_kpc_734_0__3 : Norma :=
  { id := 18, podmiot := 6, modalnosc := kompetencja, czynnosc := 68,
    warunki := [12], bez := [24], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 734: rozpoznanie_wniosku_zgloszonego_w_toku_przez_sad_instancji_w_ktorej_toczy_sie_postepowanie (czynnosc 38) -/
def n_kpc_734_0__4 : Norma :=
  { id := 19, podmiot := 6, modalnosc := kompetencja, czynnosc := 38,
    warunki := [78], bez := [35], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 734: orzeczenie_o_zabezpieczeniu_przez_sad_pierwszej_instancji (czynnosc 22) -/
def n_kpc_734_0__5 : Norma :=
  { id := 20, podmiot := 6, modalnosc := kompetencja, czynnosc := 22,
    warunki := [78, 36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735 § 2: wydanie_postanowienia_o_zabezpieczeniu_w_skladzie_jednego_sedziego (czynnosc 79) -/
def n_kpc_735_2 : Norma :=
  { id := 21, podmiot := 6, modalnosc := uprawnienie, czynnosc := 79,
    warunki := [48, 42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735^1 § 1: wydanie_postanowienia_o_zabezpieczeniu_przez_referendarza (czynnosc 78) -/
def n_kpc_735_1_1 : Norma :=
  { id := 22, podmiot := 5, modalnosc := kompetencja, czynnosc := 78,
    warunki := [97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735^1 § 1: podjecie_czynnosci_zastrzezonych_dla_sadu_z_art_751 (czynnosc 27) -/
def n_kpc_735_1_1__2 : Norma :=
  { id := 23, podmiot := 5, modalnosc := zakaz, czynnosc := 27,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735^1 § 2: wylaczenie_kompetencji_referendarza_przy_zarzadzie_przymusowym (czynnosc 83) -/
def n_kpc_735_1_2 : Norma :=
  { id := 24, podmiot := 5, modalnosc := definicja, czynnosc := 83,
    warunki := [95], bez := [], wyjatkiOd := [22],
    szczegolnaWobec := [] }
/-- art. 735^1 § 3: stosowanie_art_767_3a_do_skargi_na_postanowienie_referendarza (czynnosc 46) -/
def n_kpc_735_1_3 : Norma :=
  { id := 25, podmiot := 2, modalnosc := definicja, czynnosc := 46,
    warunki := [45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735^1 § 3: rozpoznanie_skargi_na_postanowienie_referendarza_w_terminie_tygodnia (czynnosc 35) -/
def n_kpc_735_1_3__2 : Norma :=
  { id := 26, podmiot := 6, modalnosc := obowiazek, czynnosc := 35,
    warunki := [45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 1 pkt 1: wskazanie_sposobu_zabezpieczenia_we_wniosku (czynnosc 72) -/
def n_kpc_736_1p1 : Norma :=
  { id := 27, podmiot := 11, modalnosc := obowiazek, czynnosc := 72,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 1 pkt 1: wskazanie_sumy_zabezpieczenia_we_wniosku (czynnosc 73) -/
def n_kpc_736_1p1__2 : Norma :=
  { id := 28, podmiot := 11, modalnosc := obowiazek, czynnosc := 73,
    warunki := [74, 44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 1 pkt 2: uprawdopodobnienie_okolicznosci_uzasadniajacych_wniosek (czynnosc 60) -/
def n_kpc_736_1p2 : Norma :=
  { id := 29, podmiot := 11, modalnosc := obowiazek, czynnosc := 60,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 3: wskazanie_sumy_zabezpieczenia_wyzszej_niz_roszczenie_z_odsetkami_i_kosztami_wykonania (czynnosc 74) -/
def n_kpc_736_3 : Norma :=
  { id := 30, podmiot := 11, modalnosc := zakaz, czynnosc := 74,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 3: objecie_sumy_zabezpieczenia_przewidywanymi_kosztami_postepowania (czynnosc 16) -/
def n_kpc_736_3__2 : Norma :=
  { id := 31, podmiot := 11, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 736 § 4: umieszczenie_sumy_zabezpieczenia_na_rachunku_depozytowym_MF (czynnosc 52) -/
def n_kpc_736_4 : Norma :=
  { id := 32, podmiot := 1, modalnosc := obowiazek, czynnosc := 52,
    warunki := [112], bez := [40], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 737: rozpoznanie_wniosku_o_zabezpieczenie_w_terminie_tygodnia (czynnosc 37) -/
def n_kpc_737_0 : Norma :=
  { id := 33, podmiot := 6, modalnosc := obowiazek, czynnosc := 37,
    warunki := [80], bez := [41], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 737: wyznaczenie_rozprawy_w_terminie_miesiaca_od_wplywu_wniosku (czynnosc 90) -/
def n_kpc_737_0__2 : Norma :=
  { id := 34, podmiot := 6, modalnosc := obowiazek, czynnosc := 90,
    warunki := [80, 68], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 738: rozpoznanie_wniosku_o_zabezpieczenie_w_jego_granicach_na_podstawie_materialu_sprawy (czynnosc 36) -/
def n_kpc_738_0 : Norma :=
  { id := 35, podmiot := 6, modalnosc := obowiazek, czynnosc := 36,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 739 § 1: pierwszenstwo_zaspokojenia_z_kaucji_po_kosztach_egzekucyjnych (czynnosc 25) -/
def n_kpc_739_1__2 : Norma :=
  { id := 36, podmiot := 1, modalnosc := uprawnienie, czynnosc := 25,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 739 § 2: uzaleznienie_wykonania_zabezpieczenia_od_kaucji (czynnosc 65) -/
def n_kpc_739_2 : Norma :=
  { id := 37, podmiot := 6, modalnosc := zakaz, czynnosc := 65,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 739 § 2: uzaleznienie_wykonania_zabezpieczenia_od_kaucji (czynnosc 65) -/
def n_kpc_739_2__2 : Norma :=
  { id := 38, podmiot := 6, modalnosc := zakaz, czynnosc := 65,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 739 § 2: uzaleznienie_wykonania_zabezpieczenia_od_kaucji (czynnosc 65) -/
def n_kpc_739_2__3 : Norma :=
  { id := 39, podmiot := 6, modalnosc := zakaz, czynnosc := 65,
    warunki := [90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 1: doreczenie_postanowienia_wylacznie_uprawnionemu (czynnosc 8) -/
def n_kpc_740_1 : Norma :=
  { id := 40, podmiot := 6, modalnosc := obowiazek, czynnosc := 8,
    warunki := [28], bez := [39], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 1: doreczenie_obowiazanemu_postanowienia_rownoczesnie_z_przystapieniem_do_wykonania (czynnosc 4) -/
def n_kpc_740_1__2 : Norma :=
  { id := 41, podmiot := 3, modalnosc := obowiazek, czynnosc := 4,
    warunki := [26], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 2: doreczenie_obowiazanemu_zazalenia_uprawnionego_i_postanowienia_sadu_drugiej_instancji (czynnosc 5) -/
def n_kpc_740_2 : Norma :=
  { id := 42, podmiot := 6, modalnosc := zakaz, czynnosc := 5,
    warunki := [29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 3: doreczenie_obowiazanemu_postanowienia_przez_zarzadce (czynnosc 3) -/
def n_kpc_740_3 : Norma :=
  { id := 43, podmiot := 12, modalnosc := obowiazek, czynnosc := 3,
    warunki := [94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 3: doreczenie_postanowienia_o_zabezpieczeniu_przez_komornika (czynnosc 6) -/
def n_kpc_740_3__2 : Norma :=
  { id := 44, podmiot := 3, modalnosc := obowiazek, czynnosc := 6,
    warunki := [94, 16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740 § 4: doreczenie_obowiazanemu_postanowienia_o_hipotece_przymusowej (czynnosc 2) -/
def n_kpc_740_4 : Norma :=
  { id := 45, podmiot := 7, modalnosc := obowiazek, czynnosc := 2,
    warunki := [93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 741 § 1: wniesienie_zazalenia_na_postanowienie_sadu_pierwszej_instancji_o_zabezpieczeniu (czynnosc 71) -/
def n_kpc_741_1 : Norma :=
  { id := 46, podmiot := 9, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 741 § 1: wniesienie_zazalenia_na_postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia (czynnosc 70) -/
def n_kpc_741_1__2 : Norma :=
  { id := 47, podmiot := 9, modalnosc := uprawnienie, czynnosc := 70,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 741 § 1: wniesienie_zazalenia_na_postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia (czynnosc 70) -/
def n_kpc_741_1__3 : Norma :=
  { id := 48, podmiot := 9, modalnosc := zakaz, czynnosc := 70,
    warunki := [34], bez := [], wyjatkiOd := [47],
    szczegolnaWobec := [] }
/-- art. 741 § 2: wniesienie_zazalenia_do_innego_skladu_sadu_drugiej_instancji (czynnosc 69) -/
def n_kpc_741_2__2 : Norma :=
  { id := 49, podmiot := 9, modalnosc := uprawnienie, czynnosc := 69,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742 § 1: zadanie_uchylenia_lub_zmiany_prawomocnego_postanowienia_o_zabezpieczeniu (czynnosc 97) -/
def n_kpc_742_1 : Norma :=
  { id := 50, podmiot := 1, modalnosc := uprawnienie, czynnosc := 97,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742 § 1: upadek_zabezpieczenia_po_zlozeniu_sumy_zabezpieczenia (czynnosc 57) -/
def n_kpc_742_1__2 : Norma :=
  { id := 51, podmiot := 2, modalnosc := definicja, czynnosc := 57,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742 § 2: wysluchanie_uprawnionego_przed_uchyleniem_lub_ograniczeniem_zabezpieczenia (czynnosc 88) -/
def n_kpc_742_2 : Norma :=
  { id := 52, podmiot := 6, modalnosc := obowiazek, czynnosc := 88,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742 § 3: wstrzymanie_wykonania_postanowienia_uchylajacego_przez_zazalenie (czynnosc 76) -/
def n_kpc_742_3 : Norma :=
  { id := 53, podmiot := 2, modalnosc := definicja, czynnosc := 76,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742 § 4: wylaczenie_obowiazku_wysluchania_uprawnionego (czynnosc 84) -/
def n_kpc_742_4 : Norma :=
  { id := 54, podmiot := 6, modalnosc := definicja, czynnosc := 84,
    warunki := [58], bez := [], wyjatkiOd := [52],
    szczegolnaWobec := [] }
/-- art. 742 § 4: wylaczenie_wstrzymania_wykonania_przez_zazalenie (czynnosc 86) -/
def n_kpc_742_4__2 : Norma :=
  { id := 55, podmiot := 2, modalnosc := definicja, czynnosc := 86,
    warunki := [58], bez := [], wyjatkiOd := [53],
    szczegolnaWobec := [] }
/-- art. 743 § 1: stosowanie_przepisow_o_egzekucji_do_wykonania_zabezpieczenia (czynnosc 47) -/
def n_kpc_743_1 : Norma :=
  { id := 56, podmiot := 2, modalnosc := definicja, czynnosc := 47,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743 § 1: nadanie_klauzuli_wykonalnosci_z_urzedu_postanowieniu_o_zabezpieczeniu (czynnosc 11) -/
def n_kpc_743_1__2 : Norma :=
  { id := 57, podmiot := 6, modalnosc := obowiazek, czynnosc := 11,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743 § 1: wylaczenie_art_773_774_przy_zbiegu_zabezpieczen (czynnosc 82) -/
def n_kpc_743_1__3 : Norma :=
  { id := 58, podmiot := 2, modalnosc := definicja, czynnosc := 82,
    warunki := [107], bez := [86], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743 § 2: stosowanie_przepisow_o_innym_sposobie_wykonania_zabezpieczenia (czynnosc 48) -/
def n_kpc_743_2 : Norma :=
  { id := 59, podmiot := 2, modalnosc := definicja, czynnosc := 48,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743 § 2: zaopatrzenie_postanowienia_we_wzmianke_o_wykonalnosci_z_urzedu (czynnosc 100) -/
def n_kpc_743_2__2 : Norma :=
  { id := 60, podmiot := 4, modalnosc := obowiazek, czynnosc := 100,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743 § 3: nadanie_klauzuli_lub_wzmianki_o_wykonalnosci_po_zlozeniu_kaucji (czynnosc 10) -/
def n_kpc_743_3 : Norma :=
  { id := 61, podmiot := 6, modalnosc := obowiazek, czynnosc := 10,
    warunki := [85, 110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 1: podstawa_wykonania_zabezpieczenia_na_majatku_wspolnym (czynnosc 29) -/
def n_kpc_743_1_1 : Norma :=
  { id := 62, podmiot := 2, modalnosc := definicja, czynnosc := 29,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 2: sprzeciw_malzonka_wobec_wykonania_zabezpieczenia (czynnosc 41) -/
def n_kpc_743_1_2 : Norma :=
  { id := 63, podmiot := 0, modalnosc := uprawnienie, czynnosc := 41,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 2: zawiadomienie_uprawnionego_o_sprzeciwie_malzonka (czynnosc 101) -/
def n_kpc_743_1_2__2 : Norma :=
  { id := 64, podmiot := 3, modalnosc := obowiazek, czynnosc := 101,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 3: brak_wstrzymania_wykonania_zabezpieczenia_przez_sprzeciw_malzonka (czynnosc 0) -/
def n_kpc_743_1_3 : Norma :=
  { id := 65, podmiot := 2, modalnosc := definicja, czynnosc := 0,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 3: wstrzymanie_wyplaty_pieniedzy_uzyskanych_w_postepowaniu_zabezpieczajacym (czynnosc 77) -/
def n_kpc_743_1_3__2 : Norma :=
  { id := 66, podmiot := 3, modalnosc := obowiazek, czynnosc := 77,
    warunki := [51, 91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 4: wystapienie_o_klauzule_wykonalnosci_przeciwko_malzonkowi_obowiazanego (czynnosc 89) -/
def n_kpc_743_1_4 : Norma :=
  { id := 67, podmiot := 10, modalnosc := uprawnienie, czynnosc := 89,
    warunki := [51, 106, 53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 4: upadek_zabezpieczenia_na_majatku_wspolnym_przy_niewystapieniu_o_klauzule (czynnosc 55) -/
def n_kpc_743_1_4__2 : Norma :=
  { id := 68, podmiot := 2, modalnosc := definicja, czynnosc := 55,
    warunki := [51], bez := [87], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743^1 § 4: upadek_zabezpieczenia_na_majatku_wspolnym_po_oddaleniu_wniosku_o_klauzule (czynnosc 54) -/
def n_kpc_743_1_4__3 : Norma :=
  { id := 69, podmiot := 2, modalnosc := definicja, czynnosc := 54,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 744 § 1: upadek_zabezpieczenia_po_prawomocnym_zakonczeniu_sprawy_bez_uwzglednienia_roszczenia (czynnosc 56) -/
def n_kpc_744_1 : Norma :=
  { id := 70, podmiot := 2, modalnosc := definicja, czynnosc := 56,
    warunki := [38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 744 § 2: upadek_zabezpieczenia_udzielonego_przed_wszczeciem_postepowania (czynnosc 58) -/
def n_kpc_744_2 : Norma :=
  { id := 71, podmiot := 2, modalnosc := definicja, czynnosc := 58,
    warunki := [92, 64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 744 § 3: stosowanie_art_754_1_par_3_przy_upadku_zabezpieczenia (czynnosc 45) -/
def n_kpc_744_3 : Norma :=
  { id := 72, podmiot := 2, modalnosc := definicja, czynnosc := 45,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 745 § 1: rozstrzygniecie_o_kosztach_zabezpieczenia_w_orzeczeniu_konczacym_postepowanie (czynnosc 39) -/
def n_kpc_745_1 : Norma :=
  { id := 73, podmiot := 6, modalnosc := obowiazek, czynnosc := 39,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 745 § 1: rozstrzygniecie_o_pozniej_powstalych_kosztach_zabezpieczenia_na_wniosek (czynnosc 40) -/
def n_kpc_745_1__2 : Norma :=
  { id := 74, podmiot := 6, modalnosc := obowiazek, czynnosc := 40,
    warunki := [76, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 745 § 2: zlozenie_wniosku_o_przyznanie_kosztow_zabezpieczenia (czynnosc 104) -/
def n_kpc_745_2 : Norma :=
  { id := 75, podmiot := 1, modalnosc := uprawnienie, czynnosc := 104,
    warunki := [92, 65, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 745 § 2: zlozenie_wniosku_o_przyznanie_kosztow_zabezpieczenia_przez_uprawnionego (czynnosc 105) -/
def n_kpc_745_2__2 : Norma :=
  { id := 76, podmiot := 10, modalnosc := uprawnienie, czynnosc := 105,
    warunki := [18, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 1: roszczenie_o_naprawienie_szkody_wyrzadzonej_wykonaniem_zabezpieczenia (czynnosc 34) -/
def n_kpc_746_1 : Norma :=
  { id := 77, podmiot := 1, modalnosc := uprawnienie, czynnosc := 34,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 1: wygasniecie_roszczenia_o_naprawienie_szkody_z_zabezpieczenia (czynnosc 80) -/
def n_kpc_746_1__2 : Norma :=
  { id := 78, podmiot := 2, modalnosc := definicja, czynnosc := 80,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 1^1: poczatek_biegu_terminu_roku_po_skardze_kasacyjnej (czynnosc 26) -/
def n_kpc_746_1_1 : Norma :=
  { id := 79, podmiot := 2, modalnosc := definicja, czynnosc := 26,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 2: ponoszenie_solidarnej_odpowiedzialnosci_za_szkode_z_zabezpieczenia (czynnosc 31) -/
def n_kpc_746_2 : Norma :=
  { id := 80, podmiot := 10, modalnosc := obowiazek, czynnosc := 31,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 3: zwrot_kaucji_uprawnionemu (czynnosc 107) -/
def n_kpc_746_3 : Norma :=
  { id := 81, podmiot := 6, modalnosc := obowiazek, czynnosc := 107,
    warunki := [77, 14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 747 pkt 1: zabezpieczenie_roszczenia_pienieznego_przez_zajecie_ruchomosci_lub_wierzytelnosci (czynnosc 95) -/
def n_kpc_747_p1 : Norma :=
  { id := 82, podmiot := 6, modalnosc := uprawnienie, czynnosc := 95,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 747 pkt 4: zabezpieczenie_roszczenia_pienieznego_przez_hipoteke_morska (czynnosc 94) -/
def n_kpc_747_p4 : Norma :=
  { id := 83, podmiot := 6, modalnosc := uprawnienie, czynnosc := 94,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 747 pkt 6: zabezpieczenie_roszczenia_pienieznego_przez_zarzad_przymusowy (czynnosc 96) -/
def n_kpc_747_p6 : Norma :=
  { id := 84, podmiot := 6, modalnosc := uprawnienie, czynnosc := 96,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 749: zabezpieczenie_roszczenia_pienieznego_przeciwko_skarbowi_panstwa (czynnosc 93) -/
def n_kpc_749_0 : Norma :=
  { id := 85, podmiot := 6, modalnosc := zakaz, czynnosc := 93,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 751 § 1: objecie_zabezpieczeniem_rzeczy_ulegajacych_szybkiemu_zepsuciu (czynnosc 17) -/
def n_kpc_751_1 : Norma :=
  { id := 86, podmiot := 6, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [15, 8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752 § 1: oddanie_zajetych_ruchomosci_pod_dozor_uprawnionemu (czynnosc 18) -/
def n_kpc_752_1 : Norma :=
  { id := 87, podmiot := 2, modalnosc := zakaz, czynnosc := 18,
    warunki := [104], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752 § 1: zlozenie_zajetych_papierow_wartosciowych_w_banku (czynnosc 106) -/
def n_kpc_752_1__3 : Norma :=
  { id := 88, podmiot := 6, modalnosc := obowiazek, czynnosc := 106,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^1 § 1: zlecenie_sprzedazy_instrumentow_finansowych_zajetych_w_zabezpieczeniu (czynnosc 102) -/
def n_kpc_752_1_1 : Norma :=
  { id := 89, podmiot := 1, modalnosc := uprawnienie, czynnosc := 102,
    warunki := [101, 56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^1 § 1: umieszczenie_sumy_ze_sprzedazy_instrumentow_na_rachunku_depozytowym_MF (czynnosc 53) -/
def n_kpc_752_1_1__2 : Norma :=
  { id := 90, podmiot := 2, modalnosc := obowiazek, czynnosc := 53,
    warunki := [52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^1 § 1: zlecenie_wplaty_sum_pienieznych_z_rachunku_na_rachunek_depozytowy_MF (czynnosc 103) -/
def n_kpc_752_1_1__3 : Norma :=
  { id := 91, podmiot := 1, modalnosc := uprawnienie, czynnosc := 103,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^1 § 2: wylaczenie_zlecenia_sprzedazy_dla_rachunku_zbiorczego (czynnosc 87) -/
def n_kpc_752_1_2 : Norma :=
  { id := 92, podmiot := 2, modalnosc := definicja, czynnosc := 87,
    warunki := [43], bez := [], wyjatkiOd := [89, 91],
    szczegolnaWobec := [] }
/-- art. 752^2 § 1: okreslenie_kwot_do_pobrania_z_zajetego_rachunku_na_biezace_wyplaty (czynnosc 20) -/
def n_kpc_752_2_1 : Norma :=
  { id := 93, podmiot := 6, modalnosc := obowiazek, czynnosc := 20,
    warunki := [103, 75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^2 § 2: okreslenie_innego_sposobu_korzystania_z_zajetego_rachunku (czynnosc 19) -/
def n_kpc_752_2_2 : Norma :=
  { id := 94, podmiot := 6, modalnosc := uprawnienie, czynnosc := 19,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^2 § 3: umieszczenie_sumy_z_zajetego_rachunku_na_rachunku_depozytowym_MF (czynnosc 51) -/
def n_kpc_752_2_3 : Norma :=
  { id := 95, podmiot := 2, modalnosc := obowiazek, czynnosc := 51,
    warunki := [102], bez := [88], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^2 § 4: stosowanie_art_752_2_par_3_do_innych_wierzytelnosci (czynnosc 43) -/
def n_kpc_752_2_4 : Norma :=
  { id := 96, podmiot := 2, modalnosc := definicja, czynnosc := 43,
    warunki := [99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3 § 1: podstawa_wpisu_ostrzezenia_o_zakazie_zbywania_prawa_do_lokalu (czynnosc 28) -/
def n_kpc_752_3_1 : Norma :=
  { id := 97, podmiot := 2, modalnosc := definicja, czynnosc := 28,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3 § 2: przekazanie_postanowienia_sadowi_dokonujacemu_wpisu_ostrzezenia (czynnosc 32) -/
def n_kpc_752_3_2 : Norma :=
  { id := 98, podmiot := 6, modalnosc := obowiazek, czynnosc := 32,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3 § 3: doreczenie_postanowienia_obowiazanemu_i_spoldzielni_mieszkaniowej (czynnosc 7) -/
def n_kpc_752_3_3 : Norma :=
  { id := 99, podmiot := 7, modalnosc := obowiazek, czynnosc := 7,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3 § 4: ponoszenie_odpowiedzialnosci_za_szkode_z_czynnosci_zmierzajacych_do_zbycia_mimo_zakazu (czynnosc 30) -/
def n_kpc_752_3_4 : Norma :=
  { id := 100, podmiot := 8, modalnosc := obowiazek, czynnosc := 30,
    warunki := [3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3a § 1: niewaznosc_czynnosci_prawnej_wbrew_zakazowi_zbywania_nieruchomosci_bez_ksiegi (czynnosc 13) -/
def n_kpc_752_3a_1 : Norma :=
  { id := 101, podmiot := 2, modalnosc := definicja, czynnosc := 13,
    warunki := [1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^3a § 2: niewaznosc_czynnosci_prawnej_wbrew_zakazowi_zbywania_prawa_do_lokalu (czynnosc 14) -/
def n_kpc_752_3a_2 : Norma :=
  { id := 102, podmiot := 2, modalnosc := definicja, czynnosc := 14,
    warunki := [2, 79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 1: wykonanie_zarzadu_przymusowego_wedlug_przepisow_o_zarzadzie_w_egzekucji (czynnosc 81) -/
def n_kpc_752_4_1 : Norma :=
  { id := 103, podmiot := 2, modalnosc := definicja, czynnosc := 81,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 1^1: ustanowienie_zarzadcy_przez_sad_wydajacy_postanowienie_o_zabezpieczeniu (czynnosc 62) -/
def n_kpc_752_4_1_1 : Norma :=
  { id := 104, podmiot := 6, modalnosc := obowiazek, czynnosc := 62,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 1^1: pelnienie_funkcji_zarzadcy_przez_obowiazanego (czynnosc 24) -/
def n_kpc_752_4_1_1__2 : Norma :=
  { id := 105, podmiot := 1, modalnosc := zakaz, czynnosc := 24,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 3: przeznaczenie_dochodu_z_zarzadu_na_zaspokojenie_uprawnionego (czynnosc 33) -/
def n_kpc_752_4_3 : Norma :=
  { id := 106, podmiot := 6, modalnosc := obowiazek, czynnosc := 33,
    warunki := [109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 3: przeznaczenie_dochodu_z_zarzadu_na_zaspokojenie_uprawnionego (czynnosc 33) -/
def n_kpc_752_4_3__2 : Norma :=
  { id := 107, podmiot := 6, modalnosc := obowiazek, czynnosc := 33,
    warunki := [49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 3: okreslenie_kwoty_zaspokojenia_wierzyciela_z_dochodu_zarzadu (czynnosc 21) -/
def n_kpc_752_4_3__3 : Norma :=
  { id := 108, podmiot := 6, modalnosc := obowiazek, czynnosc := 21,
    warunki := [25], bez := [23], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 4: stosowanie_art_753_2_przy_zaspokojeniu_uprawnionego_z_dochodu_zarzadu (czynnosc 44) -/
def n_kpc_752_4_4 : Norma :=
  { id := 109, podmiot := 2, modalnosc := definicja, czynnosc := 44,
    warunki := [108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^4 § 5: orzekanie_w_sprawach_zarzadu_przez_sad_wydajacy_postanowienie_o_zabezpieczeniu (czynnosc 23) -/
def n_kpc_752_4_5 : Norma :=
  { id := 110, podmiot := 6, modalnosc := kompetencja, czynnosc := 23,
    warunki := [50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^5: niewaznosc_czynnosci_obowiazanego_dotyczacych_majatku_pod_zarzadem (czynnosc 12) -/
def n_kpc_752_5_0 : Norma :=
  { id := 111, podmiot := 2, modalnosc := definicja, czynnosc := 12,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^6 § 1: dalsze_postepowanie_wedlug_przepisow_o_egzekucji_przez_zarzad_przymusowy (czynnosc 1) -/
def n_kpc_752_6_1 : Norma :=
  { id := 112, podmiot := 2, modalnosc := definicja, czynnosc := 1,
    warunki := [6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 752^6 § 2: stosowanie_art_1064_14_przy_egzekucji_przez_sprzedaz_przedsiebiorstwa (czynnosc 42) -/
def n_kpc_752_6_2 : Norma :=
  { id := 113, podmiot := 2, modalnosc := definicja, czynnosc := 42,
    warunki := [5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: KPC, postepowanie zabezpieczajace (art. 730-752^6) (kolejność jak w data/norms/kpc_zabezpieczenie.json). -/
def normyKC : List Norma :=
  [n_kpc_730_1,
   n_kpc_730_2__3,
   n_kpc_730_1_1,
   n_kpc_730_1_1_1,
   n_kpc_730_1_1_1__2,
   n_kpc_730_1_1_1__3,
   n_kpc_730_1_2,
   n_kpc_730_1_2_1,
   n_kpc_730_1_3,
   n_kpc_730_1_3__2,
   n_kpc_731_0,
   n_kpc_731_0__2,
   n_kpc_733_1,
   n_kpc_733_1__2,
   n_kpc_733_2,
   n_kpc_733_2__2,
   n_kpc_734_0,
   n_kpc_734_0__2,
   n_kpc_734_0__3,
   n_kpc_734_0__4,
   n_kpc_734_0__5,
   n_kpc_735_2,
   n_kpc_735_1_1,
   n_kpc_735_1_1__2,
   n_kpc_735_1_2,
   n_kpc_735_1_3,
   n_kpc_735_1_3__2,
   n_kpc_736_1p1,
   n_kpc_736_1p1__2,
   n_kpc_736_1p2,
   n_kpc_736_3,
   n_kpc_736_3__2,
   n_kpc_736_4,
   n_kpc_737_0,
   n_kpc_737_0__2,
   n_kpc_738_0,
   n_kpc_739_1__2,
   n_kpc_739_2,
   n_kpc_739_2__2,
   n_kpc_739_2__3,
   n_kpc_740_1,
   n_kpc_740_1__2,
   n_kpc_740_2,
   n_kpc_740_3,
   n_kpc_740_3__2,
   n_kpc_740_4,
   n_kpc_741_1,
   n_kpc_741_1__2,
   n_kpc_741_1__3,
   n_kpc_741_2__2,
   n_kpc_742_1,
   n_kpc_742_1__2,
   n_kpc_742_2,
   n_kpc_742_3,
   n_kpc_742_4,
   n_kpc_742_4__2,
   n_kpc_743_1,
   n_kpc_743_1__2,
   n_kpc_743_1__3,
   n_kpc_743_2,
   n_kpc_743_2__2,
   n_kpc_743_3,
   n_kpc_743_1_1,
   n_kpc_743_1_2,
   n_kpc_743_1_2__2,
   n_kpc_743_1_3,
   n_kpc_743_1_3__2,
   n_kpc_743_1_4,
   n_kpc_743_1_4__2,
   n_kpc_743_1_4__3,
   n_kpc_744_1,
   n_kpc_744_2,
   n_kpc_744_3,
   n_kpc_745_1,
   n_kpc_745_1__2,
   n_kpc_745_2,
   n_kpc_745_2__2,
   n_kpc_746_1,
   n_kpc_746_1__2,
   n_kpc_746_1_1,
   n_kpc_746_2,
   n_kpc_746_3,
   n_kpc_747_p1,
   n_kpc_747_p4,
   n_kpc_747_p6,
   n_kpc_749_0,
   n_kpc_751_1,
   n_kpc_752_1,
   n_kpc_752_1__3,
   n_kpc_752_1_1,
   n_kpc_752_1_1__2,
   n_kpc_752_1_1__3,
   n_kpc_752_1_2,
   n_kpc_752_2_1,
   n_kpc_752_2_2,
   n_kpc_752_2_3,
   n_kpc_752_2_4,
   n_kpc_752_3_1,
   n_kpc_752_3_2,
   n_kpc_752_3_3,
   n_kpc_752_3_4,
   n_kpc_752_3a_1,
   n_kpc_752_3a_2,
   n_kpc_752_4_1,
   n_kpc_752_4_1_1,
   n_kpc_752_4_1_1__2,
   n_kpc_752_4_3,
   n_kpc_752_4_3__2,
   n_kpc_752_4_3__3,
   n_kpc_752_4_4,
   n_kpc_752_4_5,
   n_kpc_752_5_0,
   n_kpc_752_6_1,
   n_kpc_752_6_2]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kpc-731-0 vs kpc-731-0~2 (udzielenie_zabezpieczenia_zmierzajacego_do_zaspokojenia_roszczenia). Prawdziwe fakty: ustawa_dopuszcza_zaspokojenie_w_zabezpieczeniu. -/
def swiat_1 : List Nat := [67]
theorem konfliktSurowy_1 : konflikt n_kpc_731_0 n_kpc_731_0__2 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kpc_731_0 n_kpc_731_0__2 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): kpc-733-1~2 vs kpc-733-2 (wyznaczenie_terminu_przekraczajacego_dwa_tygodnie). Prawdziwe fakty: zabezpieczenie_przed_wszczeciem_postepowania, zabezpieczenie_w_formie_miesiecznego_swiadczenia_na_utrzymanie. -/
def swiat_2 : List Nat := [92, 98]
theorem konfliktSurowy_2 : konflikt n_kpc_733_1__2 n_kpc_733_2 swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_kpc_733_1__2 n_kpc_733_2 swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): kpc-741-1~2 vs kpc-741-1~3 (wniesienie_zazalenia_na_postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia). Prawdziwe fakty: postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia, postanowienie_wydane_w_wyniku_rozpoznania_zazalenia_na_postanowienie_sadu_pierwszej_instancji. -/
def swiat_3 : List Nat := [31, 34]
theorem konfliktSurowy_3 : konflikt n_kpc_741_1__2 n_kpc_741_1__3 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_kpc_741_1__2 n_kpc_741_1__3 swiat_3 = false := by decide

end PlLaw.KPC
