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

# --- uzupelnienie pierwszej lektury: art. 6-30 (pominiete jednostki) ---
SK = "inny:skazany"
SWZ = "stosowanie_art_22_i_23"
N("art. 6 § 1", "Czyn zabroniony uważa się za popełniony w czasie, w którym sprawca działał lub zaniechał działania, do którego był obowiązany", OG, DE,
  "ustalenie_czasu_popelnienia_czynu", CZZ)
N("art. 6 § 2", "Czyn zabroniony uważa się za popełniony w miejscu, w którym sprawca działał lub zaniechał działania, do którego był obowiązany", OG, DE,
  "ustalenie_miejsca_popelnienia_czynu", CZZ)
N("art. 6 § 2", "albo gdzie skutek stanowiący znamię czynu zabronionego nastąpił lub według zamiaru sprawcy miał nastąpić", OG, DE,
  "ustalenie_miejsca_popelnienia_czynu", f"{CZZ} skutek_bedacy_znamieniem_nastapil_lub_wedlug_zamiaru_mial_nastapic")
N("art. 7 § 1", "Przestępstwo jest zbrodnią albo występkiem.", OG, DE, "klasyfikacja_przestepstwa", "przestepstwo")
N("art. 7 § 2", "Zbrodnią jest czyn zabroniony zagrożony karą pozbawienia wolności na czas nie krótszy od lat 3 albo karą surowszą", OG, DE,
  "kwalifikacja_czynu_jako_zbrodni", f"{CZZ} zagrozenie_kara_pozbawienia_wolnosci_nie_krotsza_niz_3_lata_lub_surowsza")
N("art. 7 § 3", "Występkiem jest czyn zabroniony zagrożony grzywną powyżej 30 stawek dziennych albo powyżej 5000 złotych, karą ograniczenia wolności przekraczającą miesiąc albo karą pozbawienia wolności przekraczającą miesiąc.",
  OG, DE, "kwalifikacja_czynu_jako_wystepku", f"{CZZ} zagrozenie_grzywna_ponad_30_stawek_lub_ograniczeniem_lub_pozbawieniem_wolnosci_ponad_miesiac")
N("art. 9 § 1", "Czyn zabroniony popełniony jest umyślnie, jeżeli sprawca ma zamiar jego popełnienia, to jest chce go popełnić albo przewidując możliwość jego popełnienia, na to się godzi.",
  SP, DE, "umyslnosc_czynu", f"{CZZ} zamiar_popelnienia_chce_lub_przewiduje_mozliwosc_i_godzi_sie")
N("art. 9 § 2", "Czyn zabroniony popełniony jest nieumyślnie, jeżeli sprawca nie mając zamiaru jego popełnienia, popełnia go jednak na skutek niezachowania ostrożności wymaganej w danych okolicznościach",
  SP, DE, "nieumyslnosc_czynu", f"{CZZ} brak_zamiaru_popelnienia niezachowanie_ostroznosci_wymaganej_w_danych_okolicznosciach mozliwosc_popelnienia_przewidywana_lub_mozliwa_do_przewidzenia")
N("art. 12 § 1", "Dwa lub więcej zachowań, podjętych w krótkich odstępach czasu w wykonaniu z góry powziętego zamiaru, uważa się za jeden czyn zabroniony", OG, DE,
  "kwalifikacja_wielu_zachowan_jako_jednego_czynu", "dwa_lub_wiecej_zachowan krotkie_odstepy_czasu z_gory_powziety_zamiar")
N("art. 12 § 1", "jeżeli przedmiotem zamachu jest dobro osobiste, warunkiem uznania wielości zachowań za jeden czyn zabroniony jest tożsamość pokrzywdzonego", OG, DE,
  "kwalifikacja_wielu_zachowan_jako_jednego_czynu", "przedmiot_zamachu_dobro_osobiste tozsamosc_pokrzywdzonego", p="srednia")
N("art. 13 § 2", "Usiłowanie zachodzi także wtedy, gdy sprawca nie uświadamia sobie, że dokonanie jest niemożliwe ze względu na brak przedmiotu nadającego się do popełnienia na nim czynu zabronionego lub ze względu na użycie środka nie nadającego się do popełnienia czynu zabronionego.",
  SP, DE, ODP, "zamiar_popelnienia_czynu_zabronionego dokonanie_niemozliwe_brak_przedmiotu_lub_nieodpowiedni_srodek sprawca_nie_uswiadamia_sobie_niemozliwosci")
N("art. 16 § 1", "Przygotowanie zachodzi tylko wtedy, gdy sprawca w celu popełnienia czynu zabronionego podejmuje czynności mające stworzyć warunki do przedsięwzięcia czynu zmierzającego bezpośrednio do jego dokonania", SP, DE,
  "kwalifikacja_zachowania_jako_przygotowania", "cel_popelnienia_czynu_zabronionego czynnosci_tworzace_warunki_do_czynu_zmierzajacego_bezposrednio_do_dokonania")
