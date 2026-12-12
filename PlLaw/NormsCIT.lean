import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/cit_koszty_art16.json. Nie edytować ręcznie.

Podmioty: 0=inny:ogol_adresatow, 1=podatnik
-/

namespace PlLaw.CIT

open Modalnosc

/-- art. 16 § 1 pkt 1 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_gruntow (czynnosc 96) -/
def n_cit_16_1p1la : Norma :=
  { id := 0, podmiot := 1, modalnosc := zakaz, czynnosc := 96,
    warunki := [143], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 1 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_lub_wytworzenie_srodkow_trwalych (czynnosc 97) -/
def n_cit_16_1p1lb : Norma :=
  { id := 1, podmiot := 1, modalnosc := zakaz, czynnosc := 97,
    warunki := [144], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 1 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_ulepszenie_srodkow_trwalych (czynnosc 106) -/
def n_cit_16_1p1lc : Norma :=
  { id := 2, podmiot := 1, modalnosc := zakaz, czynnosc := 106,
    warunki := [151], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu (czynnosc 46) -/
def n_cit_16_1p4 : Norma :=
  { id := 3, podmiot := 1, modalnosc := zakaz, czynnosc := 46,
    warunki := [52, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. a: limit_wartosci_samochodu_225000 (czynnosc 7) -/
def n_cit_16_1p4la : Norma :=
  { id := 4, podmiot := 0, modalnosc := definicja, czynnosc := 7,
    warunki := [97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. b: limit_wartosci_samochodu_150000 (czynnosc 6) -/
def n_cit_16_1p4lb : Norma :=
  { id := 5, podmiot := 0, modalnosc := definicja, czynnosc := 6,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. c: limit_wartosci_samochodu_100000 (czynnosc 5) -/
def n_cit_16_1p4lc : Norma :=
  { id := 6, podmiot := 0, modalnosc := definicja, czynnosc := 5,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 5: zaliczenie_do_kosztow_uzyskania_przychodow_strat_w_srodkach_trwalych_pokrytych_odpisami (czynnosc 76) -/
def n_cit_16_1p5 : Norma :=
  { id := 7, podmiot := 1, modalnosc := zakaz, czynnosc := 76,
    warunki := [114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 6: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_likwidacji_srodkow_trwalych_po_zmianie_dzialalnosci (czynnosc 78) -/
def n_cit_16_1p6 : Norma :=
  { id := 8, podmiot := 1, modalnosc := zakaz, czynnosc := 78,
    warunki := [44, 127], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 6a: zaliczenie_do_kosztow_uzyskania_przychodow_strat_w_srodkach_trwalych_przeniesionych_za_granice (czynnosc 77) -/
def n_cit_16_1p6a : Norma :=
  { id := 9, podmiot := 1, modalnosc := zakaz, czynnosc := 77,
    warunki := [91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych (czynnosc 99) -/
def n_cit_16_1p8 : Norma :=
  { id := 10, podmiot := 1, modalnosc := zakaz, czynnosc := 99,
    warunki := [146], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych (czynnosc 99) -/
def n_cit_16_1p8__2 : Norma :=
  { id := 11, podmiot := 1, modalnosc := uprawnienie, czynnosc := 99,
    warunki := [59, 156], bez := [], wyjatkiOd := [10],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_pochodnych_instrumentow_finansowych (czynnosc 98) -/
def n_cit_16_1p8b : Norma :=
  { id := 12, podmiot := 1, modalnosc := zakaz, czynnosc := 98,
    warunki := [145], bez := [92], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_udzialowca_na_udzialy_w_spolkach_laczonych_lub_dzielonych (czynnosc 113) -/
def n_cit_16_1p8c : Norma :=
  { id := 13, podmiot := 1, modalnosc := zakaz, czynnosc := 113,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8d: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_wspolnika_na_udzialy_przekazane_w_wymianie (czynnosc 114) -/
def n_cit_16_1p8d : Norma :=
  { id := 14, podmiot := 1, modalnosc := zakaz, czynnosc := 114,
    warunki := [159], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8e: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_spolki_nabywajacej_przy_wymianie_udzialow (czynnosc 112) -/
def n_cit_16_1p8e : Norma :=
  { id := 15, podmiot := 1, modalnosc := zakaz, czynnosc := 112,
    warunki := [159], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8f: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_skladnik_majatku_otrzymany_przy_likwidacji_spolki_nieosobowej (czynnosc 102) -/
def n_cit_16_1p8f : Norma :=
  { id := 16, podmiot := 1, modalnosc := zakaz, czynnosc := 102,
    warunki := [109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9 : Norma :=
  { id := 17, podmiot := 1, modalnosc := zakaz, czynnosc := 48,
    warunki := [54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9la : Norma :=
  { id := 18, podmiot := 1, modalnosc := uprawnienie, czynnosc := 48,
    warunki := [85], bez := [], wyjatkiOd := [17],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9lb : Norma :=
  { id := 19, podmiot := 1, modalnosc := uprawnienie, czynnosc := 48,
    warunki := [57, 112], bez := [], wyjatkiOd := [17],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_pozyczek_i_kredytow (czynnosc 105) -/
def n_cit_16_1p10la : Norma :=
  { id := 20, podmiot := 1, modalnosc := zakaz, czynnosc := 105,
    warunki := [149], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_pozyczek_i_kredytow (czynnosc 105) -/
def n_cit_16_1p10la__2 : Norma :=
  { id := 21, podmiot := 1, modalnosc := uprawnienie, czynnosc := 105,
    warunki := [99], bez := [], wyjatkiOd := [20],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_innych_zobowiazan (czynnosc 104) -/
def n_cit_16_1p10lb : Norma :=
  { id := 22, podmiot := 1, modalnosc := zakaz, czynnosc := 104,
    warunki := [150], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_umorzenie_kapitalow_zwiazanych_ze_zrodlem_przychodow (czynnosc 107) -/
def n_cit_16_1p10lc : Norma :=
  { id := 23, podmiot := 1, modalnosc := zakaz, czynnosc := 107,
    warunki := [152], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. e: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_z_tytulu_przekazania_srodkow_funduszowi_wierzytelnosci (czynnosc 116) -/
def n_cit_16_1p10le : Norma :=
  { id := 24, podmiot := 1, modalnosc := zakaz, czynnosc := 116,
    warunki := [90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 11: zaliczenie_do_kosztow_uzyskania_przychodow_naliczonych_a_niezaplaconych_lub_umorzonych_odsetek (czynnosc 39) -/
def n_cit_16_1p11 : Norma :=
  { id := 25, podmiot := 1, modalnosc := zakaz, czynnosc := 39,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 12: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_prowizji_i_roznic_kursowych_w_okresie_inwestycji (czynnosc 56) -/
def n_cit_16_1p12 : Norma :=
  { id := 26, podmiot := 1, modalnosc := zakaz, czynnosc := 56,
    warunki := [67, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_wlasnego_kapitalu (czynnosc 55) -/
def n_cit_16_1p13 : Norma :=
  { id := 27, podmiot := 1, modalnosc := zakaz, czynnosc := 55,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13a: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_doplat_i_dywidend (czynnosc 52) -/
def n_cit_16_1p13a : Norma :=
  { id := 28, podmiot := 1, modalnosc := zakaz, czynnosc := 52,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13b: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_udzialu_kapitalowego_wspolnikow (czynnosc 54) -/
def n_cit_16_1p13b : Norma :=
  { id := 29, podmiot := 1, modalnosc := zakaz, czynnosc := 54,
    warunki := [63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13c: zaliczenie_do_kosztow_uzyskania_przychodow_wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej (czynnosc 88) -/
def n_cit_16_1p13c : Norma :=
  { id := 30, podmiot := 1, modalnosc := zakaz, czynnosc := 88,
    warunki := [83, 129], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13c: zaliczenie_do_kosztow_uzyskania_przychodow_wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej (czynnosc 88) -/
def n_cit_16_1p13c__2 : Norma :=
  { id := 31, podmiot := 1, modalnosc := uprawnienie, czynnosc := 88,
    warunki := [160], bez := [], wyjatkiOd := [30],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13d: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_pozyczki_partycypacyjnej (czynnosc 53) -/
def n_cit_16_1p13d : Norma :=
  { id := 32, podmiot := 1, modalnosc := zakaz, czynnosc := 53,
    warunki := [62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13e: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_finansowania_dluznego_na_nabycie_udzialow_spolki (czynnosc 31) -/
def n_cit_16_1p13e : Norma :=
  { id := 33, podmiot := 1, modalnosc := zakaz, czynnosc := 31,
    warunki := [37, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13f: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_finansowania_dluznego_od_podmiotu_powiazanego_na_transakcje_kapitalowe (czynnosc 32) -/
def n_cit_16_1p13f : Norma :=
  { id := 34, podmiot := 1, modalnosc := zakaz, czynnosc := 32,
    warunki := [23, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 14: zaliczenie_do_kosztow_uzyskania_przychodow_darowizn_i_ofiar (czynnosc 14) -/
def n_cit_16_1p14 : Norma :=
  { id := 35, podmiot := 1, modalnosc := zakaz, czynnosc := 14,
    warunki := [8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 14: zaliczenie_do_kosztow_uzyskania_przychodow_darowizn_i_ofiar (czynnosc 14) -/
def n_cit_16_1p14__2 : Norma :=
  { id := 36, podmiot := 1, modalnosc := uprawnienie, czynnosc := 14,
    warunki := [140], bez := [], wyjatkiOd := [35],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_dochodowego_i_wplat_z_zysku (czynnosc 62) -/
def n_cit_16_1p15 : Norma :=
  { id := 37, podmiot := 1, modalnosc := zakaz, czynnosc := 62,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15a: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_wyplacanych_z_podzialu_zysku_netto (czynnosc 36) -/
def n_cit_16_1p15a : Norma :=
  { id := 38, podmiot := 1, modalnosc := zakaz, czynnosc := 36,
    warunki := [86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15b: zaliczenie_do_kosztow_uzyskania_przychodow_podatkow_wyrownawczych (czynnosc 61) -/
def n_cit_16_1p15b : Norma :=
  { id := 39, podmiot := 1, modalnosc := zakaz, czynnosc := 61,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 16: zaliczenie_do_kosztow_uzyskania_przychodow_jednorazowych_odszkodowan_za_wypadki_przy_pracy (czynnosc 26) -/
def n_cit_16_1p16 : Norma :=
  { id := 40, podmiot := 1, modalnosc := zakaz, czynnosc := 26,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 17: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_egzekucyjnych (czynnosc 30) -/
def n_cit_16_1p17 : Norma :=
  { id := 41, podmiot := 1, modalnosc := zakaz, czynnosc := 30,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 18: zaliczenie_do_kosztow_uzyskania_przychodow_grzywien_i_kar_pienieznych_orzeczonych (czynnosc 25) -/
def n_cit_16_1p18 : Norma :=
  { id := 42, podmiot := 1, modalnosc := zakaz, czynnosc := 25,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_kar_za_naruszenie_przepisow_o_ochronie_srodowiska (czynnosc 28) -/
def n_cit_16_1p19la : Norma :=
  { id := 43, podmiot := 1, modalnosc := zakaz, czynnosc := 28,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_kar_za_niewykonanie_nakazow_bhp (czynnosc 29) -/
def n_cit_16_1p19lb : Norma :=
  { id := 44, podmiot := 1, modalnosc := zakaz, czynnosc := 29,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach (czynnosc 16) -/
def n_cit_16_1p19a : Norma :=
  { id := 45, podmiot := 1, modalnosc := zakaz, czynnosc := 16,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach (czynnosc 16) -/
def n_cit_16_1p19a__2 : Norma :=
  { id := 46, podmiot := 1, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [69], bez := [], wyjatkiOd := [45],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19b: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow (czynnosc 21) -/
def n_cit_16_1p19b : Norma :=
  { id := 47, podmiot := 1, modalnosc := zakaz, czynnosc := 21,
    warunki := [16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19b: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow (czynnosc 21) -/
def n_cit_16_1p19b__2 : Norma :=
  { id := 48, podmiot := 1, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [73], bez := [], wyjatkiOd := [47],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19c: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie (czynnosc 18) -/
def n_cit_16_1p19c : Norma :=
  { id := 49, podmiot := 1, modalnosc := zakaz, czynnosc := 18,
    warunki := [14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19c: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie (czynnosc 18) -/
def n_cit_16_1p19c__2 : Norma :=
  { id := 50, podmiot := 1, modalnosc := uprawnienie, czynnosc := 18,
    warunki := [68], bez := [], wyjatkiOd := [49],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19d: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach (czynnosc 15) -/
def n_cit_16_1p19d : Norma :=
  { id := 51, podmiot := 1, modalnosc := zakaz, czynnosc := 15,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19d: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach (czynnosc 15) -/
def n_cit_16_1p19d__2 : Norma :=
  { id := 52, podmiot := 1, modalnosc := uprawnienie, czynnosc := 15,
    warunki := [158], bez := [], wyjatkiOd := [51],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19e: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach (czynnosc 17) -/
def n_cit_16_1p19e : Norma :=
  { id := 53, podmiot := 1, modalnosc := zakaz, czynnosc := 17,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19e: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach (czynnosc 17) -/
def n_cit_16_1p19e__2 : Norma :=
  { id := 54, podmiot := 1, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [70], bez := [], wyjatkiOd := [53],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19f: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_z_ustawy_o_zdrowiu_publicznym (czynnosc 20) -/
def n_cit_16_1p19f : Norma :=
  { id := 55, podmiot := 1, modalnosc := zakaz, czynnosc := 20,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19g: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_z_ustawy_o_wychowaniu_w_trzezwosci (czynnosc 19) -/
def n_cit_16_1p19g : Norma :=
  { id := 56, podmiot := 1, modalnosc := zakaz, czynnosc := 19,
    warunki := [10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 20: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_przedawnione (czynnosc 90) -/
def n_cit_16_1p20 : Norma :=
  { id := 57, podmiot := 1, modalnosc := zakaz, czynnosc := 90,
    warunki := [132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 21: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_za_zwloke_od_naleznosci_budzetowych (czynnosc 57) -/
def n_cit_16_1p21 : Norma :=
  { id := 58, podmiot := 1, modalnosc := zakaz, czynnosc := 57,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 22: zaliczenie_do_kosztow_uzyskania_przychodow_kar_umownych_i_odszkodowan_za_wady_i_zwloke (czynnosc 27) -/
def n_cit_16_1p22 : Norma :=
  { id := 59, podmiot := 1, modalnosc := zakaz, czynnosc := 27,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 23: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_wykup_obligacji (czynnosc 108) -/
def n_cit_16_1p23 : Norma :=
  { id := 60, podmiot := 1, modalnosc := zakaz, czynnosc := 108,
    warunki := [153], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 25: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_niescigalne (czynnosc 89) -/
def n_cit_16_1p25 : Norma :=
  { id := 61, podmiot := 1, modalnosc := zakaz, czynnosc := 89,
    warunki := [131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 25 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_niescigalne (czynnosc 89) -/
def n_cit_16_1p25la : Norma :=
  { id := 62, podmiot := 1, modalnosc := uprawnienie, czynnosc := 89,
    warunki := [133, 46], bez := [], wyjatkiOd := [61],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26: zaliczenie_do_kosztow_uzyskania_przychodow_rezerw_na_wierzytelnosci_o_uprawdopodobnionej_niescigalnosci (czynnosc 68) -/
def n_cit_16_1p26 : Norma :=
  { id := 63, podmiot := 1, modalnosc := zakaz, czynnosc := 68,
    warunki := [94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_aktualizujacych_wartosc_naleznosci (czynnosc 43) -/
def n_cit_16_1p26a : Norma :=
  { id := 64, podmiot := 1, modalnosc := zakaz, czynnosc := 43,
    warunki := [49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_aktualizujacych_wartosc_naleznosci (czynnosc 43) -/
def n_cit_16_1p26a__2 : Norma :=
  { id := 65, podmiot := 1, modalnosc := uprawnienie, czynnosc := 43,
    warunki := [58, 47], bez := [], wyjatkiOd := [64],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 27: zaliczenie_do_kosztow_uzyskania_przychodow_pozostalych_rezerw_i_odpisow (czynnosc 67) -/
def n_cit_16_1p27 : Norma :=
  { id := 66, podmiot := 1, modalnosc := zakaz, czynnosc := 67,
    warunki := [93], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 28: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_reprezentacji (czynnosc 33) -/
def n_cit_16_1p28 : Norma :=
  { id := 67, podmiot := 1, modalnosc := zakaz, czynnosc := 33,
    warunki := [35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 29: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_na_fundusz_rekultywacji_ponad_plan (czynnosc 50) -/
def n_cit_16_1p29 : Norma :=
  { id := 68, podmiot := 1, modalnosc := zakaz, czynnosc := 50,
    warunki := [55, 162], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 30 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_za_uzywanie_samochodow_pracownikow_ponad_stawke_w_jazdach_zamiejscowych (czynnosc 118) -/
def n_cit_16_1p30la : Norma :=
  { id := 69, podmiot := 1, modalnosc := zakaz, czynnosc := 118,
    warunki := [148, 27, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 30 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_za_uzywanie_samochodow_pracownikow_ponad_ryczalt_w_jazdach_lokalnych (czynnosc 117) -/
def n_cit_16_1p30lb : Norma :=
  { id := 70, podmiot := 1, modalnosc := zakaz, czynnosc := 117,
    warunki := [148, 26, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 33: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowych_oplat_rocznych_za_niezabudowanie_gruntow (czynnosc 23) -/
def n_cit_16_1p33 : Norma :=
  { id := 71, podmiot := 1, modalnosc := zakaz, czynnosc := 23,
    warunki := [15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 36: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_na_pfron (czynnosc 93) -/
def n_cit_16_1p36 : Norma :=
  { id := 72, podmiot := 1, modalnosc := zakaz, czynnosc := 93,
    warunki := [139], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37 : Norma :=
  { id := 73, podmiot := 1, modalnosc := zakaz, czynnosc := 71,
    warunki := [101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37la : Norma :=
  { id := 74, podmiot := 1, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [105], bez := [], wyjatkiOd := [73],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37lc : Norma :=
  { id := 75, podmiot := 1, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [102, 43], bez := [], wyjatkiOd := [73],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_jednostronne_swiadczenia_na_rzecz_wspolnikow_lub_czlonkow_spoldzielni (czynnosc 95) -/
def n_cit_16_1p38 : Norma :=
  { id := 76, podmiot := 1, modalnosc := zakaz, czynnosc := 95,
    warunki := [29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow (czynnosc 101) -/
def n_cit_16_1p38a : Norma :=
  { id := 77, podmiot := 1, modalnosc := zakaz, czynnosc := 101,
    warunki := [147], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow (czynnosc 101) -/
def n_cit_16_1p38a__2 : Norma :=
  { id := 78, podmiot := 1, modalnosc := uprawnienie, czynnosc := 101,
    warunki := [161], bez := [], wyjatkiOd := [77],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39: zaliczenie_do_kosztow_uzyskania_przychodow_strat_ze_zbycia_wierzytelnosci (czynnosc 83) -/
def n_cit_16_1p39 : Norma :=
  { id := 79, podmiot := 1, modalnosc := zakaz, czynnosc := 83,
    warunki := [115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39: zaliczenie_do_kosztow_uzyskania_przychodow_strat_ze_zbycia_wierzytelnosci (czynnosc 83) -/
def n_cit_16_1p39__2 : Norma :=
  { id := 80, podmiot := 1, modalnosc := uprawnienie, czynnosc := 83,
    warunki := [115, 134], bez := [], wyjatkiOd := [79],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39a: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_nabytych_wierzytelnosci_ponad_przychody (czynnosc 79) -/
def n_cit_16_1p39a : Norma :=
  { id := 81, podmiot := 1, modalnosc := zakaz, czynnosc := 79,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_ponowne_nabycie_wierzytelnosci (czynnosc 100) -/
def n_cit_16_1p39b : Norma :=
  { id := 82, podmiot := 1, modalnosc := zakaz, czynnosc := 100,
    warunki := [135, 155], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 40: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu (czynnosc 73) -/
def n_cit_16_1p40 : Norma :=
  { id := 83, podmiot := 1, modalnosc := zakaz, czynnosc := 73,
    warunki := [104, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 40a: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_do_ppk_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu (czynnosc 91) -/
def n_cit_16_1p40a : Norma :=
  { id := 84, podmiot := 1, modalnosc := zakaz, czynnosc := 91,
    warunki := [137, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 43: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_kredytow_i_pozyczek_bankowych (czynnosc 86) -/
def n_cit_16_1p43 : Norma :=
  { id := 85, podmiot := 1, modalnosc := zakaz, czynnosc := 86,
    warunki := [123], bez := [164], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 44: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_wierzytelnosci (czynnosc 87) -/
def n_cit_16_1p44 : Norma :=
  { id := 86, podmiot := 1, modalnosc := zakaz, czynnosc := 87,
    warunki := [122], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 44: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_wierzytelnosci (czynnosc 87) -/
def n_cit_16_1p44__2 : Norma :=
  { id := 87, podmiot := 1, modalnosc := uprawnienie, czynnosc := 87,
    warunki := [134], bez := [], wyjatkiOd := [86],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 45: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_pracodawcy_na_dzialalnosc_socjalna (czynnosc 110) -/
def n_cit_16_1p45 : Norma :=
  { id := 88, podmiot := 1, modalnosc := zakaz, czynnosc := 110,
    warunki := [154], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 45: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_pracodawcy_na_dzialalnosc_socjalna (czynnosc 110) -/
def n_cit_16_1p45__2 : Norma :=
  { id := 89, podmiot := 1, modalnosc := uprawnienie, czynnosc := 110,
    warunki := [118], bez := [], wyjatkiOd := [88],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46 : Norma :=
  { id := 90, podmiot := 1, modalnosc := zakaz, czynnosc := 64,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46la : Norma :=
  { id := 91, podmiot := 1, modalnosc := uprawnienie, czynnosc := 64,
    warunki := [76, 84], bez := [], wyjatkiOd := [90],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46lb : Norma :=
  { id := 92, podmiot := 1, modalnosc := uprawnienie, czynnosc := 64,
    warunki := [75], bez := [], wyjatkiOd := [90],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 47: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_ubytkow_wyrobow_akcyzowych (czynnosc 80) -/
def n_cit_16_1p47 : Norma :=
  { id := 93, podmiot := 1, modalnosc := zakaz, czynnosc := 80,
    warunki := [121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_od_czesci_wartosci_odliczonej_od_podstawy (czynnosc 44) -/
def n_cit_16_1p48 : Norma :=
  { id := 94, podmiot := 1, modalnosc := zakaz, czynnosc := 44,
    warunki := [50, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_i_odpisow_sfinansowanych_z_funduszu_art_15_ust_1hb (czynnosc 94) -/
def n_cit_16_1p48a : Norma :=
  { id := 95, podmiot := 1, modalnosc := zakaz, czynnosc := 94,
    warunki := [142], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48b: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_na_fundusz_art_15_ust_1hb_wydatkowanych_na_koszty_rachunku (czynnosc 49) -/
def n_cit_16_1p48b : Norma :=
  { id := 96, podmiot := 1, modalnosc := zakaz, czynnosc := 49,
    warunki := [56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48c: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_z_okresu_ryczaltu_od_dochodow_spolek (czynnosc 35) -/
def n_cit_16_1p48c : Norma :=
  { id := 97, podmiot := 1, modalnosc := zakaz, czynnosc := 35,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_ubezpieczenie_samochodu_osobowego_ponad_limit (czynnosc 72) -/
def n_cit_16_1p49 : Norma :=
  { id := 98, podmiot := 1, modalnosc := zakaz, czynnosc := 72,
    warunki := [103, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49a: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_uzywanie_samochodu_osobowego_ponad_limit (czynnosc 60) -/
def n_cit_16_1p49a : Norma :=
  { id := 99, podmiot := 1, modalnosc := zakaz, czynnosc := 60,
    warunki := [72, 3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49a: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_uzywanie_samochodu_osobowego_ponad_limit (czynnosc 60) -/
def n_cit_16_1p49a__2 : Norma :=
  { id := 100, podmiot := 1, modalnosc := uprawnienie, czynnosc := 60,
    warunki := [103], bez := [], wyjatkiOd := [99],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 50: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_utraty_lub_likwidacji_samochodow_nieubezpieczonych (czynnosc 81) -/
def n_cit_16_1p50 : Norma :=
  { id := 101, podmiot := 1, modalnosc := zakaz, czynnosc := 81,
    warunki := [125], bez := [120], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 51: zaliczenie_do_kosztow_uzyskania_przychodow_25_procent_wydatkow_na_uzywanie_samochodu_osobowego (czynnosc 13) -/
def n_cit_16_1p51 : Norma :=
  { id := 102, podmiot := 1, modalnosc := zakaz, czynnosc := 13,
    warunki := [98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 52: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_skladniki_majatku_niewykorzystywane_dla_dzialalnosci (czynnosc 103) -/
def n_cit_16_1p52 : Norma :=
  { id := 103, podmiot := 1, modalnosc := zakaz, czynnosc := 103,
    warunki := [108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 53: zaliczenie_do_kosztow_uzyskania_przychodow_doplat_i_ich_zwrotu (czynnosc 24) -/
def n_cit_16_1p53 : Norma :=
  { id := 104, podmiot := 1, modalnosc := zakaz, czynnosc := 24,
    warunki := [18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 54: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_sankcyjnych (czynnosc 58) -/
def n_cit_16_1p54 : Norma :=
  { id := 105, podmiot := 1, modalnosc := zakaz, czynnosc := 58,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 54a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_zus (czynnosc 22) -/
def n_cit_16_1p54a : Norma :=
  { id := 106, podmiot := 1, modalnosc := zakaz, czynnosc := 22,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 55: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_utrzymania_obiektow_socjalnych_pokrytych_z_zfss (czynnosc 34) -/
def n_cit_16_1p55 : Norma :=
  { id := 107, podmiot := 1, modalnosc := zakaz, czynnosc := 34,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 56: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_utraty_przedplat_przy_niewykonaniu_umowy (czynnosc 82) -/
def n_cit_16_1p56 : Norma :=
  { id := 108, podmiot := 1, modalnosc := zakaz, czynnosc := 82,
    warunki := [126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57: zaliczenie_do_kosztow_uzyskania_przychodow_niewyplaconych_swiadczen_i_naleznosci_ze_stosunku_pracy (czynnosc 42) -/
def n_cit_16_1p57 : Norma :=
  { id := 109, podmiot := 1, modalnosc := zakaz, czynnosc := 42,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57a: zaliczenie_do_kosztow_uzyskania_przychodow_nieoplaconych_skladek_zus_czesci_platnika (czynnosc 41) -/
def n_cit_16_1p57a : Norma :=
  { id := 110, podmiot := 1, modalnosc := zakaz, czynnosc := 41,
    warunki := [107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57aa: zaliczenie_do_kosztow_uzyskania_przychodow_niedokonanych_wplat_do_ppk (czynnosc 40) -/
def n_cit_16_1p57aa : Norma :=
  { id := 111, podmiot := 1, modalnosc := zakaz, czynnosc := 40,
    warunki := [136], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57b: zaliczenie_do_kosztow_uzyskania_przychodow_swiadczen_dla_cudzoziemca_bez_wymaganego_zezwolenia (czynnosc 84) -/
def n_cit_16_1p57b : Norma :=
  { id := 112, podmiot := 1, modalnosc := zakaz, czynnosc := 84,
    warunki := [116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57c: zaliczenie_do_kosztow_uzyskania_przychodow_swiadczen_z_tytulu_nielegalnego_zatrudnienia (czynnosc 85) -/
def n_cit_16_1p57c : Norma :=
  { id := 113, podmiot := 1, modalnosc := zakaz, czynnosc := 85,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 58: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_sfinansowanych_z_dochodow_zwolnionych (czynnosc 111) -/
def n_cit_16_1p58 : Norma :=
  { id := 114, podmiot := 1, modalnosc := zakaz, czynnosc := 111,
    warunki := [141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 59: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_pracodawcy_na_ubezpieczenia_pracownikow (czynnosc 74) -/
def n_cit_16_1p59 : Norma :=
  { id := 115, podmiot := 1, modalnosc := zakaz, czynnosc := 74,
    warunki := [106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 63: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_skladnikow_nabytych_nieodplatnie_lub_oddanych_do_uzytkowania (czynnosc 47) -/
def n_cit_16_1p63 : Norma :=
  { id := 116, podmiot := 1, modalnosc := zakaz, czynnosc := 47,
    warunki := [53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 64: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_od_know_how_wniesionego_aportem (czynnosc 45) -/
def n_cit_16_1p64 : Norma :=
  { id := 117, podmiot := 1, modalnosc := zakaz, czynnosc := 45,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 64a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_od_praw_uprzednio_zbytych_ponad_przychod_ze_zbycia (czynnosc 51) -/
def n_cit_16_1p64a : Norma :=
  { id := 118, podmiot := 1, modalnosc := zakaz, czynnosc := 51,
    warunki := [88, 4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 66: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_z_czynnosci_niemogacych_byc_przedmiotem_umowy (czynnosc 115) -/
def n_cit_16_1p66 : Norma :=
  { id := 119, podmiot := 1, modalnosc := zakaz, czynnosc := 115,
    warunki := [157], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 67: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_wydobycia_kopalin (czynnosc 65) -/
def n_cit_16_1p67 : Norma :=
  { id := 120, podmiot := 1, modalnosc := zakaz, czynnosc := 65,
    warunki := [79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 69: zaliczenie_do_kosztow_uzyskania_przychodow_rezerw_techniczno_ubezpieczeniowych_dla_wyplacalnosci (czynnosc 69) -/
def n_cit_16_1p69 : Norma :=
  { id := 121, podmiot := 1, modalnosc := zakaz, czynnosc := 69,
    warunki := [95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 70: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_instytucji_finansowych (czynnosc 63) -/
def n_cit_16_1p70 : Norma :=
  { id := 122, podmiot := 1, modalnosc := zakaz, czynnosc := 63,
    warunki := [77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 71: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_fundusze_gwarancyjne_i_przymusowej_restrukturyzacji (czynnosc 70) -/
def n_cit_16_1p71 : Norma :=
  { id := 123, podmiot := 1, modalnosc := zakaz, czynnosc := 70,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 71a: zaliczenie_do_kosztow_uzyskania_przychodow_srodkow_na_fundusz_stabilizacyjny_skok (czynnosc 75) -/
def n_cit_16_1p71a : Norma :=
  { id := 124, podmiot := 1, modalnosc := zakaz, czynnosc := 75,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 72: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_wyplaconych_przez_fundusz_inwestycyjny (czynnosc 37) -/
def n_cit_16_1p72 : Norma :=
  { id := 125, podmiot := 1, modalnosc := zakaz, czynnosc := 37,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 73: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_korzystanie_z_praw_uprzednio_zbytych_ponad_przychod (czynnosc 59) -/
def n_cit_16_1p73 : Norma :=
  { id := 126, podmiot := 1, modalnosc := zakaz, czynnosc := 59,
    warunki := [88, 5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 74: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_z_art_24b (czynnosc 66) -/
def n_cit_16_1p74 : Norma :=
  { id := 127, podmiot := 1, modalnosc := zakaz, czynnosc := 66,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 75: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_zamiane_waluty_wirtualnej (czynnosc 109) -/
def n_cit_16_1p75 : Norma :=
  { id := 128, podmiot := 1, modalnosc := zakaz, czynnosc := 109,
    warunki := [163], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 76: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_na_fundusz_wsparcia_kredytobiorcow (czynnosc 92) -/
def n_cit_16_1p76 : Norma :=
  { id := 129, podmiot := 1, modalnosc := zakaz, czynnosc := 92,
    warunki := [138], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 77: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_z_art_8a_ust_7_ustawy_o_wsparciu_kredytobiorcow (czynnosc 38) -/
def n_cit_16_1p77 : Norma :=
  { id := 130, podmiot := 1, modalnosc := zakaz, czynnosc := 38,
    warunki := [42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 3c: wylaczenie_zakazu_pkt_26_26b_26c_dla_kredytow_udzielonych_z_naruszeniem_prawa (czynnosc 12) -/
def n_cit_16_3c : Norma :=
  { id := 131, podmiot := 0, modalnosc := definicja, czynnosc := 12,
    warunki := [38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5d: wartosc_samochodu_dla_umowy_krotszej_niz_6_miesiecy (czynnosc 10) -/
def n_cit_16_5d : Norma :=
  { id := 132, podmiot := 0, modalnosc := definicja, czynnosc := 10,
    warunki := [124], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5f: uznanie_samochodu_za_uzywany_rowniez_prywatnie (czynnosc 9) -/
def n_cit_16_5f : Norma :=
  { id := 133, podmiot := 0, modalnosc := definicja, czynnosc := 9,
    warunki := [], bez := [22], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5g: wylaczenie_domniemania_uzywania_prywatnego_samochodu (czynnosc 11) -/
def n_cit_16_5g : Norma :=
  { id := 134, podmiot := 0, modalnosc := definicja, czynnosc := 11,
    warunki := [82], bez := [], wyjatkiOd := [133],
    szczegolnaWobec := [] }
/-- art. 16 § 5: udokumentowanie_przebiegu_pojazdu_w_ewidencji (czynnosc 8) -/
def n_cit_16_5 : Norma :=
  { id := 135, podmiot := 1, modalnosc := obowiazek, czynnosc := 8,
    warunki := [89], bez := [96], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 1: amortyzacja_gruntow_i_prawa_wieczystego_uzytkowania (czynnosc 2) -/
def n_cit_16c_p1 : Norma :=
  { id := 136, podmiot := 1, modalnosc := zakaz, czynnosc := 2,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 2a: amortyzacja_budynkow_i_lokali_mieszkalnych (czynnosc 0) -/
def n_cit_16c_p2a : Norma :=
  { id := 137, podmiot := 1, modalnosc := zakaz, czynnosc := 0,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 3: amortyzacja_dziel_sztuki_i_eksponatow_muzealnych (czynnosc 1) -/
def n_cit_16c_p3 : Norma :=
  { id := 138, podmiot := 1, modalnosc := zakaz, czynnosc := 1,
    warunki := [19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 4: amortyzacja_wartosci_firmy_powstalej_inaczej_niz_z_nabycia (czynnosc 4) -/
def n_cit_16c_p4 : Norma :=
  { id := 139, podmiot := 1, modalnosc := zakaz, czynnosc := 4,
    warunki := [128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 5: amortyzacja_skladnikow_nieuzywanych_przy_zawieszeniu_dzialalnosci (czynnosc 3) -/
def n_cit_16c_p5 : Norma :=
  { id := 140, podmiot := 1, modalnosc := zakaz, czynnosc := 3,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Ustawa o CIT, koszty uzyskania przychodow, art. 16 ust. 1 i wybrane ust. 3-5, art. 16c (kolejność jak w data/norms/cit_koszty_art16.json). -/
def normyKC : List Norma :=
  [n_cit_16_1p1la,
   n_cit_16_1p1lb,
   n_cit_16_1p1lc,
   n_cit_16_1p4,
   n_cit_16_1p4la,
   n_cit_16_1p4lb,
   n_cit_16_1p4lc,
   n_cit_16_1p5,
   n_cit_16_1p6,
   n_cit_16_1p6a,
   n_cit_16_1p8,
   n_cit_16_1p8__2,
   n_cit_16_1p8b,
   n_cit_16_1p8c,
   n_cit_16_1p8d,
   n_cit_16_1p8e,
   n_cit_16_1p8f,
   n_cit_16_1p9,
   n_cit_16_1p9la,
   n_cit_16_1p9lb,
   n_cit_16_1p10la,
   n_cit_16_1p10la__2,
   n_cit_16_1p10lb,
   n_cit_16_1p10lc,
   n_cit_16_1p10le,
   n_cit_16_1p11,
   n_cit_16_1p12,
   n_cit_16_1p13,
   n_cit_16_1p13a,
   n_cit_16_1p13b,
   n_cit_16_1p13c,
   n_cit_16_1p13c__2,
   n_cit_16_1p13d,
   n_cit_16_1p13e,
   n_cit_16_1p13f,
   n_cit_16_1p14,
   n_cit_16_1p14__2,
   n_cit_16_1p15,
   n_cit_16_1p15a,
   n_cit_16_1p15b,
   n_cit_16_1p16,
   n_cit_16_1p17,
   n_cit_16_1p18,
   n_cit_16_1p19la,
   n_cit_16_1p19lb,
   n_cit_16_1p19a,
   n_cit_16_1p19a__2,
   n_cit_16_1p19b,
   n_cit_16_1p19b__2,
   n_cit_16_1p19c,
   n_cit_16_1p19c__2,
   n_cit_16_1p19d,
   n_cit_16_1p19d__2,
   n_cit_16_1p19e,
   n_cit_16_1p19e__2,
   n_cit_16_1p19f,
   n_cit_16_1p19g,
   n_cit_16_1p20,
   n_cit_16_1p21,
   n_cit_16_1p22,
   n_cit_16_1p23,
   n_cit_16_1p25,
   n_cit_16_1p25la,
   n_cit_16_1p26,
   n_cit_16_1p26a,
   n_cit_16_1p26a__2,
   n_cit_16_1p27,
   n_cit_16_1p28,
   n_cit_16_1p29,
   n_cit_16_1p30la,
   n_cit_16_1p30lb,
   n_cit_16_1p33,
   n_cit_16_1p36,
   n_cit_16_1p37,
   n_cit_16_1p37la,
   n_cit_16_1p37lc,
   n_cit_16_1p38,
   n_cit_16_1p38a,
   n_cit_16_1p38a__2,
   n_cit_16_1p39,
   n_cit_16_1p39__2,
   n_cit_16_1p39a,
   n_cit_16_1p39b,
   n_cit_16_1p40,
   n_cit_16_1p40a,
   n_cit_16_1p43,
   n_cit_16_1p44,
   n_cit_16_1p44__2,
   n_cit_16_1p45,
   n_cit_16_1p45__2,
   n_cit_16_1p46,
   n_cit_16_1p46la,
   n_cit_16_1p46lb,
   n_cit_16_1p47,
   n_cit_16_1p48,
   n_cit_16_1p48a,
   n_cit_16_1p48b,
   n_cit_16_1p48c,
   n_cit_16_1p49,
   n_cit_16_1p49a,
   n_cit_16_1p49a__2,
   n_cit_16_1p50,
   n_cit_16_1p51,
   n_cit_16_1p52,
   n_cit_16_1p53,
   n_cit_16_1p54,
   n_cit_16_1p54a,
   n_cit_16_1p55,
   n_cit_16_1p56,
   n_cit_16_1p57,
   n_cit_16_1p57a,
   n_cit_16_1p57aa,
   n_cit_16_1p57b,
   n_cit_16_1p57c,
   n_cit_16_1p58,
   n_cit_16_1p59,
   n_cit_16_1p63,
   n_cit_16_1p64,
   n_cit_16_1p64a,
   n_cit_16_1p66,
   n_cit_16_1p67,
   n_cit_16_1p69,
   n_cit_16_1p70,
   n_cit_16_1p71,
   n_cit_16_1p71a,
   n_cit_16_1p72,
   n_cit_16_1p73,
   n_cit_16_1p74,
   n_cit_16_1p75,
   n_cit_16_1p76,
   n_cit_16_1p77,
   n_cit_16_3c,
   n_cit_16_5d,
   n_cit_16_5f,
   n_cit_16_5g,
   n_cit_16_5,
   n_cit_16c_p1,
   n_cit_16c_p2a,
   n_cit_16c_p3,
   n_cit_16c_p4,
   n_cit_16c_p5]

end PlLaw.CIT
