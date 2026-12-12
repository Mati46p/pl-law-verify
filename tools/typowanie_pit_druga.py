"""Reczne typowanie norm: PIT, obowiazki platnikow (art. 41-42g), tekst jednolity DU/2026/592 (akt DU/1991/350).
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/pit_probka.json (Refs #57). Typowana od zera z tekstu jednostek,
bez zagladania do pierwszego typowania (tools/typowanie_pit.py). Ustawa uzywa "ust." (w zapisie przepisu "§").
Uchylone jednostki, urwane pozycje wyliczen bez wlasnej tresci (art. 41 ust. 7 pkt 3, ust. 21 pkt 2, ust. 24 pkt 2)
i same naglowki nie dostaja normy.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
"""

PLIK = "pit_obowiazki_platnikow_druga.json"
KATALOG = "data/norms_druga"
HTML = "samples/pit_tj_art41-42.html"
PREFIKS = "pit"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
PL, PO, ORG, MIN = "platnik", "podatnik", "organ_podatkowy", "minister_finansow"
OG = "inny:ogol_adresatow"

N("art. 41 § 2b", "powinno zawierać dane identyfikacyjne podatnika", OG, DE, "tresc_oswiadczenia_dane_identyfikacyjne_podatnika_zakladu", "oswiadczenie_z_ust_2a")
N("art. 41 § 4ab", "są obowiązane jako płatnicy pobierać zryczałtowany podatek dochodowy", PL, OB, "pobranie_zryczaltowanego_podatku_od_podzielonych_zyskow", "wyplata_podzielonych_zyskow_z_okresu_ryczaltu_od_dochodow_spolek")
N("art. 41 § 4c", "jest obowiązana, jako płatnik, pobierać zryczałtowany podatek dochodowy", PL, OB, "pobranie_zryczaltowanego_podatku_przez_spolke_nabywajaca_lub_przejmujaca", "spolka_nabywajaca_udzialy_w_drodze_wymiany_lub_przejmujaca_lub_nowo_zawiazana")
N("art. 41 § 4ca", "jest obowiązana jako płatnik pobierać zryczałtowany podatek dochodowy", PL, OB, "pobranie_zryczaltowanego_podatku_przez_spolke_niebedaca_osoba_prawna", "spolka_niebedaca_osoba_prawna")
N("art. 41 § 4f", "jest obowiązana wpłacić na rachunek właściwego urzędu skarbowego, jako płatnik, zaliczkę na podatek od dochodu z tego tytułu w wysokości 19 %", PL, OB, "wplata_zaliczki_19_proc_przez_spolke_nieruchomosciowa", "zbycie_udzialow_spolki_nieruchomosciowej zbywca_zagraniczny termin_20_dnia_nastepnego_miesiaca")
N("art. 41 § 4i", "Podatnik jest obowiązany przed terminem, o którym mowa w ust. 4f i ust. 4g zdaniu drugim, przekazać płatnikowi kwotę zaliczki na podatek", PO, OB, "przekazanie_platnikowi_kwoty_zaliczki_przed_terminem", "zaliczka_od_zbycia_udzialow_spolki_nieruchomosciowej")
N("art. 41 § 4i", "płatnik jest obowiązany przesłać podatnikowi informację o wpłaconej zaliczce na podatek", PL, OB, "przeslanie_podatnikowi_informacji_o_wplaconej_zaliczce", "wplata_zaliczki_na_rachunek_urzedu_skarbowego")
N("art. 41 § 7b", "podatnik jest obowiązany wpłacić płatnikowi kwotę należnego zryczałtowanego podatku w terminie do 10. dnia miesiąca następującego po miesiącu, w którym podatnik otrzymał takie świadczenie lub mienie", PO, OB, "wplata_platnikowi_zryczaltowanego_podatku_od_swiadczenia_niepieniezne", "swiadczenie_lub_mienie_inne_niz_pieniadze termin_10_dnia_nastepnego_miesiaca")
N("art. 41 § 7b", "Wpłatę tę uznaje się za podatek pobrany przez płatnika", OG, DE, "uznanie_wplaty_za_podatek_pobrany_przez_platnika", "wplata_podatnika_z_ust_7b")
N("art. 41 § 9", "płatnik pobiera zryczałtowany podatek dochodowy na zasadach określonych w art. 29 bez względu na to, czy podatnik ma miejsce zamieszkania na terytorium Rzeczypospolitej Polskiej", PL, OB, "pobranie_podatku_wg_art_29_niezaleznie_od_rezydencji_podatnika", "przypadek_z_ust_4 certyfikat_rezydencji_uzyskany_od_podatnika", p="srednia")
N("art. 41 § 9c", "odpowiedzialność za niepobranie podatku przez płatnika lub pobranie podatku w wysokości niższej od należnej ponosi podatnik", PO, OB, "odpowiedzialnosc_za_niepobranie_lub_zanizenie_podatku", "niedopelnienie_obowiazku_z_ust_9b", p="srednia")
N("art. 41 § 13", "wypłacone należności przelicza się na złote według kursu średniego waluty obcej ogłaszanego przez Narodowy Bank Polski z ostatniego dnia roboczego poprzedzającego dzień wypłaty", OG, DE, "przeliczenie_wyplat_w_walucie_obcej_wg_kursu_nbp", "wyplata_w_walucie_obcej ustalanie_przekroczenia_kwoty_z_ust_12")
N("art. 41 § 13", "Przepis stosuje się odpowiednio do postawionych do dyspozycji pieniędzy lub wartości pieniężnych", OG, DE, "odpowiednie_stosowanie_przelicznika_do_pieniedzy_postawionych_do_dyspozycji", "pieniadze_postawione_do_dyspozycji_podatnika")
N("art. 41 § 14", "domniemywa się, że przekroczyła ona kwotę, o której mowa w ust. 12", OG, DE, "domniemanie_przekroczenia_kwoty_z_ust_12", "niemozliwosc_ustalenia_lacznej_kwoty_wyplat", p="srednia")
N("art. 41 § 21", "płatnik, w terminie do ostatniego dnia miesiąca następującego po zakończeniu roku podatkowego, o którym mowa w tym przepisie, składa oświadczenie do organu podatkowego", PL, OB, "zlozenie_oswiadczenia_organowi_podatkowemu_po_zakonczeniu_roku", "oswiadczenie_z_ust_15_zlozone dalsze_wyplaty_na_rzecz_tego_samego_podatnika termin_koniec_miesiaca_po_roku_podatkowym")
N("art. 41 § 24a", "pod warunkiem złożenia przez emitenta do organu podatkowego, o którym mowa w art. 44f ust. 15, oświadczenia, że emitent dochował należytej staranności", OG, DE, "warunek_niepobrania_podatku_oswiadczenie_emitenta", "niepobranie_podatku_od_odsetek_z_obligacji_ust_24_pkt_2")
N("art. 41 § 27", "składa się w postaci elektronicznej odpowiadającej strukturze logicznej dostępnej w Biuletynie Informacji Publicznej", OG, DE, "forma_elektroniczna_oswiadczen_z_ust_15_21_24a", "oswiadczenie_z_ust_15_21_lub_24a", p="srednia")
N("art. 41 § 28", "Minister właściwy do spraw finansów publicznych określi, w drodze rozporządzenia, sposób przesyłania oświadczeń", MIN, OB, "wydanie_rozporzadzenia_o_sposobie_przesylania_oswiadczen", "", p="srednia", u="Delegacja obligatoryjna (okresli); mogłaby być kompetencja.")
N("art. 41a", "na wniosek podatnika obliczają i pobierają w ciągu roku zaliczki na podatek dochodowy", PL, OB, "obliczanie_zaliczek_wg_wyzszej_stawki_skali_na_wniosek_podatnika", "wniosek_podatnika")
N("art. 41c § 3", "Przedstawiciela podatkowego ustanawia się w drodze umowy zawartej w formie pisemnej", OG, DE, "forma_ustanowienia_przedstawiciela_podatkowego_umowa_pisemna", "ustanowienie_przedstawiciela_podatkowego")
N("art. 41c § 4", "Przedstawiciel podatkowy wykonuje w imieniu i na rzecz spółki nieruchomościowej, dla której został ustanowiony, obowiązki płatnika", "inny:przedstawiciel_podatkowy", OB, "wykonywanie_obowiazkow_platnika_w_imieniu_spolki_nieruchomosciowej", "ustanowienie_przedstawiciela_podatkowego_dla_spolki_nieruchomosciowej")
N("art. 41c § 9", "stosuje się odpowiednio przepisy działu IV Ordynacji podatkowej", OG, DE, "odpowiednie_stosowanie_ordynacji_do_postepowania_w_sprawie_kary", "postepowanie_w_sprawie_nalozenia_kary_pienieznej")
N("art. 41c § 9", "od decyzji w sprawie nałożenia kary pieniężnej przysługuje odwołanie do dyrektora izby administracji skarbowej", OG, UP, "odwolanie_od_decyzji_o_karze_do_dyrektora_izby", "decyzja_o_nalozeniu_kary_pienieznej", p="srednia")
N("art. 41d § 1", "Organ podatkowy na wniosek złożony przez podatnika, płatnika lub podmiot dokonujący wypłaty należności za pośrednictwem podmiotów prowadzących rachunki papierów wartościowych albo rachunki zbiorcze wydaje opinię o stosowaniu przez płatnika stawki podatku", ORG, OB, "wydanie_opinii_o_stosowaniu_preferencji", "wniosek_podatnika_platnika_lub_podmiotu_wyplacajacego wykazanie_spelnienia_warunkow_umowy")
N("art. 41d § 5", "Opinię o stosowaniu preferencji wydaje się bez zbędnej zwłoki, niepóźniej niż w terminie 6 miesięcy od dnia wpływu wniosku do organu podatkowego", ORG, OB, "wydanie_opinii_w_terminie_6_miesiecy", "wniosek_o_opinie_o_stosowaniu_preferencji")
N("art. 41d § 8 pkt 2", "ostatniego dnia miesiąca następującego po miesiącu, w którym upłynął termin, o którym mowa w ust. 7", OG, DE, "wygasniecie_opinii_po_miesiacu_od_uplywu_terminu_informowania", "wnioskodawca_poinformowal_o_istotnej_zmianie_okolicznosci")
N("art. 41d § 8 pkt 3", "z dniem, w którym podatnik, którego dotyczy ta opinia, przestał spełniać warunki zastosowania umowy o unikaniu podwójnego opodatkowania", OG, DE, "wygasniecie_opinii_z_dniem_utraty_warunkow_umowy", "podatnik_przestal_spelniac_warunki_umowy brak_poinformowania_organu_zgodnie_z_ust_7")
N("art. 41d § 9", "stosuje się odpowiednio przepisy art. 44f ust. 3, 5–8 i 11", OG, DE, "odpowiednie_stosowanie_przepisow_w_sprawie_opinii", "sprawa_nieuregulowana_w_ust_1_8_o_opinii")
N("art. 42 § 2", "są obowiązani przesłać podatnikom", PL, OB, "przeslanie_podatnikom_i_urzedom_skarbowym_informacji", "platnik_z_ust_1")
N("art. 42 § 3", "informacje te płatnik składa niepóźniej niż w dniu zaprzestania prowadzenia działalności", PL, OB, "zlozenie_informacji_w_dniu_zaprzestania_dzialalnosci", "zaprzestanie_dzialalnosci_przed_uplywem_terminu_na_informacje")
N("art. 42 § 9", "płatnik jest obowiązany zawiadomić o wartości i rodzaju dokonanych wypłat (świadczeń)", PL, OB, "zawiadomienie_o_wyplatach_bez_pobranego_podatku_do_podmiotu_powiazanego", "wyplaty_na_rzecz_podmiotu_powiazanego_ponad_kwote_z_art_41_ust_12 niepobranie_podatku_zgodnie_z_art_41_ust_2a")
N("art. 42 § 9a", "Zawiadomienia, o którym mowa w ust. 9, nie składa się", OG, DE, "brak_obowiazku_zawiadomienia_ponizej_progu_500000", "wyplaty_bez_podatku_nie_przekroczyly_500000_zl", p="srednia", u="Wylaczenie obowiazku z ust. 9; moze byc typowane jako zakaz lub uprawnienie.")
N("art. 42a § 1", "są obowiązane sporządzić informację według ustalonego wzoru o wysokości przychodów i przesłać ją podatnikowi oraz urzędowi skarbowemu", PL, OB, "sporzadzenie_i_przeslanie_informacji_o_wysokosci_przychodow", "wyplata_naleznosci_lub_swiadczen_z_art_20_ust_1 brak_obowiazku_poboru_zaliczek")
N("art. 42e § 2", "Przy obliczaniu zaliczki, o której mowa w ust. 1, uwzględnia się", OG, DE, "uwzglednienie_elementow_przy_obliczaniu_zaliczki_przez_organ_egzekucyjny", "zaliczka_z_ust_1")
N("art. 42e § 2 pkt 2", "składki na ubezpieczenie społeczne, o których mowa w art. 26 ust. 1 pkt 2 lit. b, potrącone w danym miesiącu", OG, DE, "uwzglednienie_skladek_na_ubezpieczenie_spoleczne_przy_zaliczce", "zaliczka_z_ust_1 skladki_potracone_w_danym_miesiacu")
N("art. 42f § 2", "na przedsiębiorstwie w spadku ciążą również obowiązki określone w art. 42a", "inny:przedsiebiorstwo_w_spadku", OB, "wykonanie_obowiazkow_z_art_42a_przez_przedsiebiorstwo_w_spadku", "okres_zarzadu_sukcesyjnego")
N("art. 42g § 1 pkt 2", "podatnikowi – w terminie do końca lutego roku następującego po roku podatkowym", PL, OB, "przeslanie_podatnikowi_rocznego_obliczenia_do_konca_lutego", "rok_podatkowy_zakonczony")