N("art. 17 § 1", "nie podlega karze ten, kto nadto podjął istotne starania zmierzające do zapobieżenia dokonaniu", SP, DE, "karalnosc_przygotowania",
  "przygotowanie porozumienie_z_inna_osoba dobrowolne_odstapienie_od_przygotowania istotne_starania_zmierzajace_do_zapobiezenia_dokonaniu")
N("art. 18 § 1", "Odpowiada za sprawstwo nie tylko ten, kto wykonuje czyn zabroniony sam albo wspólnie i w porozumieniu z inną osobą, ale także ten, kto kieruje wykonaniem czynu zabronionego przez inną osobę",
  SP, DE, "odpowiedzialnosc_za_sprawstwo", "wykonanie_czynu_samodzielnie_wspolnie_lub_kierowanie_wykonaniem_przez_inna_osobe")
N("art. 18 § 1", "wykorzystując uzależnienie innej osoby od siebie, poleca jej wykonanie takiego czynu", SP, DE, "odpowiedzialnosc_za_sprawstwo",
  "wykorzystanie_uzaleznienia_innej_osoby polecenie_wykonania_czynu_zabronionego")
N("art. 18 § 3", "odpowiada za pomocnictwo także ten, kto wbrew prawnemu, szczególnemu obowiązkowi niedopuszczenia do popełnienia czynu zabronionego swoim zaniechaniem ułatwia innej osobie jego popełnienie",
  SP, DE, "odpowiedzialnosc_za_pomocnictwo", "prawny_szczegolny_obowiazek_niedopuszczenia_do_czynu ulatwienie_popelnienia_czynu_przez_zaniechanie")
N("art. 24", "w tym wypadku nie stosuje się art. 22 i 23", SA, ZA, SWZ, "naklanianie_do_czynu_w_celu_skierowania_przeciwko_osobie_postepowania_karnego")
N("art. 26 § 5", "Przepisy § 1–3 stosuje się odpowiednio w wypadku, gdy z ciążących na sprawcy obowiązków tylko jeden może być spełniony.", SA, OB,
  "stosowanie_odpowiednie_przepisow_o_stanie_wyzszej_koniecznosci", "kolizja_obowiazkow_tylko_jeden_mozliwy_do_spelnienia", p="srednia")
N("art. 27 § 3", "Zasady i warunki dopuszczalności eksperymentu medycznego określa ustawa.", OG, DE, "dopuszczalnosc_eksperymentu_medycznego", "eksperyment_medyczny", p="srednia")

# --- art. 32-44b: kary, srodki karne, przepadek (pierwsza lektura, uzupelnienie) ---
N("art. 32 pkt 1", "grzywna", OG, DE, "rodzaj_kary_grzywna", "")
N("art. 32 pkt 2", "ograniczenie wolności", OG, DE, "rodzaj_kary_ograniczenie_wolnosci", "")
N("art. 32 pkt 3", "pozbawienie wolności", OG, DE, "rodzaj_kary_pozbawienie_wolnosci", "")
N("art. 32 pkt 5", "dożywotnie pozbawienie wolności", OG, DE, "rodzaj_kary_dozywotnie_pozbawienie_wolnosci", "")
N("art. 33 § 1", "Grzywnę wymierza się w stawkach dziennych, określając liczbę stawek oraz wysokość jednej stawki", SA, OB, "wymierzenie_grzywny_w_stawkach_dziennych", "wymierzenie_grzywny")
N("art. 33 § 1", "jeżeli ustawa nie stanowi inaczej, najniższa liczba stawek wynosi 10, zaś najwyższa 540", SA, ZA, "wymierzenie_grzywny_poza_granicami_10_540_stawek",
  "wymierzenie_grzywny brak_innego_przepisu_ustawy")
N("art. 33 § 1a pkt 1", "50 stawek – w przypadku czynu zagrożonego karą pozbawienia wolności nieprzekraczającą roku", SA, OB, "wymierzenie_grzywny_nie_nizszej_od_progu_stawek",
  "przestepstwo_zagrozone_grzywna_i_kara_pozbawienia_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_do_roku")
N("art. 33 § 1a pkt 2", "100 stawek – w przypadku czynu zagrożonego karą pozbawienia wolności nieprzekraczającą 2 lat", SA, OB, "wymierzenie_grzywny_nie_nizszej_od_progu_stawek",
  "przestepstwo_zagrozone_grzywna_i_kara_pozbawienia_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_do_2_lat")
N("art. 33 § 1a pkt 3", "150 stawek – w przypadku czynu zagrożonego karą pozbawienia wolności przekraczającą 2 lata", SA, OB, "wymierzenie_grzywny_nie_nizszej_od_progu_stawek",
  "przestepstwo_zagrozone_grzywna_i_kara_pozbawienia_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_ponad_2_lata")
