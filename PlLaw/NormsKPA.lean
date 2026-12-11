import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kpa_doreczenia_terminy.json. Nie edytować ręcznie.

Podmioty: 0=inny:doreczajacy, 1=inny:odbierajacy_pismo, 2=inny:ogol_adresatow, 3=inny:osoba_upowazniona_przez_wnoszacego, 4=inny:osoba_wezwana, 5=inny:poczta_lub_operator, 6=inny:wezwany, 7=inny:zainteresowany, 8=organ, 9=strona
-/

namespace PlLaw.KPA

open Modalnosc

/-- art. 39 § 1: doreczenie_pisma_na_adres_elektroniczny (czynnosc 19) -/
def n_kpa_39_1 : Norma :=
  { id := 0, podmiot := 8, modalnosc := obowiazek, czynnosc := 19,
    warunki := [16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 2: doreczenie_pisma_za_pokwitowaniem (czynnosc 24) -/
def n_kpa_39_2 : Norma :=
  { id := 1, podmiot := 8, modalnosc := obowiazek, czynnosc := 24,
    warunki := [16], bez := [25], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 2 pkt 1: doreczenie_przez_operatora_wyznaczonego_hybrydowo (czynnosc 27) -/
def n_kpa_39_2p1 : Norma :=
  { id := 2, podmiot := 8, modalnosc := uprawnienie, czynnosc := 27,
    warunki := [16], bez := [25], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 2 pkt 2: doreczenie_przez_pracownikow_lub_upowaznione_osoby (czynnosc 28) -/
def n_kpa_39_2p2 : Norma :=
  { id := 3, podmiot := 8, modalnosc := uprawnienie, czynnosc := 28,
    warunki := [16], bez := [25], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 3 pkt 1: doreczenie_przesylka_rejestrowana (czynnosc 26) -/
def n_kpa_39_3p1 : Norma :=
  { id := 4, podmiot := 8, modalnosc := uprawnienie, czynnosc := 26,
    warunki := [16], bez := [25, 26], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 3 pkt 2: doreczenie_przez_pracownikow_lub_upowaznione_osoby (czynnosc 28) -/
def n_kpa_39_3p2 : Norma :=
  { id := 5, podmiot := 8, modalnosc := uprawnienie, czynnosc := 28,
    warunki := [16], bez := [25, 26], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 § 4: doreczenie_decyzji_w_trybie_paragrafu_3 (czynnosc 11) -/
def n_kpa_39_4 : Norma :=
  { id := 6, podmiot := 8, modalnosc := uprawnienie, czynnosc := 11,
    warunki := [12, 10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [0, 1] }
/-- art. 39^1 pkt 1: doreczenie_na_adres_z_bazy_adresow (czynnosc 15) -/
def n_kpa_39_1_p1 : Norma :=
  { id := 7, podmiot := 8, modalnosc := obowiazek, czynnosc := 15,
    warunki := [13, 93, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^1 pkt 2: doreczenie_na_adres_powiazany_z_usluga_rejestrowanego_doreczenia (czynnosc 14) -/
def n_kpa_39_1_p2 : Norma :=
  { id := 8, podmiot := 8, modalnosc := obowiazek, czynnosc := 14,
    warunki := [13, 93, 67], bez := [7], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^3 § 1: doreczenie_wydruku_pisma_elektronicznego (czynnosc 32) -/
def n_kpa_39_3_1 : Norma :=
  { id := 9, podmiot := 8, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [55, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^3 § 2 pkt 1: zamieszczenie_na_wydruku_informacji_o_postaci_elektronicznej (czynnosc 107) -/
def n_kpa_39_3_2p1 : Norma :=
  { id := 10, podmiot := 8, modalnosc := obowiazek, czynnosc := 107,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^3 § 2 pkt 2: zamieszczenie_na_wydruku_identyfikatora_pisma (czynnosc 106) -/
def n_kpa_39_3_2p2 : Norma :=
  { id := 11, podmiot := 8, modalnosc := obowiazek, czynnosc := 106,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^3 § 3: zamieszczenie_na_wydruku_odtworzonego_podpisu (czynnosc 108) -/
def n_kpa_39_3_3 : Norma :=
  { id := 12, podmiot := 8, modalnosc := uprawnienie, czynnosc := 108,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^3 § 4: wydruk_jako_dowod_tresci_pisma (czynnosc 95) -/
def n_kpa_39_3_4 : Norma :=
  { id := 13, podmiot := 2, modalnosc := definicja, czynnosc := 95,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39^4: ustalenie_dnia_doreczenia_wedlug_ustawy_o_doreczeniach_elektronicznych (czynnosc 73) -/
def n_kpa_39_4_0 : Norma :=
  { id := 14, podmiot := 8, modalnosc := obowiazek, czynnosc := 73,
    warunki := [14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 1: doreczenie_pisma_stronie_lub_przedstawicielowi (czynnosc 21) -/
def n_kpa_40_1 : Norma :=
  { id := 15, podmiot := 8, modalnosc := obowiazek, czynnosc := 21,
    warunki := [16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 2: doreczenie_pisma_pelnomocnikowi (czynnosc 20) -/
def n_kpa_40_2 : Norma :=
  { id := 16, podmiot := 8, modalnosc := obowiazek, czynnosc := 20,
    warunki := [16, 95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 2: doreczenie_pisma_tylko_jednemu_pelnomocnikowi (czynnosc 22) -/
def n_kpa_40_2b : Norma :=
  { id := 17, podmiot := 8, modalnosc := obowiazek, czynnosc := 22,
    warunki := [16, 22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 2: wskazanie_pelnomocnika_do_doreczen (czynnosc 84) -/
def n_kpa_40_2c : Norma :=
  { id := 18, podmiot := 9, modalnosc := uprawnienie, czynnosc := 84,
    warunki := [22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 3: doreczenie_pisma_wszystkim_stronom (czynnosc 23) -/
def n_kpa_40_3 : Norma :=
  { id := 19, podmiot := 8, modalnosc := obowiazek, czynnosc := 23,
    warunki := [16, 91], bez := [125], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 4: wskazanie_pelnomocnika_do_doreczen (czynnosc 84) -/
def n_kpa_40_4 : Norma :=
  { id := 20, podmiot := 9, modalnosc := obowiazek, czynnosc := 84,
    warunki := [92], bez := [50, 21, 11], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 5: pozostawienie_pisma_w_aktach_ze_skutkiem_doreczenia (czynnosc 53) -/
def n_kpa_40_5 : Norma :=
  { id := 21, podmiot := 8, modalnosc := obowiazek, czynnosc := 53,
    warunki := [38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 5: pouczenie_strony_o_skutku_niewskazania_pelnomocnika (czynnosc 49) -/
def n_kpa_40_5b : Norma :=
  { id := 22, podmiot := 8, modalnosc := obowiazek, czynnosc := 49,
    warunki := [52, 96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1: zawiadomienie_o_zmianie_adresu (czynnosc 114) -/
def n_kpa_41_1 : Norma :=
  { id := 23, podmiot := 9, modalnosc := obowiazek, czynnosc := 114,
    warunki := [108, 140], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 2: skutecznosc_doreczenia_pod_dotychczasowym_adresem (czynnosc 65) -/
def n_kpa_41_2 : Norma :=
  { id := 24, podmiot := 8, modalnosc := definicja, czynnosc := 65,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1: doreczenie_osobie_fizycznej_w_mieszkaniu_lub_miejscu_pracy (czynnosc 16) -/
def n_kpa_42_1 : Norma :=
  { id := 25, podmiot := 8, modalnosc := obowiazek, czynnosc := 16,
    warunki := [16, 5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2: doreczenie_w_lokalu_organu (czynnosc 29) -/
def n_kpa_42_2 : Norma :=
  { id := 26, podmiot := 8, modalnosc := uprawnienie, czynnosc := 29,
    warunki := [16], bez := [84], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 3: doreczenie_w_miejscu_zastania_adresata (czynnosc 30) -/
def n_kpa_42_3 : Norma :=
  { id := 27, podmiot := 8, modalnosc := obowiazek, czynnosc := 30,
    warunki := [16, 33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43: doreczenie_domownikowi_sasiadowi_lub_dozorcy (czynnosc 12) -/
def n_kpa_43_0 : Norma :=
  { id := 28, podmiot := 8, modalnosc := obowiazek, czynnosc := 12,
    warunki := [16, 35, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43: zawiadomienie_adresata_o_doreczeniu_sasiadowi_lub_dozorcy (czynnosc 112) -/
def n_kpa_43_0b : Norma :=
  { id := 29, podmiot := 8, modalnosc := obowiazek, czynnosc := 112,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 1 pkt 1: przechowanie_pisma_14_dni_w_placowce (czynnosc 57) -/
def n_kpa_44_1p1 : Norma :=
  { id := 30, podmiot := 5, modalnosc := obowiazek, czynnosc := 57,
    warunki := [32, 18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 1 pkt 2: zlozenie_pisma_na_14_dni_w_urzedzie_gminy (czynnosc 121) -/
def n_kpa_44_1p2 : Norma :=
  { id := 31, podmiot := 8, modalnosc := obowiazek, czynnosc := 121,
    warunki := [32, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 2: umieszczenie_zawiadomienia_o_pozostawieniu_pisma (czynnosc 71) -/
def n_kpa_44_2 : Norma :=
  { id := 32, podmiot := 8, modalnosc := obowiazek, czynnosc := 71,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 3: pozostawienie_powtornego_zawiadomienia (czynnosc 55) -/
def n_kpa_44_3 : Norma :=
  { id := 33, podmiot := 8, modalnosc := obowiazek, czynnosc := 55,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 4: domniemane_doreczenie_po_14_dniach (czynnosc 9) -/
def n_kpa_44_4 : Norma :=
  { id := 34, podmiot := 2, modalnosc := definicja, czynnosc := 9,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 4: pozostawienie_pisma_w_aktach (czynnosc 52) -/
def n_kpa_44_4b : Norma :=
  { id := 35, podmiot := 8, modalnosc := obowiazek, czynnosc := 52,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45: doreczenie_jednostce_organizacyjnej_w_siedzibie (czynnosc 13) -/
def n_kpa_45_0 : Norma :=
  { id := 36, podmiot := 8, modalnosc := obowiazek, czynnosc := 13,
    warunki := [16, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 1: doreczenie_osobie_upowaznionej_do_reprezentacji (czynnosc 17) -/
def n_kpa_45a_1 : Norma :=
  { id := 37, podmiot := 8, modalnosc := obowiazek, czynnosc := 17,
    warunki := [0], bez := [27, 28], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 2: doreczenie_wszystkim_osobom_reprezentacji_lacznej (czynnosc 31) -/
def n_kpa_45a_2 : Norma :=
  { id := 38, podmiot := 8, modalnosc := obowiazek, czynnosc := 31,
    warunki := [87, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 2: chwila_doreczenia_przy_reprezentacji_lacznej (czynnosc 2) -/
def n_kpa_45a_2b : Norma :=
  { id := 39, podmiot := 2, modalnosc := definicja, czynnosc := 2,
    warunki := [87, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 3: pozostawienie_pisma_w_aktach_ze_skutkiem_doreczenia (czynnosc 53) -/
def n_kpa_45a_3 : Norma :=
  { id := 40, podmiot := 8, modalnosc := obowiazek, czynnosc := 53,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 4: chwila_doreczenia_w_aktach_od_adnotacji (czynnosc 3) -/
def n_kpa_45a_4 : Norma :=
  { id := 41, podmiot := 2, modalnosc := definicja, czynnosc := 3,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 45a § 5: sporzadzenie_adnotacji_o_niemoznosci_ustalenia_adresu (czynnosc 68) -/
def n_kpa_45a_5 : Norma :=
  { id := 42, podmiot := 8, modalnosc := obowiazek, czynnosc := 68,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 46 § 1: potwierdzenie_doreczenia_podpisem (czynnosc 46) -/
def n_kpa_46_1 : Norma :=
  { id := 43, podmiot := 1, modalnosc := obowiazek, czynnosc := 46,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 46 § 2: stwierdzenie_daty_doreczenia_przez_doreczajacego (czynnosc 69) -/
def n_kpa_46_2 : Norma :=
  { id := 44, podmiot := 0, modalnosc := obowiazek, czynnosc := 69,
    warunki := [41, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 47 § 1: zwrot_pisma_nadawcy_z_adnotacja_o_odmowie (czynnosc 123) -/
def n_kpa_47_1 : Norma :=
  { id := 45, podmiot := 0, modalnosc := obowiazek, czynnosc := 123,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 47 § 1: wlaczenie_pisma_z_adnotacja_do_akt (czynnosc 79) -/
def n_kpa_47_1b : Norma :=
  { id := 46, podmiot := 8, modalnosc := obowiazek, czynnosc := 79,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 47 § 2: chwila_doreczenia_przy_odmowie_przyjecia (czynnosc 1) -/
def n_kpa_47_2 : Norma :=
  { id := 47, podmiot := 2, modalnosc := definicja, czynnosc := 1,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 48 § 1: doreczenie_przedstawicielowi_osoby_nieznanej_z_miejsca_pobytu (czynnosc 25) -/
def n_kpa_48_1 : Norma :=
  { id := 48, podmiot := 8, modalnosc := obowiazek, czynnosc := 25,
    warunki := [16, 3], bez := [81], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 48 § 2: doreczenie_osobie_z_immunitetem_wedlug_przepisow_szczegolnych (czynnosc 18) -/
def n_kpa_48_2 : Norma :=
  { id := 49, podmiot := 8, modalnosc := obowiazek, czynnosc := 18,
    warunki := [16, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49 § 1: zawiadomienie_stron_przez_obwieszczenie (czynnosc 117) -/
def n_kpa_49_1 : Norma :=
  { id := 50, podmiot := 8, modalnosc := uprawnienie, czynnosc := 117,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49 § 2: wskazanie_dnia_obwieszczenia (czynnosc 83) -/
def n_kpa_49_2 : Norma :=
  { id := 51, podmiot := 8, modalnosc := obowiazek, czynnosc := 83,
    warunki := [134], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49 § 2: chwila_zawiadomienia_po_14_dniach_od_obwieszczenia (czynnosc 4) -/
def n_kpa_49_2b : Norma :=
  { id := 52, podmiot := 2, modalnosc := definicja, czynnosc := 4,
    warunki := [134], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49a: zawiadomienie_przez_obwieszczenie (czynnosc 115) -/
def n_kpa_49a_0 : Norma :=
  { id := 53, podmiot := 8, modalnosc := uprawnienie, czynnosc := 115,
    warunki := [117], bez := [86], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49a: skutecznosc_zawiadomienia_wobec_stron_uprzedzonych (czynnosc 67) -/
def n_kpa_49a_0b : Norma :=
  { id := 54, podmiot := 2, modalnosc := definicja, czynnosc := 67,
    warunki := [135, 94], bez := [42], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49b § 1: udostepnienie_odpisu_decyzji_lub_postanowienia (czynnosc 70) -/
def n_kpa_49b_1 : Norma :=
  { id := 55, podmiot := 8, modalnosc := obowiazek, czynnosc := 70,
    warunki := [134, 88, 123], bez := [98], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 49b § 2: powiadomienie_strony_o_mozliwym_sposobie_udostepnienia_odpisu (czynnosc 50) -/
def n_kpa_49b_2 : Norma :=
  { id := 56, podmiot := 8, modalnosc := obowiazek, czynnosc := 50,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 50 § 1: wezwanie_osoby_do_udzialu_i_zlozenia_wyjasnien (czynnosc 77) -/
def n_kpa_50_1 : Norma :=
  { id := 57, podmiot := 8, modalnosc := uprawnienie, czynnosc := 77,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 50 § 2: dolozenie_staran_by_wezwanie_nie_bylo_uciazliwe (czynnosc 8) -/
def n_kpa_50_2 : Norma :=
  { id := 58, podmiot := 8, modalnosc := obowiazek, czynnosc := 8,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 50 § 3: dokonanie_czynnosci_w_miejscu_pobytu_wezwanego (czynnosc 7) -/
def n_kpa_50_3 : Norma :=
  { id := 59, podmiot := 8, modalnosc := uprawnienie, czynnosc := 7,
    warunki := [114, 74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 51 § 1: osobiste_stawiennictwo_na_wezwanie (czynnosc 38) -/
def n_kpa_51_1 : Norma :=
  { id := 60, podmiot := 6, modalnosc := obowiazek, czynnosc := 38,
    warunki := [112, 115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 51 § 2: osobiste_stawiennictwo_na_wezwanie (czynnosc 38) -/
def n_kpa_51_2 : Norma :=
  { id := 61, podmiot := 6, modalnosc := obowiazek, czynnosc := 38,
    warunki := [112, 116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 52: zwrocenie_sie_do_wlasciwego_organu_o_wezwanie_osoby (czynnosc 122) -/
def n_kpa_52_0 : Norma :=
  { id := 62, podmiot := 8, modalnosc := obowiazek, czynnosc := 122,
    warunki := [108, 49], bez := [39], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 52: oznaczenie_okolicznosci_wyjasnien_lub_czynnosci (czynnosc 40) -/
def n_kpa_52_0b : Norma :=
  { id := 63, podmiot := 8, modalnosc := obowiazek, czynnosc := 40,
    warunki := [141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 53: wylaczenie_art_51_i_52 (czynnosc 96) -/
def n_kpa_53_0 : Norma :=
  { id := 64, podmiot := 8, modalnosc := definicja, czynnosc := 96,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 1: wskazanie_w_wezwaniu_organu_wzywajacego (czynnosc 85) -/
def n_kpa_54_1p1 : Norma :=
  { id := 65, podmiot := 8, modalnosc := obowiazek, czynnosc := 85,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 2: wskazanie_w_wezwaniu_wzywanego (czynnosc 90) -/
def n_kpa_54_1p2 : Norma :=
  { id := 66, podmiot := 8, modalnosc := obowiazek, czynnosc := 90,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 3: wskazanie_w_wezwaniu_sprawy_charakteru_i_celu (czynnosc 88) -/
def n_kpa_54_1p3 : Norma :=
  { id := 67, podmiot := 8, modalnosc := obowiazek, czynnosc := 88,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 4: wskazanie_w_wezwaniu_sposobu_stawiennictwa (czynnosc 87) -/
def n_kpa_54_1p4 : Norma :=
  { id := 68, podmiot := 8, modalnosc := obowiazek, czynnosc := 87,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 5: wskazanie_w_wezwaniu_terminu_lub_miejsca_stawiennictwa (czynnosc 89) -/
def n_kpa_54_1p5 : Norma :=
  { id := 69, podmiot := 8, modalnosc := obowiazek, czynnosc := 89,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1 pkt 6: wskazanie_w_wezwaniu_skutkow_niezastosowania_sie (czynnosc 86) -/
def n_kpa_54_1p6 : Norma :=
  { id := 70, podmiot := 8, modalnosc := obowiazek, czynnosc := 86,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 1a: zawarcie_w_wezwaniu_informacji_rodo (czynnosc 110) -/
def n_kpa_54_1a : Norma :=
  { id := 71, podmiot := 8, modalnosc := obowiazek, czynnosc := 110,
    warunki := [112], bez := [69], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 54 § 2: opatrzenie_wezwania_podpisem_pracownika (czynnosc 37) -/
def n_kpa_54_2 : Norma :=
  { id := 72, podmiot := 8, modalnosc := obowiazek, czynnosc := 37,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 55 § 1: wezwanie_telefoniczne_lub_innymi_srodkami_lacznosci (czynnosc 78) -/
def n_kpa_55_1 : Norma :=
  { id := 73, podmiot := 8, modalnosc := uprawnienie, czynnosc := 78,
    warunki := [112, 90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 55 § 1: podanie_danych_przy_wezwaniu_telefonicznym (czynnosc 42) -/
def n_kpa_55_1b : Norma :=
  { id := 74, podmiot := 8, modalnosc := obowiazek, czynnosc := 42,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 55 § 2: skutecznosc_wezwania_telefonicznego (czynnosc 66) -/
def n_kpa_55_2 : Norma :=
  { id := 75, podmiot := 2, modalnosc := definicja, czynnosc := 66,
    warunki := [113], bez := [109], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 56 § 1: przyznanie_kosztow_podrozy_i_naleznosci (czynnosc 63) -/
def n_kpa_56_1 : Norma :=
  { id := 76, podmiot := 8, modalnosc := obowiazek, czynnosc := 63,
    warunki := [48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 56 § 2: zgloszenie_zadania_przyznania_naleznosci_przed_decyzja (czynnosc 120) -/
def n_kpa_56_2 : Norma :=
  { id := 77, podmiot := 4, modalnosc := obowiazek, czynnosc := 120,
    warunki := [48, 80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 1: poczatek_biegu_terminu_dniowego (czynnosc 41) -/
def n_kpa_57_1 : Norma :=
  { id := 78, podmiot := 2, modalnosc := definicja, czynnosc := 41,
    warunki := [100, 58], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 1: koniec_terminu_dniowego (czynnosc 33) -/
def n_kpa_57_1b : Norma :=
  { id := 79, podmiot := 2, modalnosc := definicja, czynnosc := 33,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 2: koniec_terminu_tygodniowego (czynnosc 36) -/
def n_kpa_57_2 : Norma :=
  { id := 80, podmiot := 2, modalnosc := definicja, czynnosc := 36,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 3: koniec_terminu_miesiecznego (czynnosc 34) -/
def n_kpa_57_3 : Norma :=
  { id := 81, podmiot := 2, modalnosc := definicja, czynnosc := 34,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 3a: koniec_terminu_rocznego (czynnosc 35) -/
def n_kpa_57_3a : Norma :=
  { id := 82, podmiot := 2, modalnosc := definicja, czynnosc := 35,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 4: przesuniecie_konca_terminu_z_dnia_wolnego (czynnosc 60) -/
def n_kpa_57_4 : Norma :=
  { id := 83, podmiot := 2, modalnosc := definicja, czynnosc := 60,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 1: zachowanie_terminu_przez_wyslanie_elektroniczne (czynnosc 100) -/
def n_kpa_57_5p1 : Norma :=
  { id := 84, podmiot := 2, modalnosc := definicja, czynnosc := 100,
    warunki := [56, 31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 2: zachowanie_terminu_przez_nadanie_w_placowce_pocztowej (czynnosc 97) -/
def n_kpa_57_5p2 : Norma :=
  { id := 85, podmiot := 2, modalnosc := definicja, czynnosc := 97,
    warunki := [53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 3: zachowanie_terminu_przez_zlozenie_w_urzedzie_konsularnym (czynnosc 103) -/
def n_kpa_57_5p3 : Norma :=
  { id := 86, podmiot := 2, modalnosc := definicja, czynnosc := 103,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 4: zachowanie_terminu_przez_zlozenie_w_dowodztwie_jednostki (czynnosc 102) -/
def n_kpa_57_5p4 : Norma :=
  { id := 87, podmiot := 2, modalnosc := definicja, czynnosc := 102,
    warunki := [57, 139], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 5: zachowanie_terminu_przez_zlozenie_kapitanowi_statku (czynnosc 101) -/
def n_kpa_57_5p5 : Norma :=
  { id := 88, podmiot := 2, modalnosc := definicja, czynnosc := 101,
    warunki := [57, 137], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 57 § 5 pkt 6: zachowanie_terminu_przez_zlozenie_w_zakladzie_karnym (czynnosc 104) -/
def n_kpa_57_5p6 : Norma :=
  { id := 89, podmiot := 2, modalnosc := definicja, czynnosc := 104,
    warunki := [57, 138], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 58 § 1: przywrocenie_terminu (czynnosc 61) -/
def n_kpa_58_1 : Norma :=
  { id := 90, podmiot := 8, modalnosc := obowiazek, czynnosc := 61,
    warunki := [105, 78, 104], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 58 § 2: wniesienie_prosby_o_przywrocenie_terminu_w_7_dni (czynnosc 82) -/
def n_kpa_58_2 : Norma :=
  { id := 91, podmiot := 7, modalnosc := obowiazek, czynnosc := 82,
    warunki := [105, 107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 58 § 2: dopelnienie_czynnosci_wraz_z_prosba_o_przywrocenie (czynnosc 10) -/
def n_kpa_58_2b : Norma :=
  { id := 92, podmiot := 7, modalnosc := obowiazek, czynnosc := 10,
    warunki := [122], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 58 § 3: przywrocenie_terminu_do_zlozenia_prosby_o_przywrocenie (czynnosc 62) -/
def n_kpa_58_3 : Norma :=
  { id := 93, podmiot := 8, modalnosc := zakaz, czynnosc := 62,
    warunki := [106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 59 § 1: postanowienie_o_przywroceniu_terminu (czynnosc 45) -/
def n_kpa_59_1 : Norma :=
  { id := 94, podmiot := 8, modalnosc := kompetencja, czynnosc := 45,
    warunki := [76], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 59 § 1: zazalenie_na_odmowe_przywrocenia_terminu (czynnosc 118) -/
def n_kpa_59_1b : Norma :=
  { id := 95, podmiot := 9, modalnosc := uprawnienie, czynnosc := 118,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 59 § 2: ostateczne_postanowienie_o_przywroceniu_terminu_do_odwolania_lub_zazalenia (czynnosc 39) -/
def n_kpa_59_2 : Norma :=
  { id := 96, podmiot := 8, modalnosc := kompetencja, czynnosc := 39,
    warunki := [77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [94] }
/-- art. 60: wstrzymanie_wykonania_decyzji_lub_postanowienia (czynnosc 91) -/
def n_kpa_60_0 : Norma :=
  { id := 97, podmiot := 8, modalnosc := uprawnienie, czynnosc := 91,
    warunki := [79, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 1: wszczecie_postepowania_na_zadanie_lub_z_urzedu (czynnosc 92) -/
def n_kpa_61_1 : Norma :=
  { id := 98, podmiot := 8, modalnosc := definicja, czynnosc := 92,
    warunki := [126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 2: wszczecie_z_urzedu_postepowania_wymagajacego_wniosku (czynnosc 93) -/
def n_kpa_61_2 : Norma :=
  { id := 99, podmiot := 8, modalnosc := uprawnienie, czynnosc := 93,
    warunki := [97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 2: uzyskanie_zgody_strony_na_wszczecie_z_urzedu (czynnosc 75) -/
def n_kpa_61_2b : Norma :=
  { id := 100, podmiot := 8, modalnosc := obowiazek, czynnosc := 75,
    warunki := [129], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 2: umorzenie_postepowania (czynnosc 72) -/
def n_kpa_61_2c : Norma :=
  { id := 101, podmiot := 8, modalnosc := obowiazek, czynnosc := 72,
    warunki := [129], bez := [136], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 3: data_wszczecia_postepowania_na_zadanie (czynnosc 5) -/
def n_kpa_61_3 : Norma :=
  { id := 102, podmiot := 2, modalnosc := definicja, czynnosc := 5,
    warunki := [127], bez := [119], wyjatkiOd := [],
    szczegolnaWobec := [103] }
/-- art. 61 § 3a: data_wszczecia_postepowania_wniesionego_elektronicznie (czynnosc 6) -/
def n_kpa_61_3a : Norma :=
  { id := 103, podmiot := 2, modalnosc := definicja, czynnosc := 6,
    warunki := [127, 120], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 4: zawiadomienie_stron_o_wszczeciu_postepowania (czynnosc 116) -/
def n_kpa_61_4 : Norma :=
  { id := 104, podmiot := 8, modalnosc := obowiazek, czynnosc := 116,
    warunki := [128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61 § 5: przekazanie_stronie_informacji_rodo (czynnosc 59) -/
def n_kpa_61_5 : Norma :=
  { id := 105, podmiot := 8, modalnosc := obowiazek, czynnosc := 59,
    warunki := [51], bez := [68], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61a § 1: wydanie_postanowienia_o_odmowie_wszczecia_postepowania (czynnosc 94) -/
def n_kpa_61a_1 : Norma :=
  { id := 106, podmiot := 8, modalnosc := obowiazek, czynnosc := 94,
    warunki := [131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 61a § 2: zazalenie_na_odmowe_wszczecia_postepowania (czynnosc 119) -/
def n_kpa_61a_2 : Norma :=
  { id := 107, podmiot := 9, modalnosc := uprawnienie, czynnosc := 119,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 62: prowadzenie_jednego_postepowania_dla_wielu_stron (czynnosc 56) -/
def n_kpa_62_0 : Norma :=
  { id := 108, podmiot := 8, modalnosc := uprawnienie, czynnosc := 56,
    warunki := [75, 99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 1: wniesienie_podania_pismem_faksem_lub_do_protokolu (czynnosc 81) -/
def n_kpa_63_1 : Norma :=
  { id := 109, podmiot := 9, modalnosc := obowiazek, czynnosc := 81,
    warunki := [121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 1: wniesienie_podania_elektronicznego_na_adres_lub_konto (czynnosc 80) -/
def n_kpa_63_1b : Norma :=
  { id := 110, podmiot := 9, modalnosc := obowiazek, czynnosc := 80,
    warunki := [121, 62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 1: pozostawienie_bez_rozpoznania_podania_na_poczte_elektroniczna (czynnosc 51) -/
def n_kpa_63_1c : Norma :=
  { id := 111, podmiot := 8, modalnosc := obowiazek, czynnosc := 51,
    warunki := [66], bez := [43], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 3: podpisanie_podania_przez_wnoszacego (czynnosc 43) -/
def n_kpa_63_3 : Norma :=
  { id := 112, podmiot := 9, modalnosc := obowiazek, czynnosc := 43,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 3: podpisanie_podania_za_wnoszacego_z_wzmianka (czynnosc 44) -/
def n_kpa_63_3b : Norma :=
  { id := 113, podmiot := 3, modalnosc := obowiazek, czynnosc := 44,
    warunki := [124], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 3a: zawarcie_w_podaniu_danych_wedlug_wzoru (czynnosc 109) -/
def n_kpa_63_3a : Norma :=
  { id := 114, podmiot := 9, modalnosc := obowiazek, czynnosc := 109,
    warunki := [65, 85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 63 § 4: potwierdzenie_wniesienia_podania (czynnosc 47) -/
def n_kpa_63_4 : Norma :=
  { id := 115, podmiot := 8, modalnosc := obowiazek, czynnosc := 47,
    warunki := [132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 64 § 1: pozostawienie_podania_bez_rozpoznania (czynnosc 54) -/
def n_kpa_64_1 : Norma :=
  { id := 116, podmiot := 8, modalnosc := obowiazek, czynnosc := 54,
    warunki := [], bez := [8, 29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 64 § 2: wezwanie_do_usuniecia_brakow_podania (czynnosc 76) -/
def n_kpa_64_2 : Norma :=
  { id := 117, podmiot := 8, modalnosc := obowiazek, czynnosc := 76,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 64 § 2: pouczenie_o_skutku_nieusuniecia_brakow (czynnosc 48) -/
def n_kpa_64_2b : Norma :=
  { id := 118, podmiot := 8, modalnosc := obowiazek, czynnosc := 48,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 65 § 1: przekazanie_podania_organowi_wlasciwemu (czynnosc 58) -/
def n_kpa_65_1 : Norma :=
  { id := 119, podmiot := 8, modalnosc := obowiazek, czynnosc := 58,
    warunki := [63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 65 § 1: uzasadnienie_zawiadomienia_o_przekazaniu (czynnosc 74) -/
def n_kpa_65_1b : Norma :=
  { id := 120, podmiot := 8, modalnosc := obowiazek, czynnosc := 74,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 65 § 1a: zawarcie_w_zawiadomieniu_o_przekazaniu_informacji_rodo (czynnosc 111) -/
def n_kpa_65_1a : Norma :=
  { id := 121, podmiot := 8, modalnosc := obowiazek, czynnosc := 111,
    warunki := [82], bez := [70], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 65 § 2: zachowanie_terminu_przez_wniesienie_do_organu_niewlasciwego (czynnosc 99) -/
def n_kpa_65_2 : Norma :=
  { id := 122, podmiot := 2, modalnosc := definicja, czynnosc := 99,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 1: rozpoznanie_spraw_nalezacych_do_wlasciwosci_organu (czynnosc 64) -/
def n_kpa_66_1 : Norma :=
  { id := 123, podmiot := 8, modalnosc := obowiazek, czynnosc := 64,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 1: zawiadomienie_o_koniecznosci_odrebnego_podania (czynnosc 113) -/
def n_kpa_66_1b : Norma :=
  { id := 124, podmiot := 8, modalnosc := obowiazek, czynnosc := 113,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 2: zachowanie_terminu_przez_odrebne_podanie (czynnosc 98) -/
def n_kpa_66_2 : Norma :=
  { id := 125, podmiot := 2, modalnosc := definicja, czynnosc := 98,
    warunki := [46, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 3: zwrot_podania_wnoszacemu (czynnosc 125) -/
def n_kpa_66_3 : Norma :=
  { id := 126, podmiot := 8, modalnosc := obowiazek, czynnosc := 125,
    warunki := [63], bez := [30], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 3: zwrot_podania_w_drodze_postanowienia (czynnosc 124) -/
def n_kpa_66_3b : Norma :=
  { id := 127, podmiot := 8, modalnosc := obowiazek, czynnosc := 124,
    warunki := [142], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66 § 4: zwrot_podania_wnoszacemu (czynnosc 125) -/
def n_kpa_66_4 : Norma :=
  { id := 128, podmiot := 8, modalnosc := zakaz, czynnosc := 125,
    warunki := [118, 89], bez := [], wyjatkiOd := [126],
    szczegolnaWobec := [] }
/-- art. 66a § 1: zalozenie_metryki_sprawy (czynnosc 105) -/
def n_kpa_66a_1 : Norma :=
  { id := 129, podmiot := 8, modalnosc := obowiazek, czynnosc := 105,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 66a § 3: biezaca_aktualizacja_metryki_sprawy (czynnosc 0) -/
def n_kpa_66a_3 : Norma :=
  { id := 130, podmiot := 8, modalnosc := obowiazek, czynnosc := 0,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: KPA, doreczenia, wezwania, terminy (art. 39-66) (kolejność jak w data/norms/kpa_doreczenia_terminy.json). -/
def normyKC : List Norma :=
  [n_kpa_39_1,
   n_kpa_39_2,
   n_kpa_39_2p1,
   n_kpa_39_2p2,
   n_kpa_39_3p1,
   n_kpa_39_3p2,
   n_kpa_39_4,
   n_kpa_39_1_p1,
   n_kpa_39_1_p2,
   n_kpa_39_3_1,
   n_kpa_39_3_2p1,
   n_kpa_39_3_2p2,
   n_kpa_39_3_3,
   n_kpa_39_3_4,
   n_kpa_39_4_0,
   n_kpa_40_1,
   n_kpa_40_2,
   n_kpa_40_2b,
   n_kpa_40_2c,
   n_kpa_40_3,
   n_kpa_40_4,
   n_kpa_40_5,
   n_kpa_40_5b,
   n_kpa_41_1,
   n_kpa_41_2,
   n_kpa_42_1,
   n_kpa_42_2,
   n_kpa_42_3,
   n_kpa_43_0,
   n_kpa_43_0b,
   n_kpa_44_1p1,
   n_kpa_44_1p2,
   n_kpa_44_2,
   n_kpa_44_3,
   n_kpa_44_4,
   n_kpa_44_4b,
   n_kpa_45_0,
   n_kpa_45a_1,
   n_kpa_45a_2,
   n_kpa_45a_2b,
   n_kpa_45a_3,
   n_kpa_45a_4,
   n_kpa_45a_5,
   n_kpa_46_1,
   n_kpa_46_2,
   n_kpa_47_1,
   n_kpa_47_1b,
   n_kpa_47_2,
   n_kpa_48_1,
   n_kpa_48_2,
   n_kpa_49_1,
   n_kpa_49_2,
   n_kpa_49_2b,
   n_kpa_49a_0,
   n_kpa_49a_0b,
   n_kpa_49b_1,
   n_kpa_49b_2,
   n_kpa_50_1,
   n_kpa_50_2,
   n_kpa_50_3,
   n_kpa_51_1,
   n_kpa_51_2,
   n_kpa_52_0,
   n_kpa_52_0b,
   n_kpa_53_0,
   n_kpa_54_1p1,
   n_kpa_54_1p2,
   n_kpa_54_1p3,
   n_kpa_54_1p4,
   n_kpa_54_1p5,
   n_kpa_54_1p6,
   n_kpa_54_1a,
   n_kpa_54_2,
   n_kpa_55_1,
   n_kpa_55_1b,
   n_kpa_55_2,
   n_kpa_56_1,
   n_kpa_56_2,
   n_kpa_57_1,
   n_kpa_57_1b,
   n_kpa_57_2,
   n_kpa_57_3,
   n_kpa_57_3a,
   n_kpa_57_4,
   n_kpa_57_5p1,
   n_kpa_57_5p2,
   n_kpa_57_5p3,
   n_kpa_57_5p4,
   n_kpa_57_5p5,
   n_kpa_57_5p6,
   n_kpa_58_1,
   n_kpa_58_2,
   n_kpa_58_2b,
   n_kpa_58_3,
   n_kpa_59_1,
   n_kpa_59_1b,
   n_kpa_59_2,
   n_kpa_60_0,
   n_kpa_61_1,
   n_kpa_61_2,
   n_kpa_61_2b,
   n_kpa_61_2c,
   n_kpa_61_3,
   n_kpa_61_3a,
   n_kpa_61_4,
   n_kpa_61_5,
   n_kpa_61a_1,
   n_kpa_61a_2,
   n_kpa_62_0,
   n_kpa_63_1,
   n_kpa_63_1b,
   n_kpa_63_1c,
   n_kpa_63_3,
   n_kpa_63_3b,
   n_kpa_63_3a,
   n_kpa_63_4,
   n_kpa_64_1,
   n_kpa_64_2,
   n_kpa_64_2b,
   n_kpa_65_1,
   n_kpa_65_1b,
   n_kpa_65_1a,
   n_kpa_65_2,
   n_kpa_66_1,
   n_kpa_66_1b,
   n_kpa_66_2,
   n_kpa_66_3,
   n_kpa_66_3b,
   n_kpa_66_4,
   n_kpa_66a_1,
   n_kpa_66a_3]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kpa-66-3 vs kpa-66-4 (zwrot_podania_wnoszacemu). Prawdziwe fakty: podanie_wniesione_do_organu_niewlasciwego, sad_uznal_sie_juz_za_niewlasciwy, wlasciwy_sad_powszechny. -/
def swiat_1 : List Nat := [63, 89, 118]
theorem konfliktSurowy_1 : konflikt n_kpa_66_3 n_kpa_66_4 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kpa_66_3 n_kpa_66_4 swiat_1 = false := by decide

end PlLaw.KPA
