import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/prd_zasady_ruchu.json. Nie edytować ręcznie.

Podmioty: 0=inny:ogol_adresatow, 1=inny:organ_rejestrujacy_pojazd, 2=inny:organ_zarzadzajacy_ruchem, 3=inny:rada_ministrow, 4=kierujacy, 5=kierujacy_wyprzedzany
-/

namespace PlLaw.PRD

open Modalnosc

/-- art. 19 § 1: jazda_z_predkoscia_zapewniajaca_panowanie_nad_pojazdem (czynnosc 7) -/
def n_prd_19_1 : Norma :=
  { id := 0, podmiot := 4, modalnosc := obowiazek, czynnosc := 7,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 2 pkt 1: jazda_z_predkoscia_nieutrudniajaca_jazdy_innym (czynnosc 5) -/
def n_prd_19_2p1 : Norma :=
  { id := 1, podmiot := 4, modalnosc := obowiazek, czynnosc := 5,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 2 pkt 2: hamowanie_bez_zagrozenia_ruchu (czynnosc 2) -/
def n_prd_19_2p2 : Norma :=
  { id := 2, podmiot := 4, modalnosc := obowiazek, czynnosc := 2,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 2 pkt 3: utrzymywanie_odstepu_niezbednego_do_uniknieca_zderzenia (czynnosc 64) -/
def n_prd_19_2p3 : Norma :=
  { id := 3, podmiot := 4, modalnosc := obowiazek, czynnosc := 64,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 3: utrzymywanie_odstepu_umozliwiajacego_wjazd_wyprzedzajacym (czynnosc 65) -/
def n_prd_19_3 : Norma :=
  { id := 4, podmiot := 4, modalnosc := obowiazek, czynnosc := 65,
    warunki := [64, 17, 57], bez := [79, 129], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 3a: zachowanie_minimalnego_odstepu_na_autostradzie_i_ekspresowej (czynnosc 93) -/
def n_prd_19_3a : Norma :=
  { id := 5, podmiot := 4, modalnosc := obowiazek, czynnosc := 93,
    warunki := [68], bez := [32], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 4 pkt 1: utrzymywanie_odstepu_50_m_w_tunelu (czynnosc 62) -/
def n_prd_19_4p1 : Norma :=
  { id := 6, podmiot := 4, modalnosc := obowiazek, czynnosc := 62,
    warunki := [64, 93, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 4 pkt 2: utrzymywanie_odstepu_80_m_w_tunelu (czynnosc 63) -/
def n_prd_19_4p2 : Norma :=
  { id := 7, podmiot := 4, modalnosc := obowiazek, czynnosc := 63,
    warunki := [64, 93], bez := [60], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 5: zmiana_dopuszczalnego_odstepu_w_tunelu (czynnosc 107) -/
def n_prd_19_5 : Norma :=
  { id := 8, podmiot := 2, modalnosc := kompetencja, czynnosc := 107,
    warunki := [93, 147], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 1: predkosc_dopuszczalna_50_w_obszarze_zabudowanym (czynnosc 32) -/
def n_prd_20_1 : Norma :=
  { id := 9, podmiot := 0, modalnosc := definicja, czynnosc := 32,
    warunki := [43], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 2: predkosc_dopuszczalna_20_w_strefie_zamieszkania (czynnosc 29) -/
def n_prd_20_2 : Norma :=
  { id := 10, podmiot := 0, modalnosc := definicja, czynnosc := 29,
    warunki := [88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 1 lit. a: predkosc_dopuszczalna_140_autostrada_pojazd_lekki (czynnosc 27) -/
def n_prd_20_3p1la : Norma :=
  { id := 11, podmiot := 0, modalnosc := definicja, czynnosc := 27,
    warunki := [64, 82, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 1 lit. b: predkosc_dopuszczalna_120_ekspresowa_dwujezdniowa_pojazd_lekki (czynnosc 26) -/
def n_prd_20_3p1lb : Norma :=
  { id := 12, podmiot := 0, modalnosc := definicja, czynnosc := 26,
    warunki := [64, 82, 10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 1 lit. c: predkosc_dopuszczalna_100_ekspresowa_jednojezdniowa_pojazd_lekki (czynnosc 25) -/
def n_prd_20_3p1lc : Norma :=
  { id := 13, podmiot := 0, modalnosc := definicja, czynnosc := 25,
    warunki := [64, 82, 11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 1 lit. d: predkosc_dopuszczalna_90_pozostale_drogi_pojazd_lekki (czynnosc 35) -/
def n_prd_20_3p1ld : Norma :=
  { id := 14, podmiot := 0, modalnosc := definicja, czynnosc := 35,
    warunki := [64, 82, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 2 lit. a: predkosc_dopuszczalna_80_pojazd_ciezki (czynnosc 34) -/
def n_prd_20_3p2la : Norma :=
  { id := 15, podmiot := 0, modalnosc := definicja, czynnosc := 34,
    warunki := [64, 143, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 3 pkt 2 lit. b: predkosc_dopuszczalna_70_pozostale_drogi_pojazd_ciezki (czynnosc 33) -/
def n_prd_20_3p2lb : Norma :=
  { id := 16, podmiot := 0, modalnosc := definicja, czynnosc := 33,
    warunki := [64, 143, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 4: predkosc_dopuszczalna_100_autobusu_na_autostradzie_i_ekspresowej (czynnosc 24) -/
def n_prd_20_4 : Norma :=
  { id := 17, podmiot := 0, modalnosc := definicja, czynnosc := 24,
    warunki := [0, 3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 5a: wprowadzenie_ograniczen_predkosci_pojazdow_samochodowych_rozporzadzeniem (czynnosc 75) -/
def n_prd_20_5a : Norma :=
  { id := 18, podmiot := 3, modalnosc := kompetencja, czynnosc := 75,
    warunki := [108, 128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 6 pkt 1: predkosc_dopuszczalna_30_ciagnika_rolniczego (czynnosc 30) -/
def n_prd_20_6p1 : Norma :=
  { id := 19, podmiot := 0, modalnosc := definicja, czynnosc := 30,
    warunki := [6], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 6 pkt 2: predkosc_dopuszczalna_pojazdu_z_urzadzeniem_wystajacym_do_przodu (czynnosc 36) -/
def n_prd_20_6p2 : Norma :=
  { id := 20, podmiot := 0, modalnosc := definicja, czynnosc := 36,
    warunki := [58], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 6 pkt 3: predkosc_dopuszczalna_40_przy_przewozie_dziecka (czynnosc 31) -/
def n_prd_20_6p3 : Norma :=
  { id := 21, podmiot := 0, modalnosc := definicja, czynnosc := 31,
    warunki := [36, 76], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20 § 6 pkt 4: predkosc_dopuszczalna_20_hulajnogi_elektrycznej (czynnosc 28) -/
def n_prd_20_6p4 : Norma :=
  { id := 22, podmiot := 0, modalnosc := definicja, czynnosc := 28,
    warunki := [12], bez := [89], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 1: zmiana_predkosci_dopuszczalnej_w_obszarze_zabudowanym (czynnosc 109) -/
def n_prd_21_1 : Norma :=
  { id := 23, podmiot := 2, modalnosc := kompetencja, czynnosc := 109,
    warunki := [43, 147], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 2 pkt 1: zmniejszenie_predkosci_dopuszczalnej_w_obszarze_zabudowanym (czynnosc 111) -/
def n_prd_21_2p1 : Norma :=
  { id := 24, podmiot := 2, modalnosc := kompetencja, czynnosc := 111,
    warunki := [43, 147, 101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 2 pkt 2: zwiekszenie_predkosci_dopuszczalnej_w_obszarze_zabudowanym (czynnosc 113) -/
def n_prd_21_2p2 : Norma :=
  { id := 25, podmiot := 2, modalnosc := kompetencja, czynnosc := 113,
    warunki := [43, 147, 102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 3: zmniejszenie_predkosci_dopuszczalnej_poza_obszarem_zabudowanym (czynnosc 110) -/
def n_prd_21_3 : Norma :=
  { id := 26, podmiot := 2, modalnosc := kompetencja, czynnosc := 110,
    warunki := [64, 147, 101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 4: ustalenie_nizszej_predkosci_dla_indywidualnego_pojazdu (czynnosc 52) -/
def n_prd_21_4 : Norma :=
  { id := 27, podmiot := 1, modalnosc := kompetencja, czynnosc := 52,
    warunki := [97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 4: uwidocznienie_ograniczenia_predkosci_na_znaku_z_tylu_pojazdu (czynnosc 66) -/
def n_prd_21_4b : Norma :=
  { id := 28, podmiot := 0, modalnosc := obowiazek, czynnosc := 66,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 1: zmiana_kierunku_jazdy_lub_pasa_ruchu (czynnosc 108) -/
def n_prd_22_1 : Norma :=
  { id := 29, podmiot := 4, modalnosc := uprawnienie, czynnosc := 108,
    warunki := [126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 2 pkt 1: zblizenie_sie_do_prawej_krawedzi_jezdni (czynnosc 103) -/
def n_prd_22_2p1 : Norma :=
  { id := 30, podmiot := 4, modalnosc := obowiazek, czynnosc := 103,
    warunki := [132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 2 pkt 2: zblizenie_sie_do_srodka_jezdni_lub_lewej_krawedzi (czynnosc 104) -/
def n_prd_22_2p2 : Norma :=
  { id := 31, podmiot := 4, modalnosc := obowiazek, czynnosc := 104,
    warunki := [131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 3: wylaczenie_obowiazku_zblizenia_sie_do_krawedzi_jezdni (czynnosc 77) -/
def n_prd_22_3 : Norma :=
  { id := 32, podmiot := 4, modalnosc := definicja, czynnosc := 77,
    warunki := [111], bez := [], wyjatkiOd := [30, 31],
    szczegolnaWobec := [] }
/-- art. 22 § 4: ustapienie_pierwszenstwa_przy_zmianie_pasa_ruchu (czynnosc 60) -/
def n_prd_22_4 : Norma :=
  { id := 33, podmiot := 4, modalnosc := obowiazek, czynnosc := 60,
    warunki := [144], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 4a: umozliwienie_zmiany_pasa_jednemu_pojazdowi_przy_zanikaniu_pasa (czynnosc 44) -/
def n_prd_22_4a : Norma :=
  { id := 34, podmiot := 4, modalnosc := obowiazek, czynnosc := 44,
    warunki := [146, 22, 14], bez := [39], wyjatkiOd := [33],
    szczegolnaWobec := [] }
/-- art. 22 § 4b: umozliwienie_zmiany_pasa_z_prawej_a_potem_z_lewej_strony (czynnosc 45) -/
def n_prd_22_4b : Norma :=
  { id := 35, podmiot := 4, modalnosc := obowiazek, czynnosc := 45,
    warunki := [146, 21, 49, 15], bez := [38], wyjatkiOd := [33],
    szczegolnaWobec := [] }
/-- art. 22 § 5: sygnalizowanie_kierunkowskazem_zamiaru_zmiany_kierunku_lub_pasa (czynnosc 42) -/
def n_prd_22_5 : Norma :=
  { id := 36, podmiot := 4, modalnosc := obowiazek, czynnosc := 42,
    warunki := [134], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 5: zaprzestanie_sygnalizowania_po_manewrze (czynnosc 96) -/
def n_prd_22_5b : Norma :=
  { id := 37, podmiot := 4, modalnosc := obowiazek, czynnosc := 96,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 5a: sygnalizowanie_reka_zamiaru_zmiany_kierunku_lub_pasa (czynnosc 43) -/
def n_prd_22_5a : Norma :=
  { id := 38, podmiot := 4, modalnosc := obowiazek, czynnosc := 43,
    warunki := [134], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 6 pkt 1: zawracanie_w_tunelu_na_moscie_wiadukcie_lub_drodze_jednokierunkowej (czynnosc 101) -/
def n_prd_22_6p1 : Norma :=
  { id := 39, podmiot := 4, modalnosc := zakaz, czynnosc := 101,
    warunki := [137, 95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 6 pkt 2: zawracanie_na_autostradzie (czynnosc 99) -/
def n_prd_22_6p2 : Norma :=
  { id := 40, podmiot := 4, modalnosc := zakaz, czynnosc := 99,
    warunki := [137, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 6 pkt 3: zawracanie_na_drodze_ekspresowej (czynnosc 100) -/
def n_prd_22_6p3 : Norma :=
  { id := 41, podmiot := 4, modalnosc := zakaz, czynnosc := 100,
    warunki := [137, 9], bez := [85], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 6 pkt 4: zawracanie_zagrazajace_bezpieczenstwu_lub_utrudniajace_ruch (czynnosc 102) -/
def n_prd_22_6p4 : Norma :=
  { id := 42, podmiot := 4, modalnosc := zakaz, czynnosc := 102,
    warunki := [137, 138], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 1: zachowanie_bezpiecznego_odstepu_przy_wymijaniu (czynnosc 92) -/
def n_prd_23_1p1 : Norma :=
  { id := 43, podmiot := 4, modalnosc := obowiazek, czynnosc := 92,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 1: zjechanie_na_prawo_zmniejszenie_predkosci_lub_zatrzymanie_przy_wymijaniu (czynnosc 106) -/
def n_prd_23_1p1b : Norma :=
  { id := 44, podmiot := 4, modalnosc := obowiazek, czynnosc := 106,
    warunki := [112, 63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 2: zachowanie_bezpiecznego_odstepu_przy_omijaniu (czynnosc 91) -/
def n_prd_23_1p2 : Norma :=
  { id := 45, podmiot := 4, modalnosc := obowiazek, czynnosc := 91,
    warunki := [46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 2: omijanie_pojazdu_skrecajacego_w_lewo_z_lewej_strony (czynnosc 13) -/
def n_prd_23_1p2b : Norma :=
  { id := 46, podmiot := 4, modalnosc := zakaz, czynnosc := 13,
    warunki := [45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 3: ustapienie_pierwszenstwa_i_ostroznosc_przy_cofaniu (czynnosc 53) -/
def n_prd_23_1p3 : Norma :=
  { id := 47, podmiot := 4, modalnosc := obowiazek, czynnosc := 53,
    warunki := [7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 3 lit. a: sprawdzenie_czy_cofanie_nie_zagraza_ruchowi (czynnosc 38) -/
def n_prd_23_1p3la : Norma :=
  { id := 48, podmiot := 4, modalnosc := obowiazek, czynnosc := 38,
    warunki := [7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 3 lit. b: upewnienie_sie_ze_za_pojazdem_nie_ma_przeszkody (czynnosc 51) -/
def n_prd_23_1p3lb : Norma :=
  { id := 49, podmiot := 4, modalnosc := obowiazek, czynnosc := 51,
    warunki := [7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1 pkt 3 lit. b: zapewnienie_pomocy_innej_osoby_przy_cofaniu (czynnosc 95) -/
def n_prd_23_1p3lbb : Norma :=
  { id := 50, podmiot := 4, modalnosc := obowiazek, czynnosc := 95,
    warunki := [7, 92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 2: cofanie_w_tunelu_na_moscie_wiadukcie_autostradzie_lub_ekspresowej (czynnosc 0) -/
def n_prd_23_2 : Norma :=
  { id := 51, podmiot := 4, modalnosc := zakaz, czynnosc := 0,
    warunki := [7, 94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 1 pkt 1: upewnienie_sie_o_widocznosci_i_miejscu_do_wyprzedzania (czynnosc 47) -/
def n_prd_24_1p1 : Norma :=
  { id := 52, podmiot := 4, modalnosc := obowiazek, czynnosc := 47,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 1 pkt 2: upewnienie_sie_ze_jadacy_z_tylu_nie_rozpoczal_wyprzedzania (czynnosc 50) -/
def n_prd_24_1p2 : Norma :=
  { id := 53, podmiot := 4, modalnosc := obowiazek, czynnosc := 50,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 1 pkt 3: upewnienie_sie_ze_jadacy_z_przodu_nie_sygnalizowal_manewru (czynnosc 49) -/
def n_prd_24_1p3 : Norma :=
  { id := 54, podmiot := 4, modalnosc := obowiazek, czynnosc := 49,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 2: zachowanie_ostroznosci_i_bezpiecznego_odstepu_przy_wyprzedzaniu (czynnosc 94) -/
def n_prd_24_2 : Norma :=
  { id := 55, podmiot := 4, modalnosc := obowiazek, czynnosc := 94,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 2: odstep_mniejszy_niz_1_m_przy_wyprzedzaniu_slabszych_uczestnikow (czynnosc 11) -/
def n_prd_24_2b : Norma :=
  { id := 56, podmiot := 4, modalnosc := zakaz, czynnosc := 11,
    warunki := [120], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 3: wyprzedzanie_z_lewej_strony (czynnosc 89) -/
def n_prd_24_3 : Norma :=
  { id := 57, podmiot := 4, modalnosc := obowiazek, czynnosc := 89,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 5: wyprzedzanie_sygnalizujacego_skret_w_lewo_z_prawej_strony (czynnosc 88) -/
def n_prd_24_5 : Norma :=
  { id := 58, podmiot := 4, modalnosc := definicja, czynnosc := 88,
    warunki := [125], bez := [], wyjatkiOd := [57],
    szczegolnaWobec := [] }
/-- art. 24 § 6: zwiekszanie_predkosci_przez_wyprzedzanego (czynnosc 112) -/
def n_prd_24_6 : Norma :=
  { id := 59, podmiot := 5, modalnosc := zakaz, czynnosc := 112,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 6: zjechanie_jak_najbardziej_na_prawo_przez_wyprzedzanego (czynnosc 105) -/
def n_prd_24_6b : Norma :=
  { id := 60, podmiot := 5, modalnosc := obowiazek, czynnosc := 105,
    warunki := [123], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 7 pkt 1: wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia (czynnosc 85) -/
def n_prd_24_7p1 : Norma :=
  { id := 61, podmiot := 4, modalnosc := zakaz, czynnosc := 85,
    warunki := [118, 8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 7 pkt 2: wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym (czynnosc 84) -/
def n_prd_24_7p2 : Norma :=
  { id := 62, podmiot := 4, modalnosc := zakaz, czynnosc := 84,
    warunki := [118, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 7 pkt 3: wyprzedzanie_pojazdu_silnikowego_na_skrzyzowaniu (czynnosc 83) -/
def n_prd_24_7p3 : Norma :=
  { id := 63, podmiot := 4, modalnosc := zakaz, czynnosc := 83,
    warunki := [118, 87], bez := [86], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 8 pkt 1: wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia (czynnosc 85) -/
def n_prd_24_8p1 : Norma :=
  { id := 64, podmiot := 4, modalnosc := uprawnienie, czynnosc := 85,
    warunki := [118, 8, 19], bez := [], wyjatkiOd := [61],
    szczegolnaWobec := [] }
/-- art. 24 § 8 pkt 1: wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym (czynnosc 84) -/
def n_prd_24_8p1b : Norma :=
  { id := 65, podmiot := 4, modalnosc := uprawnienie, czynnosc := 84,
    warunki := [118, 130, 19], bez := [], wyjatkiOd := [62],
    szczegolnaWobec := [] }
/-- art. 24 § 8 pkt 2: wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia (czynnosc 85) -/
def n_prd_24_8p2 : Norma :=
  { id := 66, podmiot := 4, modalnosc := uprawnienie, czynnosc := 85,
    warunki := [118, 8, 18], bez := [107], wyjatkiOd := [61],
    szczegolnaWobec := [] }
/-- art. 24 § 9: wyprzedzanie_pojazdu_silnikowego_na_skrzyzowaniu (czynnosc 83) -/
def n_prd_24_9 : Norma :=
  { id := 67, podmiot := 4, modalnosc := uprawnienie, czynnosc := 83,
    warunki := [118, 87, 122], bez := [107], wyjatkiOd := [63],
    szczegolnaWobec := [] }
/-- art. 24 § 10: wyprzedzanie_z_prawej_strony_na_odcinku_z_pasami (czynnosc 90) -/
def n_prd_24_10 : Norma :=
  { id := 68, podmiot := 4, modalnosc := uprawnienie, czynnosc := 90,
    warunki := [44, 20, 127], bez := [], wyjatkiOd := [57],
    szczegolnaWobec := [] }
/-- art. 24 § 11: wyprzedzanie_pojazdu_uprzywilejowanego_w_obszarze_zabudowanym (czynnosc 86) -/
def n_prd_24_11 : Norma :=
  { id := 69, podmiot := 4, modalnosc := zakaz, czynnosc := 86,
    warunki := [119, 43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 12: wyprzedzanie_powoli_jadacych_pojazdow_z_prawej_strony_przez_rowerzyste (czynnosc 87) -/
def n_prd_24_12 : Norma :=
  { id := 70, podmiot := 4, modalnosc := uprawnienie, czynnosc := 87,
    warunki := [27, 121], bez := [], wyjatkiOd := [57, 59, 60],
    szczegolnaWobec := [] }
/-- art. 24 § 13: wyprzedzanie_pojazdu_samochodowego_przez_pojazd_n2_lub_n3_na_autostradzie_i_ekspresowej (czynnosc 82) -/
def n_prd_24_13 : Norma :=
  { id := 71, podmiot := 4, modalnosc := zakaz, czynnosc := 82,
    warunki := [25, 4], bez := [61], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24 § 14: wyprzedzanie_pojazdu_samochodowego_przez_pojazd_n2_lub_n3_na_autostradzie_i_ekspresowej (czynnosc 82) -/
def n_prd_24_14 : Norma :=
  { id := 72, podmiot := 4, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [124], bez := [], wyjatkiOd := [71],
    szczegolnaWobec := [] }
/-- art. 25 § 1: ustapienie_pierwszenstwa_pojazdowi_nadjezdzajacemu_z_prawej (czynnosc 58) -/
def n_prd_25_1 : Norma :=
  { id := 73, podmiot := 4, modalnosc := obowiazek, czynnosc := 58,
    warunki := [142], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 1: ustapienie_pierwszenstwa_jadacemu_z_przeciwka_przy_skrecie_w_lewo (czynnosc 54) -/
def n_prd_25_1b : Norma :=
  { id := 74, podmiot := 4, modalnosc := obowiazek, czynnosc := 54,
    warunki := [142, 84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 2: wylaczenie_obowiazku_ustapienia_pierwszenstwa_przez_pojazd_szynowy (czynnosc 76) -/
def n_prd_25_2 : Norma :=
  { id := 75, podmiot := 4, modalnosc := definicja, czynnosc := 76,
    warunki := [56], bez := [], wyjatkiOd := [73, 74],
    szczegolnaWobec := [] }
/-- art. 25 § 3: stosowanie_art_25_1_i_2_poza_skrzyzowaniem (czynnosc 39) -/
def n_prd_25_3 : Norma :=
  { id := 76, podmiot := 4, modalnosc := definicja, czynnosc := 39,
    warunki := [67], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 4 pkt 1: wjezdzanie_na_skrzyzowanie_bez_miejsca_do_kontynuowania_jazdy (czynnosc 72) -/
def n_prd_25_4p1 : Norma :=
  { id := 77, podmiot := 4, modalnosc := zakaz, czynnosc := 72,
    warunki := [105], bez := [34], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 4 pkt 2: rozdzielanie_kolumny_pieszych (czynnosc 37) -/
def n_prd_25_4p2 : Norma :=
  { id := 78, podmiot := 4, modalnosc := zakaz, czynnosc := 37,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 1: ostroznosc_i_zmniejszenie_predkosci_przed_przejsciem_dla_pieszych (czynnosc 17) -/
def n_prd_26_1 : Norma :=
  { id := 79, podmiot := 4, modalnosc := obowiazek, czynnosc := 17,
    warunki := [141], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 1: ustapienie_pierwszenstwa_pieszemu_na_przejsciu (czynnosc 55) -/
def n_prd_26_1b : Norma :=
  { id := 80, podmiot := 4, modalnosc := obowiazek, czynnosc := 55,
    warunki := [141], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 1a: ostroznosc_i_zmniejszenie_predkosci_tramwaju_przed_przejsciem (czynnosc 18) -/
def n_prd_26_1a : Norma :=
  { id := 81, podmiot := 4, modalnosc := obowiazek, czynnosc := 18,
    warunki := [28, 141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 1a: ustapienie_pierwszenstwa_pieszemu_na_przejsciu_przez_tramwaj (czynnosc 56) -/
def n_prd_26_1ab : Norma :=
  { id := 82, podmiot := 4, modalnosc := obowiazek, czynnosc := 56,
    warunki := [28, 141, 50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 2: ustapienie_pierwszenstwa_pieszemu_przy_skrecie_w_droge_poprzeczna (czynnosc 57) -/
def n_prd_26_2 : Norma :=
  { id := 83, podmiot := 4, modalnosc := obowiazek, czynnosc := 57,
    warunki := [83, 51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 3 pkt 1: wyprzedzanie_pojazdu_na_przejsciu_dla_pieszych (czynnosc 81) -/
def n_prd_26_3p1 : Norma :=
  { id := 84, podmiot := 4, modalnosc := zakaz, czynnosc := 81,
    warunki := [116], bez := [75], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 3 pkt 2: omijanie_pojazdu_zatrzymanego_dla_pieszego (czynnosc 14) -/
def n_prd_26_3p2 : Norma :=
  { id := 85, podmiot := 4, modalnosc := zakaz, czynnosc := 14,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 3 pkt 3: jazda_wzdluz_drogi_dla_pieszych_lub_przejscia_dla_pieszych (czynnosc 4) -/
def n_prd_26_3p3 : Norma :=
  { id := 86, podmiot := 4, modalnosc := zakaz, czynnosc := 4,
    warunki := [16], bez := [109], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 4: jazda_powoli_i_ustapienie_pierwszenstwa_pieszemu_przy_przejezdzie_przez_droge_dla_pieszych (czynnosc 3) -/
def n_prd_26_4 : Norma :=
  { id := 87, podmiot := 4, modalnosc := obowiazek, czynnosc := 3,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 5: stosowanie_art_26_4_na_placu_bez_wyodrebnienia_jezdni (czynnosc 40) -/
def n_prd_26_5 : Norma :=
  { id := 88, podmiot := 4, modalnosc := definicja, czynnosc := 40,
    warunki := [52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 6: ostroznosc_przy_przejezdzaniu_obok_przystanku_tramwajowego (czynnosc 19) -/
def n_prd_26_6 : Norma :=
  { id := 89, podmiot := 4, modalnosc := obowiazek, czynnosc := 19,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 6: zatrzymanie_pojazdu_dla_swobodnego_dojscia_pieszego_do_tramwaju (czynnosc 98) -/
def n_prd_26_6b : Norma :=
  { id := 90, podmiot := 4, modalnosc := obowiazek, czynnosc := 98,
    warunki := [77, 90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 7: zatrzymanie_pojazdu_dla_osoby_niepelnosprawnej (czynnosc 97) -/
def n_prd_26_7 : Norma :=
  { id := 91, podmiot := 4, modalnosc := obowiazek, czynnosc := 97,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 1: ostroznosc_i_ustapienie_pierwszenstwa_na_przejezdzie_dla_rowerow (czynnosc 15) -/
def n_prd_27_1 : Norma :=
  { id := 92, podmiot := 4, modalnosc := obowiazek, czynnosc := 15,
    warunki := [139, 81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 1a: ostroznosc_i_ustapienie_pierwszenstwa_rowerzyscie_przy_skrecie_w_droge_poprzeczna (czynnosc 16) -/
def n_prd_27_1a : Norma :=
  { id := 93, podmiot := 4, modalnosc := obowiazek, czynnosc := 16,
    warunki := [83, 80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 3: ustapienie_pierwszenstwa_przy_przejezdzaniu_przez_droge_dla_rowerow (czynnosc 59) -/
def n_prd_27_3 : Norma :=
  { id := 94, podmiot := 4, modalnosc := obowiazek, czynnosc := 59,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 4: wyprzedzanie_pojazdu_na_przejezdzie_dla_rowerow (czynnosc 79) -/
def n_prd_27_4 : Norma :=
  { id := 95, podmiot := 4, modalnosc := zakaz, czynnosc := 79,
    warunki := [115], bez := [71], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 1: ostroznosc_przy_przejezdzie_kolejowym (czynnosc 20) -/
def n_prd_28_1 : Norma :=
  { id := 96, podmiot := 4, modalnosc := obowiazek, czynnosc := 20,
    warunki := [140], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 1: upewnienie_sie_przed_wjechaniem_na_tory (czynnosc 48) -/
def n_prd_28_1b : Norma :=
  { id := 97, podmiot := 4, modalnosc := obowiazek, czynnosc := 48,
    warunki := [106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 2: jazda_z_predkoscia_pozwalajaca_zatrzymac_sie_przed_przejazdem (czynnosc 6) -/
def n_prd_28_2 : Norma :=
  { id := 98, podmiot := 4, modalnosc := obowiazek, czynnosc := 6,
    warunki := [40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 3 pkt 1: objezdzanie_zapor_i_wjezdzanie_na_przejazd_przy_zaporach (czynnosc 10) -/
def n_prd_28_3p1 : Norma :=
  { id := 99, podmiot := 4, modalnosc := zakaz, czynnosc := 10,
    warunki := [69, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 3 pkt 2: wjezdzanie_na_przejazd_bez_miejsca_po_drugiej_stronie (czynnosc 71) -/
def n_prd_28_3p2 : Norma :=
  { id := 100, podmiot := 4, modalnosc := zakaz, czynnosc := 71,
    warunki := [69], bez := [35], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 3 pkt 3: wyprzedzanie_pojazdu_na_przejezdzie_kolejowym (czynnosc 80) -/
def n_prd_28_3p3 : Norma :=
  { id := 101, podmiot := 4, modalnosc := zakaz, czynnosc := 80,
    warunki := [70], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 3 pkt 4: omijanie_pojazdu_oczekujacego_na_otwarcie_przejazdu (czynnosc 12) -/
def n_prd_28_3p4 : Norma :=
  { id := 102, podmiot := 4, modalnosc := zakaz, czynnosc := 12,
    warunki := [55, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 4: usuniecie_pojazdu_z_przejazdu_kolejowego (czynnosc 61) -/
def n_prd_28_4 : Norma :=
  { id := 103, podmiot := 4, modalnosc := obowiazek, czynnosc := 61,
    warunki := [96], bez := [42], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 4: ostrzezenie_kierujacego_pojazdem_szynowym (czynnosc 23) -/
def n_prd_28_4b : Norma :=
  { id := 104, podmiot := 4, modalnosc := obowiazek, czynnosc := 23,
    warunki := [96, 41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 5: upewnienie_sie_lub_uzgodnienie_przejazdu_z_droznikiem_przez_pojazd_dlugi_i_wolny (czynnosc 46) -/
def n_prd_28_5 : Norma :=
  { id := 105, podmiot := 4, modalnosc := obowiazek, czynnosc := 46,
    warunki := [53, 104], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 6: stosowanie_art_28_1_4_przy_torach_tramwajowych (czynnosc 41) -/
def n_prd_28_6 : Norma :=
  { id := 106, podmiot := 4, modalnosc := definicja, czynnosc := 41,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29 § 1: uzywanie_sygnalu_dzwiekowego_lub_swietlnego (czynnosc 68) -/
def n_prd_29_1 : Norma :=
  { id := 107, podmiot := 4, modalnosc := uprawnienie, czynnosc := 68,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29 § 2 pkt 1: naduzywanie_sygnalu_dzwiekowego_lub_swietlnego (czynnosc 9) -/
def n_prd_29_2p1 : Norma :=
  { id := 108, podmiot := 0, modalnosc := zakaz, czynnosc := 9,
    warunki := [99], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29 § 2 pkt 2: uzywanie_sygnalu_dzwiekowego_w_obszarze_zabudowanym (czynnosc 69) -/
def n_prd_29_2p2 : Norma :=
  { id := 109, podmiot := 0, modalnosc := zakaz, czynnosc := 69,
    warunki := [98, 43], bez := [5], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29 § 2 pkt 3: ostrzeganie_swiatlami_drogowymi_powodujace_oslepienie (czynnosc 22) -/
def n_prd_29_2p3 : Norma :=
  { id := 110, podmiot := 0, modalnosc := zakaz, czynnosc := 22,
    warunki := [48, 37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 1: ostroznosc_w_warunkach_zmniejszonej_przejrzystosci_powietrza (czynnosc 21) -/
def n_prd_30_1 : Norma :=
  { id := 111, podmiot := 4, modalnosc := obowiazek, czynnosc := 21,
    warunki := [145], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 1 pkt 1 lit. a: wlaczenie_swiatel_mijania_lub_przeciwmglowych_przez_pojazd_silnikowy (czynnosc 73) -/
def n_prd_30_1p1la : Norma :=
  { id := 112, podmiot := 4, modalnosc := obowiazek, czynnosc := 73,
    warunki := [145, 26], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 1 pkt 1 lit. b: dawanie_sygnalow_dzwiekowych_podczas_mgly_przy_wyprzedzaniu_lub_omijaniu (czynnosc 1) -/
def n_prd_30_1p1lb : Norma :=
  { id := 113, podmiot := 4, modalnosc := obowiazek, czynnosc := 1,
    warunki := [145, 26, 64, 33, 114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 1 pkt 2 lit. a: wlaczenie_swiatel_przez_pojazd_inny_niz_silnikowy (czynnosc 74) -/
def n_prd_30_1p2la : Norma :=
  { id := 114, podmiot := 4, modalnosc := obowiazek, czynnosc := 74,
    warunki := [145, 24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 1 pkt 2 lit. b: korzystanie_z_pobocza_lub_jazda_przy_krawedzi_bez_wyprzedzania (czynnosc 8) -/
def n_prd_30_1p2lb : Norma :=
  { id := 115, podmiot := 4, modalnosc := obowiazek, czynnosc := 8,
    warunki := [145, 24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 2: uzywanie_swiatel_rowniez_podczas_zatrzymania (czynnosc 67) -/
def n_prd_30_2 : Norma :=
  { id := 116, podmiot := 4, modalnosc := obowiazek, czynnosc := 67,
    warunki := [145, 136], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 3: uzywanie_tylnych_swiatel_przeciwmglowych (czynnosc 70) -/
def n_prd_30_3 : Norma :=
  { id := 117, podmiot := 4, modalnosc := uprawnienie, czynnosc := 70,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30 § 3: wylaczenie_tylnych_swiatel_przeciwmglowych (czynnosc 78) -/
def n_prd_30_3b : Norma :=
  { id := 118, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [62, 100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Prawo o ruchu drogowym, zasady ruchu (art. 19-30) (kolejność jak w data/norms/prd_zasady_ruchu.json). -/
def normyKC : List Norma :=
  [n_prd_19_1,
   n_prd_19_2p1,
   n_prd_19_2p2,
   n_prd_19_2p3,
   n_prd_19_3,
   n_prd_19_3a,
   n_prd_19_4p1,
   n_prd_19_4p2,
   n_prd_19_5,
   n_prd_20_1,
   n_prd_20_2,
   n_prd_20_3p1la,
   n_prd_20_3p1lb,
   n_prd_20_3p1lc,
   n_prd_20_3p1ld,
   n_prd_20_3p2la,
   n_prd_20_3p2lb,
   n_prd_20_4,
   n_prd_20_5a,
   n_prd_20_6p1,
   n_prd_20_6p2,
   n_prd_20_6p3,
   n_prd_20_6p4,
   n_prd_21_1,
   n_prd_21_2p1,
   n_prd_21_2p2,
   n_prd_21_3,
   n_prd_21_4,
   n_prd_21_4b,
   n_prd_22_1,
   n_prd_22_2p1,
   n_prd_22_2p2,
   n_prd_22_3,
   n_prd_22_4,
   n_prd_22_4a,
   n_prd_22_4b,
   n_prd_22_5,
   n_prd_22_5b,
   n_prd_22_5a,
   n_prd_22_6p1,
   n_prd_22_6p2,
   n_prd_22_6p3,
   n_prd_22_6p4,
   n_prd_23_1p1,
   n_prd_23_1p1b,
   n_prd_23_1p2,
   n_prd_23_1p2b,
   n_prd_23_1p3,
   n_prd_23_1p3la,
   n_prd_23_1p3lb,
   n_prd_23_1p3lbb,
   n_prd_23_2,
   n_prd_24_1p1,
   n_prd_24_1p2,
   n_prd_24_1p3,
   n_prd_24_2,
   n_prd_24_2b,
   n_prd_24_3,
   n_prd_24_5,
   n_prd_24_6,
   n_prd_24_6b,
   n_prd_24_7p1,
   n_prd_24_7p2,
   n_prd_24_7p3,
   n_prd_24_8p1,
   n_prd_24_8p1b,
   n_prd_24_8p2,
   n_prd_24_9,
   n_prd_24_10,
   n_prd_24_11,
   n_prd_24_12,
   n_prd_24_13,
   n_prd_24_14,
   n_prd_25_1,
   n_prd_25_1b,
   n_prd_25_2,
   n_prd_25_3,
   n_prd_25_4p1,
   n_prd_25_4p2,
   n_prd_26_1,
   n_prd_26_1b,
   n_prd_26_1a,
   n_prd_26_1ab,
   n_prd_26_2,
   n_prd_26_3p1,
   n_prd_26_3p2,
   n_prd_26_3p3,
   n_prd_26_4,
   n_prd_26_5,
   n_prd_26_6,
   n_prd_26_6b,
   n_prd_26_7,
   n_prd_27_1,
   n_prd_27_1a,
   n_prd_27_3,
   n_prd_27_4,
   n_prd_28_1,
   n_prd_28_1b,
   n_prd_28_2,
   n_prd_28_3p1,
   n_prd_28_3p2,
   n_prd_28_3p3,
   n_prd_28_3p4,
   n_prd_28_4,
   n_prd_28_4b,
   n_prd_28_5,
   n_prd_28_6,
   n_prd_29_1,
   n_prd_29_2p1,
   n_prd_29_2p2,
   n_prd_29_2p3,
   n_prd_30_1,
   n_prd_30_1p1la,
   n_prd_30_1p1lb,
   n_prd_30_1p2la,
   n_prd_30_1p2lb,
   n_prd_30_2,
   n_prd_30_3,
   n_prd_30_3b]

/-- Świat dla kandydata 1 (pozorna_wyjatek): prd-24-7p1 vs prd-24-8p1 (wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia). Prawdziwe fakty: dojezdzanie_do_wierzcholka_wzniesienia, jezdnia_jednokierunkowa, wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni. -/
def swiat_1 : List Nat := [8, 19, 118]
theorem konfliktSurowy_1 : konflikt n_prd_24_7p1 n_prd_24_8p1 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_prd_24_7p1 n_prd_24_8p1 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): prd-24-7p1 vs prd-24-8p2 (wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia). Prawdziwe fakty: dojezdzanie_do_wierzcholka_wzniesienia, jezdnia_dwukierunkowa_z_wyznaczonymi_pasami, wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni. -/
def swiat_2 : List Nat := [8, 18, 118]
theorem konfliktSurowy_2 : konflikt n_prd_24_7p1 n_prd_24_8p2 swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_prd_24_7p1 n_prd_24_8p2 swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): prd-24-7p2 vs prd-24-8p1b (wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym). Prawdziwe fakty: jezdnia_jednokierunkowa, wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni, zakret_oznaczony_znakami_ostrzegawczymi. -/
def swiat_3 : List Nat := [19, 118, 130]
theorem konfliktSurowy_3 : konflikt n_prd_24_7p2 n_prd_24_8p1b swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_prd_24_7p2 n_prd_24_8p1b swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_wyjatek): prd-24-7p3 vs prd-24-9 (wyprzedzanie_pojazdu_silnikowego_na_skrzyzowaniu). Prawdziwe fakty: skrzyzowanie, wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni, wyprzedzany_pojazd_sygnalizuje_zamiar_skrecenia. -/
def swiat_4 : List Nat := [87, 118, 122]
theorem konfliktSurowy_4 : konflikt n_prd_24_7p3 n_prd_24_9 swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_prd_24_7p3 n_prd_24_9 swiat_4 = false := by decide

/-- Świat dla kandydata 5 (pozorna_wyjatek): prd-24-13 vs prd-24-14 (wyprzedzanie_pojazdu_samochodowego_przez_pojazd_n2_lub_n3_na_autostradzie_i_ekspresowej). Prawdziwe fakty: autostrada_lub_ekspresowa_z_dwoma_pasami_na_kierunek, kierujacy_pojazdem_kategorii_n2_lub_n3, wyprzedzany_pojazd_wykonuje_prace_porzadkowe_remontowe_lub_modernizacyjne_z_zoltymi_sygnalami. -/
def swiat_5 : List Nat := [4, 25, 124]
theorem konfliktSurowy_5 : konflikt n_prd_24_13 n_prd_24_14 swiat_5 = true := by decide
theorem pozorny_5 : konfliktPelny normyKC n_prd_24_13 n_prd_24_14 swiat_5 = false := by decide

end PlLaw.PRD