N("art. 33 § 2", "Sąd może wymierzyć grzywnę także obok kary pozbawienia wolności wymienionej w art. 32 pkt 3, jeżeli sprawca dopuścił się czynu w celu osiągnięcia korzyści majątkowej lub gdy korzyść majątkową osiągnął.",
  SA, UP, "wymierzenie_grzywny_obok_kary_pozbawienia_wolnosci", "czyn_w_celu_korzysci_majatkowej_lub_osiagnieta_korzysc_majatkowa")
N("art. 33 § 2a", "Przepis § 1a stosuje się również do grzywny wymierzanej obok kary pozbawienia wolności.", SA, OB, "wymierzenie_grzywny_nie_nizszej_od_progu_stawek",
  "grzywna_obok_kary_pozbawienia_wolnosci")
N("art. 33 § 3", "Ustalając stawkę dzienną, sąd bierze pod uwagę dochody sprawcy, jego warunki osobiste, rodzinne, stosunki majątkowe i możliwości zarobkowe", SA, OB,
  "ustalenie_stawki_dziennej_grzywny", "ustalanie_stawki_dziennej")
N("art. 33 § 3", "stawka dzienna nie może być niższa od 10 złotych, ani też przekraczać 2000 złotych", SA, ZA, "ustalenie_stawki_dziennej_poza_granicami_10_2000_zl",
  "ustalanie_stawki_dziennej")
N("art. 34 § 1", "Jeżeli ustawa nie stanowi inaczej, kara ograniczenia wolności trwa najkrócej miesiąc, najdłużej 2 lata", SA, ZA, "wymierzenie_ograniczenia_wolnosci_poza_granicami_miesiac_2_lata",
  "wymierzenie_kary_ograniczenia_wolnosci brak_innego_przepisu_ustawy")
N("art. 34 § 1a pkt 1", "obowiązku wykonywania nieodpłatnej, kontrolowanej pracy na cele społeczne", SK, OB, "wykonywanie_nieodplatnej_kontrolowanej_pracy_na_cele_spoleczne",
  "kara_ograniczenia_wolnosci")
N("art. 34 § 1a pkt 4", "potrąceniu od 10 % do 25 % wynagrodzenia za pracę w stosunku miesięcznym na cel społeczny wskazany przez sąd", SK, OB,
  "potracenie_wynagrodzenia_na_cel_spoleczny", "kara_ograniczenia_wolnosci")
N("art. 34 § 1aa pkt 1", "2 miesięcy – w przypadku czynu zagrożonego karą pozbawienia wolności nieprzekraczającą roku", SA, OB, "wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu",
  "przestepstwo_zagrozone_ograniczeniem_i_pozbawieniem_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_do_roku")
N("art. 34 § 1aa pkt 2", "3 miesięcy – w przypadku czynu zagrożonego karą pozbawienia wolności nieprzekraczającą 2 lat", SA, OB, "wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu",
  "przestepstwo_zagrozone_ograniczeniem_i_pozbawieniem_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_do_2_lat")
N("art. 34 § 1aa pkt 3", "4 miesięcy – w przypadku czynu zagrożonego karą pozbawienia wolności przekraczającą 2 lata", SA, OB, "wymierzenie_ograniczenia_wolnosci_nie_nizszego_od_progu",
  "przestepstwo_zagrozone_ograniczeniem_i_pozbawieniem_wolnosci brak_innego_przepisu_ustawy zagrozenie_pozbawieniem_wolnosci_ponad_2_lata")
N("art. 34 § 1b", "Obowiązki i potrącenie, o których mowa w § 1a, orzeka się łącznie lub osobno.", SA, UP, "orzeczenie_obowiazkow_i_potracenia_laczne_lub_osobno",
  "kara_ograniczenia_wolnosci")
N("art. 34 § 2 pkt 1", "nie może bez zgody sądu zmieniać miejsca stałego pobytu", SK, ZA, "zmiana_miejsca_stalego_pobytu_bez_zgody_sadu",
  "odbywanie_kary_ograniczenia_wolnosci brak_zgody_sadu")
N("art. 34 § 2 pkt 3", "ma obowiązek udzielania wyjaśnień dotyczących przebiegu odbywania kary", SK, OB, "udzielanie_wyjasnien_o_przebiegu_odbywania_kary",
  "odbywanie_kary_ograniczenia_wolnosci")
N("art. 34 § 3", "Wymierzając karę ograniczenia wolności, sąd może orzec świadczenie pieniężne wymienione w art. 39 pkt 7 lub obowiązki, o których mowa w art. 72 § 1 pkt 2–7a.",
  SA, UP, "orzeczenie_swiadczenia_pieniezneg_lub_obowiazkow_przy_ograniczeniu_wolnosci", "wymierzenie_kary_ograniczenia_wolnosci")
N("art. 35 § 1", "Nieodpłatna, kontrolowana praca na cele społeczne jest wykonywana w wymiarze od 20 do 40 godzin w stosunku miesięcznym.", SK, OB,
  "wykonywanie_nieodplatnej_kontrolowanej_pracy_na_cele_spoleczne", "kara_ograniczenia_wolnosci_w_formie_pracy_spolecznej")
