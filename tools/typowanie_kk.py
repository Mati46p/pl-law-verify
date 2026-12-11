"""Reczne typowanie norm: Kodeks karny, zasady odpowiedzialnosci karnej i kary (art. 1-44), tekst jednolity DU/2026/1342.
PIERWSZE typowanie (Refs #41), format jak tools/typowanie_kc.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kk_zasady_kary.json"
HTML = "samples/kk_tj_art1-44.html"
PREFIKS = "kk"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
SP, SA = "sprawca", "sąd"
OG = "inny:ogol_adresatow"

# --- normy ---
# --- Rozdzial I: zasady odpowiedzialnosci karnej (art. 1-31) ---
ODP = "ponoszenie_odpowiedzialnosci_karnej"
PRZ = "popelnienie_przestepstwa"
CZZ = "czyn_zabroniony"
N("art. 1 § 1", "Odpowiedzialności karnej podlega ten tylko, kto popełnia czyn zabroniony pod groźbą kary przez ustawę obowiązującą w czasie jego popełnienia.",
  SP, DE, ODP, f"{CZZ} zagrozenie_kara_w_ustawie_obowiazujacej_w_czasie_czynu",
  u="Reguła nullum crimen: odpowiedzialność tylko za czyn zabroniony ustawą obowiązującą w czasie czynu.")
N("art. 1 § 2", "Nie stanowi przestępstwa czyn zabroniony, którego społeczna szkodliwość jest znikoma.", SP, DE, PRZ,
  f"{CZZ} spoleczna_szkodliwosc_znikoma")
N("art. 1 § 3", "Nie popełnia przestępstwa sprawca czynu zabronionego, jeżeli nie można mu przypisać winy w czasie czynu.", SP, DE, PRZ,
  f"{CZZ} brak_mozliwosci_przypisania_winy")
N("art. 2", "Odpowiedzialności karnej za przestępstwo skutkowe popełnione przez zaniechanie podlega ten tylko, na kim ciążył prawny, szczególny obowiązek zapobiegnięcia skutkowi.",
  SP, DE, ODP, "przestepstwo_skutkowe_przez_zaniechanie prawny_szczegolny_obowiazek_zapobiegniecia_skutkowi")
N("art. 3", "Kary oraz inne środki przewidziane w tym kodeksie stosuje się z uwzględnieniem zasad humanitaryzmu, w szczególności z poszanowaniem godności człowieka.",
  SA, OB, "stosowanie_kar_z_poszanowaniem_godnosci", "stosowanie_kary_lub_srodka", p="srednia", u="Norma programowa; adresat domyślny: sąd.")
N("art. 4 § 1", "stosuje się ustawę nową", SA, OB, "stosowanie_ustawy", "zmiana_ustawy_miedzy_czynem_a_orzekaniem",
  u="Reguła ogólna intertemporalna; wyjątek w drugiej normie.")
N("art. 4 § 1", "należy stosować ustawę obowiązującą poprzednio, jeżeli jest względniejsza dla sprawcy", SA, OB, "stosowanie_ustawy",
  "zmiana_ustawy_miedzy_czynem_a_orzekaniem ustawa_poprzednia_wzgledniejsza_dla_sprawcy", wyj=["art. 4 § 1"], u="Wyjątek względem ustawy nowej („jednakże”).")
N("art. 4 § 2", "wymierzoną karę obniża się do wysokości najsurowszej kary możliwej do orzeczenia na podstawie nowej ustawy", SA, OB,
  "obnizenie_kary_do_maksimum_nowej_ustawy", "zmiana_ustawy_po_wyroku kara_orzeczona_ponad_maksimum_nowej_ustawy")
N("art. 4 § 3", "wymierzoną karę pozbawienia wolności podlegającą wykonaniu zamienia się na grzywnę albo karę ograniczenia wolności", SA, OB,
  "zamiana_kary_pozbawienia_wolnosci_na_lagodniejsza", "zmiana_ustawy_po_wyroku czyn_nie_zagrozony_juz_kara_pozbawienia_wolnosci kara_pozbawienia_wolnosci_podlegajaca_wykonaniu")
N("art. 4 § 4", "skazanie ulega zatarciu z mocy prawa", "inny:skazany", DE, "zatarcie_skazania_z_mocy_prawa", "zmiana_ustawy_po_wyroku czyn_nie_jest_juz_zabroniony")
N("art. 5", "Ustawę karną polską stosuje się do sprawcy, który popełnił czyn zabroniony na terytorium Rzeczypospolitej Polskiej", SA, OB,
  "stosowanie_polskiej_ustawy_karnej", f"{CZZ} czyn_na_terytorium_rp_lub_polskim_statku brak_umowy_miedzynarodowej_stanowiacej_inaczej",
  u="Warunek „chyba że umowa międzynarodowa” wyrażony jako brak_umowy_miedzynarodowej_stanowiacej_inaczej.")
N("art. 8", "Zbrodnię można popełnić tylko umyślnie", SP, ZA, "popelnienie_zbrodni_nieumyslnie", "zbrodnia")
N("art. 8", "występek można popełnić także nieumyślnie, jeżeli ustawa tak stanowi", SP, UP, "popelnienie_wystepku_nieumyslnie",
  "wystepek ustawa_przewiduje_nieumyslnosc", p="srednia", u="Konstrukcja dopuszczalności; typowana jako uprawnienie-zakres odpowiedzialności.")
N("art. 9 § 3", "Sprawca ponosi surowszą odpowiedzialność, którą ustawa uzależnia od określonego następstwa czynu zabronionego, jeżeli następstwo to przewidywał albo mógł przewidzieć.",
  SP, DE, "ponoszenie_surowszej_odpowiedzialnosci_za_nastepstwo", f"{CZZ} nastepstwo_czynu_przewidziane_lub_mozliwe_do_przewidzenia")
N("art. 10 § 1", "Na zasadach określonych w tym kodeksie odpowiada ten, kto popełnia czyn zabroniony po ukończeniu 17 lat.", SP, DE, ODP,
  f"{CZZ} ukonczone_17_lat")
N("art. 10 § 2", "może odpowiadać na zasadach określonych w tym kodeksie", "inny:nieletni", UP, ODP,
  f"{CZZ} ukonczone_15_lat brak_ukonczonych_17_lat czyn_z_katalogu_art_10_par_2 okolicznosci_przemawiaja_za_odpowiedzialnoscia_na_zasadach_kk",
  szcz=["art. 10 § 1"], p="srednia", u="Katalog czynów w tekście; „może odpowiadać” jako dopuszczalność, nie kompetencja sądu.")
N("art. 10 § 2a", "może odpowiadać na zasadach określonych w tym kodeksie", "inny:nieletni", UP, ODP,
  f"{CZZ} ukonczone_14_lat brak_ukonczonych_15_lat czyn_z_art_148_par_2_lub_3 okolicznosci_przemawiaja_za_odpowiedzialnoscia_na_zasadach_kk uzasadnione_przypuszczenie_nieskutecznosci_srodkow_wychowawczych",
  szcz=["art. 10 § 1"], p="srednia")
N("art. 10 § 3", "orzeczona kara nie może przekroczyć dwóch trzecich górnej granicy ustawowego zagrożenia", SA, ZA, "wymierzenie_kary_ponad_dwie_trzecie_zagrozenia",
  "nieletni_odpowiada_na_zasadach_kk przestepstwo_nie_zagrozone_kara_dozywocia")
N("art. 10 § 3", "sąd może zastosować nadzwyczajne złagodzenie kary", SA, KO, "nadzwyczajne_zlagodzenie_kary", "nieletni_odpowiada_na_zasadach_kk")
N("art. 10 § 4", "sąd zamiast kary stosuje środki wychowawcze, lecznicze albo poprawcze przewidziane dla nieletnich", SA, OB,
  "zastosowanie_srodkow_dla_nieletnich_zamiast_kary", "wystepek_popelniony_po_17_przed_18_rokiem_zycia okolicznosci_przemawiaja_za_srodkami_dla_nieletnich")
N("art. 11 § 1", "Ten sam czyn może stanowić tylko jedno przestępstwo.", OG, DE, "kwalifikacja_czynu_jako_jednego_przestepstwa", CZZ)
N("art. 11 § 2", "sąd skazuje za jedno przestępstwo na podstawie wszystkich zbiegających się przepisów", SA, OB, "skazanie_za_jedno_przestepstwo",
  f"{CZZ} czyn_wyczerpuje_znamiona_wielu_przepisow")
N("art. 11 § 3", "sąd wymierza karę na podstawie przepisu przewidującego karę najsurowszą", SA, OB, "wymierzenie_kary_z_przepisu_najsurowszego",
  f"{CZZ} czyn_wyczerpuje_znamiona_wielu_przepisow")
N("art. 12 § 2", "Odpowiada jak za jeden czyn zabroniony wyczerpujący znamiona przestępstwa ten, kto w krótkich odstępach czasu", SP, DE, ODP,
  "dwa_lub_wiecej_umyslnych_wykroczen_przeciwko_mieniu krotkie_odstepy_czasu ta_sama_sposobnosc laczna_wartosc_mienia_uzasadnia_przestepstwo")
N("art. 13 § 1", "Odpowiada za usiłowanie, kto w zamiarze popełnienia czynu zabronionego swoim zachowaniem bezpośrednio zmierza do jego dokonania", SP, DE,
  ODP, "zamiar_popelnienia_czynu_zabronionego zachowanie_bezposrednio_zmierzajace_do_dokonania brak_dokonania")
N("art. 14 § 1", "Sąd wymierza karę za usiłowanie w granicach zagrożenia przewidzianego dla danego przestępstwa.", SA, OB,
  "wymierzenie_kary_za_usilowanie_w_granicach_zagrozenia", "usilowanie")
N("art. 14 § 2", "sąd może zastosować nadzwyczajne złagodzenie kary, a nawet odstąpić od jej wymierzenia", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "usilowanie_nieudolne_art_13_par_2")
N("art. 15 § 1", "Nie podlega karze za usiłowanie, kto dobrowolnie odstąpił od dokonania lub zapobiegł skutkowi", SP, DE, "karalnosc_usilowania",
  "usilowanie dobrowolne_odstapienie_od_dokonania_lub_zapobiegniecie_skutkowi", u="Brak karalności jako reguła z skutkiem prawnym.")
N("art. 15 § 2", "Sąd może zastosować nadzwyczajne złagodzenie kary w stosunku do sprawcy, który dobrowolnie starał się zapobiec skutkowi", SA, KO,
  "nadzwyczajne_zlagodzenie_kary", "usilowanie dobrowolna_proba_zapobiezenia_skutkowi")
N("art. 16 § 2", "Przygotowanie jest karalne tylko wtedy, gdy ustawa tak stanowi.", SP, DE, "karalnosc_przygotowania", "przygotowanie ustawa_przewiduje_karalnosc_przygotowania")
N("art. 17 § 1", "Nie podlega karze za przygotowanie, kto dobrowolnie od niego odstąpił", SP, DE, "karalnosc_przygotowania",
  "przygotowanie dobrowolne_odstapienie_od_przygotowania")
N("art. 17 § 2", "Nie podlega karze za przygotowanie osoba, do której stosuje się art. 15 § 1.", SP, DE, "karalnosc_przygotowania",
  "przygotowanie dobrowolne_odstapienie_od_dokonania_lub_zapobiegniecie_skutkowi")
N("art. 18 § 2", "Odpowiada za podżeganie, kto chcąc, aby inna osoba dokonała czynu zabronionego, nakłania ją do tego.", SP, DE, "odpowiedzialnosc_za_podzeganie",
  "chec_aby_inna_osoba_dokonala_czynu_zabronionego naklanianie_do_czynu_zabronionego")
N("art. 18 § 3", "Odpowiada za pomocnictwo, kto w zamiarze, aby inna osoba dokonała czynu zabronionego, swoim zachowaniem ułatwia jego popełnienie", SP, DE,
  "odpowiedzialnosc_za_pomocnictwo", "zamiar_aby_inna_osoba_dokonala_czynu_zabronionego ulatwienie_popelnienia_czynu")
N("art. 19 § 1", "Sąd wymierza karę za podżeganie lub pomocnictwo w granicach zagrożenia przewidzianego za sprawstwo.", SA, OB,
  "wymierzenie_kary_za_podzeganie_lub_pomocnictwo_w_granicach_sprawstwa", "podzeganie_lub_pomocnictwo")
N("art. 19 § 2", "Wymierzając karę za pomocnictwo sąd może zastosować nadzwyczajne złagodzenie kary.", SA, KO, "nadzwyczajne_zlagodzenie_kary", "pomocnictwo")
N("art. 20", "Każdy ze współdziałających w popełnieniu czynu zabronionego odpowiada w granicach swojej umyślności lub nieumyślności", SP, DE, ODP,
  "wspoldzialanie_w_popelnieniu_czynu_zabronionego", u="Indywidualizacja odpowiedzialności współdziałających.")
N("art. 21 § 1", "Okoliczności osobiste, wyłączające lub łagodzące albo zaostrzające odpowiedzialność karną, uwzględnia się tylko co do osoby, której dotyczą.",
  SA, OB, "uwzglednienie_okolicznosci_osobistych_tylko_co_do_osoby_ktorej_dotycza", "okolicznosc_osobista_wplywajaca_na_odpowiedzialnosc")
N("art. 21 § 2", "współdziałający podlega odpowiedzialności karnej przewidzianej za ten czyn zabroniony, gdy o tej okoliczności wiedział", SP, DE, ODP,
  "wspoldzialanie_w_popelnieniu_czynu_zabronionego okolicznosc_osobista_sprawcy_jest_znamieniem wspoldzialajacy_wiedzial_o_okolicznosci", wyj=["art. 21 § 1"],
  p="srednia", u="Odstępstwo od zasady indywidualizacji z § 1; tekst tego nie sygnalizuje wprost.")
N("art. 21 § 3", "sąd może zastosować nadzwyczajne złagodzenie kary", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "wspoldzialajacy_nie_dotyczy_okolicznosc_osobista_znamieniem")
N("art. 22 § 1", "podmiot określony w art. 18 § 2 i 3 odpowiada jak za usiłowanie", SP, DE, "odpowiedzialnosc_podzegacza_lub_pomocnika_jak_za_usilowanie",
  "podzeganie_lub_pomocnictwo czynu_zabronionego_tylko_usilowano_dokonac")
N("art. 22 § 2", "sąd może zastosować nadzwyczajne złagodzenie kary, a nawet odstąpić od jej wymierzenia", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "podzeganie_lub_pomocnictwo czynu_zabronionego_nie_usilowano_dokonac")
N("art. 23 § 1", "Nie podlega karze współdziałający, który dobrowolnie zapobiegł dokonaniu czynu zabronionego.", SP, DE, ODP,
  "wspoldzialanie_w_popelnieniu_czynu_zabronionego dobrowolne_zapobiegniecie_dokonaniu_czynu")
N("art. 23 § 2", "Sąd może zastosować nadzwyczajne złagodzenie kary w stosunku do współdziałającego, który dobrowolnie starał się zapobiec dokonaniu czynu zabronionego.",
  SA, KO, "nadzwyczajne_zlagodzenie_kary", "wspoldzialanie_w_popelnieniu_czynu_zabronionego dobrowolna_proba_zapobiezenia_dokonaniu_czynu")
N("art. 24", "Odpowiada jak za podżeganie, kto w celu skierowania przeciwko innej osobie postępowania karnego nakłania ją do popełnienia czynu zabronionego", SP,
  DE, "odpowiedzialnosc_za_podzeganie", "naklanianie_do_czynu_w_celu_skierowania_przeciwko_osobie_postepowania_karnego")
N("art. 25 § 1", "Nie popełnia przestępstwa, kto w obronie koniecznej odpiera bezpośredni, bezprawny zamach na jakiekolwiek dobro chronione prawem.", SP, DE, PRZ,
  "obrona_konieczna bezposredni_bezprawny_zamach_na_dobro_chronione")
N("art. 25 § 2", "sąd może zastosować nadzwyczajne złagodzenie kary, a nawet odstąpić od jej wymierzenia", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "przekroczenie_granic_obrony_koniecznej")
N("art. 25 § 2a", "Nie podlega karze, kto przekracza granice obrony koniecznej, odpierając zamach polegający na wdarciu się do mieszkania", SP, DE, ODP,
  "przekroczenie_granic_obrony_koniecznej zamach_polegajacy_na_wdarciu_sie_do_mieszkania brak_razacego_przekroczenia_granic_obrony",
  u="„Chyba że rażące” ujęte jako brak_razacego_przekroczenia_granic_obrony.")
N("art. 25 § 3", "Nie podlega karze, kto przekracza granice obrony koniecznej pod wpływem strachu lub wzburzenia usprawiedliwionych okolicznościami zamachu.", SP, DE,
  ODP, "przekroczenie_granic_obrony_koniecznej strach_lub_wzburzenie_usprawiedliwione_okolicznosciami_zamachu")
N("art. 26 § 1", "Nie popełnia przestępstwa, kto działa w celu uchylenia bezpośredniego niebezpieczeństwa grożącego jakiemukolwiek dobru chronionemu prawem", SP, DE,
  PRZ, "stan_wyzszej_koniecznosci bezposrednie_niebezpieczenstwo_dla_dobra niemozliwosc_uniknienia_niebezpieczenstwa_inaczej dobro_poswiecone_nizszej_wartosci_od_ratowanego")
N("art. 26 § 2", "Nie popełnia przestępstwa także ten, kto, ratując dobro chronione prawem w warunkach określonych w § 1, poświęca dobro, które nie przedstawia wartości oczywiście wyższej od dobra ratowanego.",
  SP, DE, PRZ, "stan_wyzszej_koniecznosci bezposrednie_niebezpieczenstwo_dla_dobra niemozliwosc_uniknienia_niebezpieczenstwa_inaczej brak_dobra_poswieconego_oczywiscie_wyzszego_od_ratowanego",
  p="srednia", u="Wariant na nieco szerszych warunkach niż § 1; wyłączony przez art. 26 § 4.")
N("art. 26 § 3", "sąd może zastosować nadzwyczajne złagodzenie kary, a nawet odstąpić od jej wymierzenia", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "przekroczenie_granic_stanu_wyzszej_koniecznosci")
N("art. 26 § 4", "Przepisu § 2 nie stosuje się, jeżeli sprawca poświęca dobro, które ma szczególny obowiązek chronić nawet z narażeniem się na niebezpieczeństwo osobiste.",
  SP, ZA, PRZ, "stan_wyzszej_koniecznosci poswiecenie_dobra_ktore_sprawca_ma_szczegolny_obowiazek_chronic", wyj=["art. 26 § 2"],
  p="srednia", u="Wyłączenie kontratypu z § 2; wiązane z normą art. 26 § 2.")
N("art. 27 § 1", "Nie popełnia przestępstwa, kto działa w celu przeprowadzenia eksperymentu poznawczego, medycznego, technicznego lub ekonomicznego", SP, DE, PRZ,
  "eksperyment_dopuszczalny spodziewana_korzysc_istotna oczekiwanie_celowosc_i_sposob_zasadne_wg_stanu_wiedzy")
N("art. 27 § 2", "Eksperyment jest niedopuszczalny bez zgody uczestnika", SP, ZA, "przeprowadzenie_eksperymentu", "brak_zgody_poinformowanego_uczestnika")
N("art. 28 § 1", "Nie popełnia przestępstwa, kto pozostaje w usprawiedliwionym błędzie co do okoliczności stanowiącej znamię czynu zabronionego.", SP, DE, PRZ,
  "usprawiedliwiony_blad_co_do_znamienia_czynu")
N("art. 28 § 2", "Odpowiada na podstawie przepisu przewidującego łagodniejszą odpowiedzialność sprawca, który dopuszcza się czynu w usprawiedliwionym błędnym przekonaniu", SP,
  DE, ODP, "usprawiedliwione_bledne_przekonanie_o_znamieniu_lagodzacym")
N("art. 29", "Nie popełnia przestępstwa, kto dopuszcza się czynu zabronionego w usprawiedliwionym błędnym przekonaniu, że zachodzi okoliczność wyłączająca bezprawność albo winę", SP,
  DE, PRZ, f"{CZZ} usprawiedliwione_bledne_przekonanie_o_okolicznosci_wylaczajacej_bezprawnosc_lub_wine")
N("art. 29", "jeżeli błąd sprawcy jest nieusprawiedliwiony, sąd może zastosować nadzwyczajne złagodzenie kary", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "nieusprawiedliwione_bledne_przekonanie_o_okolicznosci_wylaczajacej_bezprawnosc_lub_wine")
N("art. 30", "Nie popełnia przestępstwa, kto dopuszcza się czynu zabronionego w usprawiedliwionej nieświadomości jego bezprawności", SP, DE, PRZ,
  f"{CZZ} usprawiedliwiona_nieswiadomosc_bezprawnosci")
N("art. 30", "jeżeli błąd sprawcy jest nieusprawiedliwiony, sąd może zastosować nadzwyczajne złagodzenie kary", SA, KO, "nadzwyczajne_zlagodzenie_kary",
  "nieusprawiedliwiona_nieswiadomosc_bezprawnosci")
N("art. 31 § 1", "Nie popełnia przestępstwa, kto, z powodu choroby psychicznej, upośledzenia umysłowego lub innego zakłócenia czynności psychicznych, nie mógł w czasie czynu rozpoznać jego znaczenia lub pokierować swoim postępowaniem.",
  SP, DE, PRZ, f"{CZZ} niepoczytalnosc_w_czasie_czynu")
N("art. 31 § 2", "sąd może zastosować nadzwyczajne złagodzenie kary", SA, KO, "nadzwyczajne_zlagodzenie_kary", "poczytalnosc_w_znacznym_stopniu_ograniczona")
N("art. 31 § 3", "Przepisów § 1 i 2 nie stosuje się, gdy sprawca wprawił się w stan nietrzeźwości lub odurzenia powodujący wyłączenie lub ograniczenie poczytalności, które przewidywał albo mógł przewidzieć.",
  SP, DE, PRZ, f"{CZZ} wprawienie_sie_w_stan_nietrzezwosci_lub_odurzenia_wylaczajacy_poczytalnosc przewidywal_lub_mogl_przewidziec_stan",
  wyj=["art. 31 § 1"], u="Wyłącza kontratyp niepoczytalności z § 1 i 2.")
