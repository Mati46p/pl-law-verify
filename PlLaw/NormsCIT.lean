import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/cit_koszty_art16.json. Nie edytować ręcznie.

Podmioty: 0=inny:ogol_adresatow, 1=podatnik
-/

namespace PlLaw.CIT

open Modalnosc

/-- art. 16 § 1 pkt 1 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_gruntow (czynnosc 96) -/
def n_cit_16_1p1la : Norma :=
  { id := 0, podmiot := 1, modalnosc := zakaz, czynnosc := 96,
    warunki := [145], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 1 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_gruntow (czynnosc 96) -/
def n_cit_16_1p1la__2 : Norma :=
  { id := 1, podmiot := 1, modalnosc := uprawnienie, czynnosc := 96,
    warunki := [73], bez := [], wyjatkiOd := [0],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 1 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_lub_wytworzenie_srodkow_trwalych (czynnosc 97) -/
def n_cit_16_1p1lb : Norma :=
  { id := 2, podmiot := 1, modalnosc := zakaz, czynnosc := 97,
    warunki := [146], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 1 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_ulepszenie_srodkow_trwalych (czynnosc 106) -/
def n_cit_16_1p1lc : Norma :=
  { id := 3, podmiot := 1, modalnosc := zakaz, czynnosc := 106,
    warunki := [153], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu (czynnosc 46) -/
def n_cit_16_1p4 : Norma :=
  { id := 4, podmiot := 1, modalnosc := zakaz, czynnosc := 46,
    warunki := [52, 132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. a: limit_wartosci_samochodu_225000 (czynnosc 7) -/
def n_cit_16_1p4la : Norma :=
  { id := 5, podmiot := 0, modalnosc := definicja, czynnosc := 7,
    warunki := [98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. b: limit_wartosci_samochodu_150000 (czynnosc 6) -/
def n_cit_16_1p4lb : Norma :=
  { id := 6, podmiot := 0, modalnosc := definicja, czynnosc := 6,
    warunki := [21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 4 lit. c: limit_wartosci_samochodu_100000 (czynnosc 5) -/
def n_cit_16_1p4lc : Norma :=
  { id := 7, podmiot := 0, modalnosc := definicja, czynnosc := 5,
    warunki := [20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 5: zaliczenie_do_kosztow_uzyskania_przychodow_strat_w_srodkach_trwalych_pokrytych_odpisami (czynnosc 76) -/
def n_cit_16_1p5 : Norma :=
  { id := 8, podmiot := 1, modalnosc := zakaz, czynnosc := 76,
    warunki := [116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 6: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_likwidacji_srodkow_trwalych_po_zmianie_dzialalnosci (czynnosc 78) -/
def n_cit_16_1p6 : Norma :=
  { id := 9, podmiot := 1, modalnosc := zakaz, czynnosc := 78,
    warunki := [44, 129], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 6a: zaliczenie_do_kosztow_uzyskania_przychodow_strat_w_srodkach_trwalych_przeniesionych_za_granice (czynnosc 77) -/
def n_cit_16_1p6a : Norma :=
  { id := 10, podmiot := 1, modalnosc := zakaz, czynnosc := 77,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych (czynnosc 99) -/
def n_cit_16_1p8 : Norma :=
  { id := 11, podmiot := 1, modalnosc := zakaz, czynnosc := 99,
    warunki := [148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych (czynnosc 99) -/
def n_cit_16_1p8__2 : Norma :=
  { id := 12, podmiot := 1, modalnosc := uprawnienie, czynnosc := 99,
    warunki := [59, 158], bez := [], wyjatkiOd := [11],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_pochodnych_instrumentow_finansowych (czynnosc 98) -/
def n_cit_16_1p8b : Norma :=
  { id := 13, podmiot := 1, modalnosc := zakaz, czynnosc := 98,
    warunki := [147], bez := [93], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_udzialowca_na_udzialy_w_spolkach_laczonych_lub_dzielonych (czynnosc 113) -/
def n_cit_16_1p8c : Norma :=
  { id := 14, podmiot := 1, modalnosc := zakaz, czynnosc := 113,
    warunki := [88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8d: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_wspolnika_na_udzialy_przekazane_w_wymianie (czynnosc 114) -/
def n_cit_16_1p8d : Norma :=
  { id := 15, podmiot := 1, modalnosc := zakaz, czynnosc := 114,
    warunki := [161], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8e: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_spolki_nabywajacej_przy_wymianie_udzialow (czynnosc 112) -/
def n_cit_16_1p8e : Norma :=
  { id := 16, podmiot := 1, modalnosc := zakaz, czynnosc := 112,
    warunki := [161], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 8f: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_skladnik_majatku_otrzymany_przy_likwidacji_spolki_nieosobowej (czynnosc 102) -/
def n_cit_16_1p8f : Norma :=
  { id := 17, podmiot := 1, modalnosc := zakaz, czynnosc := 102,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9 : Norma :=
  { id := 18, podmiot := 1, modalnosc := zakaz, czynnosc := 48,
    warunki := [54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9la : Norma :=
  { id := 19, podmiot := 1, modalnosc := uprawnienie, czynnosc := 48,
    warunki := [86], bez := [], wyjatkiOd := [18],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 9 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze (czynnosc 48) -/
def n_cit_16_1p9lb : Norma :=
  { id := 20, podmiot := 1, modalnosc := uprawnienie, czynnosc := 48,
    warunki := [57, 114], bez := [], wyjatkiOd := [18],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_pozyczek_i_kredytow (czynnosc 105) -/
def n_cit_16_1p10la : Norma :=
  { id := 21, podmiot := 1, modalnosc := zakaz, czynnosc := 105,
    warunki := [151], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_pozyczek_i_kredytow (czynnosc 105) -/
def n_cit_16_1p10la__2 : Norma :=
  { id := 22, podmiot := 1, modalnosc := uprawnienie, czynnosc := 105,
    warunki := [101], bez := [], wyjatkiOd := [21],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_innych_zobowiazan (czynnosc 104) -/
def n_cit_16_1p10lb : Norma :=
  { id := 23, podmiot := 1, modalnosc := zakaz, czynnosc := 104,
    warunki := [152], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_umorzenie_kapitalow_zwiazanych_ze_zrodlem_przychodow (czynnosc 107) -/
def n_cit_16_1p10lc : Norma :=
  { id := 24, podmiot := 1, modalnosc := zakaz, czynnosc := 107,
    warunki := [154], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 10 lit. e: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_z_tytulu_przekazania_srodkow_funduszowi_wierzytelnosci (czynnosc 116) -/
def n_cit_16_1p10le : Norma :=
  { id := 25, podmiot := 1, modalnosc := zakaz, czynnosc := 116,
    warunki := [91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 11: zaliczenie_do_kosztow_uzyskania_przychodow_naliczonych_a_niezaplaconych_lub_umorzonych_odsetek (czynnosc 39) -/
def n_cit_16_1p11 : Norma :=
  { id := 26, podmiot := 1, modalnosc := zakaz, czynnosc := 39,
    warunki := [60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 12: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_prowizji_i_roznic_kursowych_w_okresie_inwestycji (czynnosc 56) -/
def n_cit_16_1p12 : Norma :=
  { id := 27, podmiot := 1, modalnosc := zakaz, czynnosc := 56,
    warunki := [67, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_wlasnego_kapitalu (czynnosc 55) -/
def n_cit_16_1p13 : Norma :=
  { id := 28, podmiot := 1, modalnosc := zakaz, czynnosc := 55,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13a: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_doplat_i_dywidend (czynnosc 52) -/
def n_cit_16_1p13a : Norma :=
  { id := 29, podmiot := 1, modalnosc := zakaz, czynnosc := 52,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13b: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_udzialu_kapitalowego_wspolnikow (czynnosc 54) -/
def n_cit_16_1p13b : Norma :=
  { id := 30, podmiot := 1, modalnosc := zakaz, czynnosc := 54,
    warunki := [63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13c: zaliczenie_do_kosztow_uzyskania_przychodow_wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej (czynnosc 88) -/
def n_cit_16_1p13c : Norma :=
  { id := 31, podmiot := 1, modalnosc := zakaz, czynnosc := 88,
    warunki := [84, 131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13c: zaliczenie_do_kosztow_uzyskania_przychodow_wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej (czynnosc 88) -/
def n_cit_16_1p13c__2 : Norma :=
  { id := 32, podmiot := 1, modalnosc := uprawnienie, czynnosc := 88,
    warunki := [162], bez := [], wyjatkiOd := [31],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13d: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_od_pozyczki_partycypacyjnej (czynnosc 53) -/
def n_cit_16_1p13d : Norma :=
  { id := 33, podmiot := 1, modalnosc := zakaz, czynnosc := 53,
    warunki := [62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13e: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_finansowania_dluznego_na_nabycie_udzialow_spolki (czynnosc 31) -/
def n_cit_16_1p13e : Norma :=
  { id := 34, podmiot := 1, modalnosc := zakaz, czynnosc := 31,
    warunki := [37, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 13f: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_finansowania_dluznego_od_podmiotu_powiazanego_na_transakcje_kapitalowe (czynnosc 32) -/
def n_cit_16_1p13f : Norma :=
  { id := 35, podmiot := 1, modalnosc := zakaz, czynnosc := 32,
    warunki := [23, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 14: zaliczenie_do_kosztow_uzyskania_przychodow_darowizn_i_ofiar (czynnosc 14) -/
def n_cit_16_1p14 : Norma :=
  { id := 36, podmiot := 1, modalnosc := zakaz, czynnosc := 14,
    warunki := [8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 14: zaliczenie_do_kosztow_uzyskania_przychodow_darowizn_i_ofiar (czynnosc 14) -/
def n_cit_16_1p14__2 : Norma :=
  { id := 37, podmiot := 1, modalnosc := uprawnienie, czynnosc := 14,
    warunki := [142], bez := [], wyjatkiOd := [36],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_dochodowego_i_wplat_z_zysku (czynnosc 62) -/
def n_cit_16_1p15 : Norma :=
  { id := 38, podmiot := 1, modalnosc := zakaz, czynnosc := 62,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15a: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_wyplacanych_z_podzialu_zysku_netto (czynnosc 36) -/
def n_cit_16_1p15a : Norma :=
  { id := 39, podmiot := 1, modalnosc := zakaz, czynnosc := 36,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 15b: zaliczenie_do_kosztow_uzyskania_przychodow_podatkow_wyrownawczych (czynnosc 61) -/
def n_cit_16_1p15b : Norma :=
  { id := 40, podmiot := 1, modalnosc := zakaz, czynnosc := 61,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 16: zaliczenie_do_kosztow_uzyskania_przychodow_jednorazowych_odszkodowan_za_wypadki_przy_pracy (czynnosc 26) -/
def n_cit_16_1p16 : Norma :=
  { id := 41, podmiot := 1, modalnosc := zakaz, czynnosc := 26,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 17: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_egzekucyjnych (czynnosc 30) -/
def n_cit_16_1p17 : Norma :=
  { id := 42, podmiot := 1, modalnosc := zakaz, czynnosc := 30,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 18: zaliczenie_do_kosztow_uzyskania_przychodow_grzywien_i_kar_pienieznych_orzeczonych (czynnosc 25) -/
def n_cit_16_1p18 : Norma :=
  { id := 43, podmiot := 1, modalnosc := zakaz, czynnosc := 25,
    warunki := [25], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_kar_za_naruszenie_przepisow_o_ochronie_srodowiska (czynnosc 28) -/
def n_cit_16_1p19la : Norma :=
  { id := 44, podmiot := 1, modalnosc := zakaz, czynnosc := 28,
    warunki := [30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_kar_za_niewykonanie_nakazow_bhp (czynnosc 29) -/
def n_cit_16_1p19lb : Norma :=
  { id := 45, podmiot := 1, modalnosc := zakaz, czynnosc := 29,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach (czynnosc 16) -/
def n_cit_16_1p19a : Norma :=
  { id := 46, podmiot := 1, modalnosc := zakaz, czynnosc := 16,
    warunki := [11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach (czynnosc 16) -/
def n_cit_16_1p19a__2 : Norma :=
  { id := 47, podmiot := 1, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [69], bez := [], wyjatkiOd := [46],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19b: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow (czynnosc 21) -/
def n_cit_16_1p19b : Norma :=
  { id := 48, podmiot := 1, modalnosc := zakaz, czynnosc := 21,
    warunki := [16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19b: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow (czynnosc 21) -/
def n_cit_16_1p19b__2 : Norma :=
  { id := 49, podmiot := 1, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [74], bez := [], wyjatkiOd := [48],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19c: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie (czynnosc 18) -/
def n_cit_16_1p19c : Norma :=
  { id := 50, podmiot := 1, modalnosc := zakaz, czynnosc := 18,
    warunki := [14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19c: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie (czynnosc 18) -/
def n_cit_16_1p19c__2 : Norma :=
  { id := 51, podmiot := 1, modalnosc := uprawnienie, czynnosc := 18,
    warunki := [68], bez := [], wyjatkiOd := [50],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19d: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach (czynnosc 15) -/
def n_cit_16_1p19d : Norma :=
  { id := 52, podmiot := 1, modalnosc := zakaz, czynnosc := 15,
    warunki := [13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19d: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach (czynnosc 15) -/
def n_cit_16_1p19d__2 : Norma :=
  { id := 53, podmiot := 1, modalnosc := uprawnienie, czynnosc := 15,
    warunki := [160], bez := [], wyjatkiOd := [52],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19e: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach (czynnosc 17) -/
def n_cit_16_1p19e : Norma :=
  { id := 54, podmiot := 1, modalnosc := zakaz, czynnosc := 17,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19e: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach (czynnosc 17) -/
def n_cit_16_1p19e__2 : Norma :=
  { id := 55, podmiot := 1, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [70], bez := [], wyjatkiOd := [54],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19f: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_z_ustawy_o_zdrowiu_publicznym (czynnosc 20) -/
def n_cit_16_1p19f : Norma :=
  { id := 56, podmiot := 1, modalnosc := zakaz, czynnosc := 20,
    warunki := [9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 19g: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_z_ustawy_o_wychowaniu_w_trzezwosci (czynnosc 19) -/
def n_cit_16_1p19g : Norma :=
  { id := 57, podmiot := 1, modalnosc := zakaz, czynnosc := 19,
    warunki := [10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 20: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_przedawnione (czynnosc 90) -/
def n_cit_16_1p20 : Norma :=
  { id := 58, podmiot := 1, modalnosc := zakaz, czynnosc := 90,
    warunki := [134], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 21: zaliczenie_do_kosztow_uzyskania_przychodow_odsetek_za_zwloke_od_naleznosci_budzetowych (czynnosc 57) -/
def n_cit_16_1p21 : Norma :=
  { id := 59, podmiot := 1, modalnosc := zakaz, czynnosc := 57,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 22: zaliczenie_do_kosztow_uzyskania_przychodow_kar_umownych_i_odszkodowan_za_wady_i_zwloke (czynnosc 27) -/
def n_cit_16_1p22 : Norma :=
  { id := 60, podmiot := 1, modalnosc := zakaz, czynnosc := 27,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 23: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_wykup_obligacji (czynnosc 108) -/
def n_cit_16_1p23 : Norma :=
  { id := 61, podmiot := 1, modalnosc := zakaz, czynnosc := 108,
    warunki := [155], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 25: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_niescigalne (czynnosc 89) -/
def n_cit_16_1p25 : Norma :=
  { id := 62, podmiot := 1, modalnosc := zakaz, czynnosc := 89,
    warunki := [133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 25 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_niescigalne (czynnosc 89) -/
def n_cit_16_1p25la : Norma :=
  { id := 63, podmiot := 1, modalnosc := uprawnienie, czynnosc := 89,
    warunki := [135, 46], bez := [], wyjatkiOd := [62],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26: zaliczenie_do_kosztow_uzyskania_przychodow_rezerw_na_wierzytelnosci_o_uprawdopodobnionej_niescigalnosci (czynnosc 68) -/
def n_cit_16_1p26 : Norma :=
  { id := 64, podmiot := 1, modalnosc := zakaz, czynnosc := 68,
    warunki := [95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_aktualizujacych_wartosc_naleznosci (czynnosc 43) -/
def n_cit_16_1p26a : Norma :=
  { id := 65, podmiot := 1, modalnosc := zakaz, czynnosc := 43,
    warunki := [49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 26a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_aktualizujacych_wartosc_naleznosci (czynnosc 43) -/
def n_cit_16_1p26a__2 : Norma :=
  { id := 66, podmiot := 1, modalnosc := uprawnienie, czynnosc := 43,
    warunki := [58, 47], bez := [], wyjatkiOd := [65],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 27: zaliczenie_do_kosztow_uzyskania_przychodow_pozostalych_rezerw_i_odpisow (czynnosc 67) -/
def n_cit_16_1p27 : Norma :=
  { id := 67, podmiot := 1, modalnosc := zakaz, czynnosc := 67,
    warunki := [94], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 28: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_reprezentacji (czynnosc 33) -/
def n_cit_16_1p28 : Norma :=
  { id := 68, podmiot := 1, modalnosc := zakaz, czynnosc := 33,
    warunki := [35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 29: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_na_fundusz_rekultywacji_ponad_plan (czynnosc 50) -/
def n_cit_16_1p29 : Norma :=
  { id := 69, podmiot := 1, modalnosc := zakaz, czynnosc := 50,
    warunki := [55, 164], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 30 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_za_uzywanie_samochodow_pracownikow_ponad_stawke_w_jazdach_zamiejscowych (czynnosc 118) -/
def n_cit_16_1p30la : Norma :=
  { id := 70, podmiot := 1, modalnosc := zakaz, czynnosc := 118,
    warunki := [150, 27, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 30 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_za_uzywanie_samochodow_pracownikow_ponad_ryczalt_w_jazdach_lokalnych (czynnosc 117) -/
def n_cit_16_1p30lb : Norma :=
  { id := 71, podmiot := 1, modalnosc := zakaz, czynnosc := 117,
    warunki := [150, 26, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 33: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowych_oplat_rocznych_za_niezabudowanie_gruntow (czynnosc 23) -/
def n_cit_16_1p33 : Norma :=
  { id := 72, podmiot := 1, modalnosc := zakaz, czynnosc := 23,
    warunki := [15], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 36: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_na_pfron (czynnosc 93) -/
def n_cit_16_1p36 : Norma :=
  { id := 73, podmiot := 1, modalnosc := zakaz, czynnosc := 93,
    warunki := [141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37 : Norma :=
  { id := 74, podmiot := 1, modalnosc := zakaz, czynnosc := 71,
    warunki := [103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37la : Norma :=
  { id := 75, podmiot := 1, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [107], bez := [], wyjatkiOd := [74],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 37 lit. c: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych (czynnosc 71) -/
def n_cit_16_1p37lc : Norma :=
  { id := 76, podmiot := 1, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [104, 43], bez := [], wyjatkiOd := [74],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_jednostronne_swiadczenia_na_rzecz_wspolnikow_lub_czlonkow_spoldzielni (czynnosc 95) -/
def n_cit_16_1p38 : Norma :=
  { id := 77, podmiot := 1, modalnosc := zakaz, czynnosc := 95,
    warunki := [29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow (czynnosc 101) -/
def n_cit_16_1p38a : Norma :=
  { id := 78, podmiot := 1, modalnosc := zakaz, czynnosc := 101,
    warunki := [149], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 38a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow (czynnosc 101) -/
def n_cit_16_1p38a__2 : Norma :=
  { id := 79, podmiot := 1, modalnosc := uprawnienie, czynnosc := 101,
    warunki := [163], bez := [], wyjatkiOd := [78],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39: zaliczenie_do_kosztow_uzyskania_przychodow_strat_ze_zbycia_wierzytelnosci (czynnosc 83) -/
def n_cit_16_1p39 : Norma :=
  { id := 80, podmiot := 1, modalnosc := zakaz, czynnosc := 83,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39: zaliczenie_do_kosztow_uzyskania_przychodow_strat_ze_zbycia_wierzytelnosci (czynnosc 83) -/
def n_cit_16_1p39__2 : Norma :=
  { id := 81, podmiot := 1, modalnosc := uprawnienie, czynnosc := 83,
    warunki := [117, 136], bez := [], wyjatkiOd := [80],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39a: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_nabytych_wierzytelnosci_ponad_przychody (czynnosc 79) -/
def n_cit_16_1p39a : Norma :=
  { id := 82, podmiot := 1, modalnosc := zakaz, czynnosc := 79,
    warunki := [115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 39b: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_ponowne_nabycie_wierzytelnosci (czynnosc 100) -/
def n_cit_16_1p39b : Norma :=
  { id := 83, podmiot := 1, modalnosc := zakaz, czynnosc := 100,
    warunki := [137, 157], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 40: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu (czynnosc 73) -/
def n_cit_16_1p40 : Norma :=
  { id := 84, podmiot := 1, modalnosc := zakaz, czynnosc := 73,
    warunki := [106, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 40a: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_do_ppk_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu (czynnosc 91) -/
def n_cit_16_1p40a : Norma :=
  { id := 85, podmiot := 1, modalnosc := zakaz, czynnosc := 91,
    warunki := [139, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 43: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_kredytow_i_pozyczek_bankowych (czynnosc 86) -/
def n_cit_16_1p43 : Norma :=
  { id := 86, podmiot := 1, modalnosc := zakaz, czynnosc := 86,
    warunki := [125], bez := [166], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 44: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_wierzytelnosci (czynnosc 87) -/
def n_cit_16_1p44 : Norma :=
  { id := 87, podmiot := 1, modalnosc := zakaz, czynnosc := 87,
    warunki := [124], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 44: zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_wierzytelnosci (czynnosc 87) -/
def n_cit_16_1p44__2 : Norma :=
  { id := 88, podmiot := 1, modalnosc := uprawnienie, czynnosc := 87,
    warunki := [136], bez := [], wyjatkiOd := [87],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 45: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_pracodawcy_na_dzialalnosc_socjalna (czynnosc 110) -/
def n_cit_16_1p45 : Norma :=
  { id := 89, podmiot := 1, modalnosc := zakaz, czynnosc := 110,
    warunki := [156], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 45: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_pracodawcy_na_dzialalnosc_socjalna (czynnosc 110) -/
def n_cit_16_1p45__2 : Norma :=
  { id := 90, podmiot := 1, modalnosc := uprawnienie, czynnosc := 110,
    warunki := [120], bez := [], wyjatkiOd := [89],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46 : Norma :=
  { id := 91, podmiot := 1, modalnosc := zakaz, czynnosc := 64,
    warunki := [79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46 lit. a: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46la : Norma :=
  { id := 92, podmiot := 1, modalnosc := uprawnienie, czynnosc := 64,
    warunki := [77, 85], bez := [], wyjatkiOd := [91],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 46 lit. b: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug (czynnosc 64) -/
def n_cit_16_1p46lb : Norma :=
  { id := 93, podmiot := 1, modalnosc := uprawnienie, czynnosc := 64,
    warunki := [76], bez := [], wyjatkiOd := [91],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 47: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_ubytkow_wyrobow_akcyzowych (czynnosc 80) -/
def n_cit_16_1p47 : Norma :=
  { id := 94, podmiot := 1, modalnosc := zakaz, czynnosc := 80,
    warunki := [123], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_od_czesci_wartosci_odliczonej_od_podstawy (czynnosc 44) -/
def n_cit_16_1p48 : Norma :=
  { id := 95, podmiot := 1, modalnosc := zakaz, czynnosc := 44,
    warunki := [50, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48a: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_i_odpisow_sfinansowanych_z_funduszu_art_15_ust_1hb (czynnosc 94) -/
def n_cit_16_1p48a : Norma :=
  { id := 96, podmiot := 1, modalnosc := zakaz, czynnosc := 94,
    warunki := [144], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48b: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_na_fundusz_art_15_ust_1hb_wydatkowanych_na_koszty_rachunku (czynnosc 49) -/
def n_cit_16_1p48b : Norma :=
  { id := 97, podmiot := 1, modalnosc := zakaz, czynnosc := 49,
    warunki := [56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 48c: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_z_okresu_ryczaltu_od_dochodow_spolek (czynnosc 35) -/
def n_cit_16_1p48c : Norma :=
  { id := 98, podmiot := 1, modalnosc := zakaz, czynnosc := 35,
    warunki := [34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_ubezpieczenie_samochodu_osobowego_ponad_limit (czynnosc 72) -/
def n_cit_16_1p49 : Norma :=
  { id := 99, podmiot := 1, modalnosc := zakaz, czynnosc := 72,
    warunki := [105, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49a: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_uzywanie_samochodu_osobowego_ponad_limit (czynnosc 60) -/
def n_cit_16_1p49a : Norma :=
  { id := 100, podmiot := 1, modalnosc := zakaz, czynnosc := 60,
    warunki := [72, 3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 49a: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_uzywanie_samochodu_osobowego_ponad_limit (czynnosc 60) -/
def n_cit_16_1p49a__2 : Norma :=
  { id := 101, podmiot := 1, modalnosc := uprawnienie, czynnosc := 60,
    warunki := [105], bez := [], wyjatkiOd := [100],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 50: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_utraty_lub_likwidacji_samochodow_nieubezpieczonych (czynnosc 81) -/
def n_cit_16_1p50 : Norma :=
  { id := 102, podmiot := 1, modalnosc := zakaz, czynnosc := 81,
    warunki := [127], bez := [122], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 51: zaliczenie_do_kosztow_uzyskania_przychodow_25_procent_wydatkow_na_uzywanie_samochodu_osobowego (czynnosc 13) -/
def n_cit_16_1p51 : Norma :=
  { id := 103, podmiot := 1, modalnosc := zakaz, czynnosc := 13,
    warunki := [100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 52: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_skladniki_majatku_niewykorzystywane_dla_dzialalnosci (czynnosc 103) -/
def n_cit_16_1p52 : Norma :=
  { id := 104, podmiot := 1, modalnosc := zakaz, czynnosc := 103,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 53: zaliczenie_do_kosztow_uzyskania_przychodow_doplat_i_ich_zwrotu (czynnosc 24) -/
def n_cit_16_1p53 : Norma :=
  { id := 105, podmiot := 1, modalnosc := zakaz, czynnosc := 24,
    warunki := [18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 54: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_sankcyjnych (czynnosc 58) -/
def n_cit_16_1p54 : Norma :=
  { id := 106, podmiot := 1, modalnosc := zakaz, czynnosc := 58,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 54a: zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_zus (czynnosc 22) -/
def n_cit_16_1p54a : Norma :=
  { id := 107, podmiot := 1, modalnosc := zakaz, czynnosc := 22,
    warunki := [17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 55: zaliczenie_do_kosztow_uzyskania_przychodow_kosztow_utrzymania_obiektow_socjalnych_pokrytych_z_zfss (czynnosc 34) -/
def n_cit_16_1p55 : Norma :=
  { id := 108, podmiot := 1, modalnosc := zakaz, czynnosc := 34,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 56: zaliczenie_do_kosztow_uzyskania_przychodow_strat_z_utraty_przedplat_przy_niewykonaniu_umowy (czynnosc 82) -/
def n_cit_16_1p56 : Norma :=
  { id := 109, podmiot := 1, modalnosc := zakaz, czynnosc := 82,
    warunki := [128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57: zaliczenie_do_kosztow_uzyskania_przychodow_niewyplaconych_swiadczen_i_naleznosci_ze_stosunku_pracy (czynnosc 42) -/
def n_cit_16_1p57 : Norma :=
  { id := 110, podmiot := 1, modalnosc := zakaz, czynnosc := 42,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57a: zaliczenie_do_kosztow_uzyskania_przychodow_nieoplaconych_skladek_zus_czesci_platnika (czynnosc 41) -/
def n_cit_16_1p57a : Norma :=
  { id := 111, podmiot := 1, modalnosc := zakaz, czynnosc := 41,
    warunki := [109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57aa: zaliczenie_do_kosztow_uzyskania_przychodow_niedokonanych_wplat_do_ppk (czynnosc 40) -/
def n_cit_16_1p57aa : Norma :=
  { id := 112, podmiot := 1, modalnosc := zakaz, czynnosc := 40,
    warunki := [138], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57b: zaliczenie_do_kosztow_uzyskania_przychodow_swiadczen_dla_cudzoziemca_bez_wymaganego_zezwolenia (czynnosc 84) -/
def n_cit_16_1p57b : Norma :=
  { id := 113, podmiot := 1, modalnosc := zakaz, czynnosc := 84,
    warunki := [118], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 57c: zaliczenie_do_kosztow_uzyskania_przychodow_swiadczen_z_tytulu_nielegalnego_zatrudnienia (czynnosc 85) -/
def n_cit_16_1p57c : Norma :=
  { id := 114, podmiot := 1, modalnosc := zakaz, czynnosc := 85,
    warunki := [121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 58: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_sfinansowanych_z_dochodow_zwolnionych (czynnosc 111) -/
def n_cit_16_1p58 : Norma :=
  { id := 115, podmiot := 1, modalnosc := zakaz, czynnosc := 111,
    warunki := [143], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 59: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_pracodawcy_na_ubezpieczenia_pracownikow (czynnosc 74) -/
def n_cit_16_1p59 : Norma :=
  { id := 116, podmiot := 1, modalnosc := zakaz, czynnosc := 74,
    warunki := [108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 63: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_skladnikow_nabytych_nieodplatnie_lub_oddanych_do_uzytkowania (czynnosc 47) -/
def n_cit_16_1p63 : Norma :=
  { id := 117, podmiot := 1, modalnosc := zakaz, czynnosc := 47,
    warunki := [53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 64: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_od_know_how_wniesionego_aportem (czynnosc 45) -/
def n_cit_16_1p64 : Norma :=
  { id := 118, podmiot := 1, modalnosc := zakaz, czynnosc := 45,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 64a: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_od_praw_uprzednio_zbytych_ponad_przychod_ze_zbycia (czynnosc 51) -/
def n_cit_16_1p64a : Norma :=
  { id := 119, podmiot := 1, modalnosc := zakaz, czynnosc := 51,
    warunki := [89, 4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 66: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_z_czynnosci_niemogacych_byc_przedmiotem_umowy (czynnosc 115) -/
def n_cit_16_1p66 : Norma :=
  { id := 120, podmiot := 1, modalnosc := zakaz, czynnosc := 115,
    warunki := [159], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 67: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_wydobycia_kopalin (czynnosc 65) -/
def n_cit_16_1p67 : Norma :=
  { id := 121, podmiot := 1, modalnosc := zakaz, czynnosc := 65,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 69: zaliczenie_do_kosztow_uzyskania_przychodow_rezerw_techniczno_ubezpieczeniowych_dla_wyplacalnosci (czynnosc 69) -/
def n_cit_16_1p69 : Norma :=
  { id := 122, podmiot := 1, modalnosc := zakaz, czynnosc := 69,
    warunki := [96], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 70: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_instytucji_finansowych (czynnosc 63) -/
def n_cit_16_1p70 : Norma :=
  { id := 123, podmiot := 1, modalnosc := zakaz, czynnosc := 63,
    warunki := [78], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 71: zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_fundusze_gwarancyjne_i_przymusowej_restrukturyzacji (czynnosc 70) -/
def n_cit_16_1p71 : Norma :=
  { id := 124, podmiot := 1, modalnosc := zakaz, czynnosc := 70,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 71a: zaliczenie_do_kosztow_uzyskania_przychodow_srodkow_na_fundusz_stabilizacyjny_skok (czynnosc 75) -/
def n_cit_16_1p71a : Norma :=
  { id := 125, podmiot := 1, modalnosc := zakaz, czynnosc := 75,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 72: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_wyplaconych_przez_fundusz_inwestycyjny (czynnosc 37) -/
def n_cit_16_1p72 : Norma :=
  { id := 126, podmiot := 1, modalnosc := zakaz, czynnosc := 37,
    warunki := [41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 73: zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_korzystanie_z_praw_uprzednio_zbytych_ponad_przychod (czynnosc 59) -/
def n_cit_16_1p73 : Norma :=
  { id := 127, podmiot := 1, modalnosc := zakaz, czynnosc := 59,
    warunki := [89, 5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 74: zaliczenie_do_kosztow_uzyskania_przychodow_podatku_z_art_24b (czynnosc 66) -/
def n_cit_16_1p74 : Norma :=
  { id := 128, podmiot := 1, modalnosc := zakaz, czynnosc := 66,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 75: zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_zamiane_waluty_wirtualnej (czynnosc 109) -/
def n_cit_16_1p75 : Norma :=
  { id := 129, podmiot := 1, modalnosc := zakaz, czynnosc := 109,
    warunki := [165], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 76: zaliczenie_do_kosztow_uzyskania_przychodow_wplat_na_fundusz_wsparcia_kredytobiorcow (czynnosc 92) -/
def n_cit_16_1p76 : Norma :=
  { id := 130, podmiot := 1, modalnosc := zakaz, czynnosc := 92,
    warunki := [140], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1 pkt 77: zaliczenie_do_kosztow_uzyskania_przychodow_kwot_z_art_8a_ust_7_ustawy_o_wsparciu_kredytobiorcow (czynnosc 38) -/
def n_cit_16_1p77 : Norma :=
  { id := 131, podmiot := 1, modalnosc := zakaz, czynnosc := 38,
    warunki := [42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 3c: wylaczenie_zakazu_pkt_26_26b_26c_dla_kredytow_udzielonych_z_naruszeniem_prawa (czynnosc 12) -/
def n_cit_16_3c : Norma :=
  { id := 132, podmiot := 0, modalnosc := definicja, czynnosc := 12,
    warunki := [38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5b: zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu (czynnosc 46) -/
def n_cit_16_5b : Norma :=
  { id := 133, podmiot := 1, modalnosc := uprawnienie, czynnosc := 46,
    warunki := [99], bez := [], wyjatkiOd := [4],
    szczegolnaWobec := [] }
/-- art. 16 § 5d: wartosc_samochodu_dla_umowy_krotszej_niz_6_miesiecy (czynnosc 10) -/
def n_cit_16_5d : Norma :=
  { id := 134, podmiot := 0, modalnosc := definicja, czynnosc := 10,
    warunki := [126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5f: uznanie_samochodu_za_uzywany_rowniez_prywatnie (czynnosc 9) -/
def n_cit_16_5f : Norma :=
  { id := 135, podmiot := 0, modalnosc := definicja, czynnosc := 9,
    warunki := [], bez := [22], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 5g: wylaczenie_domniemania_uzywania_prywatnego_samochodu (czynnosc 11) -/
def n_cit_16_5g : Norma :=
  { id := 136, podmiot := 0, modalnosc := definicja, czynnosc := 11,
    warunki := [83], bez := [], wyjatkiOd := [135],
    szczegolnaWobec := [] }
/-- art. 16 § 5: udokumentowanie_przebiegu_pojazdu_w_ewidencji (czynnosc 8) -/
def n_cit_16_5 : Norma :=
  { id := 137, podmiot := 1, modalnosc := obowiazek, czynnosc := 8,
    warunki := [90], bez := [97], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 1: amortyzacja_gruntow_i_prawa_wieczystego_uzytkowania (czynnosc 2) -/
def n_cit_16c_p1 : Norma :=
  { id := 138, podmiot := 1, modalnosc := zakaz, czynnosc := 2,
    warunki := [24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 2a: amortyzacja_budynkow_i_lokali_mieszkalnych (czynnosc 0) -/
def n_cit_16c_p2a : Norma :=
  { id := 139, podmiot := 1, modalnosc := zakaz, czynnosc := 0,
    warunki := [0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 3: amortyzacja_dziel_sztuki_i_eksponatow_muzealnych (czynnosc 1) -/
def n_cit_16c_p3 : Norma :=
  { id := 140, podmiot := 1, modalnosc := zakaz, czynnosc := 1,
    warunki := [19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 4: amortyzacja_wartosci_firmy_powstalej_inaczej_niz_z_nabycia (czynnosc 4) -/
def n_cit_16c_p4 : Norma :=
  { id := 141, podmiot := 1, modalnosc := zakaz, czynnosc := 4,
    warunki := [130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16c pkt 5: amortyzacja_skladnikow_nieuzywanych_przy_zawieszeniu_dzialalnosci (czynnosc 3) -/
def n_cit_16c_p5 : Norma :=
  { id := 142, podmiot := 1, modalnosc := zakaz, czynnosc := 3,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Ustawa o CIT, koszty uzyskania przychodow, art. 16 ust. 1 i wybrane ust. 3-5, art. 16c (kolejność jak w data/norms/cit_koszty_art16.json). -/
def normyKC : List Norma :=
  [n_cit_16_1p1la,
   n_cit_16_1p1la__2,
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
   n_cit_16_5b,
   n_cit_16_5d,
   n_cit_16_5f,
   n_cit_16_5g,
   n_cit_16_5,
   n_cit_16c_p1,
   n_cit_16c_p2a,
   n_cit_16c_p3,
   n_cit_16c_p4,
   n_cit_16c_p5]

/-- Świat dla kandydata 1 (pozorna_wyjatek): cit-16-1p1la vs cit-16-1p1la~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_gruntow). Prawdziwe fakty: oplata_za_wieczyste_uzytkowanie_gruntow, wydatek_na_nabycie_gruntow_lub_prawa_wieczystego_uzytkowania. -/
def swiat_1 : List Nat := [73, 145]
theorem konfliktSurowy_1 : konflikt n_cit_16_1p1la n_cit_16_1p1la__2 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_cit_16_1p1la n_cit_16_1p1la__2 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): cit-16-1p4 vs cit-16-5b (zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu). Prawdziwe fakty: odpis_amortyzacyjny_samochodu_osobowego, samochod_oddany_do_odplatnego_uzywania_w_ramach_przedmiotu_dzialalnosci_podatnika, wartosc_samochodu_przewyzsza_limit. -/
def swiat_2 : List Nat := [52, 99, 132]
theorem konfliktSurowy_2 : konflikt n_cit_16_1p4 n_cit_16_5b swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_cit_16_1p4 n_cit_16_5b swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): cit-16-1p8 vs cit-16-1p8~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych). Prawdziwe fakty: odplatne_zbycie_udzialow_akcji_papierow_wartosciowych_lub_tytulow_uczestnictwa, wydatek_na_objecie_lub_nabycie_udzialow_akcji_papierow_wartosciowych_lub_tytulow_uczestnictwa, wydatek_w_czesci_niezaliczonej_do_kosztow. -/
def swiat_3 : List Nat := [59, 148, 158]
theorem konfliktSurowy_3 : konflikt n_cit_16_1p8 n_cit_16_1p8__2 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_cit_16_1p8 n_cit_16_1p8__2 swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_wyjatek): cit-16-1p9 vs cit-16-1p9la (zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze). Prawdziwe fakty: odpis_lub_wplata_na_fundusz_tworzony_przez_podatnika, podstawowy_odpis_na_fundusz_z_obowiazku_lub_mozliwosci_wskazanej_w_ustawie. -/
def swiat_4 : List Nat := [54, 86]
theorem konfliktSurowy_4 : konflikt n_cit_16_1p9 n_cit_16_1p9la swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_cit_16_1p9 n_cit_16_1p9la swiat_4 = false := by decide

/-- Świat dla kandydata 5 (pozorna_wyjatek): cit-16-1p9 vs cit-16-1p9lb (zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_i_wplat_na_fundusze). Prawdziwe fakty: odpis_lub_wplata_na_fundusz_tworzony_przez_podatnika, odpis_na_zfss_obciazajacy_koszty_pracodawcy, srodki_wplacone_na_rachunek_funduszu. -/
def swiat_5 : List Nat := [54, 57, 114]
theorem konfliktSurowy_5 : konflikt n_cit_16_1p9 n_cit_16_1p9lb swiat_5 = true := by decide
theorem pozorny_5 : konfliktPelny normyKC n_cit_16_1p9 n_cit_16_1p9lb swiat_5 = false := by decide

/-- Świat dla kandydata 6 (pozorna_wyjatek): cit-16-1p10la vs cit-16-1p10la~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_splate_pozyczek_i_kredytow). Prawdziwe fakty: skapitalizowane_odsetki_od_pozyczki_lub_kredytu, wydatek_na_splate_pozyczki_lub_kredytu. -/
def swiat_6 : List Nat := [101, 151]
theorem konfliktSurowy_6 : konflikt n_cit_16_1p10la n_cit_16_1p10la__2 swiat_6 = true := by decide
theorem pozorny_6 : konfliktPelny normyKC n_cit_16_1p10la n_cit_16_1p10la__2 swiat_6 = false := by decide

/-- Świat dla kandydata 7 (pozorna_wyjatek): cit-16-1p13c vs cit-16-1p13c~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej). Prawdziwe fakty: podatnik_wspolnikiem_spolki_nieosobowej, wartosc_pracy_wlasnej_wspolnikow_osob_fizycznych_ich_malzonkow_i_dzieci, wynagrodzenie_malzonkow_i_malych_dzieci_wspolnikow_z_okreslonych_tytulow. -/
def swiat_7 : List Nat := [84, 131, 162]
theorem konfliktSurowy_7 : konflikt n_cit_16_1p13c n_cit_16_1p13c__2 swiat_7 = true := by decide
theorem pozorny_7 : konfliktPelny normyKC n_cit_16_1p13c n_cit_16_1p13c__2 swiat_7 = false := by decide

/-- Świat dla kandydata 8 (pozorna_wyjatek): cit-16-1p14 vs cit-16-1p14~2 (zaliczenie_do_kosztow_uzyskania_przychodow_darowizn_i_ofiar). Prawdziwe fakty: darowizna_lub_ofiara, wplata_na_rzecz_polskiej_organizacji_turystycznej. -/
def swiat_8 : List Nat := [8, 142]
theorem konfliktSurowy_8 : konflikt n_cit_16_1p14 n_cit_16_1p14__2 swiat_8 = true := by decide
theorem pozorny_8 : konfliktPelny normyKC n_cit_16_1p14 n_cit_16_1p14__2 swiat_8 = false := by decide

/-- Świat dla kandydata 9 (pozorna_wyjatek): cit-16-1p19a vs cit-16-1p19a~2 (zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach). Prawdziwe fakty: dodatkowa_oplata_produktowa_art_17_ust_2_ustawy_o_obowiazkach_przedsiebiorcow, oplata_produktowa_art_12_ust_2_ustawy_o_obowiazkach_przedsiebiorcow. -/
def swiat_9 : List Nat := [11, 69]
theorem konfliktSurowy_9 : konflikt n_cit_16_1p19a n_cit_16_1p19a__2 swiat_9 = true := by decide
theorem pozorny_9 : konfliktPelny normyKC n_cit_16_1p19a n_cit_16_1p19a__2 swiat_9 = false := by decide

/-- Świat dla kandydata 10 (pozorna_wyjatek): cit-16-1p19b vs cit-16-1p19b~2 (zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow). Prawdziwe fakty: dodatkowa_oplata_za_brak_sieci_zbierania_pojazdow, oplaty_z_art_14_ust_1_i_art_28a_ust_1_ustawy_o_recyklingu_pojazdow. -/
def swiat_10 : List Nat := [16, 74]
theorem konfliktSurowy_10 : konflikt n_cit_16_1p19b n_cit_16_1p19b__2 swiat_10 = true := by decide
theorem pozorny_10 : konfliktPelny normyKC n_cit_16_1p19b n_cit_16_1p19b__2 swiat_10 = false := by decide

/-- Świat dla kandydata 11 (pozorna_wyjatek): cit-16-1p19c vs cit-16-1p19c~2 (zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie). Prawdziwe fakty: dodatkowa_oplata_produktowa_art_77_ust_2_ustawy_o_zuzytym_sprzecie, oplata_art_72_ust_2_ustawy_o_zuzytym_sprzecie. -/
def swiat_11 : List Nat := [14, 68]
theorem konfliktSurowy_11 : konflikt n_cit_16_1p19c n_cit_16_1p19c__2 swiat_11 = true := by decide
theorem pozorny_11 : konfliktPelny normyKC n_cit_16_1p19c n_cit_16_1p19c__2 swiat_11 = false := by decide

/-- Świat dla kandydata 12 (pozorna_wyjatek): cit-16-1p19d vs cit-16-1p19d~2 (zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach). Prawdziwe fakty: dodatkowa_oplata_produktowa_art_42_ust_2_ustawy_o_bateriach, wydatki_art_37_ust_4_ustawy_o_bateriach_lub_oplaty_art_38_ust_2. -/
def swiat_12 : List Nat := [13, 160]
theorem konfliktSurowy_12 : konflikt n_cit_16_1p19d n_cit_16_1p19d__2 swiat_12 = true := by decide
theorem pozorny_12 : konfliktPelny normyKC n_cit_16_1p19d n_cit_16_1p19d__2 swiat_12 = false := by decide

/-- Świat dla kandydata 13 (pozorna_wyjatek): cit-16-1p19e vs cit-16-1p19e~2 (zaliczenie_do_kosztow_uzyskania_przychodow_dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach). Prawdziwe fakty: dodatkowa_oplata_produktowa_art_37_ust_2_ustawy_o_opakowaniach, oplata_produktowa_art_34_ust_2_ustawy_o_opakowaniach. -/
def swiat_13 : List Nat := [12, 70]
theorem konfliktSurowy_13 : konflikt n_cit_16_1p19e n_cit_16_1p19e__2 swiat_13 = true := by decide
theorem pozorny_13 : konfliktPelny normyKC n_cit_16_1p19e n_cit_16_1p19e__2 swiat_13 = false := by decide

/-- Świat dla kandydata 14 (pozorna_wyjatek): cit-16-1p25 vs cit-16-1p25la (zaliczenie_do_kosztow_uzyskania_przychodow_wierzytelnosci_odpisanych_jako_niescigalne). Prawdziwe fakty: niescigalnosc_udokumentowana_wg_ust_2, wierzytelnosc_odpisana_jako_niescigalna, wierzytelnosc_uprzednio_zarachowana_do_przychodow_naleznych. -/
def swiat_14 : List Nat := [46, 133, 135]
theorem konfliktSurowy_14 : konflikt n_cit_16_1p25 n_cit_16_1p25la swiat_14 = true := by decide
theorem pozorny_14 : konfliktPelny normyKC n_cit_16_1p25 n_cit_16_1p25la swiat_14 = false := by decide

/-- Świat dla kandydata 15 (pozorna_wyjatek): cit-16-1p26a vs cit-16-1p26a~2 (zaliczenie_do_kosztow_uzyskania_przychodow_odpisow_aktualizujacych_wartosc_naleznosci). Prawdziwe fakty: niescigalnosc_uprawdopodobniona_wg_ust_2a_pkt_1, odpis_aktualizujacy_wartosc_naleznosci, odpis_od_czesci_naleznosci_uprzednio_zaliczonej_do_przychodow_naleznych. -/
def swiat_15 : List Nat := [47, 49, 58]
theorem konfliktSurowy_15 : konflikt n_cit_16_1p26a n_cit_16_1p26a__2 swiat_15 = true := by decide
theorem pozorny_15 : konfliktPelny normyKC n_cit_16_1p26a n_cit_16_1p26a__2 swiat_15 = false := by decide

/-- Świat dla kandydata 16 (pozorna_wyjatek): cit-16-1p37 vs cit-16-1p37la (zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych). Prawdziwe fakty: skladka_na_rzecz_organizacji_o_nieobowiazkowej_przynaleznosci, skladka_organizacji_spoldzielczych_na_zwiazki_rewizyjne_i_krs. -/
def swiat_16 : List Nat := [103, 107]
theorem konfliktSurowy_16 : konflikt n_cit_16_1p37 n_cit_16_1p37la swiat_16 = true := by decide
theorem pozorny_16 : konfliktPelny normyKC n_cit_16_1p37 n_cit_16_1p37la swiat_16 = false := by decide

/-- Świat dla kandydata 17 (pozorna_wyjatek): cit-16-1p37 vs cit-16-1p37lc (zaliczenie_do_kosztow_uzyskania_przychodow_skladek_na_rzecz_organizacji_dobrowolnych). Prawdziwe fakty: lacznie_do_0_25_procent_wynagrodzen_z_poprzedniego_roku, skladka_na_rzecz_organizacji_o_nieobowiazkowej_przynaleznosci, skladka_na_rzecz_organizacji_przedsiebiorcow_i_pracodawcow. -/
def swiat_17 : List Nat := [43, 103, 104]
theorem konfliktSurowy_17 : konflikt n_cit_16_1p37 n_cit_16_1p37lc swiat_17 = true := by decide
theorem pozorny_17 : konfliktPelny normyKC n_cit_16_1p37 n_cit_16_1p37lc swiat_17 = false := by decide

/-- Świat dla kandydata 18 (pozorna_wyjatek): cit-16-1p38a vs cit-16-1p38a~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow). Prawdziwe fakty: wydatek_na_rzecz_czlonka_rady_nadzorczej_komisji_rewizyjnej_lub_organu_stanowiacego, wynagrodzenie_z_tytulu_pelnionej_funkcji. -/
def swiat_18 : List Nat := [149, 163]
theorem konfliktSurowy_18 : konflikt n_cit_16_1p38a n_cit_16_1p38a__2 swiat_18 = true := by decide
theorem pozorny_18 : konfliktPelny normyKC n_cit_16_1p38a n_cit_16_1p38a__2 swiat_18 = false := by decide

/-- Świat dla kandydata 19 (pozorna_wyjatek): cit-16-1p39 vs cit-16-1p39~2 (zaliczenie_do_kosztow_uzyskania_przychodow_strat_ze_zbycia_wierzytelnosci). Prawdziwe fakty: strata_z_odplatnego_zbycia_wierzytelnosci, wierzytelnosc_uprzednio_zarachowana_jako_przychod_nalezny. -/
def swiat_19 : List Nat := [117, 136]
theorem konfliktSurowy_19 : konflikt n_cit_16_1p39 n_cit_16_1p39__2 swiat_19 = true := by decide
theorem pozorny_19 : konfliktPelny normyKC n_cit_16_1p39 n_cit_16_1p39__2 swiat_19 = false := by decide

/-- Świat dla kandydata 20 (pozorna_wyjatek): cit-16-1p44 vs cit-16-1p44~2 (zaliczenie_do_kosztow_uzyskania_przychodow_umorzonych_wierzytelnosci). Prawdziwe fakty: umorzona_wierzytelnosc, wierzytelnosc_uprzednio_zarachowana_jako_przychod_nalezny. -/
def swiat_20 : List Nat := [124, 136]
theorem konfliktSurowy_20 : konflikt n_cit_16_1p44 n_cit_16_1p44__2 swiat_20 = true := by decide
theorem pozorny_20 : konfliktPelny normyKC n_cit_16_1p44 n_cit_16_1p44__2 swiat_20 = false := by decide

/-- Świat dla kandydata 21 (pozorna_wyjatek): cit-16-1p45 vs cit-16-1p45~2 (zaliczenie_do_kosztow_uzyskania_przychodow_wydatkow_pracodawcy_na_dzialalnosc_socjalna). Prawdziwe fakty: swiadczenie_urlopowe_wyplacone_zgodnie_z_przepisami_o_zfss, wydatek_pracodawcy_na_dzialalnosc_socjalna_zfss. -/
def swiat_21 : List Nat := [120, 156]
theorem konfliktSurowy_21 : konflikt n_cit_16_1p45 n_cit_16_1p45__2 swiat_21 = true := by decide
theorem pozorny_21 : konfliktPelny normyKC n_cit_16_1p45 n_cit_16_1p45__2 swiat_21 = false := by decide

/-- Świat dla kandydata 22 (pozorna_wyjatek): cit-16-1p46 vs cit-16-1p46la (zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug). Prawdziwe fakty: podatek_naliczony, podatek_od_towarow_i_uslug, podatnik_zwolniony_z_vat_lub_towary_uslugi_na_cele_zwolnione. -/
def swiat_22 : List Nat := [77, 79, 85]
theorem konfliktSurowy_22 : konflikt n_cit_16_1p46 n_cit_16_1p46la swiat_22 = true := by decide
theorem pozorny_22 : konfliktPelny normyKC n_cit_16_1p46 n_cit_16_1p46la swiat_22 = false := by decide

/-- Świat dla kandydata 23 (pozorna_wyjatek): cit-16-1p46 vs cit-16-1p46lb (zaliczenie_do_kosztow_uzyskania_przychodow_podatku_od_towarow_i_uslug). Prawdziwe fakty: podatek_nalezny_z_importu_uslug_wnt_reprezentacji_reklamy_lub_nieodplatnych_przekazan, podatek_od_towarow_i_uslug. -/
def swiat_23 : List Nat := [76, 79]
theorem konfliktSurowy_23 : konflikt n_cit_16_1p46 n_cit_16_1p46lb swiat_23 = true := by decide
theorem pozorny_23 : konfliktPelny normyKC n_cit_16_1p46 n_cit_16_1p46lb swiat_23 = false := by decide

/-- Świat dla kandydata 24 (pozorna_wyjatek): cit-16-1p49a vs cit-16-1p49a~2 (zaliczenie_do_kosztow_uzyskania_przychodow_oplat_za_uzywanie_samochodu_osobowego_ponad_limit). Prawdziwe fakty: czesc_przekracza_proporcje_limitu_do_wartosci_samochodu, oplata_z_umowy_leasingu_najmu_lub_dzierzawy_samochodu_osobowego, skladka_na_ubezpieczenie_samochodu_osobowego. -/
def swiat_24 : List Nat := [3, 72, 105]
theorem konfliktSurowy_24 : konflikt n_cit_16_1p49a n_cit_16_1p49a__2 swiat_24 = true := by decide
theorem pozorny_24 : konfliktPelny normyKC n_cit_16_1p49a n_cit_16_1p49a__2 swiat_24 = false := by decide

end PlLaw.CIT