N("art. 35 § 2", "Potrącenie wynagrodzenia za pracę może być orzeczone wobec osoby zatrudnionej", SA, UP, "orzeczenie_potracenia_wynagrodzenia", "skazany_zatrudniony")
N("art. 35 § 2", "w okresie, na jaki zostało orzeczone potrącenie, skazany nie może rozwiązać bez zgody sądu stosunku pracy", SK, ZA,
  "rozwiazanie_stosunku_pracy_bez_zgody_sadu", "okres_potracenia_wynagrodzenia brak_zgody_sadu")
N("art. 37", "Kara pozbawienia wolności wymieniona w art. 32 pkt 3 trwa najkrócej miesiąc, najdłużej 30 lat; wymierza się ją w miesiącach i latach.", SA, ZA,
  "wymierzenie_kary_pozbawienia_wolnosci_poza_granicami_miesiac_30_lat", "wymierzenie_kary_pozbawienia_wolnosci")
N("art. 37a § 1", "sąd może zamiast tej kary orzec karę ograniczenia wolności nie niższą od 4 miesięcy albo grzywnę nie niższą od 150 stawek dziennych", SA, UP,
  "orzeczenie_ograniczenia_wolnosci_lub_grzywny_zamiast_pozbawienia_wolnosci",
  "przestepstwo_zagrozone_tylko_pozbawieniem_wolnosci_do_8_lat wymierzona_kara_pozbawienia_wolnosci_nie_surowsza_od_roku")
N("art. 37a § 2", "Przepisu § 1 nie stosuje się do sprawców określonych w art. 64 § 1", SA, ZA, "orzeczenie_ograniczenia_wolnosci_lub_grzywny_zamiast_pozbawienia_wolnosci",
  "sprawca_okreslony_w_art_64_par_1 sprawca_dzialajacy_w_zorganizowanej_grupie_lub_terrorystyczny_lub_art_178a_par_4", wyj=["art. 37a § 1"], p="srednia")
N("art. 37b", "sąd może orzec jednocześnie karę pozbawienia wolności w wymiarze nieprzekraczającym 3 miesięcy, a jeżeli górna granica ustawowego zagrożenia wynosi przynajmniej 10 lat – 6 miesięcy, oraz karę ograniczenia wolności do lat 2",
  SA, UP, "orzeczenie_lacznie_pozbawienia_wolnosci_i_ograniczenia_wolnosci", "wystepek_zagrozony_kara_pozbawienia_wolnosci")
N("art. 37b", "Przepisów art. 69–75 nie stosuje się.", SA, ZA, "warunkowe_zawieszenie_wykonania_kary", "kary_orzeczone_lacznie_na_podstawie_art_37b")
N("art. 38 § 1", "obniżenie albo obostrzenie odnosi się do każdej z tych kar", SA, OB, "stosowanie_obnizenia_lub_obostrzenia_do_kazdej_z_kar",
  "ustawa_przewiduje_obnizenie_lub_nadzwyczajne_obostrzenie_gornej_granicy zagrozenie_obejmuje_wiecej_niz_jedna_kare")
N("art. 38 § 2", "Kara nadzwyczajnie obostrzona nie może przekroczyć 810 stawek dziennych grzywny, 2 lat ograniczenia wolności lub 30 lat pozbawienia wolności.", SA, ZA,
  "wymierzenie_kary_nadzwyczajnie_obostrzonej_ponad_granice", "kara_nadzwyczajnie_obostrzona")
N("art. 38 § 3", "kara wymierzona za przestępstwo zagrożone karą dożywotniego pozbawienia wolności nie może przekroczyć 30 lat pozbawienia wolności", SA, ZA,
  "wymierzenie_kary_ponad_30_lat_przy_obnizeniu_zagrozenia", "ustawa_przewiduje_obnizenie_gornej_granicy przestepstwo_zagrozone_dozywociem")
N("art. 39 pkt 1", "pozbawienie praw publicznych", OG, DE, "rodzaj_srodka_karnego_pozbawienie_praw_publicznych", "")
N("art. 39 pkt 3", "zakaz prowadzenia pojazdów", OG, DE, "rodzaj_srodka_karnego_zakaz_prowadzenia_pojazdow", "")
N("art. 39 pkt 8", "podanie wyroku do publicznej wiadomości", OG, DE, "rodzaj_srodka_karnego_podanie_wyroku_do_publicznej_wiadomosci", "")
N("art. 39 pkt 9", "degradacja", OG, DE, "rodzaj_srodka_karnego_degradacja", "")
N("art. 40 § 2 pkt 1", "na karę pozbawienia wolności na czas nie krótszy od lat 3 za przestępstwo popełnione w wyniku motywacji zasługującej na szczególne potępienie", SA, UP,
  "orzeczenie_pozbawienia_praw_publicznych", "skazanie_na_pozbawienie_wolnosci_nie_krotsze_niz_3_lata motywacja_zasluzujaca_na_szczegolne_potepienie")
