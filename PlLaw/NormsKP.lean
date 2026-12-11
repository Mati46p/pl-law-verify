import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kp_czas_pracy.json. Nie edytować ręcznie.

Podmioty: 0=inny:kierownik_komorki, 1=inny:kierownik_komorki_lub_zarzadzajacy, 2=inny:ogol_adresatow, 3=pracodawca, 4=pracownik, 5=strony
-/

namespace PlLaw.KP

open Modalnosc

/-- art. 128 § 1: czas_pracy_to_pozostawanie_w_dyspozycji_pracodawcy (czynnosc 0) -/
def n_kp_128_1 : Norma :=
  { id := 0, podmiot := 4, modalnosc := definicja, czynnosc := 0,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 1: przekroczenie_norm_czasu_pracy (czynnosc 63) -/
def n_kp_129_1 : Norma :=
  { id := 1, podmiot := 3, modalnosc := zakaz, czynnosc := 63,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [24, 28, 30, 31, 56, 58] }
/-- art. 129 § 2: przedluzenie_okresu_rozliczeniowego_do_12_miesiecy (czynnosc 53) -/
def n_kp_129_2 : Norma :=
  { id := 2, podmiot := 3, modalnosc := uprawnienie, czynnosc := 53,
    warunki := [70, 109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 3: sporzadzenie_rozkladu_na_okres_krotszy_niz_rozliczeniowy (czynnosc 71) -/
def n_kp_129_3 : Norma :=
  { id := 3, podmiot := 3, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 3: przekazanie_rozkladu_czasu_pracy (czynnosc 57) -/
def n_kp_129_3b : Norma :=
  { id := 4, podmiot := 3, modalnosc := obowiazek, czynnosc := 57,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 4 pkt 1: niesporzadzanie_rozkladu_czasu_pracy (czynnosc 32) -/
def n_kp_129_4p1 : Norma :=
  { id := 5, podmiot := 3, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 4 pkt 2: niesporzadzanie_rozkladu_czasu_pracy (czynnosc 32) -/
def n_kp_129_4p2 : Norma :=
  { id := 6, podmiot := 3, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 4 pkt 3: niesporzadzanie_rozkladu_czasu_pracy (czynnosc 32) -/
def n_kp_129_4p3 : Norma :=
  { id := 7, podmiot := 3, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 4 pkt 4: niesporzadzanie_rozkladu_czasu_pracy (czynnosc 32) -/
def n_kp_129_4p4 : Norma :=
  { id := 8, podmiot := 3, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 129 § 5: wynagrodzenie_minimalne_w_miesiacu_bez_obowiazku_pracy (czynnosc 103) -/
def n_kp_129_5 : Norma :=
  { id := 9, podmiot := 4, modalnosc := uprawnienie, czynnosc := 103,
    warunki := [], bez := [22], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 130 § 3: obnizenie_wymiaru_czasu_pracy_o_nieobecnosc (czynnosc 36) -/
def n_kp_130_3 : Norma :=
  { id := 10, podmiot := 2, modalnosc := definicja, czynnosc := 36,
    warunki := [90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 131 § 1: przekroczenie_48_godzin_tygodniowo (czynnosc 59) -/
def n_kp_131_1 : Norma :=
  { id := 11, podmiot := 3, modalnosc := zakaz, czynnosc := 59,
    warunki := [81], bez := [], wyjatkiOd := [12],
    szczegolnaWobec := [] }
/-- art. 131 § 2: przekroczenie_48_godzin_tygodniowo (czynnosc 59) -/
def n_kp_131_2 : Norma :=
  { id := 12, podmiot := 3, modalnosc := uprawnienie, czynnosc := 59,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 132 § 1: odpoczynek_dobowy_11_godzin (czynnosc 38) -/
def n_kp_132_1 : Norma :=
  { id := 13, podmiot := 4, modalnosc := uprawnienie, czynnosc := 38,
    warunki := [81], bez := [], wyjatkiOd := [15, 29, 30],
    szczegolnaWobec := [] }
/-- art. 132 § 2 pkt 2: pominiecie_odpoczynku_dobowego (czynnosc 47) -/
def n_kp_132_2p2 : Norma :=
  { id := 14, podmiot := 3, modalnosc := uprawnienie, czynnosc := 47,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 132 § 3: rownowazny_okres_odpoczynku (czynnosc 66) -/
def n_kp_132_3 : Norma :=
  { id := 15, podmiot := 4, modalnosc := uprawnienie, czynnosc := 66,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 133 § 1: odpoczynek_tygodniowy_35_godzin (czynnosc 40) -/
def n_kp_133_1 : Norma :=
  { id := 16, podmiot := 4, modalnosc := uprawnienie, czynnosc := 40,
    warunki := [81], bez := [], wyjatkiOd := [17],
    szczegolnaWobec := [] }
/-- art. 133 § 2: skrocenie_odpoczynku_tygodniowego_do_24_godzin (czynnosc 70) -/
def n_kp_133_2 : Norma :=
  { id := 17, podmiot := 3, modalnosc := uprawnienie, czynnosc := 70,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 133 § 3: odpoczynek_tygodniowy_w_niedziele (czynnosc 42) -/
def n_kp_133_3 : Norma :=
  { id := 18, podmiot := 3, modalnosc := obowiazek, czynnosc := 42,
    warunki := [81], bez := [], wyjatkiOd := [20],
    szczegolnaWobec := [] }
/-- art. 133 § 3: definicja_niedzieli_dla_odpoczynku (czynnosc 5) -/
def n_kp_133_3b : Norma :=
  { id := 19, podmiot := 2, modalnosc := definicja, czynnosc := 5,
    warunki := [], bez := [93], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 133 § 4: odpoczynek_tygodniowy_w_inny_dzien_niz_niedziela (czynnosc 41) -/
def n_kp_133_4 : Norma :=
  { id := 20, podmiot := 3, modalnosc := uprawnienie, czynnosc := 41,
    warunki := [6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 134 § 1 pkt 1: przerwa_w_pracy_15_minut (czynnosc 64) -/
def n_kp_134_1p1 : Norma :=
  { id := 21, podmiot := 4, modalnosc := uprawnienie, czynnosc := 64,
    warunki := [2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 134 § 1 pkt 2: dodatkowa_przerwa_w_pracy_15_minut (czynnosc 17) -/
def n_kp_134_1p2 : Norma :=
  { id := 22, podmiot := 4, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 134 § 1 pkt 3: kolejna_przerwa_w_pracy_15_minut (czynnosc 25) -/
def n_kp_134_1p3 : Norma :=
  { id := 23, podmiot := 4, modalnosc := uprawnienie, czynnosc := 25,
    warunki := [3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 135 § 1: stosowanie_rownowaznego_czasu_pracy_12_godzin (czynnosc 76) -/
def n_kp_135_1 : Norma :=
  { id := 24, podmiot := 3, modalnosc := uprawnienie, czynnosc := 76,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 135 § 1: rownowazenie_przedluzonego_dobowego_wymiaru_pracy (czynnosc 65) -/
def n_kp_135_1b : Norma :=
  { id := 25, podmiot := 3, modalnosc := obowiazek, czynnosc := 65,
    warunki := [65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 135 § 2: przedluzenie_okresu_rozliczeniowego_rownowaznego_do_3_miesiecy (czynnosc 54) -/
def n_kp_135_2 : Norma :=
  { id := 26, podmiot := 3, modalnosc := uprawnienie, czynnosc := 54,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 135 § 3: przedluzenie_okresu_rozliczeniowego_rownowaznego_do_4_miesiecy (czynnosc 55) -/
def n_kp_135_3 : Norma :=
  { id := 27, podmiot := 3, modalnosc := uprawnienie, czynnosc := 55,
    warunki := [52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 136 § 1: stosowanie_rownowaznego_czasu_pracy_16_godzin (czynnosc 77) -/
def n_kp_136_1 : Norma :=
  { id := 28, podmiot := 3, modalnosc := uprawnienie, czynnosc := 77,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 136 § 2: odpoczynek_po_przedluzonym_wymiarze_czasu_pracy (czynnosc 39) -/
def n_kp_136_2 : Norma :=
  { id := 29, podmiot := 4, modalnosc := uprawnienie, czynnosc := 39,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 137: stosowanie_rownowaznego_czasu_pracy_24_godziny (czynnosc 78) -/
def n_kp_137_0 : Norma :=
  { id := 30, podmiot := 3, modalnosc := uprawnienie, czynnosc := 78,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 138 § 1: stosowanie_systemu_ruchu_ciaglego (czynnosc 83) -/
def n_kp_138_1 : Norma :=
  { id := 31, podmiot := 3, modalnosc := uprawnienie, czynnosc := 83,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 138 § 1: dodatek_za_godziny_powyzej_8_w_ruchu_ciaglym (czynnosc 13) -/
def n_kp_138_1b : Norma :=
  { id := 32, podmiot := 4, modalnosc := uprawnienie, czynnosc := 13,
    warunki := [44, 10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 138 § 4: przekroczenie_4_godzin_przedluzenia_tygodniowego_wymiaru (czynnosc 60) -/
def n_kp_138_4 : Norma :=
  { id := 33, podmiot := 3, modalnosc := zakaz, czynnosc := 60,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 139 § 1: stosowanie_przerywanego_czasu_pracy (czynnosc 74) -/
def n_kp_139_1 : Norma :=
  { id := 34, podmiot := 3, modalnosc := uprawnienie, czynnosc := 74,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 139 § 1: niewliczenie_przerwy_przerywanego_czasu_do_czasu_pracy (czynnosc 33) -/
def n_kp_139_1b : Norma :=
  { id := 35, podmiot := 3, modalnosc := definicja, czynnosc := 33,
    warunki := [69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 139 § 1: wynagrodzenie_za_przerwe_w_przerywanym_czasie_pracy (czynnosc 106) -/
def n_kp_139_1c : Norma :=
  { id := 36, podmiot := 4, modalnosc := uprawnienie, czynnosc := 106,
    warunki := [69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 139 § 2: stosowanie_przerywanego_czasu_pracy (czynnosc 74) -/
def n_kp_139_2 : Norma :=
  { id := 37, podmiot := 3, modalnosc := zakaz, czynnosc := 74,
    warunki := [55], bez := [], wyjatkiOd := [34],
    szczegolnaWobec := [] }
/-- art. 139 § 3: wprowadzenie_przerywanego_czasu_pracy_w_ukladzie_lub_porozumieniu (czynnosc 100) -/
def n_kp_139_3 : Norma :=
  { id := 38, podmiot := 3, modalnosc := obowiazek, czynnosc := 100,
    warunki := [69], bez := [], wyjatkiOd := [39],
    szczegolnaWobec := [] }
/-- art. 139 § 4: stosowanie_przerywanego_czasu_pracy_na_podstawie_umowy (czynnosc 75) -/
def n_kp_139_4 : Norma :=
  { id := 39, podmiot := 3, modalnosc := uprawnienie, czynnosc := 75,
    warunki := [53], bez := [113], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 139 § 4: wynagrodzenie_za_przerwe_wg_umowy (czynnosc 107) -/
def n_kp_139_4b : Norma :=
  { id := 40, podmiot := 4, modalnosc := uprawnienie, czynnosc := 107,
    warunki := [53, 107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140: stosowanie_zadaniowego_czasu_pracy (czynnosc 85) -/
def n_kp_140_0 : Norma :=
  { id := 41, podmiot := 3, modalnosc := uprawnienie, czynnosc := 85,
    warunki := [97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140: ustalenie_czasu_niezbednego_do_wykonania_zadan (czynnosc 89) -/
def n_kp_140_0b : Norma :=
  { id := 42, podmiot := 3, modalnosc := obowiazek, czynnosc := 89,
    warunki := [111, 30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140^1 § 1: rozklad_z_roznymi_godzinami_rozpoczecia_pracy (czynnosc 68) -/
def n_kp_140_1_1 : Norma :=
  { id := 43, podmiot := 3, modalnosc := uprawnienie, czynnosc := 68,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140^1 § 2: rozklad_z_przedzialem_rozpoczecia_pracy_wybieranym_przez_pracownika (czynnosc 67) -/
def n_kp_140_1_2 : Norma :=
  { id := 44, podmiot := 3, modalnosc := uprawnienie, czynnosc := 67,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140^1 § 3: naruszenie_prawa_do_odpoczynku_w_rozkladzie_ruchomym (czynnosc 30) -/
def n_kp_140_1_3 : Norma :=
  { id := 45, podmiot := 3, modalnosc := zakaz, czynnosc := 30,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 140^1 § 4: niekwalifikowanie_ponownej_pracy_jako_nadliczbowej (czynnosc 31) -/
def n_kp_140_1_4 : Norma :=
  { id := 46, podmiot := 2, modalnosc := definicja, czynnosc := 31,
    warunki := [75, 29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 141 § 1: wprowadzenie_przerwy_niewliczanej_do_czasu_pracy (czynnosc 98) -/
def n_kp_141_1 : Norma :=
  { id := 47, podmiot := 3, modalnosc := uprawnienie, czynnosc := 98,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 141 § 2: wprowadzenie_przerwy_niewliczanej_w_akcie_wewnetrznym (czynnosc 99) -/
def n_kp_141_2 : Norma :=
  { id := 48, podmiot := 3, modalnosc := obowiazek, czynnosc := 99,
    warunki := [68], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 142: ustalenie_indywidualnego_rozkladu_czasu_pracy (czynnosc 90) -/
def n_kp_142_0 : Norma :=
  { id := 49, podmiot := 3, modalnosc := uprawnienie, czynnosc := 90,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 142^1 § 1 pkt 1: uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy (czynnosc 96) -/
def n_kp_142_1_1p1 : Norma :=
  { id := 50, podmiot := 3, modalnosc := obowiazek, czynnosc := 96,
    warunki := [99, 54], bez := [], wyjatkiOd := [53],
    szczegolnaWobec := [] }
/-- art. 142^1 § 1 pkt 2: uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy (czynnosc 96) -/
def n_kp_142_1_1p2 : Norma :=
  { id := 51, podmiot := 3, modalnosc := obowiazek, czynnosc := 96,
    warunki := [99, 59], bez := [], wyjatkiOd := [53],
    szczegolnaWobec := [] }
/-- art. 142^1 § 1 pkt 3: uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy (czynnosc 96) -/
def n_kp_142_1_1p3 : Norma :=
  { id := 52, podmiot := 3, modalnosc := obowiazek, czynnosc := 96,
    warunki := [99, 58], bez := [], wyjatkiOd := [53],
    szczegolnaWobec := [] }
/-- art. 142^1 § 2: odmowa_uwzglednienia_wniosku_o_elastyczna_organizacje_czasu_pracy (czynnosc 37) -/
def n_kp_142_1_2 : Norma :=
  { id := 53, podmiot := 3, modalnosc := uprawnienie, czynnosc := 37,
    warunki := [95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 142^1 § 2: poinformowanie_o_przyczynie_odmowy (czynnosc 44) -/
def n_kp_142_1_2b : Norma :=
  { id := 54, podmiot := 3, modalnosc := obowiazek, czynnosc := 44,
    warunki := [23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 142^1 § 3: uwzglednienie_wniosku_o_elastyczna_organizacje_czasu_pracy (czynnosc 96) -/
def n_kp_142_1_3 : Norma :=
  { id := 55, podmiot := 3, modalnosc := obowiazek, czynnosc := 96,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 143: stosowanie_skroconego_tygodnia_pracy (czynnosc 80) -/
def n_kp_143_0 : Norma :=
  { id := 56, podmiot := 3, modalnosc := uprawnienie, czynnosc := 80,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 143: przedluzenie_dobowego_wymiaru_w_skroconym_tygodniu (czynnosc 51) -/
def n_kp_143_0b : Norma :=
  { id := 57, podmiot := 3, modalnosc := uprawnienie, czynnosc := 51,
    warunki := [77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 144: stosowanie_systemu_pracy_weekendowej (czynnosc 82) -/
def n_kp_144_0 : Norma :=
  { id := 58, podmiot := 3, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [104], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 144: przedluzenie_dobowego_wymiaru_w_systemie_weekendowym (czynnosc 52) -/
def n_kp_144_0b : Norma :=
  { id := 59, podmiot := 3, modalnosc := uprawnienie, czynnosc := 52,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 145 § 1: skrocenie_czasu_pracy_w_warunkach_szkodliwych (czynnosc 69) -/
def n_kp_145_1 : Norma :=
  { id := 60, podmiot := 3, modalnosc := uprawnienie, czynnosc := 69,
    warunki := [48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 145 § 1: wprowadzenie_przerw_wliczanych_do_czasu_pracy_przy_pracy_monotonnej (czynnosc 97) -/
def n_kp_145_1b : Norma :=
  { id := 61, podmiot := 3, modalnosc := obowiazek, czynnosc := 97,
    warunki := [31, 76], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 145 § 2: ustalenie_wykazu_prac_szkodliwych_po_konsultacji (czynnosc 95) -/
def n_kp_145_2 : Norma :=
  { id := 62, podmiot := 3, modalnosc := obowiazek, czynnosc := 95,
    warunki := [76], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 146: stosowanie_pracy_zmianowej (czynnosc 72) -/
def n_kp_146_0 : Norma :=
  { id := 63, podmiot := 3, modalnosc := uprawnienie, czynnosc := 72,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 147: zapewnienie_liczby_dni_wolnych_odpowiadajacej_niedzielom_i_swietom (czynnosc 109) -/
def n_kp_147_0 : Norma :=
  { id := 64, podmiot := 3, modalnosc := obowiazek, czynnosc := 109,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148: przekroczenie_8_godzin_pracy_w_rownowaznym_czasie (czynnosc 62) -/
def n_kp_148_0 : Norma :=
  { id := 65, podmiot := 3, modalnosc := zakaz, czynnosc := 62,
    warunki := [83, 63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148: wynagrodzenie_za_czas_nieprzepracowany_po_zmniejszeniu_wymiaru (czynnosc 104) -/
def n_kp_148_0b : Norma :=
  { id := 66, podmiot := 4, modalnosc := uprawnienie, czynnosc := 104,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148^1 § 1: zwolnienie_od_pracy_z_powodu_sily_wyzszej (czynnosc 114) -/
def n_kp_148_1_1 : Norma :=
  { id := 67, podmiot := 4, modalnosc := uprawnienie, czynnosc := 114,
    warunki := [26, 20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148^1 § 1: polowa_wynagrodzenia_za_zwolnienie_z_powodu_sily_wyzszej (czynnosc 46) -/
def n_kp_148_1_1b : Norma :=
  { id := 68, podmiot := 4, modalnosc := uprawnienie, czynnosc := 46,
    warunki := [118], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148^1 § 2: wybor_sposobu_wykorzystania_zwolnienia_dni_lub_godziny (czynnosc 101) -/
def n_kp_148_1_2 : Norma :=
  { id := 69, podmiot := 4, modalnosc := kompetencja, czynnosc := 101,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148^1 § 3: udzielenie_zwolnienia_od_pracy_z_powodu_sily_wyzszej (czynnosc 88) -/
def n_kp_148_1_3 : Norma :=
  { id := 70, podmiot := 3, modalnosc := obowiazek, czynnosc := 88,
    warunki := [106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 148^1 § 4: zaokraglenie_godziny_zwolnienia_w_gore (czynnosc 108) -/
def n_kp_148_1_4 : Norma :=
  { id := 71, podmiot := 3, modalnosc := obowiazek, czynnosc := 108,
    warunki := [119, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 149 § 1: prowadzenie_ewidencji_czasu_pracy (czynnosc 50) -/
def n_kp_149_1 : Norma :=
  { id := 72, podmiot := 3, modalnosc := obowiazek, czynnosc := 50,
    warunki := [81], bez := [], wyjatkiOd := [74],
    szczegolnaWobec := [] }
/-- art. 149 § 1: udostepnienie_ewidencji_czasu_pracy (czynnosc 86) -/
def n_kp_149_1b : Norma :=
  { id := 73, podmiot := 3, modalnosc := obowiazek, czynnosc := 86,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 149 § 2: ewidencjonowanie_godzin_pracy (czynnosc 19) -/
def n_kp_149_2 : Norma :=
  { id := 74, podmiot := 3, modalnosc := zakaz, czynnosc := 19,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 1: ustalenie_systemow_rozkladow_i_okresow_rozliczeniowych_w_akcie (czynnosc 93) -/
def n_kp_150_1 : Norma :=
  { id := 75, podmiot := 3, modalnosc := obowiazek, czynnosc := 93,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [38, 39] }
/-- art. 150 § 2: stosowanie_wydluzonego_okresu_rozliczeniowego_z_art_135 (czynnosc 84) -/
def n_kp_150_2 : Norma :=
  { id := 76, podmiot := 3, modalnosc := uprawnienie, czynnosc := 84,
    warunki := [116], bez := [114], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 2: zawiadomienie_inspektora_pracy_o_okresie_rozliczeniowym (czynnosc 112) -/
def n_kp_150_2b : Norma :=
  { id := 77, podmiot := 3, modalnosc := obowiazek, czynnosc := 112,
    warunki := [80], bez := [114], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 3 pkt 1: ustalenie_przedluzenia_okresu_rozliczeniowego_i_rozkladow_art_140_1 (czynnosc 92) -/
def n_kp_150_3p1 : Norma :=
  { id := 78, podmiot := 3, modalnosc := obowiazek, czynnosc := 92,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 3 pkt 2: ustalenie_przedluzenia_okresu_rozliczeniowego_i_rozkladow_art_140_1 (czynnosc 92) -/
def n_kp_150_3p2 : Norma :=
  { id := 79, podmiot := 3, modalnosc := obowiazek, czynnosc := 92,
    warunki := [], bez := [113], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 4: przekazanie_kopii_porozumienia_inspektorowi_pracy (czynnosc 56) -/
def n_kp_150_4 : Norma :=
  { id := 80, podmiot := 3, modalnosc := obowiazek, czynnosc := 56,
    warunki := [115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 5: stosowanie_rozkladow_art_140_1_na_wniosek_pracownika (czynnosc 79) -/
def n_kp_150_5 : Norma :=
  { id := 81, podmiot := 3, modalnosc := uprawnienie, czynnosc := 79,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 150 § 6: stosowanie_systemow_art_143_144_na_podstawie_umowy (czynnosc 81) -/
def n_kp_150_6 : Norma :=
  { id := 82, podmiot := 3, modalnosc := obowiazek, czynnosc := 81,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 1: kwalifikacja_pracy_jako_nadliczbowej (czynnosc 27) -/
def n_kp_151_1 : Norma :=
  { id := 83, podmiot := 2, modalnosc := definicja, czynnosc := 27,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 1: polecenie_pracy_w_godzinach_nadliczbowych (czynnosc 45) -/
def n_kp_151_1b : Norma :=
  { id := 84, podmiot := 3, modalnosc := uprawnienie, czynnosc := 45,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 1 pkt 2: polecenie_pracy_w_godzinach_nadliczbowych (czynnosc 45) -/
def n_kp_151_1p2 : Norma :=
  { id := 85, podmiot := 3, modalnosc := uprawnienie, czynnosc := 45,
    warunki := [86], bez := [], wyjatkiOd := [86],
    szczegolnaWobec := [] }
/-- art. 151 § 2: polecenie_pracy_w_godzinach_nadliczbowych (czynnosc 45) -/
def n_kp_151_2 : Norma :=
  { id := 86, podmiot := 3, modalnosc := zakaz, czynnosc := 45,
    warunki := [86, 79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 2^1: naruszenie_prawa_do_odpoczynku_przy_odpracowaniu (czynnosc 29) -/
def n_kp_151_2_1b : Norma :=
  { id := 87, podmiot := 3, modalnosc := zakaz, czynnosc := 29,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 3: przekroczenie_150_godzin_nadliczbowych_w_roku (czynnosc 58) -/
def n_kp_151_3 : Norma :=
  { id := 88, podmiot := 3, modalnosc := zakaz, czynnosc := 58,
    warunki := [86], bez := [], wyjatkiOd := [89],
    szczegolnaWobec := [] }
/-- art. 151 § 4: ustalenie_innego_limitu_godzin_nadliczbowych (czynnosc 91) -/
def n_kp_151_4 : Norma :=
  { id := 89, podmiot := 3, modalnosc := uprawnienie, czynnosc := 91,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151 § 5: ustalenie_w_umowie_limitu_godzin_ponad_wymiar_niepelnoetatowy (czynnosc 94) -/
def n_kp_151_5 : Norma :=
  { id := 90, podmiot := 5, modalnosc := obowiazek, czynnosc := 94,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 1: dodatek_za_prace_w_godzinach_nadliczbowych (czynnosc 15) -/
def n_kp_151_1_1 : Norma :=
  { id := 91, podmiot := 4, modalnosc := uprawnienie, czynnosc := 15,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 1 pkt 1: dodatek_100_procent_za_nadgodziny (czynnosc 8) -/
def n_kp_151_1_1p1 : Norma :=
  { id := 92, podmiot := 4, modalnosc := uprawnienie, czynnosc := 8,
    warunki := [37, 15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 1 pkt 2: dodatek_50_procent_za_nadgodziny (czynnosc 12) -/
def n_kp_151_1_1p2 : Norma :=
  { id := 93, podmiot := 4, modalnosc := uprawnienie, czynnosc := 12,
    warunki := [37], bez := [15], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 2: dodatek_100_procent_za_przekroczenie_sredniej_tygodniowej_normy (czynnosc 11) -/
def n_kp_151_1_2 : Norma :=
  { id := 94, podmiot := 4, modalnosc := uprawnienie, czynnosc := 11,
    warunki := [67], bez := [98], wyjatkiOd := [92],
    szczegolnaWobec := [] }
/-- art. 151^1 § 3: obliczenie_dodatku_z_osobistego_zaszeregowania (czynnosc 35) -/
def n_kp_151_1_3 : Norma :=
  { id := 95, podmiot := 3, modalnosc := obowiazek, czynnosc := 35,
    warunki := [5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 3: obliczenie_dodatku_z_60_procent_wynagrodzenia (czynnosc 34) -/
def n_kp_151_1_3b : Norma :=
  { id := 96, podmiot := 3, modalnosc := obowiazek, czynnosc := 34,
    warunki := [5], bez := [108], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^1 § 4: zastapienie_dodatku_za_nadgodziny_ryczaltem (czynnosc 111) -/
def n_kp_151_1_4 : Norma :=
  { id := 97, podmiot := 3, modalnosc := uprawnienie, czynnosc := 111,
    warunki := [62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^2 § 1: czas_wolny_w_zamian_za_nadgodziny_na_wniosek (czynnosc 2) -/
def n_kp_151_2_1 : Norma :=
  { id := 98, podmiot := 3, modalnosc := uprawnienie, czynnosc := 2,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^2 § 2: czas_wolny_w_zamian_za_nadgodziny_bez_wniosku (czynnosc 1) -/
def n_kp_151_2_2 : Norma :=
  { id := 99, podmiot := 3, modalnosc := uprawnienie, czynnosc := 1,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^2 § 2: udzielenie_czasu_wolnego_o_polowe_wiekszego_za_nadgodziny (czynnosc 87) -/
def n_kp_151_2_2b : Norma :=
  { id := 100, podmiot := 3, modalnosc := obowiazek, czynnosc := 87,
    warunki := [1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^2 § 3: dodatek_za_prace_w_godzinach_nadliczbowych (czynnosc 15) -/
def n_kp_151_2_3 : Norma :=
  { id := 101, podmiot := 4, modalnosc := zakaz, czynnosc := 15,
    warunki := [88], bez := [], wyjatkiOd := [91],
    szczegolnaWobec := [] }
/-- art. 151^3: inny_dzien_wolny_za_prace_w_dniu_wolnym_z_rozkladu (czynnosc 23) -/
def n_kp_151_3_0 : Norma :=
  { id := 102, podmiot := 4, modalnosc := uprawnienie, czynnosc := 23,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^4 § 1: praca_poza_normalnymi_godzinami_bez_dodatku (czynnosc 48) -/
def n_kp_151_4_1 : Norma :=
  { id := 103, podmiot := 1, modalnosc := obowiazek, czynnosc := 48,
    warunki := [12], bez := [], wyjatkiOd := [104],
    szczegolnaWobec := [] }
/-- art. 151^4 § 2: wynagrodzenie_i_dodatek_za_nadgodziny_w_niedziele_i_swieta (czynnosc 102) -/
def n_kp_151_4_2 : Norma :=
  { id := 104, podmiot := 0, modalnosc := uprawnienie, czynnosc := 102,
    warunki := [14], bez := [11], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^5 § 1: zobowiazanie_pracownika_do_dyzuru (czynnosc 113) -/
def n_kp_151_5_1 : Norma :=
  { id := 105, podmiot := 3, modalnosc := uprawnienie, czynnosc := 113,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^5 § 2: naruszenie_prawa_do_odpoczynku_przez_dyzur (czynnosc 28) -/
def n_kp_151_5_2b : Norma :=
  { id := 106, podmiot := 3, modalnosc := zakaz, czynnosc := 28,
    warunki := [7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^5 § 3: czas_wolny_za_dyzur (czynnosc 3) -/
def n_kp_151_5_3 : Norma :=
  { id := 107, podmiot := 4, modalnosc := uprawnienie, czynnosc := 3,
    warunki := [7], bez := [8], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^5 § 3: wynagrodzenie_za_dyzur (czynnosc 105) -/
def n_kp_151_5_3b : Norma :=
  { id := 108, podmiot := 4, modalnosc := uprawnienie, czynnosc := 105,
    warunki := [7], bez := [8, 13], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^6 § 1: dodatek_za_nadgodziny_przy_ustaniu_stosunku_pracy (czynnosc 14) -/
def n_kp_151_6_1 : Norma :=
  { id := 109, podmiot := 4, modalnosc := uprawnienie, czynnosc := 14,
    warunki := [94, 32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 1: definicja_pory_nocnej (czynnosc 6) -/
def n_kp_151_7_1 : Norma :=
  { id := 110, podmiot := 2, modalnosc := definicja, czynnosc := 6,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 2: kwalifikacja_pracownika_jako_pracujacego_w_nocy (czynnosc 26) -/
def n_kp_151_7_2 : Norma :=
  { id := 111, podmiot := 2, modalnosc := definicja, czynnosc := 26,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 3: przekroczenie_8_godzin_pracy_w_nocy (czynnosc 61) -/
def n_kp_151_7_3 : Norma :=
  { id := 112, podmiot := 3, modalnosc := zakaz, czynnosc := 61,
    warunki := [56, 51], bez := [], wyjatkiOd := [114, 115],
    szczegolnaWobec := [] }
/-- art. 151^7 § 4: okreslenie_wykazu_prac_niebezpiecznych_w_nocy (czynnosc 43) -/
def n_kp_151_7_4 : Norma :=
  { id := 113, podmiot := 3, modalnosc := obowiazek, czynnosc := 43,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 5 pkt 1: przekroczenie_8_godzin_pracy_w_nocy (czynnosc 61) -/
def n_kp_151_7_5p1 : Norma :=
  { id := 114, podmiot := 3, modalnosc := uprawnienie, czynnosc := 61,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 5 pkt 2: przekroczenie_8_godzin_pracy_w_nocy (czynnosc 61) -/
def n_kp_151_7_5p2 : Norma :=
  { id := 115, podmiot := 3, modalnosc := uprawnienie, czynnosc := 61,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^7 § 6: informowanie_inspektora_pracy_o_pracujacych_w_nocy (czynnosc 20) -/
def n_kp_151_7_6 : Norma :=
  { id := 116, podmiot := 3, modalnosc := obowiazek, czynnosc := 20,
    warunki := [105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^8 § 1: dodatek_za_prace_w_porze_nocnej (czynnosc 16) -/
def n_kp_151_8_1 : Norma :=
  { id := 117, podmiot := 4, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^8 § 2: zastapienie_dodatku_nocnego_ryczaltem (czynnosc 110) -/
def n_kp_151_8_2 : Norma :=
  { id := 118, podmiot := 3, modalnosc := uprawnienie, czynnosc := 110,
    warunki := [42, 35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^9 § 1: definicja_dni_wolnych_od_pracy (czynnosc 4) -/
def n_kp_151_9_1 : Norma :=
  { id := 119, podmiot := 2, modalnosc := definicja, czynnosc := 4,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^9 § 2: definicja_pracy_w_niedziele_i_swieto (czynnosc 7) -/
def n_kp_151_9_2 : Norma :=
  { id := 120, podmiot := 2, modalnosc := definicja, czynnosc := 7,
    warunki := [40], bez := [93], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_0 : Norma :=
  { id := 121, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 2: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p2 : Norma :=
  { id := 122, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 3: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p3 : Norma :=
  { id := 123, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 4: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p4 : Norma :=
  { id := 124, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 5: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p5 : Norma :=
  { id := 125, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 6: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p6 : Norma :=
  { id := 126, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 7: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p7 : Norma :=
  { id := 127, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 8: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p8 : Norma :=
  { id := 128, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 10: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p10 : Norma :=
  { id := 129, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^10 pkt 11: praca_w_niedziele_i_swieta (czynnosc 49) -/
def n_kp_151_10_p11 : Norma :=
  { id := 130, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 1: inny_dzien_wolny_za_prace_w_niedziele_lub_swieto (czynnosc 24) -/
def n_kp_151_11_1 : Norma :=
  { id := 131, podmiot := 3, modalnosc := obowiazek, czynnosc := 24,
    warunki := [39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 1 pkt 1: inny_dzien_wolny_w_6_dni_od_niedzieli (czynnosc 21) -/
def n_kp_151_11_1p1 : Norma :=
  { id := 132, podmiot := 3, modalnosc := obowiazek, czynnosc := 21,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 1 pkt 2: inny_dzien_wolny_w_okresie_rozliczeniowym_za_swieto (czynnosc 22) -/
def n_kp_151_11_1p2 : Norma :=
  { id := 133, podmiot := 3, modalnosc := obowiazek, czynnosc := 22,
    warunki := [46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 2: dzien_wolny_do_konca_okresu_za_prace_w_niedziele (czynnosc 18) -/
def n_kp_151_11_2 : Norma :=
  { id := 134, podmiot := 4, modalnosc := uprawnienie, czynnosc := 18,
    warunki := [17, 38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 2: dodatek_100_procent_za_prace_w_niedziele (czynnosc 9) -/
def n_kp_151_11_2b : Norma :=
  { id := 135, podmiot := 4, modalnosc := uprawnienie, czynnosc := 9,
    warunki := [16, 38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 3: dodatek_100_procent_za_prace_w_swieto (czynnosc 10) -/
def n_kp_151_11_3 : Norma :=
  { id := 136, podmiot := 4, modalnosc := uprawnienie, czynnosc := 10,
    warunki := [18, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 151^11 § 4: stosowanie_przepisow_o_niedzieli_do_swieta_w_niedziele (czynnosc 73) -/
def n_kp_151_11_4 : Norma :=
  { id := 137, podmiot := 2, modalnosc := definicja, czynnosc := 73,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Kodeks pracy, czas pracy (art. 128-151^18) (kolejność jak w data/norms/kp_czas_pracy.json). -/
def normyKC : List Norma :=
  [n_kp_128_1,
   n_kp_129_1,
   n_kp_129_2,
   n_kp_129_3,
   n_kp_129_3b,
   n_kp_129_4p1,
   n_kp_129_4p2,
   n_kp_129_4p3,
   n_kp_129_4p4,
   n_kp_129_5,
   n_kp_130_3,
   n_kp_131_1,
   n_kp_131_2,
   n_kp_132_1,
   n_kp_132_2p2,
   n_kp_132_3,
   n_kp_133_1,
   n_kp_133_2,
   n_kp_133_3,
   n_kp_133_3b,
   n_kp_133_4,
   n_kp_134_1p1,
   n_kp_134_1p2,
   n_kp_134_1p3,
   n_kp_135_1,
   n_kp_135_1b,
   n_kp_135_2,
   n_kp_135_3,
   n_kp_136_1,
   n_kp_136_2,
   n_kp_137_0,
   n_kp_138_1,
   n_kp_138_1b,
   n_kp_138_4,
   n_kp_139_1,
   n_kp_139_1b,
   n_kp_139_1c,
   n_kp_139_2,
   n_kp_139_3,
   n_kp_139_4,
   n_kp_139_4b,
   n_kp_140_0,
   n_kp_140_0b,
   n_kp_140_1_1,
   n_kp_140_1_2,
   n_kp_140_1_3,
   n_kp_140_1_4,
   n_kp_141_1,
   n_kp_141_2,
   n_kp_142_0,
   n_kp_142_1_1p1,
   n_kp_142_1_1p2,
   n_kp_142_1_1p3,
   n_kp_142_1_2,
   n_kp_142_1_2b,
   n_kp_142_1_3,
   n_kp_143_0,
   n_kp_143_0b,
   n_kp_144_0,
   n_kp_144_0b,
   n_kp_145_1,
   n_kp_145_1b,
   n_kp_145_2,
   n_kp_146_0,
   n_kp_147_0,
   n_kp_148_0,
   n_kp_148_0b,
   n_kp_148_1_1,
   n_kp_148_1_1b,
   n_kp_148_1_2,
   n_kp_148_1_3,
   n_kp_148_1_4,
   n_kp_149_1,
   n_kp_149_1b,
   n_kp_149_2,
   n_kp_150_1,
   n_kp_150_2,
   n_kp_150_2b,
   n_kp_150_3p1,
   n_kp_150_3p2,
   n_kp_150_4,
   n_kp_150_5,
   n_kp_150_6,
   n_kp_151_1,
   n_kp_151_1b,
   n_kp_151_1p2,
   n_kp_151_2,
   n_kp_151_2_1b,
   n_kp_151_3,
   n_kp_151_4,
   n_kp_151_5,
   n_kp_151_1_1,
   n_kp_151_1_1p1,
   n_kp_151_1_1p2,
   n_kp_151_1_2,
   n_kp_151_1_3,
   n_kp_151_1_3b,
   n_kp_151_1_4,
   n_kp_151_2_1,
   n_kp_151_2_2,
   n_kp_151_2_2b,
   n_kp_151_2_3,
   n_kp_151_3_0,
   n_kp_151_4_1,
   n_kp_151_4_2,
   n_kp_151_5_1,
   n_kp_151_5_2b,
   n_kp_151_5_3,
   n_kp_151_5_3b,
   n_kp_151_6_1,
   n_kp_151_7_1,
   n_kp_151_7_2,
   n_kp_151_7_3,
   n_kp_151_7_4,
   n_kp_151_7_5p1,
   n_kp_151_7_5p2,
   n_kp_151_7_6,
   n_kp_151_8_1,
   n_kp_151_8_2,
   n_kp_151_9_1,
   n_kp_151_9_2,
   n_kp_151_10_0,
   n_kp_151_10_p2,
   n_kp_151_10_p3,
   n_kp_151_10_p4,
   n_kp_151_10_p5,
   n_kp_151_10_p6,
   n_kp_151_10_p7,
   n_kp_151_10_p8,
   n_kp_151_10_p10,
   n_kp_151_10_p11,
   n_kp_151_11_1,
   n_kp_151_11_1p1,
   n_kp_151_11_1p2,
   n_kp_151_11_2,
   n_kp_151_11_2b,
   n_kp_151_11_3,
   n_kp_151_11_4]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kp-131-1 vs kp-131-2 (przekroczenie_48_godzin_tygodniowo). Prawdziwe fakty: pracownik_zarzadzajacy_zakladem, stosunek_pracy. -/
def swiat_1 : List Nat := [64, 81]
theorem konfliktSurowy_1 : konflikt n_kp_131_1 n_kp_131_2 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kp_131_1 n_kp_131_2 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): kp-139-1 vs kp-139-2 (stosowanie_przerywanego_czasu_pracy). Prawdziwe fakty: pracownik_objety_systemem_czasu_pracy_z_art_135_138_143_144, uzasadnienie_rodzajem_pracy_lub_organizacja. -/
def swiat_2 : List Nat := [55, 96]
theorem konfliktSurowy_2 : konflikt n_kp_139_1 n_kp_139_2 swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_kp_139_1 n_kp_139_2 swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): kp-151-1b vs kp-151-2 (polecenie_pracy_w_godzinach_nadliczbowych). Prawdziwe fakty: akcja_ratownicza_lub_usuniecie_awarii, stanowisko_z_przekroczeniem_dopuszczalnych_stezen_czynnikow_szkodliwych, szczegolne_potrzeby_pracodawcy. -/
def swiat_3 : List Nat := [0, 79, 86]
theorem konfliktSurowy_3 : konflikt n_kp_151_1b n_kp_151_2 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_kp_151_1b n_kp_151_2 swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_wyjatek): kp-151-1p2 vs kp-151-2 (polecenie_pracy_w_godzinach_nadliczbowych). Prawdziwe fakty: stanowisko_z_przekroczeniem_dopuszczalnych_stezen_czynnikow_szkodliwych, szczegolne_potrzeby_pracodawcy. -/
def swiat_4 : List Nat := [79, 86]
theorem konfliktSurowy_4 : konflikt n_kp_151_1p2 n_kp_151_2 swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_kp_151_1p2 n_kp_151_2 swiat_4 = false := by decide

/-- Świat dla kandydata 5 (pozorna_wyjatek): kp-151_1-1 vs kp-151_2-3 (dodatek_za_prace_w_godzinach_nadliczbowych). Prawdziwe fakty: praca_w_godzinach_nadliczbowych, udzielony_czas_wolny_w_zamian_za_nadgodziny. -/
def swiat_5 : List Nat := [37, 88]
theorem konfliktSurowy_5 : konflikt n_kp_151_1_1 n_kp_151_2_3 swiat_5 = true := by decide
theorem pozorny_5 : konfliktPelny normyKC n_kp_151_1_1 n_kp_151_2_3 swiat_5 = false := by decide

/-- Świat dla kandydata 6 (pozorna_wyjatek): kp-151_7-3 vs kp-151_7-5p1 (przekroczenie_8_godzin_pracy_w_nocy). Prawdziwe fakty: prace_szczegolnie_niebezpieczne_lub_duzy_wysilek, pracownik_pracujacy_w_nocy, pracownik_zarzadzajacy_zakladem. -/
def swiat_6 : List Nat := [51, 56, 64]
theorem konfliktSurowy_6 : konflikt n_kp_151_7_3 n_kp_151_7_5p1 swiat_6 = true := by decide
theorem pozorny_6 : konfliktPelny normyKC n_kp_151_7_3 n_kp_151_7_5p1 swiat_6 = false := by decide

/-- Świat dla kandydata 7 (pozorna_wyjatek): kp-151_7-3 vs kp-151_7-5p2 (przekroczenie_8_godzin_pracy_w_nocy). Prawdziwe fakty: akcja_ratownicza_lub_usuniecie_awarii, prace_szczegolnie_niebezpieczne_lub_duzy_wysilek, pracownik_pracujacy_w_nocy. -/
def swiat_7 : List Nat := [0, 51, 56]
theorem konfliktSurowy_7 : konflikt n_kp_151_7_3 n_kp_151_7_5p2 swiat_7 = true := by decide
theorem pozorny_7 : konfliktPelny normyKC n_kp_151_7_3 n_kp_151_7_5p2 swiat_7 = false := by decide

end PlLaw.KP
