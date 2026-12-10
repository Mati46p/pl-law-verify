import PlLaw.Norms

/-! Wygenerowane przez tools/gen_norms_lean.py z data/norms/kc_535_602.json. Nie edytować ręcznie.

Podmioty: 0=inny:bank_kredytujacy, 1=inny:gwarant, 2=inny:ogol_adresatow, 3=inny:uprawniony_do_pierwokupu, 4=inny:uprawniony_z_gwarancji, 5=inny:wierzyciel_roszczenia_o_roznice_ceny, 6=inny:wierzyciel_roszczenia_ze_sprzedazy, 7=inny:wspoluprawniony_do_odkupu, 8=inny:zobowiazany_z_pierwokupu, 9=kupujący, 10=sprzedawca, 11=strony, 12=sąd
-/

namespace PlLaw

open Modalnosc

/-- art. 535 § 1: przeniesienie_wlasnosci (czynnosc 54) -/
def n_kc_535_1 : Norma :=
  { id := 0, podmiot := 10, modalnosc := obowiazek, czynnosc := 54,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 535 § 1: wydanie_rzeczy (czynnosc 110) -/
def n_kc_535_1b : Norma :=
  { id := 1, podmiot := 10, modalnosc := obowiazek, czynnosc := 110,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 535 § 1: odebranie_rzeczy (czynnosc 20) -/
def n_kc_535_1c : Norma :=
  { id := 2, podmiot := 9, modalnosc := obowiazek, czynnosc := 20,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 535 § 1: zaplata_ceny (czynnosc 151) -/
def n_kc_535_1d : Norma :=
  { id := 3, podmiot := 9, modalnosc := obowiazek, czynnosc := 151,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 536 § 1: okreslenie_ceny_przez_wskazanie_podstaw (czynnosc 34) -/
def n_kc_536_1 : Norma :=
  { id := 4, podmiot := 11, modalnosc := uprawnienie, czynnosc := 34,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 536 § 2: wykladnia_ceny_wedlug_stosunkow_danego_rodzaju (czynnosc 114) -/
def n_kc_536_2 : Norma :=
  { id := 5, podmiot := 12, modalnosc := definicja, czynnosc := 114,
    warunki := [119, 10, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 537 § 1: stosowanie_ceny_sztywnej (czynnosc 79) -/
def n_kc_537_1 : Norma :=
  { id := 6, podmiot := 11, modalnosc := obowiazek, czynnosc := 79,
    warunki := [119, 164], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 537 § 2: zwrot_roznicy_ceny (czynnosc 171) -/
def n_kc_537_2 : Norma :=
  { id := 7, podmiot := 10, modalnosc := obowiazek, czynnosc := 171,
    warunki := [119, 164, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 537 § 3: zaplata_ceny (czynnosc 151) -/
def n_kc_537_3 : Norma :=
  { id := 8, podmiot := 9, modalnosc := obowiazek, czynnosc := 151,
    warunki := [119, 164, 121, 94, 176], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 537 § 3: odstapienie_od_umowy_o_cenie_sztywnej (czynnosc 29) -/
def n_kc_537_3b : Norma :=
  { id := 9, podmiot := 9, modalnosc := uprawnienie, czynnosc := 29,
    warunki := [119, 164, 121], bez := [94], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 538: odmowa_zaplaty_ceny_wyzszej_od_maksymalnej (czynnosc 25) -/
def n_kc_538_0 : Norma :=
  { id := 10, podmiot := 9, modalnosc := uprawnienie, czynnosc := 25,
    warunki := [119, 162, 12], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 538: zwrot_roznicy_ceny (czynnosc 171) -/
def n_kc_538_0b : Norma :=
  { id := 11, podmiot := 10, modalnosc := obowiazek, czynnosc := 171,
    warunki := [119, 162, 7], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 539: roszczenie_o_doplate_roznicy_ceny (czynnosc 57) -/
def n_kc_539_0 : Norma :=
  { id := 12, podmiot := 10, modalnosc := uprawnienie, czynnosc := 57,
    warunki := [119, 163, 6], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 540 § 1: stosowanie_przepisow_o_cenie_wynikowej (czynnosc 80) -/
def n_kc_540_1 : Norma :=
  { id := 13, podmiot := 2, modalnosc := definicja, czynnosc := 80,
    warunki := [119, 11], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 540 § 2: ustalenie_ceny_wynikowej (czynnosc 92) -/
def n_kc_540_2 : Norma :=
  { id := 14, podmiot := 12, modalnosc := kompetencja, czynnosc := 92,
    warunki := [119, 11, 95], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 541: przedawnienie_roszczenia_o_roznice_ceny (czynnosc 47) -/
def n_kc_541_0 : Norma :=
  { id := 15, podmiot := 5, modalnosc := definicja, czynnosc := 47,
    warunki := [119, 73], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 543: kwalifikacja_wystawienia_rzeczy_jako_oferty (czynnosc 11) -/
def n_kc_543_0 : Norma :=
  { id := 16, podmiot := 2, modalnosc := definicja, czynnosc := 11,
    warunki := [152], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 543^1 § 1: wydanie_rzeczy (czynnosc 110) -/
def n_kc_543_1_1 : Norma :=
  { id := 17, podmiot := 10, modalnosc := obowiazek, czynnosc := 110,
    warunki := [119, 30], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 543^1 § 2: wyznaczenie_dodatkowego_terminu_wydania (czynnosc 129) -/
def n_kc_543_1_2 : Norma :=
  { id := 18, podmiot := 9, modalnosc := uprawnienie, czynnosc := 129,
    warunki := [119, 30, 51], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 543^1 § 2: odstapienie_od_umowy_przy_opoznieniu_wydania (czynnosc 30) -/
def n_kc_543_1_2b : Norma :=
  { id := 19, podmiot := 9, modalnosc := uprawnienie, czynnosc := 30,
    warunki := [119, 30, 51, 0], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 544 § 1: moment_wydania_rzeczy (czynnosc 13) -/
def n_kc_544_1 : Norma :=
  { id := 20, podmiot := 2, modalnosc := definicja, czynnosc := 13,
    warunki := [119, 70, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 544 § 2: zaplata_ceny (czynnosc 151) -/
def n_kc_544_2 : Norma :=
  { id := 21, podmiot := 9, modalnosc := obowiazek, czynnosc := 151,
    warunki := [119, 70, 78, 122], bez := [], wyjatkiOd := [20],
    szczegolnaWobec := [] }
/-- art. 545 § 1: zapewnienie_calosci_rzeczy_przy_wydaniu (czynnosc 149) -/
def n_kc_545_1 : Norma :=
  { id := 22, podmiot := 11, modalnosc := obowiazek, czynnosc := 149,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 545 § 2: zbadanie_przesylki (czynnosc 163) -/
def n_kc_545_2 : Norma :=
  { id := 23, podmiot := 9, modalnosc := obowiazek, czynnosc := 163,
    warunki := [119, 83], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 545 § 2: ustalenie_odpowiedzialnosci_przewoznika (czynnosc 93) -/
def n_kc_545_2b : Norma :=
  { id := 24, podmiot := 9, modalnosc := obowiazek, czynnosc := 93,
    warunki := [119, 83, 114], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546 § 1: udzielenie_wyjasnien_o_rzeczy (czynnosc 89) -/
def n_kc_546_1 : Norma :=
  { id := 25, podmiot := 10, modalnosc := obowiazek, czynnosc := 89,
    warunki := [65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546 § 2: wydanie_dokumentow_dotyczacych_rzeczy (czynnosc 108) -/
def n_kc_546_2 : Norma :=
  { id := 26, podmiot := 10, modalnosc := obowiazek, czynnosc := 108,
    warunki := [119, 97], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546 § 2: wydanie_wyciagu_z_dokumentu (czynnosc 111) -/
def n_kc_546_2b : Norma :=
  { id := 27, podmiot := 10, modalnosc := obowiazek, czynnosc := 111,
    warunki := [119, 97, 14], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546 § 2: zalaczenie_instrukcji_i_wyjasnien (czynnosc 148) -/
def n_kc_546_2c : Norma :=
  { id := 28, podmiot := 10, modalnosc := obowiazek, czynnosc := 148,
    warunki := [119, 22], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 1: informowanie_konsumenta_przed_zawarciem_umowy (czynnosc 10) -/
def n_kc_546_1_1 : Norma :=
  { id := 29, podmiot := 10, modalnosc := obowiazek, czynnosc := 10,
    warunki := [119, 30, 65], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 2: umieszczenie_informacji_na_rzeczy (czynnosc 90) -/
def n_kc_546_1_2 : Norma :=
  { id := 30, podmiot := 10, modalnosc := obowiazek, czynnosc := 90,
    warunki := [119, 30, 85], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 2: umieszczenie_informacji_w_miejscu_sprzedazy (czynnosc 91) -/
def n_kc_546_1_2b : Norma :=
  { id := 31, podmiot := 10, modalnosc := obowiazek, czynnosc := 91,
    warunki := [119, 30], bez := [85], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 3: zapewnienie_warunkow_wyboru_i_sprawdzenia_rzeczy (czynnosc 150) -/
def n_kc_546_1_3 : Norma :=
  { id := 32, podmiot := 10, modalnosc := obowiazek, czynnosc := 150,
    warunki := [119, 30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 4: wyjasnienie_postanowien_umowy (czynnosc 113) -/
def n_kc_546_1_4 : Norma :=
  { id := 33, podmiot := 10, modalnosc := obowiazek, czynnosc := 113,
    warunki := [119, 30, 155], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 546^1 § 5: wydanie_wyposazenia_i_instrukcji_obslugi (czynnosc 112) -/
def n_kc_546_1_5 : Norma :=
  { id := 34, podmiot := 10, modalnosc := obowiazek, czynnosc := 112,
    warunki := [119, 30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 547 § 1: ponoszenie_kosztow_wydania (czynnosc 40) -/
def n_kc_547_1 : Norma :=
  { id := 35, podmiot := 10, modalnosc := obowiazek, czynnosc := 40,
    warunki := [119], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 547 § 1: ponoszenie_kosztow_odebrania (czynnosc 37) -/
def n_kc_547_1b : Norma :=
  { id := 36, podmiot := 9, modalnosc := obowiazek, czynnosc := 37,
    warunki := [119], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 547 § 2: ponoszenie_kosztow_przesylki (czynnosc 39) -/
def n_kc_547_2 : Norma :=
  { id := 37, podmiot := 9, modalnosc := obowiazek, czynnosc := 39,
    warunki := [119, 70], bez := [], wyjatkiOd := [35],
    szczegolnaWobec := [] }
/-- art. 547 § 3: ponoszenie_kosztow_pozostalych_po_polowie (czynnosc 38) -/
def n_kc_547_3 : Norma :=
  { id := 38, podmiot := 11, modalnosc := obowiazek, czynnosc := 38,
    warunki := [119, 27], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 548 § 1: przejscie_korzysci_ciezarow_i_ryzyka (czynnosc 51) -/
def n_kc_548_1 : Norma :=
  { id := 39, podmiot := 2, modalnosc := definicja, czynnosc := 51,
    warunki := [119, 140], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 548 § 2: przejscie_ryzyka_z_chwila_przejscia_korzysci (czynnosc 53) -/
def n_kc_548_2 : Norma :=
  { id := 40, podmiot := 2, modalnosc := definicja, czynnosc := 53,
    warunki := [119, 165, 135], bez := [], wyjatkiOd := [39],
    szczegolnaWobec := [] }
/-- art. 548 § 3: przejscie_ryzyka_przy_przesylce_do_konsumenta (czynnosc 52) -/
def n_kc_548_3 : Norma :=
  { id := 41, podmiot := 2, modalnosc := definicja, czynnosc := 52,
    warunki := [119, 30, 71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 548 § 3: moment_wydania_rzeczy (czynnosc 13) -/
def n_kc_548_3b : Norma :=
  { id := 42, podmiot := 2, modalnosc := definicja, czynnosc := 13,
    warunki := [119, 30, 71], bez := [139], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 548 § 3: postanowienia_mniej_korzystne_dla_konsumenta_w_art_548 (czynnosc 43) -/
def n_kc_548_3c : Norma :=
  { id := 43, podmiot := 11, modalnosc := zakaz, czynnosc := 43,
    warunki := [119, 30, 71], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 549 pkt 1: wykonanie_uprawnien_wierzyciela_przy_zwloce (czynnosc 120) -/
def n_kc_549_p1 : Norma :=
  { id := 44, podmiot := 10, modalnosc := uprawnienie, czynnosc := 120,
    warunki := [119, 167, 178], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 549 pkt 2: samodzielne_oznaczenie_wlasciwosci_rzeczy (czynnosc 60) -/
def n_kc_549_p2 : Norma :=
  { id := 45, podmiot := 10, modalnosc := uprawnienie, czynnosc := 60,
    warunki := [119, 167, 178], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 549 pkt 2: wiazaca_moc_oznaczenia_sprzedawcy (czynnosc 107) -/
def n_kc_549_p2b : Norma :=
  { id := 46, podmiot := 2, modalnosc := definicja, czynnosc := 107,
    warunki := [119, 178, 1], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 550: zawieranie_umow_naruszajacych_wylacznosc (czynnosc 160) -/
def n_kc_550_0 : Norma :=
  { id := 47, podmiot := 10, modalnosc := zakaz, czynnosc := 160,
    warunki := [119, 170], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 551 § 1: oddanie_rzeczy_na_przechowanie (czynnosc 19) -/
def n_kc_551_1 : Norma :=
  { id := 48, podmiot := 10, modalnosc := uprawnienie, czynnosc := 19,
    warunki := [119, 177], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 551 § 2: sprzedaz_rzeczy_na_rachunek_kupujacego (czynnosc 69) -/
def n_kc_551_2 : Norma :=
  { id := 49, podmiot := 10, modalnosc := uprawnienie, czynnosc := 69,
    warunki := [119, 177], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 551 § 2: wyznaczenie_dodatkowego_terminu_do_odebrania (czynnosc 128) -/
def n_kc_551_2b : Norma :=
  { id := 50, podmiot := 10, modalnosc := obowiazek, czynnosc := 128,
    warunki := [119, 177, 160], bez := [41, 79, 20], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 551 § 2: zawiadomienie_kupujacego_o_sprzedazy_rzeczy (czynnosc 155) -/
def n_kc_551_2c : Norma :=
  { id := 51, podmiot := 10, modalnosc := obowiazek, czynnosc := 155,
    warunki := [119, 106], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 552: powstrzymanie_sie_z_dostawa_dalszych_czesci (czynnosc 45) -/
def n_kc_552_0 : Norma :=
  { id := 52, podmiot := 10, modalnosc := uprawnienie, czynnosc := 45,
    warunki := [119, 17, 179], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 552: odstapienie_od_umowy_z_powodu_braku_zabezpieczenia_zaplaty (czynnosc 31) -/
def n_kc_552_0b : Norma :=
  { id := 53, podmiot := 10, modalnosc := uprawnienie, czynnosc := 31,
    warunki := [119, 17, 179, 3], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 554: przedawnienie_roszczen_ze_sprzedazy_w_dzialalnosci_gospodarczej (czynnosc 46) -/
def n_kc_554_0 : Norma :=
  { id := 54, podmiot := 6, modalnosc := definicja, czynnosc := 46,
    warunki := [119, 108], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 555: stosowanie_przepisow_o_sprzedazy_rzeczy_odpowiednio (czynnosc 84) -/
def n_kc_555_0 : Norma :=
  { id := 55, podmiot := 2, modalnosc := definicja, czynnosc := 84,
    warunki := [102], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556: odpowiedzialnosc_z_tytulu_rekojmi (czynnosc 26) -/
def n_kc_556_0 : Norma :=
  { id := 56, podmiot := 10, modalnosc := obowiazek, czynnosc := 26,
    warunki := [119, 77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 1: wada_jako_niezgodnosc_z_umowa (czynnosc 102) -/
def n_kc_556_1_1 : Norma :=
  { id := 57, podmiot := 2, modalnosc := definicja, czynnosc := 102,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 1 pkt 1: niezgodnosc_rzeczy_z_umowa (czynnosc 17) -/
def n_kc_556_1_1p1 : Norma :=
  { id := 58, podmiot := 2, modalnosc := definicja, czynnosc := 17,
    warunki := [119, 74], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 1 pkt 2: niezgodnosc_rzeczy_z_umowa (czynnosc 17) -/
def n_kc_556_1_1p2 : Norma :=
  { id := 59, podmiot := 2, modalnosc := definicja, czynnosc := 17,
    warunki := [119, 75], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 1 pkt 3: niezgodnosc_rzeczy_z_umowa (czynnosc 17) -/
def n_kc_556_1_1p3 : Norma :=
  { id := 60, podmiot := 2, modalnosc := definicja, czynnosc := 17,
    warunki := [119, 80], bez := [168], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 1 pkt 4: niezgodnosc_rzeczy_z_umowa (czynnosc 17) -/
def n_kc_556_1_1p4 : Norma :=
  { id := 61, podmiot := 2, modalnosc := definicja, czynnosc := 17,
    warunki := [119, 92], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 2: rownowaznosc_publicznych_zapewnien_producenta_z_zapewnieniem_sprzedawcy (czynnosc 58) -/
def n_kc_556_1_2 : Norma :=
  { id := 62, podmiot := 2, modalnosc := definicja, czynnosc := 58,
    warunki := [119, 30], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^1 § 3: wada_z_powodu_nieprawidlowego_zamontowania (czynnosc 104) -/
def n_kc_556_1_3 : Norma :=
  { id := 63, podmiot := 2, modalnosc := definicja, czynnosc := 104,
    warunki := [119, 42], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^2: domniemanie_istnienia_wady_w_chwili_przejscia_ryzyka (czynnosc 5) -/
def n_kc_556_2_0 : Norma :=
  { id := 64, podmiot := 12, modalnosc := definicja, czynnosc := 5,
    warunki := [119, 30, 132], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^3: wada_prawna (czynnosc 103) -/
def n_kc_556_3_0 : Norma :=
  { id := 65, podmiot := 2, modalnosc := definicja, czynnosc := 103,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^3: wada_fizyczna (czynnosc 101) -/
def n_kc_556_3_0b : Norma :=
  { id := 66, podmiot := 2, modalnosc := definicja, czynnosc := 101,
    warunki := [119, 77], bez := [130], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^4: rozszerzenie_pojecia_konsumenta_na_osobe_fizyczna_przedsiebiorce (czynnosc 59) -/
def n_kc_556_4_0 : Norma :=
  { id := 67, podmiot := 2, modalnosc := definicja, czynnosc := 59,
    warunki := [119, 118], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 556^5: wylaczenie_art_563_i_567_par_2_wobec_osoby_fizycznej (czynnosc 122) -/
def n_kc_556_5_0 : Norma :=
  { id := 68, podmiot := 2, modalnosc := definicja, czynnosc := 122,
    warunki := [119, 118], bez := [], wyjatkiOd := [96, 104],
    szczegolnaWobec := [] }
/-- art. 557 § 1: zwolnienie_od_odpowiedzialnosci_z_rekojmi (czynnosc 167) -/
def n_kc_557_1 : Norma :=
  { id := 69, podmiot := 10, modalnosc := definicja, czynnosc := 167,
    warunki := [119, 77, 138], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 557 § 2: zwolnienie_od_odpowiedzialnosci_z_rekojmi (czynnosc 167) -/
def n_kc_557_2 : Norma :=
  { id := 70, podmiot := 10, modalnosc := definicja, czynnosc := 167,
    warunki := [119, 77, 82, 137], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 557 § 3: zwolnienie_od_odpowiedzialnosci_z_rekojmi (czynnosc 167) -/
def n_kc_557_3 : Norma :=
  { id := 71, podmiot := 10, modalnosc := definicja, czynnosc := 167,
    warunki := [119, 30, 72], bez := [], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 558 § 1: modyfikacja_odpowiedzialnosci_z_rekojmi (czynnosc 12) -/
def n_kc_558_1 : Norma :=
  { id := 72, podmiot := 11, modalnosc := uprawnienie, czynnosc := 12,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [159] }
/-- art. 558 § 1: modyfikacja_odpowiedzialnosci_z_rekojmi (czynnosc 12) -/
def n_kc_558_1b : Norma :=
  { id := 73, podmiot := 11, modalnosc := zakaz, czynnosc := 12,
    warunki := [119, 30], bez := [68], wyjatkiOd := [72],
    szczegolnaWobec := [] }
/-- art. 558 § 2: bezskutecznosc_modyfikacji_rekojmi_przy_podstepie (czynnosc 0) -/
def n_kc_558_2 : Norma :=
  { id := 74, podmiot := 11, modalnosc := definicja, czynnosc := 0,
    warunki := [119, 99], bez := [], wyjatkiOd := [72],
    szczegolnaWobec := [] }
/-- art. 559: odpowiedzialnosc_z_tytulu_rekojmi (czynnosc 26) -/
def n_kc_559_0 : Norma :=
  { id := 75, podmiot := 10, modalnosc := obowiazek, czynnosc := 26,
    warunki := [119, 126, 127], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 560 § 1: obnizenie_ceny_z_powodu_wady (czynnosc 18) -/
def n_kc_560_1 : Norma :=
  { id := 76, podmiot := 9, modalnosc := uprawnienie, czynnosc := 18,
    warunki := [119, 77], bez := [44], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 560 § 1: odstapienie_od_umowy_z_powodu_wady (czynnosc 33) -/
def n_kc_560_1b : Norma :=
  { id := 77, podmiot := 9, modalnosc := uprawnienie, czynnosc := 33,
    warunki := [119, 77], bez := [44], wyjatkiOd := [],
    szczegolnaWobec := [80] }
/-- art. 560 § 1: wylaczenie_ograniczenia_prawa_obnizenia_i_odstapienia (czynnosc 123) -/
def n_kc_560_1c : Norma :=
  { id := 78, podmiot := 2, modalnosc := definicja, czynnosc := 123,
    warunki := [119, 77, 76], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 560 § 3: sposob_obliczenia_obnizonej_ceny (czynnosc 66) -/
def n_kc_560_3 : Norma :=
  { id := 79, podmiot := 2, modalnosc := definicja, czynnosc := 66,
    warunki := [119, 46], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 560 § 4: odstapienie_od_umowy_z_powodu_wady (czynnosc 33) -/
def n_kc_560_4 : Norma :=
  { id := 80, podmiot := 9, modalnosc := zakaz, czynnosc := 33,
    warunki := [119, 77, 129], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [77, 112] }
/-- art. 561 § 1: zadanie_wymiany_lub_naprawy (czynnosc 143) -/
def n_kc_561_1 : Norma :=
  { id := 81, podmiot := 9, modalnosc := uprawnienie, czynnosc := 143,
    warunki := [119, 77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561 § 2: wymiana_lub_naprawa_rzeczy (czynnosc 127) -/
def n_kc_561_2 : Norma :=
  { id := 82, podmiot := 10, modalnosc := obowiazek, czynnosc := 127,
    warunki := [119, 77, 156], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561 § 3: odmowa_wymiany_lub_naprawy (czynnosc 24) -/
def n_kc_561_3 : Norma :=
  { id := 83, podmiot := 10, modalnosc := uprawnienie, czynnosc := 24,
    warunki := [119, 77, 156, 96], bez := [], wyjatkiOd := [82],
    szczegolnaWobec := [] }
/-- art. 561 § 3: odmowa_wymiany_lub_naprawy (czynnosc 24) -/
def n_kc_561_3b : Norma :=
  { id := 84, podmiot := 10, modalnosc := uprawnienie, czynnosc := 24,
    warunki := [119, 77, 34, 156, 28], bez := [], wyjatkiOd := [82],
    szczegolnaWobec := [] }
/-- art. 561^1 § 1: zadanie_demontazu_i_ponownego_zamontowania (czynnosc 139) -/
def n_kc_561_1_1 : Norma :=
  { id := 85, podmiot := 9, modalnosc := uprawnienie, czynnosc := 139,
    warunki := [119, 77, 86], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^1 § 1: demontaz_i_zamontowanie_przez_kupujacego_na_koszt_sprzedawcy (czynnosc 4) -/
def n_kc_561_1_1b : Norma :=
  { id := 86, podmiot := 9, modalnosc := uprawnienie, czynnosc := 4,
    warunki := [119, 77, 86, 43], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^1 § 2: odmowa_demontazu_i_ponownego_zamontowania (czynnosc 23) -/
def n_kc_561_1_2 : Norma :=
  { id := 87, podmiot := 10, modalnosc := uprawnienie, czynnosc := 23,
    warunki := [119, 77, 26], bez := [], wyjatkiOd := [91],
    szczegolnaWobec := [] }
/-- art. 561^2 § 1: dostarczenie_rzeczy_wadliwej_do_miejsca_wskazanego (czynnosc 8) -/
def n_kc_561_2_1 : Norma :=
  { id := 88, podmiot := 9, modalnosc := obowiazek, czynnosc := 8,
    warunki := [119, 77, 145], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^2 § 2: udostepnienie_rzeczy_w_miejscu_jej_polozenia (czynnosc 87) -/
def n_kc_561_2_2 : Norma :=
  { id := 89, podmiot := 9, modalnosc := obowiazek, czynnosc := 87,
    warunki := [119, 77, 145, 15], bez := [], wyjatkiOd := [88],
    szczegolnaWobec := [] }
/-- art. 561^2 § 3: stosowanie_art_561_2_par_1_i_2_do_zwrotu_rzeczy (czynnosc 72) -/
def n_kc_561_2_3 : Norma :=
  { id := 90, podmiot := 2, modalnosc := definicja, czynnosc := 72,
    warunki := [119, 50], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^3: ponoszenie_kosztow_wymiany_lub_naprawy (czynnosc 41) -/
def n_kc_561_3_0 : Norma :=
  { id := 91, podmiot := 10, modalnosc := obowiazek, czynnosc := 41,
    warunki := [119, 77, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^3: zakres_kosztow_wymiany_lub_naprawy (czynnosc 145) -/
def n_kc_561_3_0b : Norma :=
  { id := 92, podmiot := 2, modalnosc := definicja, czynnosc := 145,
    warunki := [119, 77, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^4: przyjecie_rzeczy_wadliwej (czynnosc 56) -/
def n_kc_561_4_0 : Norma :=
  { id := 93, podmiot := 10, modalnosc := obowiazek, czynnosc := 56,
    warunki := [119, 77, 150], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 561^5: uznanie_zadania_konsumenta_za_uzasadnione (czynnosc 100) -/
def n_kc_561_5_0 : Norma :=
  { id := 94, podmiot := 10, modalnosc := definicja, czynnosc := 100,
    warunki := [119, 30, 157], bez := [124], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 562 § 1: odstapienie_od_umowy_co_do_pozniejszych_czesci (czynnosc 27) -/
def n_kc_562_1 : Norma :=
  { id := 95, podmiot := 9, modalnosc := uprawnienie, czynnosc := 27,
    warunki := [119, 17], bez := [18], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 563 § 1: utrata_uprawnien_z_rekojmi (czynnosc 96) -/
def n_kc_563_1 : Norma :=
  { id := 96, podmiot := 9, modalnosc := definicja, czynnosc := 96,
    warunki := [119, 103, 77], bez := [175, 45], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 563 § 2: zachowanie_terminu_zawiadomienia_o_wadzie (czynnosc 136) -/
def n_kc_563_2 : Norma :=
  { id := 97, podmiot := 9, modalnosc := definicja, czynnosc := 136,
    warunki := [119, 103, 151], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 564: zachowanie_uprawnien_z_rekojmi_mimo_uchybienia_terminom (czynnosc 137) -/
def n_kc_564_0 : Norma :=
  { id := 98, podmiot := 9, modalnosc := definicja, czynnosc := 137,
    warunki := [119, 103, 126, 98], bez := [], wyjatkiOd := [96],
    szczegolnaWobec := [] }
/-- art. 565: odstapienie_od_umowy_co_do_rzeczy_wolnych_od_wad (czynnosc 28) -/
def n_kc_565_0 : Norma :=
  { id := 99, podmiot := 9, modalnosc := zakaz, czynnosc := 28,
    warunki := [119, 77, 113], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 566 § 1: zadanie_naprawienia_szkody_z_powodu_zawarcia_umowy (czynnosc 141) -/
def n_kc_566_1 : Norma :=
  { id := 100, podmiot := 9, modalnosc := uprawnienie, czynnosc := 141,
    warunki := [119, 126, 55, 32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 566 § 1: zachowanie_odpowiedzialnosci_na_zasadach_ogolnych (czynnosc 135) -/
def n_kc_566_1b : Norma :=
  { id := 101, podmiot := 2, modalnosc := definicja, czynnosc := 135,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 566 § 2: stosowanie_art_566_par_1_przy_wymianie_lub_naprawie (czynnosc 73) -/
def n_kc_566_2 : Norma :=
  { id := 102, podmiot := 2, modalnosc := definicja, czynnosc := 73,
    warunki := [119, 126, 148], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 1: odeslanie_rzeczy_sprzedawcy (czynnosc 21) -/
def n_kc_567_1 : Norma :=
  { id := 103, podmiot := 9, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [119, 180], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 2: sprzedaz_rzeczy_przez_kupujacego (czynnosc 71) -/
def n_kc_567_2 : Norma :=
  { id := 104, podmiot := 9, modalnosc := uprawnienie, czynnosc := 71,
    warunki := [119, 103, 180, 39], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 2: sprzedaz_rzeczy_przez_kupujacego (czynnosc 71) -/
def n_kc_567_2b : Norma :=
  { id := 105, podmiot := 9, modalnosc := obowiazek, czynnosc := 71,
    warunki := [119, 103, 180, 39, 23], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 2: zawiadomienie_sprzedawcy_o_zamiarze_sprzedazy (czynnosc 158) -/
def n_kc_567_2c : Norma :=
  { id := 106, podmiot := 9, modalnosc := obowiazek, czynnosc := 158,
    warunki := [119, 103, 161, 172], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 2: zawiadomienie_sprzedawcy_o_dokonanej_sprzedazy (czynnosc 156) -/
def n_kc_567_2d : Norma :=
  { id := 107, podmiot := 9, modalnosc := obowiazek, czynnosc := 156,
    warunki := [119, 103, 107], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 567 § 2: odeslanie_rzeczy_sprzedawcy (czynnosc 21) -/
def n_kc_567_2e : Norma :=
  { id := 108, podmiot := 9, modalnosc := uprawnienie, czynnosc := 21,
    warunki := [119, 103, 180], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 1: odpowiedzialnosc_z_tytulu_rekojmi (czynnosc 26) -/
def n_kc_568_1 : Norma :=
  { id := 109, podmiot := 10, modalnosc := obowiazek, czynnosc := 26,
    warunki := [119, 126, 133], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 2: przedawnienie_roszczenia_o_wymiane_lub_naprawe (czynnosc 48) -/
def n_kc_568_2 : Norma :=
  { id := 110, podmiot := 2, modalnosc := definicja, czynnosc := 48,
    warunki := [119, 77], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 2: przedawnienie_roszczenia_o_wymiane_lub_naprawe (czynnosc 48) -/
def n_kc_568_2b : Norma :=
  { id := 111, podmiot := 2, modalnosc := definicja, czynnosc := 48,
    warunki := [119, 30, 77], bez := [], wyjatkiOd := [110],
    szczegolnaWobec := [] }
/-- art. 568 § 3: odstapienie_od_umowy_z_powodu_wady (czynnosc 33) -/
def n_kc_568_3 : Norma :=
  { id := 112, podmiot := 9, modalnosc := uprawnienie, czynnosc := 33,
    warunki := [119, 77, 125], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [80] }
/-- art. 568 § 3: obnizenie_ceny_z_powodu_wady (czynnosc 18) -/
def n_kc_568_3b : Norma :=
  { id := 113, podmiot := 9, modalnosc := uprawnienie, czynnosc := 18,
    warunki := [119, 77, 125], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 3: poczatek_biegu_terminu_na_odstapienie_lub_obnizenie_ceny (czynnosc 35) -/
def n_kc_568_3c : Norma :=
  { id := 114, podmiot := 2, modalnosc := definicja, czynnosc := 35,
    warunki := [119, 77, 156, 2], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 4: zawieszenie_terminu_do_wykonania_innych_uprawnien_z_rekojmi (czynnosc 161) -/
def n_kc_568_4 : Norma :=
  { id := 115, podmiot := 2, modalnosc := definicja, czynnosc := 161,
    warunki := [119, 13], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 5: stosowanie_art_568_par_4_do_mediacji (czynnosc 75) -/
def n_kc_568_5 : Norma :=
  { id := 116, podmiot := 2, modalnosc := definicja, czynnosc := 75,
    warunki := [119, 62], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568 § 6: zachowanie_uprawnien_z_rekojmi_po_uplywie_terminu (czynnosc 138) -/
def n_kc_568_6 : Norma :=
  { id := 117, podmiot := 2, modalnosc := definicja, czynnosc := 138,
    warunki := [119, 99], bez := [], wyjatkiOd := [109],
    szczegolnaWobec := [] }
/-- art. 568^1: odpowiedzialnosc_z_tytulu_rekojmi (czynnosc 26) -/
def n_kc_568_1_0 : Norma :=
  { id := 118, podmiot := 10, modalnosc := obowiazek, czynnosc := 26,
    warunki := [119, 126, 112, 131], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 568^1: stosowanie_art_568_par_6 (czynnosc 76) -/
def n_kc_568_1_0b : Norma :=
  { id := 119, podmiot := 2, modalnosc := definicja, czynnosc := 76,
    warunki := [119, 126], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 573: zawiadomienie_sprzedawcy_o_roszczeniach_osoby_trzeciej (czynnosc 157) -/
def n_kc_573_0 : Norma :=
  { id := 120, podmiot := 9, modalnosc := obowiazek, czynnosc := 157,
    warunki := [119, 53], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 573: zwolnienie_od_odpowiedzialnosci_z_rekojmi (czynnosc 167) -/
def n_kc_573_0b : Norma :=
  { id := 121, podmiot := 10, modalnosc := definicja, czynnosc := 167,
    warunki := [119, 130, 52, 116], bez := [173], wyjatkiOd := [56],
    szczegolnaWobec := [] }
/-- art. 574 § 1: zadanie_naprawienia_szkody_z_powodu_zawarcia_umowy (czynnosc 141) -/
def n_kc_574_1 : Norma :=
  { id := 122, podmiot := 9, modalnosc := uprawnienie, czynnosc := 141,
    warunki := [119, 130, 55, 32], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 574 § 1: zachowanie_odpowiedzialnosci_na_zasadach_ogolnych (czynnosc 135) -/
def n_kc_574_1b : Norma :=
  { id := 123, podmiot := 2, modalnosc := definicja, czynnosc := 135,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 574 § 2: stosowanie_art_574_par_1_przy_wymianie_rzeczy (czynnosc 77) -/
def n_kc_574_2 : Norma :=
  { id := 124, podmiot := 2, modalnosc := definicja, czynnosc := 77,
    warunki := [119, 130, 149], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 575: zwrot_ceny (czynnosc 169) -/
def n_kc_575_0 : Norma :=
  { id := 125, podmiot := 10, modalnosc := obowiazek, czynnosc := 169,
    warunki := [119, 130, 36], bez := [136, 37], wyjatkiOd := [72],
    szczegolnaWobec := [] }
/-- art. 575^1: zwolnienie_sie_od_odpowiedzialnosci_przez_zwrot_swiadczenia (czynnosc 168) -/
def n_kc_575_1_0 : Norma :=
  { id := 126, podmiot := 10, modalnosc := uprawnienie, czynnosc := 168,
    warunki := [119, 130, 35], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 576: stosowanie_art_568_par_2_5_do_wady_prawnej (czynnosc 74) -/
def n_kc_576_0 : Norma :=
  { id := 127, podmiot := 2, modalnosc := definicja, czynnosc := 74,
    warunki := [119, 130], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577 § 1: udzielenie_gwarancji (czynnosc 88) -/
def n_kc_577_1 : Norma :=
  { id := 128, podmiot := 1, modalnosc := definicja, czynnosc := 88,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577 § 1: zlozenie_oswiadczenia_gwarancyjnego_w_reklamie (czynnosc 166) -/
def n_kc_577_1b : Norma :=
  { id := 129, podmiot := 1, modalnosc := uprawnienie, czynnosc := 166,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577 § 2: zakres_obowiazkow_gwaranta (czynnosc 146) -/
def n_kc_577_2 : Norma :=
  { id := 130, podmiot := 1, modalnosc := definicja, czynnosc := 146,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577 § 3: usuniecie_wady_lub_dostarczenie_rzeczy_wolnej_od_wad_przez_gwaranta (czynnosc 95) -/
def n_kc_577_3 : Norma :=
  { id := 131, podmiot := 1, modalnosc := obowiazek, czynnosc := 95,
    warunki := [119, 117, 21, 134, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577 § 4: termin_gwarancji (czynnosc 86) -/
def n_kc_577_4 : Norma :=
  { id := 132, podmiot := 1, modalnosc := definicja, czynnosc := 86,
    warunki := [119, 117], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 1: formulowanie_oswiadczenia_gwarancyjnego_jasno (czynnosc 9) -/
def n_kc_577_1_1 : Norma :=
  { id := 133, podmiot := 1, modalnosc := obowiazek, czynnosc := 9,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 1: sporzadzenie_oswiadczenia_gwarancyjnego_po_polsku (czynnosc 65) -/
def n_kc_577_1_1b : Norma :=
  { id := 134, podmiot := 1, modalnosc := obowiazek, czynnosc := 65,
    warunki := [119, 117, 87], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 1: wylaczenie_wymogu_jezyka_polskiego_dla_nazw_i_terminologii (czynnosc 125) -/
def n_kc_577_1_1c : Norma :=
  { id := 135, podmiot := 1, modalnosc := definicja, czynnosc := 125,
    warunki := [119, 117, 19], bez := [], wyjatkiOd := [134],
    szczegolnaWobec := [] }
/-- art. 577^1 § 2 pkt 1: zawarcie_w_oswiadczeniu_gwarancyjnym (czynnosc 154) -/
def n_kc_577_1_2p1 : Norma :=
  { id := 136, podmiot := 1, modalnosc := obowiazek, czynnosc := 154,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 2 pkt 2: zawarcie_w_oswiadczeniu_gwarancyjnym (czynnosc 154) -/
def n_kc_577_1_2p2 : Norma :=
  { id := 137, podmiot := 1, modalnosc := obowiazek, czynnosc := 154,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 2 pkt 3: zawarcie_w_oswiadczeniu_gwarancyjnym (czynnosc 154) -/
def n_kc_577_1_2p3 : Norma :=
  { id := 138, podmiot := 1, modalnosc := obowiazek, czynnosc := 154,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 2 pkt 4: zawarcie_w_oswiadczeniu_gwarancyjnym (czynnosc 154) -/
def n_kc_577_1_2p4 : Norma :=
  { id := 139, podmiot := 1, modalnosc := obowiazek, czynnosc := 154,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 2 pkt 5: zawarcie_w_oswiadczeniu_gwarancyjnym (czynnosc 154) -/
def n_kc_577_1_2p5 : Norma :=
  { id := 140, podmiot := 1, modalnosc := obowiazek, czynnosc := 154,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^1 § 3: waznosc_oswiadczenia_gwarancyjnego_mimo_uchybien (czynnosc 106) -/
def n_kc_577_1_3 : Norma :=
  { id := 141, podmiot := 1, modalnosc := definicja, czynnosc := 106,
    warunki := [119, 117, 115], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^2: zadanie_dokumentu_gwarancyjnego (czynnosc 140) -/
def n_kc_577_2_0 : Norma :=
  { id := 142, podmiot := 4, modalnosc := uprawnienie, czynnosc := 140,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^3: wydanie_dokumentu_gwarancyjnego (czynnosc 109) -/
def n_kc_577_3_0 : Norma :=
  { id := 143, podmiot := 10, modalnosc := obowiazek, czynnosc := 109,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 577^3: sprawdzenie_oznaczen_i_zabezpieczen_rzeczy (czynnosc 67) -/
def n_kc_577_3_0b : Norma :=
  { id := 144, podmiot := 10, modalnosc := obowiazek, czynnosc := 67,
    warunki := [119, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 578: zakres_odpowiedzialnosci_gwaranta (czynnosc 147) -/
def n_kc_578_0 : Norma :=
  { id := 145, podmiot := 1, modalnosc := definicja, czynnosc := 147,
    warunki := [119, 117], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 579 § 1: wykonywanie_uprawnien_z_rekojmi (czynnosc 121) -/
def n_kc_579_1 : Norma :=
  { id := 146, podmiot := 9, modalnosc := uprawnienie, czynnosc := 121,
    warunki := [119, 77, 117], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 579 § 2: niezaleznosc_odpowiedzialnosci_z_rekojmi_od_gwarancji (czynnosc 16) -/
def n_kc_579_2 : Norma :=
  { id := 147, podmiot := 10, modalnosc := definicja, czynnosc := 16,
    warunki := [119, 117, 143], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 579 § 3: zawieszenie_terminu_rekojmi_w_czasie_wykonywania_gwarancji (czynnosc 162) -/
def n_kc_579_3 : Norma :=
  { id := 148, podmiot := 2, modalnosc := definicja, czynnosc := 162,
    warunki := [119, 117, 144, 174], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 579 § 3: wznowienie_biegu_terminu_rekojmi (czynnosc 132) -/
def n_kc_579_3b : Norma :=
  { id := 149, podmiot := 2, modalnosc := definicja, czynnosc := 132,
    warunki := [119, 117, 49], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 580 § 1: dostarczenie_rzeczy_gwarantowi (czynnosc 6) -/
def n_kc_580_1 : Norma :=
  { id := 150, podmiot := 4, modalnosc := obowiazek, czynnosc := 6,
    warunki := [119, 117, 144], bez := [128], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 580 § 2: wykonanie_obowiazkow_gwaranta_w_terminie (czynnosc 115) -/
def n_kc_580_2 : Norma :=
  { id := 151, podmiot := 1, modalnosc := obowiazek, czynnosc := 115,
    warunki := [119, 117, 16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 580 § 2: dostarczenie_rzeczy_uprawnionemu_z_gwarancji (czynnosc 7) -/
def n_kc_580_2b : Norma :=
  { id := 152, podmiot := 1, modalnosc := obowiazek, czynnosc := 7,
    warunki := [119, 117, 16], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 580 § 3: ponoszenie_niebezpieczenstwa_utraty_rzeczy_przez_gwaranta (czynnosc 42) -/
def n_kc_580_3 : Norma :=
  { id := 153, podmiot := 1, modalnosc := obowiazek, czynnosc := 42,
    warunki := [119, 117, 88], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 581 § 1: bieg_terminu_gwarancji_na_nowo (czynnosc 2) -/
def n_kc_581_1 : Norma :=
  { id := 154, podmiot := 1, modalnosc := definicja, czynnosc := 2,
    warunki := [119, 117, 147], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 581 § 1: bieg_terminu_gwarancji_na_nowo_dla_wymienionej_czesci (czynnosc 3) -/
def n_kc_581_1b : Norma :=
  { id := 155, podmiot := 1, modalnosc := definicja, czynnosc := 3,
    warunki := [119, 117, 146], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 581 § 2: przedluzenie_terminu_gwarancji (czynnosc 49) -/
def n_kc_581_2 : Norma :=
  { id := 156, podmiot := 1, modalnosc := definicja, czynnosc := 49,
    warunki := [119, 117], bez := [147], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 583 § 1: sprzedaz_na_raty (czynnosc 68) -/
def n_kc_583_1 : Norma :=
  { id := 157, podmiot := 2, modalnosc := definicja, czynnosc := 68,
    warunki := [119, 108, 84, 33, 8, 91], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 583 § 2: stosowanie_przepisow_o_sprzedazy_na_raty_mimo_weksli (czynnosc 83) -/
def n_kc_583_2 : Norma :=
  { id := 158, podmiot := 2, modalnosc := definicja, czynnosc := 83,
    warunki := [119, 105, 153], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 584 § 1: modyfikacja_odpowiedzialnosci_z_rekojmi (czynnosc 12) -/
def n_kc_584_1 : Norma :=
  { id := 159, podmiot := 11, modalnosc := zakaz, czynnosc := 12,
    warunki := [119, 105], bez := [68], wyjatkiOd := [],
    szczegolnaWobec := [72] }
/-- art. 584 § 2: utrudnienie_wykonania_uprawnien_z_rekojmi (czynnosc 97) -/
def n_kc_584_2 : Norma :=
  { id := 160, podmiot := 11, modalnosc := zakaz, czynnosc := 97,
    warunki := [119, 105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 585: przedterminowa_zaplata_raty (czynnosc 50) -/
def n_kc_585_0 : Norma :=
  { id := 161, podmiot := 9, modalnosc := uprawnienie, czynnosc := 50,
    warunki := [119, 105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 585: odliczenie_odsetek_przy_przedterminowej_zaplacie (czynnosc 22) -/
def n_kc_585_0b : Norma :=
  { id := 162, podmiot := 9, modalnosc := uprawnienie, czynnosc := 22,
    warunki := [119, 105, 66], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 586 § 1: skutecznosc_zastrzezenia_natychmiastowej_wymagalnosci (czynnosc 63) -/
def n_kc_586_1 : Norma :=
  { id := 163, podmiot := 11, modalnosc := definicja, czynnosc := 63,
    warunki := [119, 105, 166, 181, 158], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 586 § 2: odstapienie_od_umowy_z_powodu_niezaplacenia_ceny (czynnosc 32) -/
def n_kc_586_2 : Norma :=
  { id := 164, podmiot := 10, modalnosc := uprawnienie, czynnosc := 32,
    warunki := [119, 105, 181, 158, 4], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 586 § 2: wyznaczenie_terminu_dodatkowego_do_zaplaty_zaleglosci (czynnosc 130) -/
def n_kc_586_2b : Norma :=
  { id := 165, podmiot := 10, modalnosc := obowiazek, czynnosc := 130,
    warunki := [119, 105, 181, 158, 159], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 586 § 3: postanowienia_mniej_korzystne_dla_kupujacego_w_art_586 (czynnosc 44) -/
def n_kc_586_3 : Norma :=
  { id := 166, podmiot := 11, modalnosc := zakaz, czynnosc := 44,
    warunki := [119, 105], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 586 § 3: stosowanie_art_586_zamiast_postanowien_umownych (czynnosc 78) -/
def n_kc_586_3b : Norma :=
  { id := 167, podmiot := 2, modalnosc := definicja, czynnosc := 78,
    warunki := [119, 105, 60], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 587: wylaczenie_przepisow_o_sprzedazy_na_raty (czynnosc 124) -/
def n_kc_587_0 : Norma :=
  { id := 168, podmiot := 2, modalnosc := definicja, czynnosc := 124,
    warunki := [119, 105, 31], bez := [], wyjatkiOd := [159, 160, 161, 162, 163, 164, 165, 166],
    szczegolnaWobec := [] }
/-- art. 588 § 1: stosowanie_przepisow_o_sprzedazy_na_raty_do_sprzedazy_kredytowanej (czynnosc 82) -/
def n_kc_588_1 : Norma :=
  { id := 169, podmiot := 2, modalnosc := definicja, czynnosc := 82,
    warunki := [119, 84, 33, 29, 90], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 588 § 2: ustawowe_prawo_zastawu_banku (czynnosc 94) -/
def n_kc_588_2 : Norma :=
  { id := 170, podmiot := 0, modalnosc := uprawnienie, czynnosc := 94,
    warunki := [119, 29, 93], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 588 § 3: odpowiedzialnosc_z_tytulu_rekojmi (czynnosc 26) -/
def n_kc_588_3 : Norma :=
  { id := 171, podmiot := 10, modalnosc := obowiazek, czynnosc := 26,
    warunki := [119, 77, 29], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 589: przeniesienie_wlasnosci_pod_warunkiem_zawieszajacym (czynnosc 55) -/
def n_kc_589_0 : Norma :=
  { id := 172, podmiot := 2, modalnosc := definicja, czynnosc := 55,
    warunki := [119, 84, 169, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 590 § 1: stwierdzenie_zastrzezenia_wlasnosci_pismem (czynnosc 85) -/
def n_kc_590_1 : Norma :=
  { id := 173, podmiot := 11, modalnosc := obowiazek, czynnosc := 85,
    warunki := [119, 89, 169], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 590 § 1: skutecznosc_zastrzezenia_wlasnosci_wobec_wierzycieli (czynnosc 64) -/
def n_kc_590_1b : Norma :=
  { id := 174, podmiot := 11, modalnosc := definicja, czynnosc := 64,
    warunki := [119, 169, 59], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 591: zadanie_wynagrodzenia_za_zuzycie_lub_uszkodzenie_rzeczy (czynnosc 144) -/
def n_kc_591_0 : Norma :=
  { id := 175, podmiot := 10, modalnosc := uprawnienie, czynnosc := 144,
    warunki := [119, 169, 47], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 592 § 1: warunek_zawieszajacy_uznania_przedmiotu_za_dobry (czynnosc 105) -/
def n_kc_592_1 : Norma :=
  { id := 176, podmiot := 2, modalnosc := definicja, czynnosc := 105,
    warunki := [119, 104, 135], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 592 § 1: wyznaczenie_terminu_proby_lub_zbadania (czynnosc 131) -/
def n_kc_592_1b : Norma :=
  { id := 177, podmiot := 10, modalnosc := uprawnienie, czynnosc := 131,
    warunki := [119, 104], bez := [111], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 592 § 2: uznanie_przedmiotu_sprzedazy_za_dobry (czynnosc 98) -/
def n_kc_592_2 : Norma :=
  { id := 178, podmiot := 9, modalnosc := definicja, czynnosc := 98,
    warunki := [119, 104, 81], bez := [54], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 593 § 1: zastrzezenie_prawa_odkupu (czynnosc 152) -/
def n_kc_593_1 : Norma :=
  { id := 179, podmiot := 11, modalnosc := uprawnienie, czynnosc := 152,
    warunki := [119], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 593 § 1: skrocenie_terminu_odkupu_do_pieciu_lat (czynnosc 62) -/
def n_kc_593_1b : Norma :=
  { id := 180, podmiot := 11, modalnosc := definicja, czynnosc := 62,
    warunki := [119, 63, 110], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 593 § 2: wykonanie_prawa_odkupu (czynnosc 116) -/
def n_kc_593_2 : Norma :=
  { id := 181, podmiot := 10, modalnosc := kompetencja, czynnosc := 116,
    warunki := [119, 63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 593 § 2: zachowanie_formy_oswiadczenia_o_odkupie (czynnosc 133) -/
def n_kc_593_2b : Norma :=
  { id := 182, podmiot := 10, modalnosc := obowiazek, czynnosc := 133,
    warunki := [119, 63, 171], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 594 § 1: przeniesienie_wlasnosci (czynnosc 54) -/
def n_kc_594_1 : Norma :=
  { id := 183, podmiot := 9, modalnosc := obowiazek, czynnosc := 54,
    warunki := [119, 63, 141], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 594 § 1: zwrot_nakladow_niekoniecznych_w_granicach_zwiekszenia_wartosci (czynnosc 170) -/
def n_kc_594_1b : Norma :=
  { id := 184, podmiot := 9, modalnosc := definicja, czynnosc := 170,
    warunki := [119, 63, 141, 38], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 594 § 2: zadanie_obnizenia_ceny_odkupu (czynnosc 142) -/
def n_kc_594_2 : Norma :=
  { id := 185, podmiot := 10, modalnosc := uprawnienie, czynnosc := 142,
    warunki := [119, 63, 5], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 595 § 1: zbycie_lub_podzial_prawa_odkupu (czynnosc 164) -/
def n_kc_595_1 : Norma :=
  { id := 186, podmiot := 10, modalnosc := zakaz, czynnosc := 164,
    warunki := [119, 63], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 595 § 2: wykonanie_prawa_odkupu_w_calosci (czynnosc 117) -/
def n_kc_595_2 : Norma :=
  { id := 187, podmiot := 7, modalnosc := uprawnienie, czynnosc := 117,
    warunki := [119, 63, 24, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 596: stosowanie_przepisow_o_prawie_odkupu_do_pierwokupu (czynnosc 81) -/
def n_kc_596_0 : Norma :=
  { id := 188, podmiot := 2, modalnosc := definicja, czynnosc := 81,
    warunki := [64], bez := [67], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 597 § 1: sprzedaz_rzeczy_osobie_trzeciej_bezwarunkowo (czynnosc 70) -/
def n_kc_597_1 : Norma :=
  { id := 189, podmiot := 8, modalnosc := zakaz, czynnosc := 70,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 597 § 2: wykonanie_prawa_pierwokupu (czynnosc 118) -/
def n_kc_597_2 : Norma :=
  { id := 190, podmiot := 3, modalnosc := kompetencja, czynnosc := 118,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 597 § 2: zachowanie_formy_oswiadczenia_o_pierwokupie (czynnosc 134) -/
def n_kc_597_2b : Norma :=
  { id := 191, podmiot := 3, modalnosc := obowiazek, czynnosc := 134,
    warunki := [64, 171], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 598 § 1: zawiadomienie_uprawnionego_o_umowie_z_osoba_trzecia (czynnosc 159) -/
def n_kc_598_1 : Norma :=
  { id := 192, podmiot := 8, modalnosc := obowiazek, czynnosc := 159,
    warunki := [64, 120], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 598 § 2: wykonanie_prawa_pierwokupu (czynnosc 118) -/
def n_kc_598_2 : Norma :=
  { id := 193, podmiot := 3, modalnosc := uprawnienie, czynnosc := 118,
    warunki := [64, 56], bez := [48], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 599 § 1: naprawienie_szkody_uprawnionego_z_pierwokupu (czynnosc 14) -/
def n_kc_599_1 : Norma :=
  { id := 194, podmiot := 8, modalnosc := obowiazek, czynnosc := 14,
    warunki := [64, 101], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 599 § 2: niewaznosc_sprzedazy_bezwarunkowej (czynnosc 15) -/
def n_kc_599_2 : Norma :=
  { id := 195, podmiot := 8, modalnosc := definicja, czynnosc := 15,
    warunki := [64, 57, 100], bez := [], wyjatkiOd := [194],
    szczegolnaWobec := [] }
/-- art. 600 § 1: zawarcie_umowy_sprzedazy_przez_wykonanie_pierwokupu (czynnosc 153) -/
def n_kc_600_1 : Norma :=
  { id := 196, podmiot := 2, modalnosc := definicja, czynnosc := 153,
    warunki := [64, 142], bez := [67], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 600 § 1: bezskutecznosc_postanowien_udaremniajacych_pierwokup (czynnosc 1) -/
def n_kc_600_1b : Norma :=
  { id := 197, podmiot := 2, modalnosc := definicja, czynnosc := 1,
    warunki := [64, 61], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 600 § 2: wykonanie_prawa_pierwokupu (czynnosc 118) -/
def n_kc_600_2 : Norma :=
  { id := 198, podmiot := 3, modalnosc := uprawnienie, czynnosc := 118,
    warunki := [64, 109], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 600 § 2: uznanie_swiadczenia_dodatkowego_za_niezastrzezone (czynnosc 99) -/
def n_kc_600_2b : Norma :=
  { id := 199, podmiot := 2, modalnosc := definicja, czynnosc := 99,
    warunki := [64, 58, 109], bez := [], wyjatkiOd := [198],
    szczegolnaWobec := [] }
/-- art. 601: skorzystanie_z_pozniejszego_terminu_zaplaty_ceny (czynnosc 61) -/
def n_kc_601_0 : Norma :=
  { id := 200, podmiot := 3, modalnosc := uprawnienie, czynnosc := 61,
    warunki := [64, 9, 154], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 601: wylaczenie_wymogu_zabezpieczenia_zaplaty_ceny (czynnosc 126) -/
def n_kc_601_0b : Norma :=
  { id := 201, podmiot := 2, modalnosc := definicja, czynnosc := 126,
    warunki := [64, 123], bez := [], wyjatkiOd := [200],
    szczegolnaWobec := [] }
/-- art. 602 § 1: zbycie_prawa_pierwokupu (czynnosc 165) -/
def n_kc_602_1 : Norma :=
  { id := 202, podmiot := 3, modalnosc := zakaz, czynnosc := 165,
    warunki := [64], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 602 § 1: podzial_prawa_pierwokupu (czynnosc 36) -/
def n_kc_602_1b : Norma :=
  { id := 203, podmiot := 3, modalnosc := zakaz, czynnosc := 36,
    warunki := [64], bez := [69], wyjatkiOd := [],
    szczegolnaWobec := [] }
/-- art. 602 § 2: wykonanie_prawa_pierwokupu_w_calosci (czynnosc 119) -/
def n_kc_602_2 : Norma :=
  { id := 204, podmiot := 3, modalnosc := uprawnienie, czynnosc := 119,
    warunki := [64, 25, 40], bez := [], wyjatkiOd := [],
    szczegolnaWobec := [] }

/-- Wszystkie normy KC art. 535–602 (kolejność jak w data/norms/kc_535_602.json). -/
def normyKC : List Norma :=
  [n_kc_535_1,
   n_kc_535_1b,
   n_kc_535_1c,
   n_kc_535_1d,
   n_kc_536_1,
   n_kc_536_2,
   n_kc_537_1,
   n_kc_537_2,
   n_kc_537_3,
   n_kc_537_3b,
   n_kc_538_0,
   n_kc_538_0b,
   n_kc_539_0,
   n_kc_540_1,
   n_kc_540_2,
   n_kc_541_0,
   n_kc_543_0,
   n_kc_543_1_1,
   n_kc_543_1_2,
   n_kc_543_1_2b,
   n_kc_544_1,
   n_kc_544_2,
   n_kc_545_1,
   n_kc_545_2,
   n_kc_545_2b,
   n_kc_546_1,
   n_kc_546_2,
   n_kc_546_2b,
   n_kc_546_2c,
   n_kc_546_1_1,
   n_kc_546_1_2,
   n_kc_546_1_2b,
   n_kc_546_1_3,
   n_kc_546_1_4,
   n_kc_546_1_5,
   n_kc_547_1,
   n_kc_547_1b,
   n_kc_547_2,
   n_kc_547_3,
   n_kc_548_1,
   n_kc_548_2,
   n_kc_548_3,
   n_kc_548_3b,
   n_kc_548_3c,
   n_kc_549_p1,
   n_kc_549_p2,
   n_kc_549_p2b,
   n_kc_550_0,
   n_kc_551_1,
   n_kc_551_2,
   n_kc_551_2b,
   n_kc_551_2c,
   n_kc_552_0,
   n_kc_552_0b,
   n_kc_554_0,
   n_kc_555_0,
   n_kc_556_0,
   n_kc_556_1_1,
   n_kc_556_1_1p1,
   n_kc_556_1_1p2,
   n_kc_556_1_1p3,
   n_kc_556_1_1p4,
   n_kc_556_1_2,
   n_kc_556_1_3,
   n_kc_556_2_0,
   n_kc_556_3_0,
   n_kc_556_3_0b,
   n_kc_556_4_0,
   n_kc_556_5_0,
   n_kc_557_1,
   n_kc_557_2,
   n_kc_557_3,
   n_kc_558_1,
   n_kc_558_1b,
   n_kc_558_2,
   n_kc_559_0,
   n_kc_560_1,
   n_kc_560_1b,
   n_kc_560_1c,
   n_kc_560_3,
   n_kc_560_4,
   n_kc_561_1,
   n_kc_561_2,
   n_kc_561_3,
   n_kc_561_3b,
   n_kc_561_1_1,
   n_kc_561_1_1b,
   n_kc_561_1_2,
   n_kc_561_2_1,
   n_kc_561_2_2,
   n_kc_561_2_3,
   n_kc_561_3_0,
   n_kc_561_3_0b,
   n_kc_561_4_0,
   n_kc_561_5_0,
   n_kc_562_1,
   n_kc_563_1,
   n_kc_563_2,
   n_kc_564_0,
   n_kc_565_0,
   n_kc_566_1,
   n_kc_566_1b,
   n_kc_566_2,
   n_kc_567_1,
   n_kc_567_2,
   n_kc_567_2b,
   n_kc_567_2c,
   n_kc_567_2d,
   n_kc_567_2e,
   n_kc_568_1,
   n_kc_568_2,
   n_kc_568_2b,
   n_kc_568_3,
   n_kc_568_3b,
   n_kc_568_3c,
   n_kc_568_4,
   n_kc_568_5,
   n_kc_568_6,
   n_kc_568_1_0,
   n_kc_568_1_0b,
   n_kc_573_0,
   n_kc_573_0b,
   n_kc_574_1,
   n_kc_574_1b,
   n_kc_574_2,
   n_kc_575_0,
   n_kc_575_1_0,
   n_kc_576_0,
   n_kc_577_1,
   n_kc_577_1b,
   n_kc_577_2,
   n_kc_577_3,
   n_kc_577_4,
   n_kc_577_1_1,
   n_kc_577_1_1b,
   n_kc_577_1_1c,
   n_kc_577_1_2p1,
   n_kc_577_1_2p2,
   n_kc_577_1_2p3,
   n_kc_577_1_2p4,
   n_kc_577_1_2p5,
   n_kc_577_1_3,
   n_kc_577_2_0,
   n_kc_577_3_0,
   n_kc_577_3_0b,
   n_kc_578_0,
   n_kc_579_1,
   n_kc_579_2,
   n_kc_579_3,
   n_kc_579_3b,
   n_kc_580_1,
   n_kc_580_2,
   n_kc_580_2b,
   n_kc_580_3,
   n_kc_581_1,
   n_kc_581_1b,
   n_kc_581_2,
   n_kc_583_1,
   n_kc_583_2,
   n_kc_584_1,
   n_kc_584_2,
   n_kc_585_0,
   n_kc_585_0b,
   n_kc_586_1,
   n_kc_586_2,
   n_kc_586_2b,
   n_kc_586_3,
   n_kc_586_3b,
   n_kc_587_0,
   n_kc_588_1,
   n_kc_588_2,
   n_kc_588_3,
   n_kc_589_0,
   n_kc_590_1,
   n_kc_590_1b,
   n_kc_591_0,
   n_kc_592_1,
   n_kc_592_1b,
   n_kc_592_2,
   n_kc_593_1,
   n_kc_593_1b,
   n_kc_593_2,
   n_kc_593_2b,
   n_kc_594_1,
   n_kc_594_1b,
   n_kc_594_2,
   n_kc_595_1,
   n_kc_595_2,
   n_kc_596_0,
   n_kc_597_1,
   n_kc_597_2,
   n_kc_597_2b,
   n_kc_598_1,
   n_kc_598_2,
   n_kc_599_1,
   n_kc_599_2,
   n_kc_600_1,
   n_kc_600_1b,
   n_kc_600_2,
   n_kc_600_2b,
   n_kc_601_0,
   n_kc_601_0b,
   n_kc_602_1,
   n_kc_602_1b,
   n_kc_602_2]

/-- Świat dla kandydata 1 (pozorna_wyjatek): kc-558-1 vs kc-558-1b (modyfikacja_odpowiedzialnosci_z_rekojmi). Prawdziwe fakty: kupujacy_konsument, umowa_sprzedazy. -/
def swiat_1 : List Nat := [30, 119]
theorem konfliktSurowy_1 : konflikt n_kc_558_1 n_kc_558_1b swiat_1 = true := by decide
theorem pozorny_1 : konfliktPelny normyKC n_kc_558_1 n_kc_558_1b swiat_1 = false := by decide

/-- Świat dla kandydata 2 (pozorna_lex_specialis): kc-558-1 vs kc-584-1 (modyfikacja_odpowiedzialnosci_z_rekojmi). Prawdziwe fakty: sprzedaz_na_raty, umowa_sprzedazy. -/
def swiat_2 : List Nat := [105, 119]
theorem konfliktSurowy_2 : konflikt n_kc_558_1 n_kc_584_1 swiat_2 = true := by decide
theorem pozorny_2 : konfliktPelny normyKC n_kc_558_1 n_kc_584_1 swiat_2 = false := by decide

/-- Świat dla kandydata 3 (pozorna_lex_specialis): kc-560-1b vs kc-560-4 (odstapienie_od_umowy_z_powodu_wady). Prawdziwe fakty: rzecz_ma_wade, umowa_sprzedazy, wada_nieistotna. -/
def swiat_3 : List Nat := [77, 119, 129]
theorem konfliktSurowy_3 : konflikt n_kc_560_1b n_kc_560_4 swiat_3 = true := by decide
theorem pozorny_3 : konfliktPelny normyKC n_kc_560_1b n_kc_560_4 swiat_3 = false := by decide

/-- Świat dla kandydata 4 (pozorna_lex_specialis): kc-560-4 vs kc-568-3 (odstapienie_od_umowy_z_powodu_wady). Prawdziwe fakty: rzecz_ma_wade, umowa_sprzedazy, w_terminach_z_art_568_par_2, wada_nieistotna. -/
def swiat_4 : List Nat := [77, 119, 125, 129]
theorem konfliktSurowy_4 : konflikt n_kc_560_4 n_kc_568_3 swiat_4 = true := by decide
theorem pozorny_4 : konfliktPelny normyKC n_kc_560_4 n_kc_568_3 swiat_4 = false := by decide

end PlLaw