N("art. 40 § 3", "Sąd orzeka pozbawienie praw publicznych w razie skazania za przestępstwa określone w art. 130 § 1–5 lub 7–9.", SA, OB,
  "orzeczenie_pozbawienia_praw_publicznych", "skazanie_za_przestepstwa_z_art_130")
N("art. 41 § 1", "Sąd może orzec zakaz zajmowania określonego stanowiska albo wykonywania określonego zawodu, jeżeli sprawca nadużył przy popełnieniu przestępstwa stanowiska lub wykonywanego zawodu albo okazał, że dalsze zajmowanie stanowiska lub wykonywanie zawodu zagraża istotnym dobrom chronionym prawem.",
  SA, UP, "orzeczenie_zakazu_zajmowania_stanowiska_lub_wykonywania_zawodu", "skazanie nadużycie_stanowiska_lub_zawodu_lub_zagrozenie_istotnych_dobr")
N("art. 41 § 1a pkt 1", "na karę pozbawienia wolności za umyślne przestępstwo przeciwko życiu lub zdrowiu na szkodę małoletniego", SA, OB,
  "orzeczenie_zakazu_dzialalnosci_zwiazanej_z_maloletnimi", "skazanie_na_pozbawienie_wolnosci_za_umyslne_przestepstwo_przeciwko_zyciu_lub_zdrowiu_na_szkode_maloletniego")
N("art. 41 § 1a pkt 2", "za przestępstwo przeciwko wolności seksualnej lub obyczajności na szkodę małoletniego", SA, OB,
  "orzeczenie_zakazu_dzialalnosci_zwiazanej_z_maloletnimi", "skazanie_za_przestepstwo_przeciwko_wolnosci_seksualnej_lub_obyczajnosci_na_szkode_maloletniego")
N("art. 41 § 1ab", "W razie skazania innej osoby za przestępstwa określone w art. 229 § 1 i 3–5, art. 230 § 1, art. 230a § 1, art. 250a § 1 i 2, art. 271 § 3, art. 296a § 1, 2 i 4, art. 305 § 1–4 oraz art. 306b sąd może orzec zakaz, o którym mowa w § 1aa.",
  SA, UP, "orzeczenie_zakazu_pracy_w_instytucjach_publicznych", "skazanie_osoby_niepelniacej_funkcji_publicznej_za_przestepstwa_korupcyjne_i_gospodarcze")
N("art. 41 § 1b", "Sąd orzeka dożywotnio zakaz, o którym mowa w § 1a i 1aa, w razie ponownego skazania sprawcy w warunkach określonych w tych przepisach.", SA, OB,
  "orzeczenie_zakazu_dozywotnio", "ponowne_skazanie_w_warunkach_art_41_par_1a_lub_1aa")
N("art. 41 § 2", "Sąd może orzec zakaz prowadzenia określonej działalności gospodarczej w razie skazania za przestępstwo popełnione w związku z prowadzeniem takiej działalności, jeżeli dalsze jej prowadzenie zagraża istotnym dobrom chronionym prawem.",
  SA, UP, "orzeczenie_zakazu_prowadzenia_dzialalnosci_gospodarczej", "skazanie_za_przestepstwo_w_zwiazku_z_dzialalnoscia_gospodarcza zagrozenie_istotnych_dobr_przez_dalsze_prowadzenie")
N("art. 41a § 1", "Sąd może orzec zakaz przebywania w określonych środowiskach lub miejscach, kontaktowania się z określonymi osobami, zbliżania się do określonych osób lub opuszczania określonego miejsca pobytu bez zgody sądu",
  SA, UP, "orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie", "skazanie_za_przestepstwo_przeciwko_wolnosci_lub_umyslne_z_uzyciem_przemocy")
N("art. 41a § 1a", "Sąd na wniosek pokrzywdzonego orzeka zakaz przebywania w określonych środowiskach lub miejscach, kontaktowania się z określonymi osobami, zbliżania się do określonych osób lub opuszczania określonego miejsca pobytu bez zgody sądu",
  SA, OB, "orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie", "wniosek_pokrzywdzonego skazanie_za_przestepstwo_przeciwko_wolnosci_seksualnej_lub_obyczajnosci")
N("art. 41a § 2", "Sąd orzeka zakaz przebywania w określonych środowiskach lub miejscach, kontaktowania się z określonymi osobami, zbliżania się do określonych osób lub opuszczania określonego miejsca pobytu bez zgody sądu",
  SA, OB, "orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie",
  "skazanie_na_pozbawienie_wolnosci_bez_warunkowego_zawieszenia_za_przestepstwo_przeciwko_wolnosci_seksualnej_lub_obyczajnosci")
N("art. 41a § 3", "Sąd może orzec zakaz przebywania w określonych środowiskach lub miejscach, kontaktowania się z określonymi osobami, zbliżania się do określonych osób lub opuszczania określonego miejsca pobytu bez zgody sądu dożywotnio",
  SA, UP, "orzeczenie_zakazu_przebywania_kontaktu_zblizania_sie_dozywotnio", "ponowne_skazanie_w_warunkach_art_41a_par_2")
