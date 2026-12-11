import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/ord_przedawnienie_ulgi.json. Nie edytować ręcznie.

Podmioty: 0=inny:minister_finansow, 1=inny:ogol_adresatow, 2=inny:rada_ministrow, 3=inny:starosta, 4=inny:wojt_burmistrz_starosta_lub_marszalek, 5=organ_podatkowy
-/

namespace PlLaw.ORD

open Modalnosc

/-- art. 66 § 1: wygasniecie_zobowiazania_przez_przeniesienie_wlasnosci (czynnosc 66) -/
def n_ord_66_1 : Norma :=
  { id := 0, podmiot := 1, modalnosc := definicja, czynnosc := 66,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 1 pkt 1: przeniesienie_wlasnosci_na_rzecz_skarbu_panstwa_w_zamian_za_zaleglosci (czynnosc 33) -/
def n_ord_66_1p1 : Norma :=
  { id := 1, podmiot := 1, modalnosc := definicja, czynnosc := 33,
    warunki := [90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 1 pkt 2: przeniesienie_wlasnosci_na_rzecz_jst_w_zamian_za_zaleglosci (czynnosc 32) -/
def n_ord_66_1p2 : Norma :=
  { id := 2, podmiot := 1, modalnosc := definicja, czynnosc := 32,
    warunki := [89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 2 pkt 2: zawarcie_umowy_przeniesienia_wlasnosci_na_rzecz_jst (czynnosc 73) -/
def n_ord_66_2p2 : Norma :=
  { id := 3, podmiot := 4, modalnosc := kompetencja, czynnosc := 73,
    warunki := [73, 42, 60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 3a: powiadomienie_naczelnika_o_zawarciu_umowy_przeniesienia (czynnosc 26) -/
def n_ord_66_3a : Norma :=
  { id := 4, podmiot := 3, modalnosc := obowiazek, czynnosc := 26,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 4: termin_wygasniecia_zobowiazania_to_dzien_przeniesienia_wlasnosci (czynnosc 44) -/
def n_ord_66_4 : Norma :=
  { id := 5, podmiot := 1, modalnosc := definicja, czynnosc := 44,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 5: wydanie_decyzji_stwierdzajacej_wygasniecie_zobowiazania (czynnosc 61) -/
def n_ord_66_5 : Norma :=
  { id := 6, podmiot := 5, modalnosc := obowiazek, czynnosc := 61,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67a § 1: udzielenie_ulgi_w_splacie_zobowiazan (czynnosc 55) -/
def n_ord_67a_1 : Norma :=
  { id := 7, podmiot := 5, modalnosc := kompetencja, czynnosc := 55,
    warunki := [73, 69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67a § 1 pkt 1: odroczenie_terminu_platnosci_lub_rozlozenie_podatku_na_raty (czynnosc 19) -/
def n_ord_67a_1p1 : Norma :=
  { id := 8, podmiot := 5, modalnosc := kompetencja, czynnosc := 19,
    warunki := [73, 69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67a § 1 pkt 2: odroczenie_lub_rozlozenie_zaleglosci_wraz_z_odsetkami (czynnosc 18) -/
def n_ord_67a_1p2 : Norma :=
  { id := 9, podmiot := 5, modalnosc := kompetencja, czynnosc := 18,
    warunki := [73, 69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67a § 1 pkt 3: umorzenie_zaleglosci_odsetek_lub_oplaty_prolongacyjnej (czynnosc 58) -/
def n_ord_67a_1p3 : Norma :=
  { id := 10, podmiot := 5, modalnosc := kompetencja, czynnosc := 58,
    warunki := [73, 69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67a § 2: umorzenie_odsetek_wraz_z_umorzeniem_zaleglosci (czynnosc 57) -/
def n_ord_67a_2 : Norma :=
  { id := 11, podmiot := 1, modalnosc := definicja, czynnosc := 57,
    warunki := [58], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 1: udzielenie_ulgi_podatnikowi_prowadzacemu_dzialalnosc_gospodarcza (czynnosc 52) -/
def n_ord_67b_1 : Norma :=
  { id := 12, podmiot := 5, modalnosc := kompetencja, czynnosc := 52,
    warunki := [73, 34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 1 pkt 1: udzielenie_ulgi_niestanowiacej_pomocy_publicznej (czynnosc 51) -/
def n_ord_67b_1p1 : Norma :=
  { id := 13, podmiot := 5, modalnosc := kompetencja, czynnosc := 51,
    warunki := [73, 34, 52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 1 pkt 2: udzielenie_ulgi_stanowiacej_pomoc_de_minimis (czynnosc 53) -/
def n_ord_67b_1p2 : Norma :=
  { id := 14, podmiot := 5, modalnosc := kompetencja, czynnosc := 53,
    warunki := [73, 34, 53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 1 pkt 3: udzielenie_ulgi_stanowiacej_pomoc_publiczna (czynnosc 54) -/
def n_ord_67b_1p3 : Norma :=
  { id := 15, podmiot := 5, modalnosc := kompetencja, czynnosc := 54,
    warunki := [73, 34, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 2: udzielenie_ulgi_jako_pomocy_indywidualnej_lub_w_programie_pomocowym_na_szkody_z_klesk (czynnosc 49) -/
def n_ord_67b_2 : Norma :=
  { id := 16, podmiot := 5, modalnosc := kompetencja, czynnosc := 49,
    warunki := [56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 3: udzielenie_ulgi_jako_pomocy_zgodnej_z_programami_lub_w_programie_pomocowym (czynnosc 50) -/
def n_ord_67b_3 : Norma :=
  { id := 17, podmiot := 5, modalnosc := kompetencja, czynnosc := 50,
    warunki := [55], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67b § 6: okreslenie_innych_przeznaczen_pomocy_w_formie_ulg_rozporzadzeniem (czynnosc 22) -/
def n_ord_67b_6 : Norma :=
  { id := 18, podmiot := 2, modalnosc := kompetencja, czynnosc := 22,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67c § 1: stosowanie_odpowiednie_ulg_do_naleznosci_platnikow_i_inkasentow (czynnosc 40) -/
def n_ord_67c_1 : Norma :=
  { id := 19, podmiot := 1, modalnosc := definicja, czynnosc := 40,
    warunki := [18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67c § 2: stosowanie_odpowiednie_ulg_do_naleznosci_spadkobiercow_i_osob_trzecich (czynnosc 41) -/
def n_ord_67c_2 : Norma :=
  { id := 20, podmiot := 1, modalnosc := definicja, czynnosc := 41,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 1: udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci (czynnosc 56) -/
def n_ord_67d_1 : Norma :=
  { id := 21, podmiot := 5, modalnosc := kompetencja, czynnosc := 56,
    warunki := [45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 1 pkt 1: udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci (czynnosc 56) -/
def n_ord_67d_1p1 : Norma :=
  { id := 22, podmiot := 5, modalnosc := kompetencja, czynnosc := 56,
    warunki := [68], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 1 pkt 2: udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci (czynnosc 56) -/
def n_ord_67d_1p2 : Norma :=
  { id := 23, podmiot := 5, modalnosc := kompetencja, czynnosc := 56,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 1 pkt 3: udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci (czynnosc 56) -/
def n_ord_67d_1p3 : Norma :=
  { id := 24, podmiot := 5, modalnosc := kompetencja, czynnosc := 56,
    warunki := [86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 1 pkt 4: udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci (czynnosc 56) -/
def n_ord_67d_1p4 : Norma :=
  { id := 25, podmiot := 5, modalnosc := kompetencja, czynnosc := 56,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 2: pozostawienie_decyzji_umarzajacej_w_aktach_sprawy (czynnosc 28) -/
def n_ord_67d_2 : Norma :=
  { id := 26, podmiot := 5, modalnosc := obowiazek, czynnosc := 28,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 3: stosowanie_odpowiednie_art_67d_do_zaleglosci_platnika_i_inkasenta (czynnosc 37) -/
def n_ord_67d_3 : Norma :=
  { id := 27, podmiot := 1, modalnosc := definicja, czynnosc := 37,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67d § 4: umorzenie_zaleglosci_w_przypadku_z_art_67d_1_pkt_3_przy_braku_pomocy_publicznej (czynnosc 59) -/
def n_ord_67d_4 : Norma :=
  { id := 28, podmiot := 5, modalnosc := kompetencja, czynnosc := 59,
    warunki := [86, 57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67da § 1 pkt 1: wygasniecie_decyzji_o_odroczeniu_z_mocy_prawa (czynnosc 63) -/
def n_ord_67da_1p1 : Norma :=
  { id := 29, podmiot := 1, modalnosc := definicja, czynnosc := 63,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67da § 1 pkt 2: wygasniecie_decyzji_o_rozlozeniu_na_raty_w_czesci_niezaplaconej_raty (czynnosc 64) -/
def n_ord_67da_1p2 : Norma :=
  { id := 30, podmiot := 1, modalnosc := definicja, czynnosc := 64,
    warunki := [22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67da § 2: wygasniecie_decyzji_o_rozlozeniu_na_raty_w_zakresie_wszystkich_niezaplaconych_rat (czynnosc 65) -/
def n_ord_67da_2 : Norma :=
  { id := 31, podmiot := 1, modalnosc := definicja, czynnosc := 65,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67da § 3: stosowanie_odpowiednie_art_67da_do_naleznosci_platnikow_odsetek_i_spadkobiercow (czynnosc 38) -/
def n_ord_67da_3 : Norma :=
  { id := 32, podmiot := 1, modalnosc := definicja, czynnosc := 38,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 67e: okreslenie_rozporzadzeniem_wlasciwosci_rzeczowej_organow_w_sprawach_ulg (czynnosc 23) -/
def n_ord_67e_0 : Norma :=
  { id := 33, podmiot := 0, modalnosc := obowiazek, czynnosc := 23,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 1: niepowstanie_zobowiazania_po_3_latach_od_konca_roku_obowiazku (czynnosc 15) -/
def n_ord_68_1 : Norma :=
  { id := 34, podmiot := 1, modalnosc := definicja, czynnosc := 15,
    warunki := [3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 2: niepowstanie_zobowiazania_po_5_latach_od_konca_roku_obowiazku (czynnosc 16) -/
def n_ord_68_2 : Norma :=
  { id := 35, podmiot := 1, modalnosc := definicja, czynnosc := 16,
    warunki := [1, 33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [34] }
/-- art. 68 § 3: niepowstanie_dodatkowego_zobowiazania_vat_po_5_latach (czynnosc 13) -/
def n_ord_68_3 : Norma :=
  { id := 36, podmiot := 1, modalnosc := definicja, czynnosc := 13,
    warunki := [9, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 3a pkt 1: niepowstanie_dodatkowego_zobowiazania_po_terminie_przedawnienia_zobowiazania (czynnosc 11) -/
def n_ord_68_3ap1 : Norma :=
  { id := 37, podmiot := 1, modalnosc := definicja, czynnosc := 11,
    warunki := [10, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 3a pkt 2: niepowstanie_dodatkowego_zobowiazania_po_terminie_z_art_68_1_i_2 (czynnosc 12) -/
def n_ord_68_3ap2 : Norma :=
  { id := 38, podmiot := 1, modalnosc := definicja, czynnosc := 12,
    warunki := [10, 8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 3a pkt 3: niepowstanie_dodatkowego_zobowiazania_po_terminach_z_art_118_1 (czynnosc 10) -/
def n_ord_68_3ap3 : Norma :=
  { id := 39, podmiot := 1, modalnosc := definicja, czynnosc := 10,
    warunki := [10, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 3a pkt 4: niepowstanie_dodatkowego_zobowiazania_po_3_latach_od_przedawnienia (czynnosc 9) -/
def n_ord_68_3ap4 : Norma :=
  { id := 40, podmiot := 1, modalnosc := definicja, czynnosc := 9,
    warunki := [10, 5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 4a: niepowstanie_zobowiazania_od_przychodow_nieujawnionych_po_5_latach (czynnosc 14) -/
def n_ord_68_4a : Norma :=
  { id := 41, podmiot := 1, modalnosc := definicja, czynnosc := 14,
    warunki := [46, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 5: zawieszenie_biegu_terminu_z_art_68_przy_zagadnieniu_wstepnym (czynnosc 90) -/
def n_ord_68_5 : Norma :=
  { id := 42, podmiot := 1, modalnosc := definicja, czynnosc := 90,
    warunki := [79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 68 § 5: ograniczenie_zawieszenia_z_art_68_5_do_2_lat (czynnosc 20) -/
def n_ord_68_5b : Norma :=
  { id := 43, podmiot := 1, modalnosc := definicja, czynnosc := 20,
    warunki := [95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 69 § 1: powstanie_prawa_do_wydania_decyzji_w_dniu_utraty_prawa_do_ulgi (czynnosc 27) -/
def n_ord_69_1 : Norma :=
  { id := 44, podmiot := 1, modalnosc := definicja, czynnosc := 27,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 69 § 2: termin_3_lat_na_wydanie_decyzji_po_utracie_prawa_do_ulgi (czynnosc 42) -/
def n_ord_69_2 : Norma :=
  { id := 45, podmiot := 1, modalnosc := definicja, czynnosc := 42,
    warunki := [21], bez := [26], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 69 § 2: termin_5_lat_na_wydanie_decyzji_po_utracie_prawa_do_ulgi (czynnosc 43) -/
def n_ord_69_2b : Norma :=
  { id := 46, podmiot := 1, modalnosc := definicja, czynnosc := 43,
    warunki := [21, 27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [45] }
/-- art. 69 § 3: ustalenie_zobowiazania_wedlug_stanu_prawnego_z_dnia_powstania_obowiazku (czynnosc 60) -/
def n_ord_69_3 : Norma :=
  { id := 47, podmiot := 5, modalnosc := obowiazek, czynnosc := 60,
    warunki := [65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 69 § 4: wydanie_decyzji_wedlug_stanu_prawnego_z_dnia_nabycia_prawa_do_ulgi (czynnosc 62) -/
def n_ord_69_4 : Norma :=
  { id := 48, podmiot := 5, modalnosc := obowiazek, czynnosc := 62,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [47] }
/-- art. 70 § 1: przedawnienie_zobowiazania_po_5_latach (czynnosc 29) -/
def n_ord_70_1 : Norma :=
  { id := 49, podmiot := 1, modalnosc := definicja, czynnosc := 29,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 1a: przedawnienie_zobowiazania_pod_cit_w_ryczalcie_od_dochodow_spolek (czynnosc 30) -/
def n_ord_70_1a : Norma :=
  { id := 50, podmiot := 1, modalnosc := definicja, czynnosc := 30,
    warunki := [99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [49] }
/-- art. 70 § 1b: przedawnienie_zobowiazania_z_opodatkowania_wyrownawczego (czynnosc 31) -/
def n_ord_70_1b : Norma :=
  { id := 51, podmiot := 1, modalnosc := definicja, czynnosc := 31,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [49] }
/-- art. 70 § 2 pkt 1: zawieszenie_biegu_przedawnienia_na_czas_odroczenia_lub_rat (czynnosc 79) -/
def n_ord_70_2p1 : Norma :=
  { id := 52, podmiot := 1, modalnosc := definicja, czynnosc := 79,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 2 pkt 2: zawieszenie_biegu_przedawnienia_na_czas_przedluzonego_terminu_platnosci (czynnosc 82) -/
def n_ord_70_2p2 : Norma :=
  { id := 53, podmiot := 1, modalnosc := definicja, czynnosc := 82,
    warunki := [48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 3: przerwanie_biegu_przedawnienia_ogloszeniem_upadlosci (czynnosc 34) -/
def n_ord_70_3 : Norma :=
  { id := 54, podmiot := 1, modalnosc := definicja, czynnosc := 34,
    warunki := [29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 3: bieg_przedawnienia_na_nowo_po_zakonczeniu_postepowania_upadlosciowego (czynnosc 0) -/
def n_ord_70_3b : Norma :=
  { id := 55, podmiot := 1, modalnosc := definicja, czynnosc := 0,
    warunki := [43, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 3a: rozpoczecie_biegu_przedawnienia_po_zakonczeniu_postepowania_upadlosciowego (czynnosc 36) -/
def n_ord_70_3a : Norma :=
  { id := 56, podmiot := 1, modalnosc := definicja, czynnosc := 36,
    warunki := [30, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 4: przerwanie_biegu_przedawnienia_srodkiem_egzekucyjnym (czynnosc 35) -/
def n_ord_70_4 : Norma :=
  { id := 57, podmiot := 1, modalnosc := definicja, czynnosc := 35,
    warunki := [91, 36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 4: bieg_przedawnienia_na_nowo_po_zastosowaniu_srodka_egzekucyjnego (czynnosc 1) -/
def n_ord_70_4b : Norma :=
  { id := 58, podmiot := 1, modalnosc := definicja, czynnosc := 1,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 1: zawieszenie_biegu_przedawnienia_wszczeciem_postepowania_karnoskarbowego (czynnosc 86) -/
def n_ord_70_6p1 : Norma :=
  { id := 59, podmiot := 1, modalnosc := definicja, czynnosc := 86,
    warunki := [76, 35, 38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 2: zawieszenie_biegu_przedawnienia_wniesieniem_skargi_do_sadu_administracyjnego (czynnosc 85) -/
def n_ord_70_6p2 : Norma :=
  { id := 60, podmiot := 1, modalnosc := definicja, czynnosc := 85,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 3: zawieszenie_biegu_przedawnienia_zadaniem_ustalenia_przed_sadem_powszechnym (czynnosc 88) -/
def n_ord_70_6p3 : Norma :=
  { id := 61, podmiot := 1, modalnosc := definicja, czynnosc := 88,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 3a: zawieszenie_biegu_przedawnienia_przekazaniem_odwolania_do_sadu_pracy (czynnosc 83) -/
def n_ord_70_6p3a : Norma :=
  { id := 62, podmiot := 1, modalnosc := definicja, czynnosc := 83,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 3b: zawieszenie_biegu_przedawnienia_skierowaniem_powodztwa_do_sadu_pracy (czynnosc 84) -/
def n_ord_70_6p3b : Norma :=
  { id := 63, podmiot := 1, modalnosc := definicja, czynnosc := 84,
    warunki := [50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 4: zawieszenie_biegu_przedawnienia_doreczeniem_zabezpieczenia (czynnosc 78) -/
def n_ord_70_6p4 : Norma :=
  { id := 64, podmiot := 1, modalnosc := definicja, czynnosc := 78,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 5: zawieszenie_biegu_przedawnienia_zawiadomieniem_o_przystapieniu_do_zabezpieczenia (czynnosc 89) -/
def n_ord_70_6p5 : Norma :=
  { id := 65, podmiot := 1, modalnosc := definicja, czynnosc := 89,
    warunki := [14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 6 pkt 6: zawieszenie_biegu_przedawnienia_wystapieniem_o_opinie_rady (czynnosc 87) -/
def n_ord_70_6p6 : Norma :=
  { id := 66, podmiot := 1, modalnosc := definicja, czynnosc := 87,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 1: wznowienie_biegu_przedawnienia_po_zakonczeniu_postepowania_karnoskarbowego (czynnosc 71) -/
def n_ord_70_7p1 : Norma :=
  { id := 67, podmiot := 1, modalnosc := definicja, czynnosc := 71,
    warunki := [40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 2: wznowienie_biegu_przedawnienia_po_orzeczeniu_sadu_administracyjnego (czynnosc 68) -/
def n_ord_70_7p2 : Norma :=
  { id := 68, podmiot := 1, modalnosc := definicja, czynnosc := 68,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 3: wznowienie_biegu_przedawnienia_po_orzeczeniu_sadu_powszechnego (czynnosc 69) -/
def n_ord_70_7p3 : Norma :=
  { id := 69, podmiot := 1, modalnosc := definicja, czynnosc := 69,
    warunki := [63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 4: wznowienie_biegu_przedawnienia_po_wygasnieciu_decyzji_o_zabezpieczeniu (czynnosc 70) -/
def n_ord_70_7p4 : Norma :=
  { id := 70, podmiot := 1, modalnosc := definicja, czynnosc := 70,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 5: wznowienie_biegu_przedawnienia_po_zakonczeniu_postepowania_zabezpieczajacego (czynnosc 72) -/
def n_ord_70_7p5 : Norma :=
  { id := 71, podmiot := 1, modalnosc := definicja, czynnosc := 72,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 7 pkt 6: wznowienie_biegu_przedawnienia_po_doreczeniu_opinii_rady (czynnosc 67) -/
def n_ord_70_7p6 : Norma :=
  { id := 72, podmiot := 1, modalnosc := definicja, czynnosc := 67,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 8: nieprzedawnianie_sie_zobowiazan_zabezpieczonych_hipoteka_lub_zastawem (czynnosc 17) -/
def n_ord_70_8 : Norma :=
  { id := 73, podmiot := 1, modalnosc := definicja, czynnosc := 17,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 8: egzekwowanie_zobowiazania_zabezpieczonego_po_terminie_przedawnienia (czynnosc 3) -/
def n_ord_70_8b : Norma :=
  { id := 74, podmiot := 5, modalnosc := uprawnienie, czynnosc := 3,
    warunki := [103, 62, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70 § 8: egzekwowanie_zobowiazania_zabezpieczonego_po_terminie_przedawnienia (czynnosc 3) -/
def n_ord_70_8c : Norma :=
  { id := 75, podmiot := 5, modalnosc := zakaz, czynnosc := 3,
    warunki := [103, 62], bez := [15], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70a § 1: zawieszenie_biegu_przedawnienia_do_czasu_uzyskania_informacji_od_organow_innego_panstwa (czynnosc 77) -/
def n_ord_70a_1 : Norma :=
  { id := 76, podmiot := 1, modalnosc := definicja, czynnosc := 77,
    warunki := [66, 67], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70a § 1a: zawieszenie_biegu_przedawnienia_na_czas_procedury_wzajemnego_porozumiewania (czynnosc 81) -/
def n_ord_70a_1a : Norma :=
  { id := 77, podmiot := 1, modalnosc := definicja, czynnosc := 81,
    warunki := [77, 61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70a § 2: okres_zawieszenia_od_wniosku_do_uzyskania_informacji (czynnosc 21) -/
def n_ord_70a_2 : Norma :=
  { id := 78, podmiot := 1, modalnosc := definicja, czynnosc := 21,
    warunki := [93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70a § 3: limit_laczny_zawieszenia_3_lata (czynnosc 4) -/
def n_ord_70a_3 : Norma :=
  { id := 79, podmiot := 1, modalnosc := definicja, czynnosc := 4,
    warunki := [70], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70c: zawiadomienie_podatnika_o_nierozpoczeciu_lub_zawieszeniu_biegu_przedawnienia (czynnosc 74) -/
def n_ord_70c_0 : Norma :=
  { id := 80, podmiot := 5, modalnosc := obowiazek, czynnosc := 74,
    warunki := [102, 96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70c: zawiadomienie_podatnika_o_rozpoczeciu_lub_dalszym_biegu_przedawnienia (czynnosc 75) -/
def n_ord_70c_0b : Norma :=
  { id := 81, podmiot := 5, modalnosc := obowiazek, czynnosc := 75,
    warunki := [102, 64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70ca: zawiadomienie_podatnika_pit_o_nierozpoczeciu_lub_zawieszeniu_biegu_przedawnienia (czynnosc 76) -/
def n_ord_70ca_0 : Norma :=
  { id := 82, podmiot := 5, modalnosc := obowiazek, czynnosc := 76,
    warunki := [51, 97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70d: brak_wplywu_przedawnienia_na_wprowadzenie_rozstrzygniecia_sporu_o_podwojne_opodatkowanie (czynnosc 2) -/
def n_ord_70d_0 : Norma :=
  { id := 83, podmiot := 1, modalnosc := definicja, czynnosc := 2,
    warunki := [62, 49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70e § 1: zawieszenie_biegu_przedawnienia_na_czas_postepowania_o_cofniecie_skutkow_unikania_opodatkowania (czynnosc 80) -/
def n_ord_70e_1 : Norma :=
  { id := 84, podmiot := 1, modalnosc := definicja, czynnosc := 80,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 70e § 2: poczatek_zawieszenia_z_art_70e_w_dniu_zlozenia_wniosku (czynnosc 25) -/
def n_ord_70e_2 : Norma :=
  { id := 85, podmiot := 1, modalnosc := definicja, czynnosc := 25,
    warunki := [94, 98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 71: stosowanie_odpowiednie_art_70_do_naleznosci_platnikow_i_zaleglosci (czynnosc 39) -/
def n_ord_71_0 : Norma :=
  { id := 86, podmiot := 1, modalnosc := definicja, czynnosc := 39,
    warunki := [19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 71 pkt 2: poczatek_biegu_przedawnienia_zaleglosci_z_art_52_i_52a (czynnosc 24) -/
def n_ord_71_p2 : Norma :=
  { id := 87, podmiot := 1, modalnosc := definicja, czynnosc := 24,
    warunki := [88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1 pkt 1: nadplata_to_kwota_nadplaconego_lub_nienaleznie_zaplaconego_podatku (czynnosc 5) -/
def n_ord_72_1p1 : Norma :=
  { id := 88, podmiot := 1, modalnosc := definicja, czynnosc := 5,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1 pkt 2: nadplata_to_podatek_pobrany_przez_platnika_nienaleznie_lub_w_zawyzonej_wysokosci (czynnosc 6) -/
def n_ord_72_1p2 : Norma :=
  { id := 89, podmiot := 1, modalnosc := definicja, czynnosc := 6,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1 pkt 3: nadplata_to_zobowiazanie_zaplacone_przez_platnika_lub_inkasenta_wg_decyzji_z_art_30_4 (czynnosc 8) -/
def n_ord_72_1p3 : Norma :=
  { id := 90, podmiot := 1, modalnosc := definicja, czynnosc := 8,
    warunki := [105, 4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1 pkt 4: nadplata_to_zobowiazanie_zaplacone_przez_osobe_trzecia_lub_spadkobierce (czynnosc 7) -/
def n_ord_72_1p4 : Norma :=
  { id := 91, podmiot := 1, modalnosc := definicja, czynnosc := 7,
    warunki := [104, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1a: traktowanie_roznicy_z_art_27f_pit_na_rowni_z_nadplata (czynnosc 48) -/
def n_ord_72_1a : Norma :=
  { id := 92, podmiot := 1, modalnosc := definicja, czynnosc := 48,
    warunki := [47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 1b: traktowanie_kwoty_z_art_26ea_pit_i_art_18da_cit_na_rowni_z_nadplata (czynnosc 46) -/
def n_ord_72_1b : Norma :=
  { id := 93, podmiot := 1, modalnosc := definicja, czynnosc := 46,
    warunki := [16, 82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 2 pkt 1: traktowanie_czesci_wplaty_zaliczonej_na_odsetki_na_rowni_z_nadplata (czynnosc 45) -/
def n_ord_72_2p1 : Norma :=
  { id := 94, podmiot := 1, modalnosc := definicja, czynnosc := 45,
    warunki := [74, 0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 72 § 2 pkt 2: traktowanie_nienaleznie_zaplaconych_zaleglosci_odsetek_i_oplaty_prolongacyjnej_na_rowni_z_nadplata (czynnosc 47) -/
def n_ord_72_2p2 : Norma :=
  { id := 95, podmiot := 1, modalnosc := definicja, czynnosc := 47,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Ordynacja podatkowa, wygasniecie zobowiazan, ulgi, przedawnienie, nadplata (art. 66-72) (kolejność jak w data/norms/ord_przedawnienie_ulgi.json). -/
def normyKC : List Norma :=
  [n_ord_66_1,
   n_ord_66_1p1,
   n_ord_66_1p2,
   n_ord_66_2p2,
   n_ord_66_3a,
   n_ord_66_4,
   n_ord_66_5,
   n_ord_67a_1,
   n_ord_67a_1p1,
   n_ord_67a_1p2,
   n_ord_67a_1p3,
   n_ord_67a_2,
   n_ord_67b_1,
   n_ord_67b_1p1,
   n_ord_67b_1p2,
   n_ord_67b_1p3,
   n_ord_67b_2,
   n_ord_67b_3,
   n_ord_67b_6,
   n_ord_67c_1,
   n_ord_67c_2,
   n_ord_67d_1,
   n_ord_67d_1p1,
   n_ord_67d_1p2,
   n_ord_67d_1p3,
   n_ord_67d_1p4,
   n_ord_67d_2,
   n_ord_67d_3,
   n_ord_67d_4,
   n_ord_67da_1p1,
   n_ord_67da_1p2,
   n_ord_67da_2,
   n_ord_67da_3,
   n_ord_67e_0,
   n_ord_68_1,
   n_ord_68_2,
   n_ord_68_3,
   n_ord_68_3ap1,
   n_ord_68_3ap2,
   n_ord_68_3ap3,
   n_ord_68_3ap4,
   n_ord_68_4a,
   n_ord_68_5,
   n_ord_68_5b,
   n_ord_69_1,
   n_ord_69_2,
   n_ord_69_2b,
   n_ord_69_3,
   n_ord_69_4,
   n_ord_70_1,
   n_ord_70_1a,
   n_ord_70_1b,
   n_ord_70_2p1,
   n_ord_70_2p2,
   n_ord_70_3,
   n_ord_70_3b,
   n_ord_70_3a,
   n_ord_70_4,
   n_ord_70_4b,
   n_ord_70_6p1,
   n_ord_70_6p2,
   n_ord_70_6p3,
   n_ord_70_6p3a,
   n_ord_70_6p3b,
   n_ord_70_6p4,
   n_ord_70_6p5,
   n_ord_70_6p6,
   n_ord_70_7p1,
   n_ord_70_7p2,
   n_ord_70_7p3,
   n_ord_70_7p4,
   n_ord_70_7p5,
   n_ord_70_7p6,
   n_ord_70_8,
   n_ord_70_8b,
   n_ord_70_8c,
   n_ord_70a_1,
   n_ord_70a_1a,
   n_ord_70a_2,
   n_ord_70a_3,
   n_ord_70c_0,
   n_ord_70c_0b,
   n_ord_70ca_0,
   n_ord_70d_0,
   n_ord_70e_1,
   n_ord_70e_2,
   n_ord_71_0,
   n_ord_71_p2,
   n_ord_72_1p1,
   n_ord_72_1p2,
   n_ord_72_1p3,
   n_ord_72_1p4,
   n_ord_72_1a,
   n_ord_72_1b,
   n_ord_72_2p1,
   n_ord_72_2p2]

end PlLaw.ORD
