import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kk_zasady_kary.json. Nie edytować ręcznie.

Podmioty: 0=inny:nieletni, 1=inny:ogol_adresatow, 2=inny:skazany, 3=sprawca, 4=sąd
-/

namespace PlLaw.KK

open Modalnosc

/-- art. 1 § 1: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_1_1 : Norma :=
  { id := 0, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [12, 186], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 1 § 2: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_1_2 : Norma :=
  { id := 1, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 1 § 3: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_1_3 : Norma :=
  { id := 2, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12], bez := [42], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_2_0 : Norma :=
  { id := 3, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [96, 79], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 3: stosowanie_kar_z_poszanowaniem_godnosci (czynnosc 63) -/
def n_kk_3_0 : Norma :=
  { id := 4, podmiot := 4, modalnosc := obowiazek, czynnosc := 63,
    warunki := [136], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 4 § 1: stosowanie_ustawy (czynnosc 67) -/
def n_kk_4_1 : Norma :=
  { id := 5, podmiot := 4, modalnosc := obowiazek, czynnosc := 67,
    warunki := [200], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 4 § 1: stosowanie_ustawy (czynnosc 67) -/
def n_kk_4_1b : Norma :=
  { id := 6, podmiot := 4, modalnosc := obowiazek, czynnosc := 67,
    warunki := [200, 158], bez := [], wyjatkiOd := [5],
    szczegolnaWobec := [] }
/-- art. 4 § 2: obnizenie_kary_do_maksimum_nowej_ustawy (czynnosc 11) -/
def n_kk_4_2 : Norma :=
  { id := 7, podmiot := 4, modalnosc := obowiazek, czynnosc := 11,
    warunki := [201, 34], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 4 § 3: zamiana_kary_pozbawienia_wolnosci_na_lagodniejsza (czynnosc 91) -/
def n_kk_4_3 : Norma :=
  { id := 8, podmiot := 4, modalnosc := obowiazek, czynnosc := 91,
    warunki := [201, 7, 35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 4 § 4: zatarcie_skazania_z_mocy_prawa (czynnosc 93) -/
def n_kk_4_4 : Norma :=
  { id := 9, podmiot := 2, modalnosc := definicja, czynnosc := 93,
    warunki := [201, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 5: stosowanie_polskiej_ustawy_karnej (czynnosc 66) -/
def n_kk_5_0 : Norma :=
  { id := 10, podmiot := 4, modalnosc := obowiazek, czynnosc := 66,
    warunki := [12, 5], bez := [149], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 8: popelnienie_zbrodni_nieumyslnie (czynnosc 50) -/
def n_kk_8_0 : Norma :=
  { id := 11, podmiot := 3, modalnosc := zakaz, czynnosc := 50,
    warunki := [197], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 8: popelnienie_wystepku_nieumyslnie (czynnosc 49) -/
def n_kk_8_0b : Norma :=
  { id := 12, podmiot := 3, modalnosc := uprawnienie, czynnosc := 49,
    warunki := [178, 160], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 9 § 3: ponoszenie_surowszej_odpowiedzialnosci_za_nastepstwo (czynnosc 47) -/
def n_kk_9_3 : Norma :=
  { id := 13, podmiot := 3, modalnosc := definicja, czynnosc := 47,
    warunki := [12, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 10 § 1: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_10_1 : Norma :=
  { id := 14, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [12, 144], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 10 § 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_10_2 : Norma :=
  { id := 15, podmiot := 0, modalnosc := uprawnienie, czynnosc := 46,
    warunki := [12, 143, 11, 62], bez := [146], wyjatkiOd := [],
    szczegolnaWobec := [14] }
/-- art. 10 § 2a: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_10_2a : Norma :=
  { id := 16, podmiot := 0, modalnosc := uprawnienie, czynnosc := 46,
    warunki := [12, 142, 10, 62, 164], bez := [145], wyjatkiOd := [],
    szczegolnaWobec := [14] }
/-- art. 10 § 3: wymierzenie_kary_ponad_dwie_trzecie_zagrozenia (czynnosc 84) -/
def n_kk_10_3 : Norma :=
  { id := 17, podmiot := 4, modalnosc := zakaz, czynnosc := 84,
    warunki := [48, 95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 10 § 3: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_10_3b : Norma :=
  { id := 18, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 10 § 4: zastosowanie_srodkow_dla_nieletnich_zamiast_kary (czynnosc 92) -/
def n_kk_10_4 : Norma :=
  { id := 19, podmiot := 4, modalnosc := obowiazek, czynnosc := 92,
    warunki := [179, 63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 11 § 1: kwalifikacja_czynu_jako_jednego_przestepstwa (czynnosc 4) -/
def n_kk_11_1 : Norma :=
  { id := 20, podmiot := 1, modalnosc := definicja, czynnosc := 4,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 11 § 2: skazanie_za_jedno_przestepstwo (czynnosc 61) -/
def n_kk_11_2 : Norma :=
  { id := 21, podmiot := 4, modalnosc := obowiazek, czynnosc := 61,
    warunki := [12, 9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 11 § 3: wymierzenie_kary_z_przepisu_najsurowszego (czynnosc 86) -/
def n_kk_11_3 : Norma :=
  { id := 22, podmiot := 4, modalnosc := obowiazek, czynnosc := 86,
    warunki := [12, 9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 12 § 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_12_2 : Norma :=
  { id := 23, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [24, 38, 139, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 13 § 1: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_13_1 : Norma :=
  { id := 24, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [195, 182], bez := [22], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 14 § 1: wymierzenie_kary_za_usilowanie_w_granicach_zagrozenia (czynnosc 88) -/
def n_kk_14_1 : Norma :=
  { id := 25, podmiot := 4, modalnosc := obowiazek, czynnosc := 88,
    warunki := [151], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 14 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_14_2 : Norma :=
  { id := 26, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [152], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 15 § 1: karalnosc_usilowania (czynnosc 3) -/
def n_kk_15_1 : Norma :=
  { id := 27, podmiot := 3, modalnosc := definicja, czynnosc := 3,
    warunki := [151, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 15 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_15_2 : Norma :=
  { id := 28, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [151, 18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 2: karalnosc_przygotowania (czynnosc 2) -/
def n_kk_16_2 : Norma :=
  { id := 29, podmiot := 3, modalnosc := definicja, czynnosc := 2,
    warunki := [105, 159], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 17 § 1: karalnosc_przygotowania (czynnosc 2) -/
def n_kk_17_1 : Norma :=
  { id := 30, podmiot := 3, modalnosc := definicja, czynnosc := 2,
    warunki := [105, 20], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 17 § 2: karalnosc_przygotowania (czynnosc 2) -/
def n_kk_17_2 : Norma :=
  { id := 31, podmiot := 3, modalnosc := definicja, czynnosc := 2,
    warunki := [105, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 18 § 2: odpowiedzialnosc_za_podzeganie (czynnosc 12) -/
def n_kk_18_2 : Norma :=
  { id := 32, podmiot := 3, modalnosc := definicja, czynnosc := 12,
    warunki := [4, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 18 § 3: odpowiedzialnosc_za_pomocnictwo (czynnosc 13) -/
def n_kk_18_3 : Norma :=
  { id := 33, podmiot := 3, modalnosc := definicja, czynnosc := 13,
    warunki := [193, 147], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 1: wymierzenie_kary_za_podzeganie_lub_pomocnictwo_w_granicach_sprawstwa (czynnosc 87) -/
def n_kk_19_1 : Norma :=
  { id := 34, podmiot := 4, modalnosc := obowiazek, czynnosc := 87,
    warunki := [68], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 19 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_19_2 : Norma :=
  { id := 35, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 20: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_20_0 : Norma :=
  { id := 36, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [170], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 1: uwzglednienie_okolicznosci_osobistych_tylko_co_do_osoby_ktorej_dotycza (czynnosc 74) -/
def n_kk_21_1 : Norma :=
  { id := 37, podmiot := 4, modalnosc := obowiazek, czynnosc := 74,
    warunki := [61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 21 § 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_21_2 : Norma :=
  { id := 38, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [170, 60, 169], bez := [], wyjatkiOd := [37],
    szczegolnaWobec := [] }
/-- art. 21 § 3: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_21_3 : Norma :=
  { id := 39, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [168], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 22 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_22_2 : Norma :=
  { id := 40, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [68, 14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 1: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_23_1 : Norma :=
  { id := 41, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [170, 21], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 23 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_23_2 : Norma :=
  { id := 42, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [170, 17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24: odpowiedzialnosc_za_podzeganie (czynnosc 12) -/
def n_kk_24_0 : Norma :=
  { id := 43, podmiot := 3, modalnosc := definicja, czynnosc := 12,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 1: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_25_1 : Norma :=
  { id := 44, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [55, 0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_25_2 : Norma :=
  { id := 45, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 2a: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_25_2a : Norma :=
  { id := 46, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [86, 192], bez := [106], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 25 § 3: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_25_3 : Norma :=
  { id := 47, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [86, 137], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 1: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_26_1 : Norma :=
  { id := 48, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [135, 1, 49, 16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 2: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_26_2 : Norma :=
  { id := 49, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [135, 1, 49], bez := [15], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 3: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_26_3 : Norma :=
  { id := 50, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 4: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_26_4 : Norma :=
  { id := 51, podmiot := 3, modalnosc := zakaz, czynnosc := 48,
    warunki := [135, 77], bez := [], wyjatkiOd := [49],
    szczegolnaWobec := [] }
/-- art. 27 § 1: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_27_1 : Norma :=
  { id := 52, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [26, 129, 56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 2: przeprowadzenie_eksperymentu (czynnosc 53) -/
def n_kk_27_2 : Norma :=
  { id := 53, podmiot := 3, modalnosc := zakaz, czynnosc := 53,
    warunki := [], bez := [198], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 1: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_28_1 : Norma :=
  { id := 54, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [156], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 28 § 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_28_2 : Norma :=
  { id := 55, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [155], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_29_0 : Norma :=
  { id := 56, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12, 154], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 29: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_29_0b : Norma :=
  { id := 57, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [52], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_30_0 : Norma :=
  { id := 58, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12, 153], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 30: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_30_0b : Norma :=
  { id := 59, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 31 § 1: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_31_1 : Norma :=
  { id := 60, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12, 50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 31 § 2: nadzwyczajne_zlagodzenie_kary (czynnosc 9) -/
def n_kk_31_2 : Norma :=
  { id := 61, podmiot := 4, modalnosc := kompetencja, czynnosc := 9,
    warunki := [67], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 31 § 3: popelnienie_przestepstwa (czynnosc 48) -/
def n_kk_31_3 : Norma :=
  { id := 62, podmiot := 3, modalnosc := definicja, czynnosc := 48,
    warunki := [12, 167, 104], bez := [], wyjatkiOd := [60],
    szczegolnaWobec := [] }
/-- art. 6 § 1: ustalenie_czasu_popelnienia_czynu (czynnosc 70) -/
def n_kk_6_1 : Norma :=
  { id := 63, podmiot := 1, modalnosc := definicja, czynnosc := 70,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 6 § 2: ustalenie_miejsca_popelnienia_czynu (czynnosc 71) -/
def n_kk_6_2 : Norma :=
  { id := 64, podmiot := 1, modalnosc := definicja, czynnosc := 71,
    warunki := [12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 6 § 2: ustalenie_miejsca_popelnienia_czynu (czynnosc 71) -/
def n_kk_6_2b : Norma :=
  { id := 65, podmiot := 1, modalnosc := definicja, czynnosc := 71,
    warunki := [12, 128], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 7 § 2: kwalifikacja_czynu_jako_zbrodni (czynnosc 6) -/
def n_kk_7_2 : Norma :=
  { id := 66, podmiot := 1, modalnosc := definicja, czynnosc := 6,
    warunki := [12, 185], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 7 § 3: kwalifikacja_czynu_jako_wystepku (czynnosc 5) -/
def n_kk_7_3 : Norma :=
  { id := 67, podmiot := 1, modalnosc := definicja, czynnosc := 5,
    warunki := [12, 183], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 9 § 1: umyslnosc_czynu (czynnosc 69) -/
def n_kk_9_1 : Norma :=
  { id := 68, podmiot := 3, modalnosc := definicja, czynnosc := 69,
    warunki := [12, 194], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 9 § 2: nieumyslnosc_czynu (czynnosc 10) -/
def n_kk_9_2 : Norma :=
  { id := 69, podmiot := 3, modalnosc := definicja, czynnosc := 10,
    warunki := [12, 53, 41], bez := [196], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 12 § 1: kwalifikacja_wielu_zachowan_jako_jednego_czynu (czynnosc 7) -/
def n_kk_12_1 : Norma :=
  { id := 70, podmiot := 1, modalnosc := definicja, czynnosc := 7,
    warunki := [25, 38, 181], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 12 § 1: kwalifikacja_wielu_zachowan_jako_jednego_czynu (czynnosc 7) -/
def n_kk_12_1b : Norma :=
  { id := 71, podmiot := 1, modalnosc := definicja, czynnosc := 7,
    warunki := [80, 140], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 13 § 2: ponoszenie_odpowiedzialnosci_karnej (czynnosc 46) -/
def n_kk_13_2 : Norma :=
  { id := 72, podmiot := 3, modalnosc := definicja, czynnosc := 46,
    warunki := [195, 23, 132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 16 § 1: kwalifikacja_zachowania_jako_przygotowania (czynnosc 8) -/
def n_kk_16_1 : Norma :=
  { id := 73, podmiot := 3, modalnosc := definicja, czynnosc := 8,
    warunki := [2, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 17 § 1: karalnosc_przygotowania (czynnosc 2) -/
def n_kk_17_1b : Norma :=
  { id := 74, podmiot := 3, modalnosc := definicja, czynnosc := 2,
    warunki := [105, 76, 20, 30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 18 § 1: odpowiedzialnosc_za_sprawstwo (czynnosc 14) -/
def n_kk_18_1 : Norma :=
  { id := 75, podmiot := 3, modalnosc := definicja, czynnosc := 14,
    warunki := [172], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 18 § 1: odpowiedzialnosc_za_sprawstwo (czynnosc 14) -/
def n_kk_18_1b : Norma :=
  { id := 76, podmiot := 3, modalnosc := definicja, czynnosc := 14,
    warunki := [173, 70], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 18 § 3: odpowiedzialnosc_za_pomocnictwo (czynnosc 13) -/
def n_kk_18_3b : Norma :=
  { id := 77, podmiot := 3, modalnosc := definicja, czynnosc := 13,
    warunki := [78, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 24: stosowanie_art_22_i_23 (czynnosc 62) -/
def n_kk_24_0b : Norma :=
  { id := 78, podmiot := 4, modalnosc := zakaz, czynnosc := 62,
    warunki := [44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 26 § 5: stosowanie_odpowiednie_przepisow_o_stanie_wyzszej_koniecznosci (czynnosc 65) -/
def n_kk_26_5 : Norma :=
  { id := 79, podmiot := 4, modalnosc := obowiazek, czynnosc := 65,
    warunki := [37], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 27 § 3: dopuszczalnosc_eksperymentu_medycznego (czynnosc 1) -/
def n_kk_27_3 : Norma :=
  { id := 80, podmiot := 1, modalnosc := definicja, czynnosc := 1,
    warunki := [27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 32 pkt 2: rodzaj_kary_ograniczenie_wolnosci (czynnosc 55) -/
def n_kk_32_p2 : Norma :=
  { id := 81, podmiot := 1, modalnosc := definicja, czynnosc := 55,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 32 pkt 3: rodzaj_kary_pozbawienie_wolnosci (czynnosc 56) -/
def n_kk_32_p3 : Norma :=
  { id := 82, podmiot := 1, modalnosc := definicja, czynnosc := 56,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 32 pkt 5: rodzaj_kary_dozywotnie_pozbawienie_wolnosci (czynnosc 54) -/
def n_kk_32_p5 : Norma :=
  { id := 83, podmiot := 1, modalnosc := definicja, czynnosc := 54,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 1: wymierzenie_grzywny_w_stawkach_dziennych (czynnosc 81) -/
def n_kk_33_1 : Norma :=
  { id := 84, podmiot := 4, modalnosc := obowiazek, czynnosc := 81,
    warunki := [174], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 1: wymierzenie_grzywny_poza_granicami_10_540_stawek (czynnosc 80) -/
def n_kk_33_1b : Norma :=
  { id := 85, podmiot := 4, modalnosc := zakaz, czynnosc := 80,
    warunki := [174], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 1a pkt 1: wymierzenie_grzywny_nie_nizszej_od_progu_stawek (czynnosc 78) -/
def n_kk_33_1ap1 : Norma :=
  { id := 86, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [101, 189], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 1a pkt 2: wymierzenie_grzywny_nie_nizszej_od_progu_stawek (czynnosc 78) -/
def n_kk_33_1ap2 : Norma :=
  { id := 87, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [101, 188], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 1a pkt 3: wymierzenie_grzywny_nie_nizszej_od_progu_stawek (czynnosc 78) -/
def n_kk_33_1ap3 : Norma :=
  { id := 88, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [101, 190], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 2: wymierzenie_grzywny_obok_kary_pozbawienia_wolnosci (czynnosc 79) -/
def n_kk_33_2 : Norma :=
  { id := 89, podmiot := 4, modalnosc := uprawnienie, czynnosc := 79,
    warunki := [8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 2a: wymierzenie_grzywny_nie_nizszej_od_progu_stawek (czynnosc 78) -/
def n_kk_33_2a : Norma :=
  { id := 90, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [28], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 3: ustalenie_stawki_dziennej_grzywny (czynnosc 72) -/
def n_kk_33_3 : Norma :=
  { id := 91, podmiot := 4, modalnosc := obowiazek, czynnosc := 72,
    warunki := [157], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 33 § 3: ustalenie_stawki_dziennej_poza_granicami_10_2000_zl (czynnosc 73) -/
def n_kk_33_3b : Norma :=
  { id := 92, podmiot := 4, modalnosc := zakaz, czynnosc := 73,
    warunki := [157], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 1: wymierzenie_ograniczenia_wolnosci_poza_granicami_miesiac_2_lata (czynnosc 90) -/
def n_kk_34_1 : Norma :=
  { id := 93, podmiot := 4, modalnosc := zakaz, czynnosc := 90,
    warunki := [175], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 1aa pkt 1: wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu (czynnosc 89) -/
def n_kk_34_1aap1 : Norma :=
  { id := 94, podmiot := 4, modalnosc := obowiazek, czynnosc := 89,
    warunki := [102, 189], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 1aa pkt 2: wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu (czynnosc 89) -/
def n_kk_34_1aap2 : Norma :=
  { id := 95, podmiot := 4, modalnosc := obowiazek, czynnosc := 89,
    warunki := [102, 188], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 1aa pkt 3: wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu (czynnosc 89) -/
def n_kk_34_1aap3 : Norma :=
  { id := 96, podmiot := 4, modalnosc := obowiazek, czynnosc := 89,
    warunki := [102, 190], bez := [29], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 1b: orzeczenie_obowiazkow_i_potracenia_laczne_lub_osobno (czynnosc 20) -/
def n_kk_34_1b : Norma :=
  { id := 97, podmiot := 4, modalnosc := uprawnienie, czynnosc := 20,
    warunki := [32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 2 pkt 1: zmiana_miejsca_stalego_pobytu_bez_zgody_sadu (czynnosc 95) -/
def n_kk_34_2p1 : Norma :=
  { id := 98, podmiot := 2, modalnosc := zakaz, czynnosc := 95,
    warunki := [57], bez := [199], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 2 pkt 3: udzielanie_wyjasnien_o_przebiegu_odbywania_kary (czynnosc 68) -/
def n_kk_34_2p3 : Norma :=
  { id := 99, podmiot := 2, modalnosc := obowiazek, czynnosc := 68,
    warunki := [57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 34 § 3: orzeczenie_swiadczenia_pieniezneg_lub_obowiazkow_przy_ograniczeniu_wolnosci (czynnosc 32) -/
def n_kk_34_3 : Norma :=
  { id := 100, podmiot := 4, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [175], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 35 § 1: wykonywanie_nieodplatnej_kontrolowanej_pracy_na_cele_spoleczne (czynnosc 77) -/
def n_kk_35_1 : Norma :=
  { id := 101, podmiot := 2, modalnosc := obowiazek, czynnosc := 77,
    warunki := [33], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 35 § 2: orzeczenie_potracenia_wynagrodzenia (czynnosc 23) -/
def n_kk_35_2 : Norma :=
  { id := 102, podmiot := 4, modalnosc := uprawnienie, czynnosc := 23,
    warunki := [127], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 35 § 2: rozwiazanie_stosunku_pracy_bez_zgody_sadu (czynnosc 60) -/
def n_kk_35_2b : Norma :=
  { id := 103, podmiot := 2, modalnosc := zakaz, czynnosc := 60,
    warunki := [64], bez := [199], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 37: wymierzenie_kary_pozbawienia_wolnosci_poza_granicami_miesiac_30_lat (czynnosc 85) -/
def n_kk_37_0 : Norma :=
  { id := 104, podmiot := 4, modalnosc := zakaz, czynnosc := 85,
    warunki := [176], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 37a § 1: orzeczenie_ograniczenia_wolnosci_lub_grzywny_zamiast_pozbawienia_wolnosci (czynnosc 21) -/
def n_kk_37a_1 : Norma :=
  { id := 105, podmiot := 4, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [103, 177], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 37a § 2: orzeczenie_ograniczenia_wolnosci_lub_grzywny_zamiast_pozbawienia_wolnosci (czynnosc 21) -/
def n_kk_37a_2 : Norma :=
  { id := 106, podmiot := 4, modalnosc := zakaz, czynnosc := 21,
    warunki := [134, 131], bez := [], wyjatkiOd := [105],
    szczegolnaWobec := [] }
/-- art. 37b: orzeczenie_lacznie_pozbawienia_wolnosci_i_ograniczenia_wolnosci (czynnosc 17) -/
def n_kk_37b_0 : Norma :=
  { id := 107, podmiot := 4, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [180], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 37b: warunkowe_zawieszenie_wykonania_kary (czynnosc 75) -/
def n_kk_37b_0b : Norma :=
  { id := 108, podmiot := 4, modalnosc := zakaz, czynnosc := 75,
    warunki := [36], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 38 § 1: stosowanie_obnizenia_lub_obostrzenia_do_kazdej_z_kar (czynnosc 64) -/
def n_kk_38_1 : Norma :=
  { id := 109, podmiot := 4, modalnosc := obowiazek, czynnosc := 64,
    warunki := [162, 187], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 38 § 2: wymierzenie_kary_nadzwyczajnie_obostrzonej_ponad_granice (czynnosc 82) -/
def n_kk_38_2 : Norma :=
  { id := 110, podmiot := 4, modalnosc := zakaz, czynnosc := 82,
    warunki := [31], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 38 § 3: wymierzenie_kary_ponad_30_lat_przy_obnizeniu_zagrozenia (czynnosc 83) -/
def n_kk_38_3 : Norma :=
  { id := 111, podmiot := 4, modalnosc := zakaz, czynnosc := 83,
    warunki := [161, 100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 pkt 1: rodzaj_srodka_karnego_pozbawienie_praw_publicznych (czynnosc 58) -/
def n_kk_39_p1 : Norma :=
  { id := 112, podmiot := 1, modalnosc := definicja, czynnosc := 58,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 pkt 3: rodzaj_srodka_karnego_zakaz_prowadzenia_pojazdow (czynnosc 59) -/
def n_kk_39_p3 : Norma :=
  { id := 113, podmiot := 1, modalnosc := definicja, czynnosc := 59,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 39 pkt 8: rodzaj_srodka_karnego_podanie_wyroku_do_publicznej_wiadomosci (czynnosc 57) -/
def n_kk_39_p8 : Norma :=
  { id := 114, podmiot := 1, modalnosc := definicja, czynnosc := 57,
    warunki := [], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 2 pkt 1: orzeczenie_pozbawienia_praw_publicznych (czynnosc 24) -/
def n_kk_40_2p1 : Norma :=
  { id := 115, podmiot := 4, modalnosc := uprawnienie, czynnosc := 24,
    warunki := [109, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 40 § 3: orzeczenie_pozbawienia_praw_publicznych (czynnosc 24) -/
def n_kk_40_3 : Norma :=
  { id := 116, podmiot := 4, modalnosc := obowiazek, czynnosc := 24,
    warunki := [114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1: orzeczenie_zakazu_zajmowania_stanowiska_lub_wykonywania_zawodu (czynnosc 44) -/
def n_kk_41_1 : Norma :=
  { id := 117, podmiot := 4, modalnosc := uprawnienie, czynnosc := 44,
    warunki := [107, 43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1a pkt 1: orzeczenie_zakazu_dzialalnosci_zwiazanej_z_maloletnimi (czynnosc 35) -/
def n_kk_41_1ap1 : Norma :=
  { id := 118, podmiot := 4, modalnosc := obowiazek, czynnosc := 35,
    warunki := [110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1a pkt 2: orzeczenie_zakazu_dzialalnosci_zwiazanej_z_maloletnimi (czynnosc 35) -/
def n_kk_41_1ap2 : Norma :=
  { id := 119, podmiot := 4, modalnosc := obowiazek, czynnosc := 35,
    warunki := [117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1ab: orzeczenie_zakazu_pracy_w_instytucjach_publicznych (czynnosc 36) -/
def n_kk_41_1ab : Norma :=
  { id := 120, podmiot := 4, modalnosc := uprawnienie, czynnosc := 36,
    warunki := [111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 1b: orzeczenie_zakazu_dozywotnio (czynnosc 34) -/
def n_kk_41_1b : Norma :=
  { id := 121, podmiot := 4, modalnosc := obowiazek, czynnosc := 34,
    warunki := [72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41 § 2: orzeczenie_zakazu_prowadzenia_dzialalnosci_gospodarczej (czynnosc 37) -/
def n_kk_41_2 : Norma :=
  { id := 122, podmiot := 4, modalnosc := uprawnienie, czynnosc := 37,
    warunki := [119, 184], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 1: orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie (czynnosc 40) -/
def n_kk_41a_1 : Norma :=
  { id := 123, podmiot := 4, modalnosc := uprawnienie, czynnosc := 40,
    warunki := [115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 1a: orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie (czynnosc 40) -/
def n_kk_41a_1a : Norma :=
  { id := 124, podmiot := 4, modalnosc := obowiazek, czynnosc := 40,
    warunki := [166, 116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 2: orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie (czynnosc 40) -/
def n_kk_41a_2 : Norma :=
  { id := 125, podmiot := 4, modalnosc := obowiazek, czynnosc := 40,
    warunki := [108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 3: orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie_dozywotnio (czynnosc 41) -/
def n_kk_41a_3 : Norma :=
  { id := 126, podmiot := 4, modalnosc := uprawnienie, czynnosc := 41,
    warunki := [73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 4: wskazanie_odleglosci_od_osob_chronionych (czynnosc 76) -/
def n_kk_41a_4 : Norma :=
  { id := 127, podmiot := 4, modalnosc := obowiazek, czynnosc := 76,
    warunki := [66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 5: okreslenie_terminu_wykonania_nakazu_opuszczenia_lokalu (czynnosc 15) -/
def n_kk_41a_5 : Norma :=
  { id := 128, podmiot := 4, modalnosc := obowiazek, czynnosc := 15,
    warunki := [65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41a § 6: proba_nawiazania_kontaktu_z_osoba_chroniona (czynnosc 51) -/
def n_kk_41a_6 : Norma :=
  { id := 129, podmiot := 2, modalnosc := zakaz, czynnosc := 51,
    warunki := [191], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41b § 1: orzeczenie_zakazu_wstepu_na_impreze_masowa (czynnosc 43) -/
def n_kk_41b_1 : Norma :=
  { id := 130, podmiot := 4, modalnosc := uprawnienie, czynnosc := 43,
    warunki := [97, 141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41b § 4: orzeczenie_zakazu_wstepu_na_impreze_masowa (czynnosc 43) -/
def n_kk_41b_4 : Norma :=
  { id := 131, podmiot := 4, modalnosc := obowiazek, czynnosc := 43,
    warunki := [75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41b § 6: przekroczenie_okresu_zakazu_wstepu_laczna_dlugoscia_obowiazkow (czynnosc 52) -/
def n_kk_41b_6 : Norma :=
  { id := 132, podmiot := 4, modalnosc := zakaz, czynnosc := 52,
    warunki := [54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 41c § 2: orzeczenie_zakazu_wstepu_do_osrodkow_gier (czynnosc 42) -/
def n_kk_41c_2 : Norma :=
  { id := 133, podmiot := 4, modalnosc := uprawnienie, czynnosc := 42,
    warunki := [120], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1: orzeczenie_zakazu_prowadzenia_pojazdow (czynnosc 38) -/
def n_kk_42_1 : Norma :=
  { id := 134, podmiot := 4, modalnosc := uprawnienie, czynnosc := 38,
    warunki := [112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 1a: orzeczenie_zakazu_prowadzenia_pojazdow (czynnosc 38) -/
def n_kk_42_1a : Norma :=
  { id := 135, podmiot := 4, modalnosc := obowiazek, czynnosc := 38,
    warunki := [121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 2: orzeczenie_zakazu_prowadzenia_pojazdow (czynnosc 38) -/
def n_kk_42_2 : Norma :=
  { id := 136, podmiot := 4, modalnosc := obowiazek, czynnosc := 38,
    warunki := [99, 133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 3: orzeczenie_zakazu_prowadzenia_pojazdow_dozywotnio (czynnosc 39) -/
def n_kk_42_3 : Norma :=
  { id := 137, podmiot := 4, modalnosc := obowiazek, czynnosc := 39,
    warunki := [98], bez := [171], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 42 § 4: orzeczenie_zakazu_prowadzenia_pojazdow_dozywotnio (czynnosc 39) -/
def n_kk_42_4 : Norma :=
  { id := 138, podmiot := 4, modalnosc := obowiazek, czynnosc := 39,
    warunki := [74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43 § 2: poczatek_obowiazywania_srodkow_karnych (czynnosc 45) -/
def n_kk_43_2 : Norma :=
  { id := 139, podmiot := 1, modalnosc := definicja, czynnosc := 45,
    warunki := [150], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43 § 2a: bieg_okresu_zakazow (czynnosc 0) -/
def n_kk_43_2a : Norma :=
  { id := 140, podmiot := 1, modalnosc := definicja, czynnosc := 0,
    warunki := [58], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43a § 1: orzeczenie_swiadczenia_pienieznego (czynnosc 33) -/
def n_kk_43a_1 : Norma :=
  { id := 141, podmiot := 4, modalnosc := uprawnienie, czynnosc := 33,
    warunki := [59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43a § 2: orzeczenie_swiadczenia_pienieznego (czynnosc 33) -/
def n_kk_43a_2 : Norma :=
  { id := 142, podmiot := 4, modalnosc := obowiazek, czynnosc := 33,
    warunki := [124], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43a § 3: orzeczenie_swiadczenia_pienieznego (czynnosc 33) -/
def n_kk_43a_3 : Norma :=
  { id := 143, podmiot := 4, modalnosc := obowiazek, czynnosc := 33,
    warunki := [125], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43b: orzeczenie_podania_wyroku_do_publicznej_wiadomosci (czynnosc 22) -/
def n_kk_43b_0 : Norma :=
  { id := 144, podmiot := 4, modalnosc := uprawnienie, czynnosc := 22,
    warunki := [165], bez := [46], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43ba § 2: orzeczenie_degradacji (czynnosc 16) -/
def n_kk_43ba_2 : Norma :=
  { id := 145, podmiot := 4, modalnosc := uprawnienie, czynnosc := 16,
    warunki := [118, 163], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 43c: zawiadomienie_sadu_rodzinnego (czynnosc 94) -/
def n_kk_43c_0 : Norma :=
  { id := 146, podmiot := 4, modalnosc := obowiazek, czynnosc := 94,
    warunki := [3, 94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 1: orzeczenie_przepadku_przedmiotow (czynnosc 27) -/
def n_kk_44_1 : Norma :=
  { id := 147, podmiot := 4, modalnosc := obowiazek, czynnosc := 27,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 2: orzeczenie_przepadku_narzedzi_przestepstwa (czynnosc 25) -/
def n_kk_44_2 : Norma :=
  { id := 148, podmiot := 4, modalnosc := uprawnienie, czynnosc := 25,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 3: orzeczenie_nawiazki_zamiast_przepadku (czynnosc 19) -/
def n_kk_44_3 : Norma :=
  { id := 149, podmiot := 4, modalnosc := uprawnienie, czynnosc := 19,
    warunki := [92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 4: orzeczenie_przepadku_rownowartosci (czynnosc 31) -/
def n_kk_44_4 : Norma :=
  { id := 150, podmiot := 4, modalnosc := uprawnienie, czynnosc := 31,
    warunki := [91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 5: orzeczenie_przepadku_przedmiotow (czynnosc 27) -/
def n_kk_44_5 : Norma :=
  { id := 151, podmiot := 4, modalnosc := zakaz, czynnosc := 27,
    warunki := [82], bez := [], wyjatkiOd := [147],
    szczegolnaWobec := [] }
/-- art. 44 § 6: orzeczenie_przepadku_przedmiotow_zakazanych (czynnosc 29) -/
def n_kk_44_6 : Norma :=
  { id := 152, podmiot := 4, modalnosc := uprawnienie, czynnosc := 29,
    warunki := [113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44 § 7: orzeczenie_przepadku_przedmiotow_niebedacych_wlasnoscia_sprawcy (czynnosc 28) -/
def n_kk_44_7 : Norma :=
  { id := 153, podmiot := 4, modalnosc := zakaz, czynnosc := 28,
    warunki := [84], bez := [93], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44a § 1: orzeczenie_przepadku_przedsiebiorstwa (czynnosc 30) -/
def n_kk_44a_1 : Norma :=
  { id := 154, podmiot := 4, modalnosc := uprawnienie, czynnosc := 30,
    warunki := [126, 85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44a § 4: orzeczenie_przepadku_przedsiebiorstwa (czynnosc 30) -/
def n_kk_44a_4 : Norma :=
  { id := 155, podmiot := 4, modalnosc := zakaz, czynnosc := 30,
    warunki := [89], bez := [], wyjatkiOd := [154],
    szczegolnaWobec := [] }
/-- art. 44a § 5: orzeczenie_przepadku_przedsiebiorstwa (czynnosc 30) -/
def n_kk_44a_5 : Norma :=
  { id := 156, podmiot := 4, modalnosc := zakaz, czynnosc := 30,
    warunki := [138], bez := [], wyjatkiOd := [154],
    szczegolnaWobec := [] }
/-- art. 44b § 1: orzeczenie_przepadku_pojazdu_mechanicznego (czynnosc 26) -/
def n_kk_44b_1 : Norma :=
  { id := 157, podmiot := 4, modalnosc := uprawnienie, czynnosc := 26,
    warunki := [122], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44b § 1a: orzeczenie_przepadku_pojazdu_mechanicznego (czynnosc 26) -/
def n_kk_44b_1a : Norma :=
  { id := 158, podmiot := 4, modalnosc := obowiazek, czynnosc := 26,
    warunki := [123], bez := [171], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 44b § 5 pkt 1: orzeczenie_przepadku_pojazdu_mechanicznego (czynnosc 26) -/
def n_kk_44b_5p1 : Norma :=
  { id := 159, podmiot := 4, modalnosc := zakaz, czynnosc := 26,
    warunki := [69], bez := [], wyjatkiOd := [157, 158],
    szczegolnaWobec := [] }
/-- art. 44b § 5 pkt 2: orzeczenie_przepadku_pojazdu_mechanicznego (czynnosc 26) -/
def n_kk_44b_5p2 : Norma :=
  { id := 160, podmiot := 4, modalnosc := zakaz, czynnosc := 26,
    warunki := [88], bez := [], wyjatkiOd := [157, 158],
    szczegolnaWobec := [] }
/-- art. 44b § 6: orzeczenie_nawiazki_na_rzecz_skarbu_panstwa (czynnosc 18) -/
def n_kk_44b_6 : Norma :=
  { id := 161, podmiot := 4, modalnosc := obowiazek, czynnosc := 18,
    warunki := [90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy: Kodeks karny, zasady odpowiedzialnosci i kary (art. 1-44) (kolejność jak w data/norms/kk_zasady_kary.json). -/
def normyKC : List Norma :=
  [n_kk_1_1,
   n_kk_1_2,
   n_kk_1_3,
   n_kk_2_0,
   n_kk_3_0,
   n_kk_4_1,
   n_kk_4_1b,
   n_kk_4_2,
   n_kk_4_3,
   n_kk_4_4,
   n_kk_5_0,
   n_kk_8_0,
   n_kk_8_0b,
   n_kk_9_3,
   n_kk_10_1,
   n_kk_10_2,
   n_kk_10_2a,
   n_kk_10_3,
   n_kk_10_3b,
   n_kk_10_4,
   n_kk_11_1,
   n_kk_11_2,
   n_kk_11_3,
   n_kk_12_2,
   n_kk_13_1,
   n_kk_14_1,
   n_kk_14_2,
   n_kk_15_1,
   n_kk_15_2,
   n_kk_16_2,
   n_kk_17_1,
   n_kk_17_2,
   n_kk_18_2,
   n_kk_18_3,
   n_kk_19_1,
   n_kk_19_2,
   n_kk_20_0,
   n_kk_21_1,
   n_kk_21_2,
   n_kk_21_3,
   n_kk_22_2,
   n_kk_23_1,
   n_kk_23_2,
   n_kk_24_0,
   n_kk_25_1,
   n_kk_25_2,
   n_kk_25_2a,
   n_kk_25_3,
   n_kk_26_1,
   n_kk_26_2,
   n_kk_26_3,
   n_kk_26_4,
   n_kk_27_1,
   n_kk_27_2,
   n_kk_28_1,
   n_kk_28_2,
   n_kk_29_0,
   n_kk_29_0b,
   n_kk_30_0,
   n_kk_30_0b,
   n_kk_31_1,
   n_kk_31_2,
   n_kk_31_3,
   n_kk_6_1,
   n_kk_6_2,
   n_kk_6_2b,
   n_kk_7_2,
   n_kk_7_3,
   n_kk_9_1,
   n_kk_9_2,
   n_kk_12_1,
   n_kk_12_1b,
   n_kk_13_2,
   n_kk_16_1,
   n_kk_17_1b,
   n_kk_18_1,
   n_kk_18_1b,
   n_kk_18_3b,
   n_kk_24_0b,
   n_kk_26_5,
   n_kk_27_3,
   n_kk_32_p2,
   n_kk_32_p3,
   n_kk_32_p5,
   n_kk_33_1,
   n_kk_33_1b,
   n_kk_33_1ap1,
   n_kk_33_1ap2,
   n_kk_33_1ap3,
   n_kk_33_2,
   n_kk_33_2a,
   n_kk_33_3,
   n_kk_33_3b,
   n_kk_34_1,
   n_kk_34_1aap1,
   n_kk_34_1aap2,
   n_kk_34_1aap3,
   n_kk_34_1b,
   n_kk_34_2p1,
   n_kk_34_2p3,
   n_kk_34_3,
   n_kk_35_1,
   n_kk_35_2,
   n_kk_35_2b,
   n_kk_37_0,
   n_kk_37a_1,
   n_kk_37a_2,
   n_kk_37b_0,
   n_kk_37b_0b,
   n_kk_38_1,
   n_kk_38_2,
   n_kk_38_3,
   n_kk_39_p1,
   n_kk_39_p3,
   n_kk_39_p8,
   n_kk_40_2p1,
   n_kk_40_3,
   n_kk_41_1,
   n_kk_41_1ap1,
   n_kk_41_1ap2,
   n_kk_41_1ab,
   n_kk_41_1b,
   n_kk_41_2,
   n_kk_41a_1,
   n_kk_41a_1a,
   n_kk_41a_2,
   n_kk_41a_3,
   n_kk_41a_4,
   n_kk_41a_5,
   n_kk_41a_6,
   n_kk_41b_1,
   n_kk_41b_4,
   n_kk_41b_6,
   n_kk_41c_2,
   n_kk_42_1,
   n_kk_42_1a,
   n_kk_42_2,
   n_kk_42_3,
   n_kk_42_4,
   n_kk_43_2,
   n_kk_43_2a,
   n_kk_43a_1,
   n_kk_43a_2,
   n_kk_43a_3,
   n_kk_43b_0,
   n_kk_43ba_2,
   n_kk_43c_0,
   n_kk_44_1,
   n_kk_44_2,
   n_kk_44_3,
   n_kk_44_4,
   n_kk_44_5,
   n_kk_44_6,
   n_kk_44_7,
   n_kk_44a_1,
   n_kk_44a_4,
   n_kk_44a_5,
   n_kk_44b_1,
   n_kk_44b_1a,
   n_kk_44b_5p1,
   n_kk_44b_5p2,
   n_kk_44b_6]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kk-37a-1 vs kk-37a-2 (orzeczenie_ograniczenia_wolnosci_lub_grzywny_zamiast_pozbawienia_wolnosci). Prawdziwe fakty: przestepstwo_zagrozone_tylko_pozbawieniem_wolnosci_do_8_lat, sprawca_dzialajacy_w_zorganizowanej_grupie_lub_terrorystyczny_lub_art_178a_par_4, sprawca_okreslony_w_art_64_par_1, wymierzona_kara_pozbawienia_wolnosci_nie_surowsza_od_roku. -/
def swiat_1 : List Nat := [103, 131, 134, 177]
theorem konfliktSurowy_1 : konflikt n_kk_37a_1 n_kk_37a_2 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kk_37a_1 n_kk_37a_2 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): kk-44-1 vs kk-44-5 (orzeczenie_przepadku_przedmiotow). Prawdziwe fakty: przedmioty_pochodzace_bezposrednio_z_przestepstwa, przedmioty_podlegaja_zwrotowi_pokrzywdzonemu_lub_uprawnionemu. -/
def swiat_2 : List Nat := [81, 82]
theorem konfliktSurowy_2 : konflikt n_kk_44_1 n_kk_44_5 swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_kk_44_1 n_kk_44_5 swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): kk-44a-1 vs kk-44a-4 (orzeczenie_przepadku_przedsiebiorstwa). Prawdziwe fakty: przedsiebiorstwo_sprawcy_sluzylo_do_przestepstwa_lub_ukrycia_korzysci, przepadek_niewspolmierny_do_wagi_przestepstwa_stopnia_zawinienia_lub_motywacji_wlasciciela, skazanie_za_przestepstwo_z_korzyscia_majatkowa_znacznej_wartosci. -/
def swiat_3 : List Nat := [85, 89, 126]
theorem konfliktSurowy_3 : konflikt n_kk_44a_1 n_kk_44a_4 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_kk_44a_1 n_kk_44a_4 swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_wyjatek): kk-44a-1 vs kk-44a-5 (orzeczenie_przepadku_przedsiebiorstwa). Prawdziwe fakty: przedsiebiorstwo_sprawcy_sluzylo_do_przestepstwa_lub_ukrycia_korzysci, skazanie_za_przestepstwo_z_korzyscia_majatkowa_znacznej_wartosci, szkoda_lub_ukryta_korzysc_nieznaczna_wobec_rozmiaru_dzialalnosci_przedsiebiorstwa. -/
def swiat_4 : List Nat := [85, 126, 138]
theorem konfliktSurowy_4 : konflikt n_kk_44a_1 n_kk_44a_5 swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_kk_44a_1 n_kk_44a_5 swiat_4 = false := by decide

/-- Świat dla kandydata 5 (pozorna_wyjatek): kk-44b-1 vs kk-44b-5p1 (orzeczenie_przepadku_pojazdu_mechanicznego). Prawdziwe fakty: pojazd_nie_stanowil_wylacznej_wlasnosci_sprawcy, skazanie_za_przestepstwo_z_art_178a_178c_178d_lub_244_niezastosowanie_sie_do_zakazu. -/
def swiat_5 : List Nat := [69, 122]
theorem konfliktSurowy_5 : konflikt n_kk_44b_1 n_kk_44b_5p1 swiat_5 = true := by decide
theorem pozorny_5 : konfliktPelny normyKC n_kk_44b_1 n_kk_44b_5p1 swiat_5 = false := by decide

/-- Świat dla kandydata 6 (pozorna_wyjatek): kk-44b-1 vs kk-44b-5p2 (orzeczenie_przepadku_pojazdu_mechanicznego). Prawdziwe fakty: przepadek_niemozliwy_lub_niecelowy, skazanie_za_przestepstwo_z_art_178a_178c_178d_lub_244_niezastosowanie_sie_do_zakazu. -/
def swiat_6 : List Nat := [88, 122]
theorem konfliktSurowy_6 : konflikt n_kk_44b_1 n_kk_44b_5p2 swiat_6 = true := by decide
theorem pozorny_6 : konfliktPelny normyKC n_kk_44b_1 n_kk_44b_5p2 swiat_6 = false := by decide

/-- Świat dla kandydata 7 (pozorna_wyjatek): kk-44b-1a vs kk-44b-5p1 (orzeczenie_przepadku_pojazdu_mechanicznego). Prawdziwe fakty: pojazd_nie_stanowil_wylacznej_wlasnosci_sprawcy, skazanie_za_przestepstwo_z_art_178a_178c_178d_zawartosc_alkoholu_co_najmniej_1_5_promila. -/
def swiat_7 : List Nat := [69, 123]
theorem konfliktSurowy_7 : konflikt n_kk_44b_1a n_kk_44b_5p1 swiat_7 = true := by decide
theorem pozorny_7 : konfliktPelny normyKC n_kk_44b_1a n_kk_44b_5p1 swiat_7 = false := by decide

/-- Świat dla kandydata 8 (pozorna_wyjatek): kk-44b-1a vs kk-44b-5p2 (orzeczenie_przepadku_pojazdu_mechanicznego). Prawdziwe fakty: przepadek_niemozliwy_lub_niecelowy, skazanie_za_przestepstwo_z_art_178a_178c_178d_zawartosc_alkoholu_co_najmniej_1_5_promila. -/
def swiat_8 : List Nat := [88, 123]
theorem konfliktSurowy_8 : konflikt n_kk_44b_1a n_kk_44b_5p2 swiat_8 = true := by decide
theorem pozorny_8 : konfliktPelny normyKC n_kk_44b_1a n_kk_44b_5p2 swiat_8 = false := by decide

end PlLaw.KK