N("art. 41a § 4", "Orzekając zakaz zbliżania się do określonych osób, sąd wskazuje odległość od osób chronionych, którą skazany obowiązany jest zachować.", SA, OB,
  "wskazanie_odleglosci_od_osob_chronionych", "orzeczenie_zakazu_zblizania_sie")
N("art. 41a § 5", "Orzekając nakaz okresowego opuszczenia lokalu zajmowanego wspólnie z pokrzywdzonym, sąd określa termin jego wykonania.", SA, OB,
  "okreslenie_terminu_wykonania_nakazu_opuszczenia_lokalu", "orzeczenie_nakazu_opuszczenia_lokalu")
N("art. 41a § 6", "Zakaz kontaktowania się z określoną osobą obejmuje wszelkie czynności związane z próbą nawiązania kontaktu z osobą chronioną", SK, ZA,
  "proba_nawiazania_kontaktu_z_osoba_chroniona", "zakaz_kontaktowania_sie_z_okreslona_osoba")
N("art. 41b § 1", "Sąd może orzec zakaz wstępu na imprezę masową, jeżeli przestępstwo zostało popełnione w związku z taką imprezą lub w razie skazania za występek o charakterze chuligańskim, a udział sprawcy w imprezach masowych zagraża dobrom chronionym prawem.",
  SA, UP, "orzeczenie_zakazu_wstepu_na_impreze_masowa", "przestepstwo_w_zwiazku_z_impreza_masowa_lub_wystepek_chuliganski udzial_sprawcy_zagraza_dobrom_chronionym")
N("art. 41b § 4", "Sąd orzeka zakaz wstępu na imprezę masową i obowiązek określony w § 3, w razie ponownego skazania sprawcy za przestępstwo popełnione w związku z imprezą masową.", SA, OB,
  "orzeczenie_zakazu_wstepu_na_impreze_masowa", "ponowne_skazanie_za_przestepstwo_w_zwiazku_z_impreza_masowa")
N("art. 41b § 6", "Łączny czas stosowania wobec skazanego obowiązków, określonych w § 3 i 5, nie może przekroczyć okresu orzeczonego wobec skazanego zakazu wstępu na imprezę masową.",
  SA, ZA, "przekroczenie_okresu_zakazu_wstepu_laczna_dlugoscia_obowiazkow", "obowiazki_z_art_41b_par_3_i_5")
N("art. 41c § 2", "Sąd może orzec zakaz wstępu do ośrodków gier i uczestnictwa w grach hazardowych, w razie skazania za przestępstwo popełnione w związku z urządzaniem gier hazardowych lub udziałem w nich.",
  SA, UP, "orzeczenie_zakazu_wstepu_do_osrodkow_gier", "skazanie_za_przestepstwo_w_zwiazku_z_grami_hazardowymi")
N("art. 42 § 1", "Sąd może orzec zakaz prowadzenia pojazdów określonego rodzaju w razie skazania osoby uczestniczącej w ruchu za przestępstwo przeciwko bezpieczeństwu w komunikacji", SA, UP,
  "orzeczenie_zakazu_prowadzenia_pojazdow", "skazanie_osoby_uczestniczacej_w_ruchu_za_przestepstwo_przeciwko_bezpieczenstwu_w_komunikacji")
N("art. 42 § 1a", "Sąd orzeka zakaz prowadzenia wszelkich pojazdów mechanicznych w razie skazania za przestępstwo określone w art. 177 § 2a, art. 178b, art. 178c § 1 pkt 2, art. 178d lub art. 180a.",
  SA, OB, "orzeczenie_zakazu_prowadzenia_pojazdow", "skazanie_za_przestepstwo_z_art_177_par_2a_178b_178c_178d_lub_180a")
N("art. 42 § 2", "Sąd orzeka, na okres nie krótszy niż 3 lata, zakaz prowadzenia wszelkich pojazdów albo pojazdów określonego rodzaju", SA, OB,
  "orzeczenie_zakazu_prowadzenia_pojazdow", "przestepstwo_z_art_42_par_1 sprawca_nietrzezwy_lub_pod_wplywem_srodka_odurzajacego_lub_zbiegl_lub_spozywal_alkohol_po_zdarzeniu", p="srednia")
N("art. 42 § 3", "Sąd orzeka zakaz prowadzenia wszelkich pojazdów mechanicznych dożywotnio w razie popełnienia przestępstwa określonego w art. 178a § 4 lub art. 244", SA, OB,
  "orzeczenie_zakazu_prowadzenia_pojazdow_dozywotnio", "przestepstwo_z_art_178a_par_4_lub_art_244_niezastosowanie_sie_do_zakazu brak_wyjatkowego_wypadku_uzasadnionego_szczegolnymi_okolicznosciami", p="srednia")
