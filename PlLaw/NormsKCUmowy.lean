import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kc_ksiega3_umowy.json. Nie edytować ręcznie.

Podmioty: 0=biorący do używania, 1=biorący pożyczkę, 2=dający pożyczkę, 3=dający zlecenie, 4=dzierżawca, 5=finansujący, 6=inny:dostawca_materialu, 7=inny:nabywca_rzeczy_leasingowej, 8=inny:nabywca_rzeczy_najetej, 9=inny:ogol_adresatow, 10=inny:osoba_bliska_najemcy, 11=inny:osoba_pelnoletnia_zamieszkujaca_z_najemca, 12=inny:osoba_trzecia_uzywajaca_rzeczy_najetej, 13=inny:osoba_wstepujaca_w_najem, 14=inny:stosunek_najmu, 15=inny:umowa_o_dzielo, 16=inwestor, 17=korzystający, 18=najemca, 19=przyjmujący zamówienie, 20=przyjmujący zlecenie, 21=strony, 22=użyczający, 23=wydzierżawiający, 24=wykonawca, 25=wynajmujący, 26=zamawiający
-/

namespace PlLaw.UmowyKC

open Modalnosc

/-- art. 659 § 1: oddanie_rzeczy_do_uzywania (czynnosc 14) -/
def n_kc_659_1 : Norma :=
  { id := 0, podmiot := 25, modalnosc := obowiazek, czynnosc := 14,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 659 § 1: placenie_czynszu (czynnosc 37) -/
def n_kc_659_1b : Norma :=
  { id := 1, podmiot := 18, modalnosc := obowiazek, czynnosc := 37,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 660: zachowanie_formy_pisemnej_najmu (czynnosc 93) -/
def n_kc_660_0 : Norma :=
  { id := 2, podmiot := 21, modalnosc := obowiazek, czynnosc := 93,
    warunki := [82, 26, 24], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 662 § 1: wydanie_rzeczy_w_stanie_przydatnym (czynnosc 75) -/
def n_kc_662_1 : Norma :=
  { id := 3, podmiot := 25, modalnosc := obowiazek, czynnosc := 75,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 662 § 1: utrzymywanie_rzeczy_w_stanie_przydatnym (czynnosc 64) -/
def n_kc_662_1b : Norma :=
  { id := 4, podmiot := 25, modalnosc := obowiazek, czynnosc := 64,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 662 § 2: ponoszenie_drobnych_nakladow (czynnosc 43) -/
def n_kc_662_2 : Norma :=
  { id := 5, podmiot := 18, modalnosc := obowiazek, czynnosc := 43,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 662 § 3: odmowa_przywrocenia_stanu_poprzedniego (czynnosc 22) -/
def n_kc_662_3 : Norma :=
  { id := 6, podmiot := 25, modalnosc := uprawnienie, czynnosc := 22,
    warunki := [82, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 663: wyznaczenie_terminu_do_napraw (czynnosc 88) -/
def n_kc_663_0 : Norma :=
  { id := 7, podmiot := 18, modalnosc := uprawnienie, czynnosc := 88,
    warunki := [82, 30, 60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 663: naprawa_na_koszt_wynajmujacego (czynnosc 6) -/
def n_kc_663_0b : Norma :=
  { id := 8, podmiot := 18, modalnosc := uprawnienie, czynnosc := 6,
    warunki := [82, 30, 60, 0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 664 § 1: obnizenie_czynszu_z_powodu_wad (czynnosc 11) -/
def n_kc_664_1 : Norma :=
  { id := 9, podmiot := 18, modalnosc := uprawnienie, czynnosc := 11,
    warunki := [82, 97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 664 § 2: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_664_2 : Norma :=
  { id := 10, podmiot := 18, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [82, 98], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 664 § 3: obnizenie_czynszu_z_powodu_wad (czynnosc 11) -/
def n_kc_664_3 : Norma :=
  { id := 11, podmiot := 18, modalnosc := zakaz, czynnosc := 11,
    warunki := [82, 29], bez := [], wyjatkiOd := [9],
    szczegolnaWobec := [] }
/-- art. 664 § 3: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_664_3b : Norma :=
  { id := 12, podmiot := 18, modalnosc := zakaz, czynnosc := 82,
    warunki := [82, 29], bez := [], wyjatkiOd := [10],
    szczegolnaWobec := [] }
/-- art. 665: zawiadomienie_o_roszczeniach_osoby_trzeciej (czynnosc 113) -/
def n_kc_665_0 : Norma :=
  { id := 13, podmiot := 18, modalnosc := obowiazek, czynnosc := 113,
    warunki := [82, 41], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 666 § 1: uzywanie_rzeczy_zgodnie_z_umowa (czynnosc 67) -/
def n_kc_666_1 : Norma :=
  { id := 14, podmiot := 18, modalnosc := obowiazek, czynnosc := 67,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 666 § 2: zawiadomienie_o_potrzebie_napraw (czynnosc 110) -/
def n_kc_666_2 : Norma :=
  { id := 15, podmiot := 18, modalnosc := obowiazek, czynnosc := 110,
    warunki := [82, 44], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 667 § 1: czynienie_zmian_w_rzeczy (czynnosc 0) -/
def n_kc_667_1 : Norma :=
  { id := 16, podmiot := 18, modalnosc := zakaz, czynnosc := 0,
    warunki := [82, 142], bez := [137], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 667 § 2: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_667_2 : Norma :=
  { id := 17, podmiot := 25, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [82, 94], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 668 § 1: oddanie_rzeczy_osobie_trzeciej (czynnosc 17) -/
def n_kc_668_1 : Norma :=
  { id := 18, podmiot := 18, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [82], bez := [119], wyjatkiOd := [],
    szczegolnaWobec := [45] }
/-- art. 668 § 1: odpowiedzialnosc_za_uzywanie_rzeczy_przez_osobe_trzecia (czynnosc 27) -/
def n_kc_668_1b : Norma :=
  { id := 19, podmiot := 18, modalnosc := obowiazek, czynnosc := 27,
    warunki := [82, 62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 669 § 1: placenie_czynszu (czynnosc 37) -/
def n_kc_669_1 : Norma :=
  { id := 20, podmiot := 18, modalnosc := obowiazek, czynnosc := 37,
    warunki := [82], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 669 § 2: placenie_czynszu (czynnosc 37) -/
def n_kc_669_2 : Norma :=
  { id := 21, podmiot := 18, modalnosc := obowiazek, czynnosc := 37,
    warunki := [82], bez := [78], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 670 § 1: ustawowe_prawo_zastawu_wynajmujacego (czynnosc 62) -/
def n_kc_670_1 : Norma :=
  { id := 22, podmiot := 25, modalnosc := uprawnienie, czynnosc := 62,
    warunki := [82, 124], bez := [67], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 671 § 2: sprzeciw_usunieciu_rzeczy_obciazonych_zastawem (czynnosc 54) -/
def n_kc_671_2 : Norma :=
  { id := 23, podmiot := 25, modalnosc := uprawnienie, czynnosc := 54,
    warunki := [82, 68, 125], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 672: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_672_0 : Norma :=
  { id := 24, podmiot := 25, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [82, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 673 § 1: wypowiedzenie_najmu_z_zachowaniem_terminow (czynnosc 86) -/
def n_kc_673_1 : Norma :=
  { id := 25, podmiot := 21, modalnosc := uprawnienie, czynnosc := 86,
    warunki := [82, 4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 673 § 2: wypowiedzenie_najmu_na_miesiac_naprzod (czynnosc 83) -/
def n_kc_673_2 : Norma :=
  { id := 26, podmiot := 21, modalnosc := uprawnienie, czynnosc := 83,
    warunki := [82, 4, 6], bez := [77], wyjatkiOd := [],
    szczegolnaWobec := [43] }
/-- art. 673 § 3: wypowiedzenie_najmu_w_wypadkach_z_umowy (czynnosc 85) -/
def n_kc_673_3 : Norma :=
  { id := 27, podmiot := 21, modalnosc := uprawnienie, czynnosc := 85,
    warunki := [82, 5, 111], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 675 § 1: zwrot_rzeczy_w_stanie_niepogorszonym (czynnosc 126) -/
def n_kc_675_1 : Norma :=
  { id := 28, podmiot := 18, modalnosc := obowiazek, czynnosc := 126,
    warunki := [82, 122], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 675 § 2: zwrot_rzeczy_w_stanie_niepogorszonym (czynnosc 126) -/
def n_kc_675_2 : Norma :=
  { id := 29, podmiot := 12, modalnosc := obowiazek, czynnosc := 126,
    warunki := [82, 122, 62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 676: zatrzymanie_ulepszen_lub_zadanie_przywrocenia_stanu (czynnosc 108) -/
def n_kc_676_0 : Norma :=
  { id := 30, podmiot := 25, modalnosc := uprawnienie, czynnosc := 108,
    warunki := [82, 28], bez := [37], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 678 § 1: wstapienie_w_stosunek_najmu (czynnosc 71) -/
def n_kc_678_1 : Norma :=
  { id := 31, podmiot := 8, modalnosc := obowiazek, czynnosc := 71,
    warunki := [82, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 678 § 1: wypowiedzenie_najmu_przez_nabywce (czynnosc 84) -/
def n_kc_678_1b : Norma :=
  { id := 32, podmiot := 8, modalnosc := uprawnienie, czynnosc := 84,
    warunki := [82, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [50] }
/-- art. 678 § 2: wypowiedzenie_najmu_przez_nabywce (czynnosc 84) -/
def n_kc_678_2 : Norma :=
  { id := 33, podmiot := 8, modalnosc := zakaz, czynnosc := 84,
    warunki := [82, 130, 25, 64], bez := [], wyjatkiOd := [32],
    szczegolnaWobec := [] }
/-- art. 679 § 1: zadanie_naprawienia_szkody_od_zbywcy (czynnosc 95) -/
def n_kc_679_1 : Norma :=
  { id := 34, podmiot := 18, modalnosc := uprawnienie, czynnosc := 95,
    warunki := [82, 114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 679 § 2: zawiadomienie_zbywcy_o_wypowiedzeniu_przez_nabywce (czynnosc 117) -/
def n_kc_679_2 : Norma :=
  { id := 35, podmiot := 18, modalnosc := obowiazek, czynnosc := 117,
    warunki := [82, 113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 681: ponoszenie_drobnych_nakladow (czynnosc 43) -/
def n_kc_681_0 : Norma :=
  { id := 36, podmiot := 18, modalnosc := obowiazek, czynnosc := 43,
    warunki := [82, 22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 682: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_682_0 : Norma :=
  { id := 37, podmiot := 18, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [82, 22, 96], bez := [], wyjatkiOd := [12],
    szczegolnaWobec := [] }
/-- art. 683: stosowanie_sie_do_porzadku_domowego (czynnosc 56) -/
def n_kc_683_0 : Norma :=
  { id := 38, podmiot := 18, modalnosc := obowiazek, czynnosc := 56,
    warunki := [82, 22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 684: zalozenie_urzadzen_w_lokalu (czynnosc 104) -/
def n_kc_684_0 : Norma :=
  { id := 39, podmiot := 18, modalnosc := uprawnienie, czynnosc := 104,
    warunki := [82, 22], bez := [74], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 685: wypowiedzenie_najmu_bez_terminow (czynnosc 82) -/
def n_kc_685_0 : Norma :=
  { id := 40, podmiot := 25, modalnosc := uprawnienie, czynnosc := 82,
    warunki := [82, 22, 58], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 685^1: podwyzszenie_czynszu_za_lokal (czynnosc 42) -/
def n_kc_685_1_0 : Norma :=
  { id := 41, podmiot := 25, modalnosc := uprawnienie, czynnosc := 42,
    warunki := [82, 22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 687: uprzedzenie_najemcy_przed_wypowiedzeniem_bez_terminow (czynnosc 61) -/
def n_kc_687_0 : Norma :=
  { id := 42, podmiot := 25, modalnosc := obowiazek, czynnosc := 61,
    warunki := [82, 22, 148, 126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 688: wypowiedzenie_najmu_na_miesiac_naprzod (czynnosc 83) -/
def n_kc_688_0 : Norma :=
  { id := 43, podmiot := 21, modalnosc := zakaz, czynnosc := 83,
    warunki := [82, 22, 4, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [26] }
/-- art. 688^1 § 1: solidarna_odpowiedzialnosc_za_czynsz (czynnosc 52) -/
def n_kc_688_1_1 : Norma :=
  { id := 44, podmiot := 11, modalnosc := obowiazek, czynnosc := 52,
    warunki := [82, 22, 76], bez := [147], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 688^2: oddanie_rzeczy_osobie_trzeciej (czynnosc 17) -/
def n_kc_688_2_0 : Norma :=
  { id := 45, podmiot := 18, modalnosc := zakaz, czynnosc := 17,
    warunki := [82, 22], bez := [137], wyjatkiOd := [],
    szczegolnaWobec := [18] }
/-- art. 688^2: oddanie_rzeczy_osobie_trzeciej (czynnosc 17) -/
def n_kc_688_2_0b : Norma :=
  { id := 46, podmiot := 18, modalnosc := uprawnienie, czynnosc := 17,
    warunki := [82, 22, 42], bez := [], wyjatkiOd := [45],
    szczegolnaWobec := [] }
/-- art. 691 § 1: wstapienie_w_stosunek_najmu_lokalu_mieszkalnego (czynnosc 72) -/
def n_kc_691_1 : Norma :=
  { id := 47, podmiot := 10, modalnosc := obowiazek, czynnosc := 72,
    warunki := [82, 70, 75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 691 § 3: wygasniecie_najmu_lokalu_mieszkalnego (czynnosc 76) -/
def n_kc_691_3 : Norma :=
  { id := 48, podmiot := 14, modalnosc := definicja, czynnosc := 76,
    warunki := [82, 70], bez := [40], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 691 § 4: wypowiedzenie_najmu_z_zachowaniem_terminow (czynnosc 86) -/
def n_kc_691_4 : Norma :=
  { id := 49, podmiot := 13, modalnosc := uprawnienie, czynnosc := 86,
    warunki := [82, 22, 102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 692: wypowiedzenie_najmu_przez_nabywce (czynnosc 84) -/
def n_kc_692_0 : Norma :=
  { id := 50, podmiot := 8, modalnosc := zakaz, czynnosc := 84,
    warunki := [82, 130, 23, 27], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [32] }
/-- art. 693 § 1: oddanie_rzeczy_w_dzierzawe (czynnosc 19) -/
def n_kc_693_1 : Norma :=
  { id := 51, podmiot := 23, modalnosc := obowiazek, czynnosc := 19,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 693 § 1: placenie_czynszu_dzierzawnego (czynnosc 38) -/
def n_kc_693_1b : Norma :=
  { id := 52, podmiot := 4, modalnosc := obowiazek, czynnosc := 38,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 696: wykonywanie_dzierzawy_zgodnie_z_prawidlowa_gospodarka (czynnosc 78) -/
def n_kc_696_0 : Norma :=
  { id := 53, podmiot := 4, modalnosc := obowiazek, czynnosc := 78,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 696: zmiana_przeznaczenia_przedmiotu_dzierzawy (czynnosc 120) -/
def n_kc_696_0b : Norma :=
  { id := 54, podmiot := 4, modalnosc := zakaz, czynnosc := 120,
    warunki := [80], bez := [136], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 697: naprawy_niezbedne_do_zachowania_przedmiotu (czynnosc 9) -/
def n_kc_697_0 : Norma :=
  { id := 55, podmiot := 4, modalnosc := obowiazek, czynnosc := 9,
    warunki := [80], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 698 § 1: oddanie_przedmiotu_dzierzawy_osobie_trzeciej (czynnosc 13) -/
def n_kc_698_1 : Norma :=
  { id := 56, podmiot := 4, modalnosc := zakaz, czynnosc := 13,
    warunki := [80], bez := [136], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 698 § 2: wypowiedzenie_dzierzawy_bez_terminow (czynnosc 80) -/
def n_kc_698_2 : Norma :=
  { id := 57, podmiot := 23, modalnosc := uprawnienie, czynnosc := 80,
    warunki := [80, 32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 699: placenie_czynszu_dzierzawnego (czynnosc 38) -/
def n_kc_699_0 : Norma :=
  { id := 58, podmiot := 4, modalnosc := obowiazek, czynnosc := 38,
    warunki := [80], bez := [78], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 700: obnizenie_czynszu_dzierzawnego (czynnosc 10) -/
def n_kc_700_0 : Norma :=
  { id := 59, podmiot := 4, modalnosc := uprawnienie, czynnosc := 10,
    warunki := [80, 144], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 703: wypowiedzenie_dzierzawy_bez_terminow (czynnosc 80) -/
def n_kc_703_0 : Norma :=
  { id := 60, podmiot := 23, modalnosc := uprawnienie, czynnosc := 80,
    warunki := [80, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 703: uprzedzenie_dzierzawcy_przed_wypowiedzeniem (czynnosc 60) -/
def n_kc_703_0b : Norma :=
  { id := 61, podmiot := 23, modalnosc := obowiazek, czynnosc := 60,
    warunki := [80, 148, 127], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 705: zwrot_przedmiotu_dzierzawy (czynnosc 124) -/
def n_kc_705_0 : Norma :=
  { id := 62, podmiot := 4, modalnosc := obowiazek, czynnosc := 124,
    warunki := [80, 120], bez := [37], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 706: zwrot_nakladow_na_zasiewy (czynnosc 122) -/
def n_kc_706_0 : Norma :=
  { id := 63, podmiot := 4, modalnosc := uprawnienie, czynnosc := 122,
    warunki := [80, 15, 128], bez := [43], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 707: placenie_czynszu_dzierzawnego_proporcjonalnego (czynnosc 39) -/
def n_kc_707_0 : Norma :=
  { id := 64, podmiot := 4, modalnosc := obowiazek, czynnosc := 39,
    warunki := [80, 121], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^1: nabycie_rzeczy_od_zbywcy (czynnosc 5) -/
def n_kc_709_1_0 : Norma :=
  { id := 65, podmiot := 5, modalnosc := obowiazek, czynnosc := 5,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^1: oddanie_rzeczy_korzystajacemu (czynnosc 15) -/
def n_kc_709_1_0b : Norma :=
  { id := 66, podmiot := 5, modalnosc := obowiazek, czynnosc := 15,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^1: placenie_rat_leasingowych (czynnosc 40) -/
def n_kc_709_1_0c : Norma :=
  { id := 67, podmiot := 17, modalnosc := obowiazek, czynnosc := 40,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^2: zachowanie_formy_pisemnej_leasingu (czynnosc 92) -/
def n_kc_709_2_0 : Norma :=
  { id := 68, podmiot := 21, modalnosc := obowiazek, czynnosc := 92,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^3: placenie_rat_leasingowych (czynnosc 40) -/
def n_kc_709_3_0 : Norma :=
  { id := 69, podmiot := 17, modalnosc := obowiazek, czynnosc := 40,
    warunki := [81, 61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^4 § 1: wydanie_rzeczy_korzystajacemu_w_stanie_z_chwili_wydania_finansujacemu (czynnosc 74) -/
def n_kc_709_4_1 : Norma :=
  { id := 70, podmiot := 5, modalnosc := obowiazek, czynnosc := 74,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^4 § 2: odpowiedzialnosc_za_przydatnosc_rzeczy (czynnosc 25) -/
def n_kc_709_4_2 : Norma :=
  { id := 71, podmiot := 5, modalnosc := zakaz, czynnosc := 25,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^4 § 3: wydanie_odpisu_umowy_ze_zbywca (czynnosc 73) -/
def n_kc_709_4_3 : Norma :=
  { id := 72, podmiot := 5, modalnosc := obowiazek, czynnosc := 73,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^5 § 2: zawiadomienie_o_utracie_rzeczy (czynnosc 114) -/
def n_kc_709_5_2 : Norma :=
  { id := 73, podmiot := 17, modalnosc := obowiazek, czynnosc := 114,
    warunki := [81, 89], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^5 § 3: zadanie_natychmiastowej_zaplaty_pozostalych_rat (czynnosc 96) -/
def n_kc_709_5_3 : Norma :=
  { id := 74, podmiot := 5, modalnosc := uprawnienie, czynnosc := 96,
    warunki := [81, 103], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^7 § 1: utrzymywanie_rzeczy_w_nalezytym_stanie (czynnosc 63) -/
def n_kc_709_7_1 : Norma :=
  { id := 75, podmiot := 17, modalnosc := obowiazek, czynnosc := 63,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^7 § 2: zawiadomienie_o_koniecznosci_istotnej_naprawy (czynnosc 109) -/
def n_kc_709_7_2 : Norma :=
  { id := 76, podmiot := 17, modalnosc := obowiazek, czynnosc := 109,
    warunki := [81], bez := [129], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^7 § 3: umozliwienie_sprawdzenia_rzeczy (czynnosc 59) -/
def n_kc_709_7_3 : Norma :=
  { id := 77, podmiot := 17, modalnosc := obowiazek, czynnosc := 59,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^8 § 1: odpowiedzialnosc_za_wady_rzeczy (czynnosc 29) -/
def n_kc_709_8_1 : Norma :=
  { id := 78, podmiot := 5, modalnosc := zakaz, czynnosc := 29,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^8 § 1: odpowiedzialnosc_za_wady_rzeczy (czynnosc 29) -/
def n_kc_709_8_1b : Norma :=
  { id := 79, podmiot := 5, modalnosc := obowiazek, czynnosc := 29,
    warunki := [81, 99], bez := [], wyjatkiOd := [78],
    szczegolnaWobec := [] }
/-- art. 709^9: uzywanie_rzeczy_zgodnie_z_umowa_leasingu (czynnosc 68) -/
def n_kc_709_9_0 : Norma :=
  { id := 80, podmiot := 17, modalnosc := obowiazek, czynnosc := 68,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^10: czynienie_zmian_w_rzeczy_leasingowej (czynnosc 1) -/
def n_kc_709_10_0 : Norma :=
  { id := 81, podmiot := 17, modalnosc := zakaz, czynnosc := 1,
    warunki := [81], bez := [134, 140], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^11: wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym (czynnosc 81) -/
def n_kc_709_11_0 : Norma :=
  { id := 82, podmiot := 5, modalnosc := uprawnienie, czynnosc := 81,
    warunki := [81, 31], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^12 § 1: oddanie_rzeczy_leasingowej_osobie_trzeciej (czynnosc 16) -/
def n_kc_709_12_1 : Norma :=
  { id := 83, podmiot := 17, modalnosc := zakaz, czynnosc := 16,
    warunki := [81], bez := [134], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^12 § 2: wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym (czynnosc 81) -/
def n_kc_709_12_2 : Norma :=
  { id := 84, podmiot := 5, modalnosc := uprawnienie, czynnosc := 81,
    warunki := [81, 33], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^13 § 1: placenie_rat_leasingowych (czynnosc 40) -/
def n_kc_709_13_1 : Norma :=
  { id := 85, podmiot := 17, modalnosc := obowiazek, czynnosc := 40,
    warunki := [81], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^13 § 2: wyznaczenie_terminu_dodatkowego_do_zaplaty_zaleglosci (czynnosc 90) -/
def n_kc_709_13_2 : Norma :=
  { id := 86, podmiot := 5, modalnosc := obowiazek, czynnosc := 90,
    warunki := [81, 149], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^13 § 2: wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym (czynnosc 81) -/
def n_kc_709_13_2b : Norma :=
  { id := 87, podmiot := 5, modalnosc := uprawnienie, czynnosc := 81,
    warunki := [81, 149, 2], bez := [91], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^14 § 1: wstapienie_w_stosunek_leasingu (czynnosc 70) -/
def n_kc_709_14_1 : Norma :=
  { id := 88, podmiot := 7, modalnosc := obowiazek, czynnosc := 70,
    warunki := [81, 131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^14 § 2: zawiadomienie_o_zbyciu_rzeczy (czynnosc 116) -/
def n_kc_709_14_2 : Norma :=
  { id := 89, podmiot := 5, modalnosc := obowiazek, czynnosc := 116,
    warunki := [81, 131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^15: zadanie_natychmiastowej_zaplaty_pozostalych_rat (czynnosc 96) -/
def n_kc_709_15_0 : Norma :=
  { id := 90, podmiot := 5, modalnosc := uprawnienie, czynnosc := 96,
    warunki := [81, 112], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 709^16: zadanie_przeniesienia_wlasnosci_rzeczy_po_leasingu (czynnosc 99) -/
def n_kc_709_16_0 : Norma :=
  { id := 91, podmiot := 17, modalnosc := uprawnienie, czynnosc := 99,
    warunki := [81, 146, 88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 710: zezwolenie_na_bezplatne_uzywanie_rzeczy (czynnosc 118) -/
def n_kc_710_0 : Norma :=
  { id := 92, podmiot := 22, modalnosc := obowiazek, czynnosc := 118,
    warunki := [86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 711: naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach (czynnosc 7) -/
def n_kc_711_0 : Norma :=
  { id := 93, podmiot := 22, modalnosc := obowiazek, czynnosc := 7,
    warunki := [86, 63, 92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 711: naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach (czynnosc 7) -/
def n_kc_711_0b : Norma :=
  { id := 94, podmiot := 22, modalnosc := zakaz, czynnosc := 7,
    warunki := [86, 3], bez := [], wyjatkiOd := [93],
    szczegolnaWobec := [] }
/-- art. 712 § 2: oddanie_rzeczy_uzyczonej_osobie_trzeciej (czynnosc 18) -/
def n_kc_712_2 : Norma :=
  { id := 95, podmiot := 0, modalnosc := zakaz, czynnosc := 18,
    warunki := [86], bez := [135], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 713: ponoszenie_zwyklych_kosztow_utrzymania (czynnosc 45) -/
def n_kc_713_0 : Norma :=
  { id := 96, podmiot := 0, modalnosc := obowiazek, czynnosc := 45,
    warunki := [86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 714: odpowiedzialnosc_za_przypadkowa_utrate_rzeczy (czynnosc 26) -/
def n_kc_714_0 : Norma :=
  { id := 97, podmiot := 0, modalnosc := obowiazek, czynnosc := 26,
    warunki := [86, 93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 716: zadanie_zwrotu_rzeczy_uzyczonej (czynnosc 103) -/
def n_kc_716_0 : Norma :=
  { id := 98, podmiot := 22, modalnosc := uprawnienie, czynnosc := 103,
    warunki := [86, 93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 718 § 1: zwrot_rzeczy_uzyczonej_w_stanie_niepogorszonym (czynnosc 125) -/
def n_kc_718_1 : Norma :=
  { id := 99, podmiot := 0, modalnosc := obowiazek, czynnosc := 125,
    warunki := [86, 123], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720 § 1: przeniesienie_wlasnosci_przedmiotu_pozyczki (czynnosc 48) -/
def n_kc_720_1 : Norma :=
  { id := 100, podmiot := 2, modalnosc := obowiazek, czynnosc := 48,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720 § 1: zwrot_pozyczki (czynnosc 123) -/
def n_kc_720_1b : Norma :=
  { id := 101, podmiot := 1, modalnosc := obowiazek, czynnosc := 123,
    warunki := [85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720 § 2: zachowanie_formy_dokumentowej_pozyczki (czynnosc 91) -/
def n_kc_720_2 : Norma :=
  { id := 102, podmiot := 21, modalnosc := obowiazek, czynnosc := 91,
    warunki := [85, 100], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720^2 § 1: pobranie_pozaodsetkowych_kosztow_ponad_limit (czynnosc 41) -/
def n_kc_720_2_1 : Norma :=
  { id := 103, podmiot := 2, modalnosc := zakaz, czynnosc := 41,
    warunki := [85, 48], bez := [52], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720^2 § 2: pobranie_pozaodsetkowych_kosztow_ponad_limit (czynnosc 41) -/
def n_kc_720_2_2 : Norma :=
  { id := 104, podmiot := 2, modalnosc := zakaz, czynnosc := 41,
    warunki := [85, 48, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720^4: informacja_o_kosztach_przed_zawarciem_umowy (czynnosc 3) -/
def n_kc_720_4_0 : Norma :=
  { id := 105, podmiot := 2, modalnosc := obowiazek, czynnosc := 3,
    warunki := [85, 48], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 720^5 § 1: zadanie_odsetek_za_okres_po_splacie (czynnosc 97) -/
def n_kc_720_5_1 : Norma :=
  { id := 106, podmiot := 2, modalnosc := zakaz, czynnosc := 97,
    warunki := [85, 48, 72], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 721: odstapienie_od_umowy_pozyczki_z_powodu_stanu_majatkowego (czynnosc 34) -/
def n_kc_721_0 : Norma :=
  { id := 107, podmiot := 2, modalnosc := uprawnienie, czynnosc := 34,
    warunki := [85, 150], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 721: odstapienie_od_umowy_pozyczki_z_powodu_stanu_majatkowego (czynnosc 34) -/
def n_kc_721_0b : Norma :=
  { id := 108, podmiot := 2, modalnosc := zakaz, czynnosc := 34,
    warunki := [85, 7], bez := [], wyjatkiOd := [107],
    szczegolnaWobec := [] }
/-- art. 723: zwrot_pozyczki (czynnosc 123) -/
def n_kc_723_0 : Norma :=
  { id := 109, podmiot := 1, modalnosc := obowiazek, czynnosc := 123,
    warunki := [85, 115], bez := [79], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 724: naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach_pozyczki (czynnosc 8) -/
def n_kc_724_0 : Norma :=
  { id := 110, podmiot := 2, modalnosc := obowiazek, czynnosc := 8,
    warunki := [85, 66, 8], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 724: naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach_pozyczki (czynnosc 8) -/
def n_kc_724_0b : Norma :=
  { id := 111, podmiot := 2, modalnosc := zakaz, czynnosc := 8,
    warunki := [85, 3], bez := [], wyjatkiOd := [110],
    szczegolnaWobec := [] }
/-- art. 734 § 1: dokonanie_czynnosci_prawnej_dla_dajacego_zlecenie (czynnosc 2) -/
def n_kc_734_1 : Norma :=
  { id := 112, podmiot := 20, modalnosc := obowiazek, czynnosc := 2,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 735 § 1: zaplata_wynagrodzenia_za_zlecenie (czynnosc 107) -/
def n_kc_735_1 : Norma :=
  { id := 113, podmiot := 3, modalnosc := obowiazek, czynnosc := 107,
    warunki := [87], bez := [145], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 737: odstapienie_od_wskazanego_sposobu_wykonania (czynnosc 36) -/
def n_kc_737_0 : Norma :=
  { id := 114, podmiot := 20, modalnosc := uprawnienie, czynnosc := 36,
    warunki := [87, 90], bez := [21], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 738 § 1: powierzenie_wykonania_zlecenia_osobie_trzeciej (czynnosc 47) -/
def n_kc_738_1 : Norma :=
  { id := 115, podmiot := 20, modalnosc := uprawnienie, czynnosc := 47,
    warunki := [87, 46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 738 § 1: zawiadomienie_o_zastepcy (czynnosc 115) -/
def n_kc_738_1b : Norma :=
  { id := 116, podmiot := 20, modalnosc := obowiazek, czynnosc := 115,
    warunki := [87, 45], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740: informowanie_o_przebiegu_sprawy (czynnosc 4) -/
def n_kc_740_0 : Norma :=
  { id := 117, podmiot := 20, modalnosc := obowiazek, czynnosc := 4,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 740: zlozenie_sprawozdania (czynnosc 119) -/
def n_kc_740_0b : Norma :=
  { id := 118, podmiot := 20, modalnosc := obowiazek, czynnosc := 119,
    warunki := [87, 104], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 741: uzywanie_rzeczy_i_pieniedzy_dajacego_zlecenie (czynnosc 66) -/
def n_kc_741_0 : Norma :=
  { id := 119, podmiot := 20, modalnosc := zakaz, czynnosc := 66,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 742: zwrot_wydatkow_przyjmujacemu_zlecenie (czynnosc 127) -/
def n_kc_742_0 : Norma :=
  { id := 120, podmiot := 3, modalnosc := obowiazek, czynnosc := 127,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 743: udzielenie_zaliczki (czynnosc 58) -/
def n_kc_743_0 : Norma :=
  { id := 121, podmiot := 3, modalnosc := obowiazek, czynnosc := 58,
    warunki := [87, 105, 118], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 744: zaplata_wynagrodzenia_za_zlecenie (czynnosc 107) -/
def n_kc_744_0 : Norma :=
  { id := 122, podmiot := 3, modalnosc := obowiazek, czynnosc := 107,
    warunki := [87, 138, 139], bez := [38], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 1: wypowiedzenie_zlecenia (czynnosc 87) -/
def n_kc_746_1 : Norma :=
  { id := 123, podmiot := 3, modalnosc := uprawnienie, czynnosc := 87,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 2: wypowiedzenie_zlecenia (czynnosc 87) -/
def n_kc_746_2 : Norma :=
  { id := 124, podmiot := 20, modalnosc := uprawnienie, czynnosc := 87,
    warunki := [87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 746 § 3: zrzeczenie_sie_z_gory_wypowiedzenia_z_waznych_powodow (czynnosc 121) -/
def n_kc_746_3 : Norma :=
  { id := 125, podmiot := 21, modalnosc := zakaz, czynnosc := 121,
    warunki := [87, 116], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 627: wykonanie_dziela (czynnosc 77) -/
def n_kc_627_0 : Norma :=
  { id := 126, podmiot := 19, modalnosc := obowiazek, czynnosc := 77,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 627: zaplata_wynagrodzenia_za_dzielo (czynnosc 106) -/
def n_kc_627_0b : Norma :=
  { id := 127, podmiot := 26, modalnosc := obowiazek, czynnosc := 106,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 629: zadanie_zmiany_wynagrodzenia_kosztorysowego (czynnosc 102) -/
def n_kc_629_0 : Norma :=
  { id := 128, podmiot := 21, modalnosc := uprawnienie, czynnosc := 102,
    warunki := [83, 108, 141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 630 § 1: zadanie_podwyzszenia_wynagrodzenia (czynnosc 98) -/
def n_kc_630_1 : Norma :=
  { id := 129, podmiot := 19, modalnosc := uprawnienie, czynnosc := 98,
    warunki := [83, 108, 50, 133], bez := [110], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 630 § 1: zadanie_podwyzszenia_wynagrodzenia (czynnosc 98) -/
def n_kc_630_1b : Norma :=
  { id := 130, podmiot := 19, modalnosc := uprawnienie, czynnosc := 98,
    warunki := [83, 108, 50, 132], bez := [110, 20], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 630 § 2: zadanie_podwyzszenia_wynagrodzenia (czynnosc 98) -/
def n_kc_630_2 : Norma :=
  { id := 131, podmiot := 19, modalnosc := zakaz, czynnosc := 98,
    warunki := [83, 49], bez := [], wyjatkiOd := [129, 130],
    szczegolnaWobec := [] }
/-- art. 631: odstapienie_od_umowy_o_dzielo_przy_znacznym_podwyzszeniu_wynagrodzenia (czynnosc 33) -/
def n_kc_631_0 : Norma :=
  { id := 132, podmiot := 26, modalnosc := uprawnienie, czynnosc := 33,
    warunki := [83, 108, 143], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 632 § 1: zadanie_podwyzszenia_wynagrodzenia (czynnosc 98) -/
def n_kc_632_1 : Norma :=
  { id := 133, podmiot := 19, modalnosc := zakaz, czynnosc := 98,
    warunki := [83, 110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 633: uzycie_materialow_zamawiajacego_i_rozliczenie (czynnosc 65) -/
def n_kc_633_0 : Norma :=
  { id := 134, podmiot := 19, modalnosc := obowiazek, czynnosc := 65,
    warunki := [83, 19], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 634: zawiadomienie_o_przeszkodach_w_wykonaniu_dziela (czynnosc 111) -/
def n_kc_634_0 : Norma :=
  { id := 135, podmiot := 19, modalnosc := obowiazek, czynnosc := 111,
    warunki := [83, 18], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 635: odstapienie_od_umowy_o_dzielo_przy_opoznieniu (czynnosc 31) -/
def n_kc_635_0 : Norma :=
  { id := 136, podmiot := 26, modalnosc := uprawnienie, czynnosc := 31,
    warunki := [83, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 636 § 1: wezwanie_do_zmiany_sposobu_wykonania_dziela (czynnosc 69) -/
def n_kc_636_1 : Norma :=
  { id := 137, podmiot := 26, modalnosc := uprawnienie, czynnosc := 69,
    warunki := [83, 12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 636 § 1: odstapienie_od_umowy_o_dzielo_przy_wadliwym_wykonaniu (czynnosc 32) -/
def n_kc_636_1b : Norma :=
  { id := 138, podmiot := 26, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [83, 12, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 636^1: stosowanie_przepisow_o_sprzedazy_konsumenckiej_do_dziela (czynnosc 55) -/
def n_kc_636_1_0 : Norma :=
  { id := 139, podmiot := 9, modalnosc := definicja, czynnosc := 55,
    warunki := [83, 17], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 638 § 1: odpowiedzialnosc_za_wady_dziela (czynnosc 28) -/
def n_kc_638_1 : Norma :=
  { id := 140, podmiot := 19, modalnosc := obowiazek, czynnosc := 28,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 638 § 1: odpowiedzialnosc_za_wady_dziela (czynnosc 28) -/
def n_kc_638_1b : Norma :=
  { id := 141, podmiot := 19, modalnosc := zakaz, czynnosc := 28,
    warunki := [83, 95], bez := [], wyjatkiOd := [141],
    szczegolnaWobec := [] }
/-- art. 639: odmowa_zaplaty_wynagrodzenia_mimo_niewykonania_dziela (czynnosc 23) -/
def n_kc_639_0 : Norma :=
  { id := 142, podmiot := 26, modalnosc := zakaz, czynnosc := 23,
    warunki := [83, 55, 54], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 640: wyznaczenie_terminu_do_wspoldzialania (czynnosc 89) -/
def n_kc_640_0 : Norma :=
  { id := 143, podmiot := 19, modalnosc := uprawnienie, czynnosc := 89,
    warunki := [83], bez := [101], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 641 § 1: ponoszenie_niebezpieczenstwa_utraty_materialu (czynnosc 44) -/
def n_kc_641_1 : Norma :=
  { id := 144, podmiot := 6, modalnosc := obowiazek, czynnosc := 44,
    warunki := [83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 641 § 2: zadanie_wynagrodzenia_za_zniszczone_dzielo (czynnosc 100) -/
def n_kc_641_2 : Norma :=
  { id := 145, podmiot := 19, modalnosc := uprawnienie, czynnosc := 100,
    warunki := [83, 14, 56], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 642 § 1: zaplata_wynagrodzenia_za_dzielo (czynnosc 106) -/
def n_kc_642_1 : Norma :=
  { id := 146, podmiot := 26, modalnosc := obowiazek, czynnosc := 106,
    warunki := [83, 35], bez := [37], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 642 § 2: zaplata_wynagrodzenia_za_dzielo (czynnosc 106) -/
def n_kc_642_2 : Norma :=
  { id := 147, podmiot := 26, modalnosc := obowiazek, czynnosc := 106,
    warunki := [83, 11, 109, 71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [146] }
/-- art. 643: odebranie_dziela (czynnosc 20) -/
def n_kc_643_0 : Norma :=
  { id := 148, podmiot := 26, modalnosc := obowiazek, czynnosc := 20,
    warunki := [83, 57], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 644: odstapienie_od_umowy_o_dzielo_przed_ukonczeniem (czynnosc 30) -/
def n_kc_644_0 : Norma :=
  { id := 149, podmiot := 26, modalnosc := uprawnienie, czynnosc := 30,
    warunki := [83, 10], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 645 § 1: rozwiazanie_umowy_o_dzielo_wskutek_smierci_przyjmujacego (czynnosc 51) -/
def n_kc_645_1 : Norma :=
  { id := 150, podmiot := 15, modalnosc := definicja, czynnosc := 51,
    warunki := [83, 13, 69], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647: oddanie_obiektu (czynnosc 12) -/
def n_kc_647_0 : Norma :=
  { id := 151, podmiot := 24, modalnosc := obowiazek, czynnosc := 12,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647: przygotowanie_robot_przez_inwestora (czynnosc 49) -/
def n_kc_647_0b : Norma :=
  { id := 152, podmiot := 16, modalnosc := obowiazek, czynnosc := 49,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647: odebranie_obiektu_i_zaplata_wynagrodzenia (czynnosc 21) -/
def n_kc_647_0c : Norma :=
  { id := 153, podmiot := 16, modalnosc := obowiazek, czynnosc := 21,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647^1 § 1: solidarna_odpowiedzialnosc_za_wynagrodzenie_podwykonawcy (czynnosc 53) -/
def n_kc_647_1_1 : Norma :=
  { id := 154, podmiot := 16, modalnosc := obowiazek, czynnosc := 53,
    warunki := [84, 59], bez := [73], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647^1 § 3: zaplata_wynagrodzenia_podwykonawcy_w_wysokosci_z_umowy (czynnosc 105) -/
def n_kc_647_1_3 : Norma :=
  { id := 155, podmiot := 16, modalnosc := obowiazek, czynnosc := 105,
    warunki := [84, 59], bez := [51], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 647^1 § 6: postanowienia_sprzeczne_z_przepisami_o_odpowiedzialnosci_inwestora (czynnosc 46) -/
def n_kc_647_1_6 : Norma :=
  { id := 156, podmiot := 21, modalnosc := zakaz, czynnosc := 46,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 648 § 1: stwierdzenie_umowy_o_roboty_budowlane_pismem (czynnosc 57) -/
def n_kc_648_1 : Norma :=
  { id := 157, podmiot := 21, modalnosc := obowiazek, czynnosc := 57,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 651: zawiadomienie_o_przeszkodach_w_wykonaniu_robot (czynnosc 112) -/
def n_kc_651_0 : Norma :=
  { id := 158, podmiot := 24, modalnosc := obowiazek, czynnosc := 112,
    warunki := [84, 9], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 654: przyjmowanie_robot_czesciowo (czynnosc 50) -/
def n_kc_654_0 : Norma :=
  { id := 159, podmiot := 16, modalnosc := obowiazek, czynnosc := 50,
    warunki := [84, 117], bez := [36], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 649^2 § 1: wylaczenie_lub_ograniczenie_prawa_do_gwarancji_zaplaty (czynnosc 79) -/
def n_kc_649_2_1 : Norma :=
  { id := 160, podmiot := 21, modalnosc := zakaz, czynnosc := 79,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 649^3 § 1: zadanie_gwarancji_zaplaty (czynnosc 94) -/
def n_kc_649_3_1 : Norma :=
  { id := 161, podmiot := 24, modalnosc := uprawnienie, czynnosc := 94,
    warunki := [84], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 649^4 § 1: odstapienie_od_umowy_z_winy_inwestora (czynnosc 35) -/
def n_kc_649_4_1 : Norma :=
  { id := 162, podmiot := 24, modalnosc := uprawnienie, czynnosc := 35,
    warunki := [84], bez := [16], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 649^4 § 3: odmowa_zaplaty_wynagrodzenia_mimo_niewykonania_robot (czynnosc 24) -/
def n_kc_649_4_3 : Norma :=
  { id := 163, podmiot := 16, modalnosc := zakaz, czynnosc := 24,
    warunki := [84, 106, 53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 655: zadanie_wynagrodzenia_za_zniszczony_obiekt (czynnosc 101) -/
def n_kc_655_0 : Norma :=
  { id := 164, podmiot := 24, modalnosc := uprawnienie, czynnosc := 101,
    warunki := [84, 34, 107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy KC art. 535–602 (kolejność jak w data/norms/kc_535_602.json). -/
def normyKC : List Norma :=
  [n_kc_659_1,
   n_kc_659_1b,
   n_kc_660_0,
   n_kc_662_1,
   n_kc_662_1b,
   n_kc_662_2,
   n_kc_662_3,
   n_kc_663_0,
   n_kc_663_0b,
   n_kc_664_1,
   n_kc_664_2,
   n_kc_664_3,
   n_kc_664_3b,
   n_kc_665_0,
   n_kc_666_1,
   n_kc_666_2,
   n_kc_667_1,
   n_kc_667_2,
   n_kc_668_1,
   n_kc_668_1b,
   n_kc_669_1,
   n_kc_669_2,
   n_kc_670_1,
   n_kc_671_2,
   n_kc_672_0,
   n_kc_673_1,
   n_kc_673_2,
   n_kc_673_3,
   n_kc_675_1,
   n_kc_675_2,
   n_kc_676_0,
   n_kc_678_1,
   n_kc_678_1b,
   n_kc_678_2,
   n_kc_679_1,
   n_kc_679_2,
   n_kc_681_0,
   n_kc_682_0,
   n_kc_683_0,
   n_kc_684_0,
   n_kc_685_0,
   n_kc_685_1_0,
   n_kc_687_0,
   n_kc_688_0,
   n_kc_688_1_1,
   n_kc_688_2_0,
   n_kc_688_2_0b,
   n_kc_691_1,
   n_kc_691_3,
   n_kc_691_4,
   n_kc_692_0,
   n_kc_693_1,
   n_kc_693_1b,
   n_kc_696_0,
   n_kc_696_0b,
   n_kc_697_0,
   n_kc_698_1,
   n_kc_698_2,
   n_kc_699_0,
   n_kc_700_0,
   n_kc_703_0,
   n_kc_703_0b,
   n_kc_705_0,
   n_kc_706_0,
   n_kc_707_0,
   n_kc_709_1_0,
   n_kc_709_1_0b,
   n_kc_709_1_0c,
   n_kc_709_2_0,
   n_kc_709_3_0,
   n_kc_709_4_1,
   n_kc_709_4_2,
   n_kc_709_4_3,
   n_kc_709_5_2,
   n_kc_709_5_3,
   n_kc_709_7_1,
   n_kc_709_7_2,
   n_kc_709_7_3,
   n_kc_709_8_1,
   n_kc_709_8_1b,
   n_kc_709_9_0,
   n_kc_709_10_0,
   n_kc_709_11_0,
   n_kc_709_12_1,
   n_kc_709_12_2,
   n_kc_709_13_1,
   n_kc_709_13_2,
   n_kc_709_13_2b,
   n_kc_709_14_1,
   n_kc_709_14_2,
   n_kc_709_15_0,
   n_kc_709_16_0,
   n_kc_710_0,
   n_kc_711_0,
   n_kc_711_0b,
   n_kc_712_2,
   n_kc_713_0,
   n_kc_714_0,
   n_kc_716_0,
   n_kc_718_1,
   n_kc_720_1,
   n_kc_720_1b,
   n_kc_720_2,
   n_kc_720_2_1,
   n_kc_720_2_2,
   n_kc_720_4_0,
   n_kc_720_5_1,
   n_kc_721_0,
   n_kc_721_0b,
   n_kc_723_0,
   n_kc_724_0,
   n_kc_724_0b,
   n_kc_734_1,
   n_kc_735_1,
   n_kc_737_0,
   n_kc_738_1,
   n_kc_738_1b,
   n_kc_740_0,
   n_kc_740_0b,
   n_kc_741_0,
   n_kc_742_0,
   n_kc_743_0,
   n_kc_744_0,
   n_kc_746_1,
   n_kc_746_2,
   n_kc_746_3,
   n_kc_627_0,
   n_kc_627_0b,
   n_kc_629_0,
   n_kc_630_1,
   n_kc_630_1b,
   n_kc_630_2,
   n_kc_631_0,
   n_kc_632_1,
   n_kc_633_0,
   n_kc_634_0,
   n_kc_635_0,
   n_kc_636_1,
   n_kc_636_1b,
   n_kc_636_1_0,
   n_kc_638_1,
   n_kc_638_1b,
   n_kc_639_0,
   n_kc_640_0,
   n_kc_641_1,
   n_kc_641_2,
   n_kc_642_1,
   n_kc_642_2,
   n_kc_643_0,
   n_kc_644_0,
   n_kc_645_1,
   n_kc_647_0,
   n_kc_647_0b,
   n_kc_647_0c,
   n_kc_647_1_1,
   n_kc_647_1_3,
   n_kc_647_1_6,
   n_kc_648_1,
   n_kc_651_0,
   n_kc_654_0,
   n_kc_649_2_1,
   n_kc_649_3_1,
   n_kc_649_4_1,
   n_kc_649_4_3,
   n_kc_655_0]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kc-664-1 vs kc-664-3 (obnizenie_czynszu_z_powodu_wad). Prawdziwe fakty: najemca_wiedzial_o_wadach_przy_zawarciu_umowy, umowa_najmu, wady_ograniczajace_przydatnosc_rzeczy. -/
def swiat_1 : List Nat := [29, 82, 97]
theorem konfliktSurowy_1 : konflikt n_kc_664_1 n_kc_664_3 swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kc_664_1 n_kc_664_3 swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_wyjatek): kc-664-2 vs kc-664-3b (wypowiedzenie_najmu_bez_terminow). Prawdziwe fakty: najemca_wiedzial_o_wadach_przy_zawarciu_umowy, umowa_najmu, wady_uniemozliwiajace_uzywanie_rzeczy. -/
def swiat_2 : List Nat := [29, 82, 98]
theorem konfliktSurowy_2 : konflikt n_kc_664_2 n_kc_664_3b swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_kc_664_2 n_kc_664_3b swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_wyjatek): kc-664-3b vs kc-682-0 (wypowiedzenie_najmu_bez_terminow). Prawdziwe fakty: najem_lokalu, najemca_wiedzial_o_wadach_przy_zawarciu_umowy, umowa_najmu, wady_lokalu_zagrazajace_zdrowiu. -/
def swiat_3 : List Nat := [22, 29, 82, 96]
theorem konfliktSurowy_3 : konflikt n_kc_664_3b n_kc_682_0 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_kc_664_3b n_kc_682_0 swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_lex_specialis): kc-668-1 vs kc-688_2-0 (oddanie_rzeczy_osobie_trzeciej). Prawdziwe fakty: najem_lokalu, umowa_najmu. -/
def swiat_4 : List Nat := [22, 82]
theorem konfliktSurowy_4 : konflikt n_kc_668_1 n_kc_688_2_0 swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_kc_668_1 n_kc_688_2_0 swiat_4 = false := by decide

/-- Świat dla kandydata 5 (pozorna_lex_specialis): kc-673-2 vs kc-688-0 (wypowiedzenie_najmu_na_miesiac_naprzod). Prawdziwe fakty: czas_najmu_nieoznaczony, czynsz_platny_miesiecznie, najem_lokalu, umowa_najmu. -/
def swiat_5 : List Nat := [4, 6, 22, 82]
theorem konfliktSurowy_5 : konflikt n_kc_673_2 n_kc_688_0 swiat_5 = true := by decide
theorem pozorny_5 : konfliktPelny normyKC n_kc_673_2 n_kc_688_0 swiat_5 = false := by decide

/-- Świat dla kandydata 6 (pozorna_wyjatek): kc-678-1b vs kc-678-2 (wypowiedzenie_najmu_przez_nabywce). Prawdziwe fakty: najem_na_czas_oznaczony_z_forma_pisemna_i_data_pewna, rzecz_wydana_najemcy, umowa_najmu, zbycie_rzeczy_najetej_w_czasie_najmu. -/
def swiat_6 : List Nat := [25, 64, 82, 130]
theorem konfliktSurowy_6 : konflikt n_kc_678_1b n_kc_678_2 swiat_6 = true := by decide
theorem pozorny_6 : konfliktPelny normyKC n_kc_678_1b n_kc_678_2 swiat_6 = false := by decide

/-- Świat dla kandydata 7 (pozorna_lex_specialis): kc-678-1b vs kc-692-0 (wypowiedzenie_najmu_przez_nabywce). Prawdziwe fakty: najem_lokalu_mieszkalnego, najemca_objal_lokal, umowa_najmu, zbycie_rzeczy_najetej_w_czasie_najmu. -/
def swiat_7 : List Nat := [23, 27, 82, 130]
theorem konfliktSurowy_7 : konflikt n_kc_678_1b n_kc_692_0 swiat_7 = true := by decide
theorem pozorny_7 : konfliktPelny normyKC n_kc_678_1b n_kc_692_0 swiat_7 = false := by decide

/-- Świat dla kandydata 8 (pozorna_wyjatek): kc-688_2-0 vs kc-688_2-0b (oddanie_rzeczy_osobie_trzeciej). Prawdziwe fakty: najem_lokalu, osoba_trzecia_jest_alimentowana_przez_najemce, umowa_najmu. -/
def swiat_8 : List Nat := [22, 42, 82]
theorem konfliktSurowy_8 : konflikt n_kc_688_2_0 n_kc_688_2_0b swiat_8 = true := by decide
theorem pozorny_8 : konfliktPelny normyKC n_kc_688_2_0 n_kc_688_2_0b swiat_8 = false := by decide

/-- Świat dla kandydata 9 (pozorna_wyjatek): kc-709_8-1 vs kc-709_8-1b (odpowiedzialnosc_za_wady_rzeczy). Prawdziwe fakty: umowa_leasingu, wady_z_okolicznosci_obciazajacych_finansujacego. -/
def swiat_9 : List Nat := [81, 99]
theorem konfliktSurowy_9 : konflikt n_kc_709_8_1 n_kc_709_8_1b swiat_9 = true := by decide
theorem pozorny_9 : konfliktPelny normyKC n_kc_709_8_1 n_kc_709_8_1b swiat_9 = false := by decide

/-- Świat dla kandydata 10 (pozorna_wyjatek): kc-711-0 vs kc-711-0b (naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach). Prawdziwe fakty: bioracy_mogl_latwo_zauwazyc_wade, rzecz_uzyczona_ma_wady, umowa_uzyczenia, uzyczajacy_wiedzial_o_wadach. -/
def swiat_10 : List Nat := [3, 63, 86, 92]
theorem konfliktSurowy_10 : konflikt n_kc_711_0 n_kc_711_0b swiat_10 = true := by decide
theorem pozorny_10 : konfliktPelny normyKC n_kc_711_0 n_kc_711_0b swiat_10 = false := by decide

/-- Świat dla kandydata 11 (pozorna_wyjatek): kc-721-0 vs kc-721-0b (odstapienie_od_umowy_pozyczki_z_powodu_stanu_majatkowego). Prawdziwe fakty: dajacy_wiedzial_lub_mogl_sie_dowiedziec_o_stanie_majatkowym, umowa_pozyczki, zwrot_pozyczki_watpliwy_z_powodu_stanu_majatkowego. -/
def swiat_11 : List Nat := [7, 85, 150]
theorem konfliktSurowy_11 : konflikt n_kc_721_0 n_kc_721_0b swiat_11 = true := by decide
theorem pozorny_11 : konfliktPelny normyKC n_kc_721_0 n_kc_721_0b swiat_11 = false := by decide

/-- Świat dla kandydata 12 (pozorna_wyjatek): kc-724-0 vs kc-724-0b (naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach_pozyczki). Prawdziwe fakty: bioracy_mogl_latwo_zauwazyc_wade, dajacy_wiedzial_o_wadach, rzeczy_maja_wady, umowa_pozyczki. -/
def swiat_12 : List Nat := [3, 8, 66, 85]
theorem konfliktSurowy_12 : konflikt n_kc_724_0 n_kc_724_0b swiat_12 = true := by decide
theorem pozorny_12 : konfliktPelny normyKC n_kc_724_0 n_kc_724_0b swiat_12 = false := by decide

/-- Świat dla kandydata 13 (pozorna_wyjatek): kc-630-1 vs kc-630-2 (zadanie_podwyzszenia_wynagrodzenia). Prawdziwe fakty: prace_dodatkowe_wykonane_bez_zgody_zamawiajacego, prace_nieprzewidziane_w_zestawieniu, umowa_o_dzielo, wynagrodzenie_kosztorysowe, zestawienie_sporzadzil_zamawiajacy. -/
def swiat_13 : List Nat := [49, 50, 83, 108, 133]
theorem konfliktSurowy_13 : konflikt n_kc_630_1 n_kc_630_2 swiat_13 = true := by decide
theorem pozorny_13 : konfliktPelny normyKC n_kc_630_1 n_kc_630_2 swiat_13 = false := by decide

/-- Świat dla kandydata 14 (pozorna_wyjatek): kc-630-1b vs kc-630-2 (zadanie_podwyzszenia_wynagrodzenia). Prawdziwe fakty: prace_dodatkowe_wykonane_bez_zgody_zamawiajacego, prace_nieprzewidziane_w_zestawieniu, umowa_o_dzielo, wynagrodzenie_kosztorysowe, zestawienie_sporzadzil_przyjmujacy. -/
def swiat_14 : List Nat := [49, 50, 83, 108, 132]
theorem konfliktSurowy_14 : konflikt n_kc_630_1b n_kc_630_2 swiat_14 = true := by decide
theorem pozorny_14 : konfliktPelny normyKC n_kc_630_1b n_kc_630_2 swiat_14 = false := by decide

/-- Świat dla kandydata 15 (pozorna_wyjatek): kc-638-1 vs kc-638-1b (odpowiedzialnosc_za_wady_dziela). Prawdziwe fakty: umowa_o_dzielo, wada_z_materialu_dostarczonego_przez_zamawiajacego. -/
def swiat_15 : List Nat := [83, 95]
theorem konfliktSurowy_15 : konflikt n_kc_638_1 n_kc_638_1b swiat_15 = true := by decide
theorem pozorny_15 : konfliktPelny normyKC n_kc_638_1 n_kc_638_1b swiat_15 = false := by decide

end PlLaw.UmowyKC