N("art. 42 § 4", "Sąd orzeka zakaz prowadzenia wszelkich pojazdów mechanicznych dożywotnio w razie ponownego skazania osoby prowadzącej pojazd mechaniczny w warunkach określonych w § 3.", SA, OB,
  "orzeczenie_zakazu_prowadzenia_pojazdow_dozywotnio", "ponowne_skazanie_w_warunkach_art_42_par_3")
N("art. 43 § 2", "Pozbawienie praw publicznych, zakazy i nakaz obowiązują od uprawomocnienia się orzeczenia.", OG, DE, "poczatek_obowiazywania_srodkow_karnych",
  "uprawomocnienie_sie_orzeczenia")
N("art. 43 § 2a", "Okres, na który orzeczono zakazy, nie biegnie w czasie odbywania kary pozbawienia wolności, chociażby orzeczonej za inne przestępstwo.", OG, DE,
  "bieg_okresu_zakazow", "odbywanie_kary_pozbawienia_wolnosci")
N("art. 43a § 1", "Odstępując od wymierzenia kary, a także w wypadkach wskazanych w ustawie, sąd może orzec świadczenie pieniężne wymienione w art. 39 pkt 7 na rzecz Funduszu Pomocy Pokrzywdzonym oraz Pomocy Postpenitencjarnej",
  SA, UP, "orzeczenie_swiadczenia_pienieznego", "odstapienie_od_wymierzenia_kary_lub_wypadek_wskazany_w_ustawie")
N("art. 43a § 2", "sąd orzeka świadczenie pieniężne wymienione w art. 39 pkt 7 na rzecz Funduszu Pomocy Pokrzywdzonym oraz Pomocy Postpenitencjarnej w wysokości co najmniej 5000 złotych", SA, OB,
  "orzeczenie_swiadczenia_pienieznego", "skazanie_za_przestepstwo_z_katalogu_art_43a_par_2", p="srednia")
N("art. 43a § 3", "sąd orzeka świadczenie pieniężne wymienione w art. 39 pkt 7 na rzecz Funduszu Pomocy Pokrzywdzonym oraz Pomocy Postpenitencjarnej w wysokości co najmniej 10 000 złotych", SA, OB,
  "orzeczenie_swiadczenia_pienieznego", "skazanie_za_przestepstwo_z_katalogu_art_43a_par_3", p="srednia")
N("art. 43b", "Sąd może orzec podanie wyroku do publicznej wiadomości w określony sposób, jeżeli uzna to za celowe", SA, UP, "orzeczenie_podania_wyroku_do_publicznej_wiadomosci",
  "uznanie_za_celowe brak_naruszenia_interesu_pokrzywdzonego")
N("art. 43ba § 2", "Sąd może orzec degradację w razie skazania za przestępstwo umyślne, jeżeli rodzaj czynu, sposób i okoliczności jego popełnienia pozwalają przyjąć, że sprawca utracił właściwości wymagane do posiadania stopnia wojskowego.",
  SA, UP, "orzeczenie_degradacji", "skazanie_za_przestepstwo_umyslne utrata_wlasciwosci_wymaganych_do_posiadania_stopnia_wojskowego")
N("art. 43c", "zawiadamia o tym właściwy sąd rodzinny", SA, OB, "zawiadomienie_sadu_rodzinnego",
  "celowosc_pozbawienia_lub_ograniczenia_praw_rodzicielskich_lub_opiekunczych przestepstwo_na_szkode_maloletniego_lub_we_wspoldzialaniu_z_nim")
N("art. 44 § 1", "Sąd orzeka przepadek przedmiotów pochodzących bezpośrednio z przestępstwa.", SA, OB, "orzeczenie_przepadku_przedmiotow", "przedmioty_pochodzace_bezposrednio_z_przestepstwa")
N("art. 44 § 2", "Sąd może orzec, a w wypadkach wskazanych w ustawie orzeka, przepadek przedmiotów, które służyły lub były przeznaczone do popełnienia przestępstwa.", SA, UP,
  "orzeczenie_przepadku_narzedzi_przestepstwa", "przedmioty_sluzace_lub_przeznaczone_do_popelnienia_przestepstwa")
N("art. 44 § 3", "sąd zamiast przepadku może orzec nawiązkę na rzecz Skarbu Państwa", SA, UP, "orzeczenie_nawiazki_zamiast_przepadku",
  "przepadek_z_art_44_par_2_niewspolmierny_do_wagi_czynu")
N("art. 44 § 4", "sąd może orzec przepadek równowartości przedmiotów pochodzących bezpośrednio z przestępstwa lub przedmiotów, które służyły lub były przeznaczone do popełnienia przestępstwa", SA, UP,
  "orzeczenie_przepadku_rownowartosci", "przepadek_przedmiotow_niemozliwy")
N("art. 44 § 5", "Przepadku przedmiotów określonych w § 1 lub 2 nie orzeka się, jeżeli podlegają one zwrotowi pokrzywdzonemu lub innemu uprawnionemu podmiotowi.", SA, ZA,
  "orzeczenie_przepadku_przedmiotow", "przedmioty_podlegaja_zwrotowi_pokrzywdzonemu_lub_uprawnionemu", wyj=["art. 44 § 1"])
N("art. 44 § 6", "sąd może orzec, a w wypadkach przewidzianych w ustawie orzeka, ich przepadek", SA, UP, "orzeczenie_przepadku_przedmiotow_zakazanych",
  "skazanie_za_naruszenie_zakazu_wytwarzania_posiadania_obrotu_lub_przewozu_okreslonych_przedmiotow")
N("art. 44 § 7", "ich przepadek można orzec tylko w wypadkach przewidzianych w ustawie", SA, ZA, "orzeczenie_przepadku_przedmiotow_niebedacych_wlasnoscia_sprawcy",
  "przedmioty_z_art_44_par_2_lub_6_nie_sa_wlasnoscia_sprawcy brak_przepisu_ustawy_przewidujacego_przepadek")
N("art. 44a § 1", "sąd może orzec przepadek przedsiębiorstwa stanowiącego własność sprawcy albo jego równowartości, jeżeli przedsiębiorstwo służyło do popełnienia tego przestępstwa lub ukrycia osiągniętej z niego korzyści.",
  SA, UP, "orzeczenie_przepadku_przedsiebiorstwa", "skazanie_za_przestepstwo_z_korzyscia_majatkowa_znacznej_wartosci przedsiebiorstwo_sprawcy_sluzylo_do_przestepstwa_lub_ukrycia_korzysci")
N("art. 44a § 4", "Przepadku, o którym mowa w § 1 i 2, nie orzeka się, jeżeli byłoby to niewspółmierne do wagi popełnionego przestępstwa", SA, ZA,
  "orzeczenie_przepadku_przedsiebiorstwa", "przepadek_niewspolmierny_do_wagi_przestepstwa_stopnia_zawinienia_lub_motywacji_wlasciciela", p="srednia", wyj=["art. 44a § 1"])
N("art. 44a § 5", "Przepadku, o którym mowa w § 1 i 2, nie orzeka się, jeżeli szkoda wyrządzona przestępstwem lub wartość ukrytej korzyści nie jest znaczna wobec rozmiaru działalności przedsiębiorstwa.",
  SA, ZA, "orzeczenie_przepadku_przedsiebiorstwa", "szkoda_lub_ukryta_korzysc_nieznaczna_wobec_rozmiaru_dzialalnosci_przedsiebiorstwa", wyj=["art. 44a § 1"])
N("art. 44b § 1", "sąd może orzec przepadek pojazdu mechanicznego prowadzonego przez sprawcę w ruchu lądowym, wodnym lub powietrznym", SA, UP,
  "orzeczenie_przepadku_pojazdu_mechanicznego", "skazanie_za_przestepstwo_z_art_178a_178c_178d_lub_244_niezastosowanie_sie_do_zakazu", p="srednia")
N("art. 44b § 1a", "sąd orzeka przepadek pojazdu mechanicznego prowadzonego przez sprawcę w ruchu lądowym, wodnym lub powietrznym, chyba że zachodzi wyjątkowy wypadek, uzasadniony szczególnymi okolicznościami.",
  SA, OB, "orzeczenie_przepadku_pojazdu_mechanicznego", "skazanie_za_przestepstwo_z_art_178a_178c_178d_zawartosc_alkoholu_co_najmniej_1_5_promila brak_wyjatkowego_wypadku_uzasadnionego_szczegolnymi_okolicznosciami", p="srednia")
N("art. 44b § 5 pkt 1", "w czasie popełnienia przestępstwa pojazd mechaniczny nie stanowił wyłącznej własności sprawcy", SA, ZA, "orzeczenie_przepadku_pojazdu_mechanicznego",
  "pojazd_nie_stanowil_wylacznej_wlasnosci_sprawcy", wyj=["art. 44b § 1", "art. 44b § 1a"])
N("art. 44b § 5 pkt 2", "orzeczenie przepadku pojazdu mechanicznego nie jest możliwe lub celowe, w szczególności z uwagi na jego zbycie albo utratę przez sprawcę, zniszczenie lub znaczne uszkodzenie", SA, ZA,
  "orzeczenie_przepadku_pojazdu_mechanicznego", "przepadek_niemozliwy_lub_niecelowy", wyj=["art. 44b § 1", "art. 44b § 1a"])
N("art. 44b § 6", "sąd orzeka, a w wypadku, o którym mowa w § 5 pkt 2 – może orzec nawiązkę na rzecz Skarbu Państwa w wysokości od 5000 do 500 000 złotych", SA, OB,
  "orzeczenie_nawiazki_na_rzecz_skarbu_panstwa", "przepadek_pojazdu_wylaczony_z_art_44b_par_5", p="srednia", u="Obowiązek w pkt 1, uprawnienie w pkt 2; ujęte łącznie.")
