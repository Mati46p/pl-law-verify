"""Reczne typowanie norm: ustawa o CIT, koszty uzyskania przychodow niestanowiace kosztow (art. 16 ust. 1 i wybrane ust. 3-5, art. 16c),
tekst jednolity DU/2026/554 (akt DU/1992/86). PIERWSZE typowanie (Refs #57), format jak tools/typowanie_prd.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Przepisy w formie parsera: "art. 16 § 1 pkt 4 lit. a" (ust. = §). Cytat jest doslownym fragmentem jednostki.
Konwencja: katalog art. 16 ust. 1 "Nie uwaza sie za koszty uzyskania przychodow" = ZAKAZ zaliczenia danego wydatku do kosztow.
Wyjatek od zakazu ("z wyjatkiem", "jednak kosztem sa") typujemy jako uprawnienie tej samej czynnosci z `wyj` wskazujacym zakaz
(Z3 klasyfikuje pare jako pozorna_wyjatek); ograniczenie ilosciowe ("w czesci przekraczajacej") jako zakaz z warunkiem przekroczenia.
Pozycje "(uchylony)" pomijamy.
"""

PLIK = "cit_koszty_art16.json"
HTML = "samples/cit_tj_art16.html"
PREFIKS = "cit"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
P = "podatnik"
OG = "inny:ogol_adresatow"
KOSZT = "zaliczenie_do_kosztow_uzyskania_przychodow_"
W = "art. 16 § 1 pkt "

# --- art. 16 ust. 1: wydatki na nabycie, srodki trwale, samochody ---
N(W + "1 lit. a", "nabycie gruntów lub prawa wieczystego użytkowania gruntów, z wyjątkiem opłat za wieczyste użytkowanie gruntów", P, ZA, KOSZT + "wydatkow_na_nabycie_gruntow", "wydatek_na_nabycie_gruntow_lub_prawa_wieczystego_uzytkowania")
N(W + "1 lit. a", "z wyjątkiem opłat za wieczyste użytkowanie gruntów", P, UP, KOSZT + "wydatkow_na_nabycie_gruntow", "oplata_za_wieczyste_uzytkowanie_gruntow", wyj=[W + "1 lit. a"],
  u="Wyjatek zapisany w tej samej jednostce co zakaz; typowany jako uprawnienie tej samej czynnosci.")
N(W + "1 lit. b", "nabycie lub wytworzenie we własnym zakresie innych niż wymienione w lit. a środków trwałych oraz wartości niematerialnych i prawnych", P, ZA, KOSZT + "wydatkow_na_nabycie_lub_wytworzenie_srodkow_trwalych", "wydatek_na_nabycie_lub_wytworzenie_srodka_trwalego_lub_wnip")
N(W + "1 lit. c", "ulepszenie środków trwałych, które zgodnie z art. 16g ust. 13 powiększają wartość środków trwałych", P, ZA, KOSZT + "wydatkow_na_ulepszenie_srodkow_trwalych", "wydatek_na_ulepszenie_powiekszajace_wartosc_poczatkowa")
N(W + "4", "odpisów z tytułu zużycia samochodu osobowego, dokonywanych według zasad określonych w art. 16a–16m, w części ustalonej od wartości samochodu przewyższającej kwotę", P, ZA,
  KOSZT + "odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu", "odpis_amortyzacyjny_samochodu_osobowego wartosc_samochodu_przewyzsza_limit")
N(W + "4 lit. a", "225 000 zł – w przypadku samochodu osobowego będącego pojazdem elektrycznym", OG, DE, "limit_wartosci_samochodu_225000", "samochod_elektryczny_lub_wodorowy", u="Wysokosc limitu z pkt 4 (definicja progu).")
N(W + "4 lit. b", "150 000 zł – jeśli emisja CO₂ silnika spalinowego samochodu osobowego", OG, DE, "limit_wartosci_samochodu_150000", "emisja_co2_ponizej_50_g_na_km")
N(W + "4 lit. c", "100 000 zł – jeśli emisja CO₂ silnika spalinowego samochodu osobowego", OG, DE, "limit_wartosci_samochodu_100000", "emisja_co2_co_najmniej_50_g_na_km")
N(W + "5", "strat w środkach trwałych oraz wartościach niematerialnych i prawnych w części pokrytej sumą odpisów amortyzacyjnych", P, ZA, KOSZT + "strat_w_srodkach_trwalych_pokrytych_odpisami", "strata_w_czesci_pokrytej_odpisami_amortyzacyjnymi")
N(W + "6", "strat powstałych w wyniku likwidacji nie w pełni umorzonych środków trwałych, jeżeli środki te utraciły przydatność gospodarczą na skutek zmiany rodzaju działalności", P, ZA,
  KOSZT + "strat_z_likwidacji_srodkow_trwalych_po_zmianie_dzialalnosci", "likwidacja_nie_w_pelni_umorzonych_srodkow_trwalych utrata_przydatnosci_gospodarczej_przez_zmiane_dzialalnosci")
N(W + "6a", "strat w środkach trwałych oraz wartościach niematerialnych i prawnych, jeżeli środki te lub wartości zostały przeniesione poza terytorium Rzeczypospolitej Polskiej", P, ZA,
  KOSZT + "strat_w_srodkach_trwalych_przeniesionych_za_granice", "przeniesienie_skladnikow_poza_terytorium_rp_w_sposob_z_art_24f")

# --- udzialy, papiery wartosciowe, instrumenty finansowe ---
N(W + "8", "wydatków na objęcie lub nabycie udziałów albo wkładów w spółdzielni, udziałów (akcji) oraz papierów wartościowych", P, ZA, KOSZT + "wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych",
  "wydatek_na_objecie_lub_nabycie_udzialow_akcji_papierow_wartosciowych_lub_tytulow_uczestnictwa")
N(W + "8", "wydatki takie są jednak kosztem uzyskania przychodu z odpłatnego zbycia tych udziałów w spółdzielni, udziałów (akcji) oraz papierów wartościowych", P, UP,
  KOSZT + "wydatkow_na_nabycie_udzialow_i_papierow_wartosciowych", "odplatne_zbycie_udzialow_akcji_papierow_wartosciowych_lub_tytulow_uczestnictwa wydatek_w_czesci_niezaliczonej_do_kosztow",
  wyj=[W + "8"], p="srednia", u="Zdanie po sredniku pkt 8 (z zastrzezeniem ust. 7e). Druga norma pkt 8 od poprawki id_normy (sufiks ~2), wczesniej pomijana.")
N(W + "8b", "wydatków związanych z nabyciem pochodnych instrumentów finansowych – do czasu realizacji praw wynikających z tych instrumentów", P, ZA,
  KOSZT + "wydatkow_na_nabycie_pochodnych_instrumentow_finansowych", "wydatek_na_nabycie_pochodnego_instrumentu_finansowego brak_realizacji_rezygnacji_lub_zbycia_praw", p="srednia")
N(W + "8c", "wydatków poniesionych przez udziałowca (akcjonariusza) spółek łączonych lub dzielonych na nabycie lub objęcie udziałów (akcji) w tych spółkach", P, ZA,
  KOSZT + "wydatkow_udzialowca_na_udzialy_w_spolkach_laczonych_lub_dzielonych", "polaczenie_lub_podzial_spolek", p="srednia")
N(W + "8d", "wydatków poniesionych przez wspólnika na nabycie lub objęcie udziałów (akcji) przekazywanych spółce nabywającej w drodze wymiany udziałów", P, ZA,
  KOSZT + "wydatkow_wspolnika_na_udzialy_przekazane_w_wymianie", "wymiana_udzialow")
N(W + "8e", "wydatków poniesionych przez spółkę nabywającą przy wymianie udziałów", P, ZA, KOSZT + "wydatkow_spolki_nabywajacej_przy_wymianie_udzialow", "wymiana_udzialow")
N(W + "8f", "wydatków na nabycie lub wytworzenie składnika majątku, otrzymanego przez wspólnika w związku z likwidacją spółki niebędącej osobą prawną", P, ZA,
  KOSZT + "wydatkow_na_skladnik_majatku_otrzymany_przy_likwidacji_spolki_nieosobowej", "skladnik_majatku_otrzymany_w_zwiazku_z_likwidacja_spolki_niebedacej_osoba_prawna")

# --- fundusze, splata zobowiazan, odsetki ---
N(W + "9", "odpisów i wpłat na różnego rodzaju fundusze tworzone przez podatnika", P, ZA, KOSZT + "odpisow_i_wplat_na_fundusze", "odpis_lub_wplata_na_fundusz_tworzony_przez_podatnika")
N(W + "9 lit. a", "podstawowe odpisy i wpłaty na te fundusze, jeżeli obowiązek lub możliwość ich tworzenia w ciężar kosztów określają odrębne ustawy", P, UP, KOSZT + "odpisow_i_wplat_na_fundusze",
  "podstawowy_odpis_na_fundusz_z_obowiazku_lub_mozliwosci_wskazanej_w_ustawie", wyj=[W + "9"])
N(W + "9 lit. b", "odpisy i zwiększenia, które w rozumieniu przepisów o zakładowym funduszu świadczeń socjalnych obciążają koszty działalności pracodawcy", P, UP, KOSZT + "odpisow_i_wplat_na_fundusze",
  "odpis_na_zfss_obciazajacy_koszty_pracodawcy srodki_wplacone_na_rachunek_funduszu", wyj=[W + "9"])
N(W + "10 lit. a", "na spłatę pożyczek (kredytów), z wyjątkiem skapitalizowanych odsetek od tych pożyczek (kredytów)", P, ZA, KOSZT + "wydatkow_na_splate_pozyczek_i_kredytow", "wydatek_na_splate_pozyczki_lub_kredytu")
N(W + "10 lit. a", "z wyjątkiem skapitalizowanych odsetek od tych pożyczek (kredytów)", P, UP, KOSZT + "wydatkow_na_splate_pozyczek_i_kredytow", "skapitalizowane_odsetki_od_pozyczki_lub_kredytu", wyj=[W + "10 lit. a"])
N(W + "10 lit. b", "na spłatę innych zobowiązań, w tym z tytułu udzielonych gwarancji i poręczeń", P, ZA, KOSZT + "wydatkow_na_splate_innych_zobowiazan", "wydatek_na_splate_zobowiazania")
N(W + "10 lit. c", "na umorzenie kapitałów pozostających w związku z utworzeniem (nabyciem), powiększeniem lub ulepszeniem źródła przychodów", P, ZA, KOSZT + "wydatkow_na_umorzenie_kapitalow_zwiazanych_ze_zrodlem_przychodow", "wydatek_na_umorzenie_kapitalu_zwiazanego_ze_zrodlem")
N(W + "10 lit. e", "z tytułu przekazania przez bank lub spółdzielczą kasę oszczędnościowo-kredytową funduszowi wierzytelności", P, ZA, KOSZT + "wydatkow_z_tytulu_przekazania_srodkow_funduszowi_wierzytelnosci", "przekazanie_srodkow_ze_splat_kredytow_funduszowi_wierzytelnosci")
N(W + "11", "naliczonych, lecz niezapłaconych albo umorzonych odsetek od zobowiązań", P, ZA, KOSZT + "naliczonych_a_niezaplaconych_lub_umorzonych_odsetek", "odsetki_naliczone_niezaplacone_lub_umorzone")
N(W + "12", "odsetek, prowizji i różnic kursowych od pożyczek (kredytów) zwiększających koszty inwestycji w okresie realizacji tych inwestycji", P, ZA, KOSZT + "odsetek_prowizji_i_roznic_kursowych_w_okresie_inwestycji", "okres_realizacji_inwestycji odsetki_prowizje_roznice_kursowe_zwiekszajace_koszty_inwestycji")
N(W + "13", "odsetek od własnego kapitału włożonego przez podatnika w źródło przychodów", P, ZA, KOSZT + "odsetek_od_wlasnego_kapitalu", "odsetki_od_wlasnego_kapitalu_wlozonego_w_zrodlo_przychodow")
N(W + "13a", "odsetek od dopłat wnoszonych do spółki w trybie i na zasadach określonych w odrębnych przepisach", P, ZA, KOSZT + "odsetek_od_doplat_i_dywidend", "odsetki_od_doplat_do_spolki_lub_od_dywidend")
N(W + "13b", "odsetek od udziału kapitałowego wspólników spółki niebędącej osobą prawną", P, ZA, KOSZT + "odsetek_od_udzialu_kapitalowego_wspolnikow", "odsetki_od_udzialu_kapitalowego_wspolnikow_spolki_nieosobowej")
N(W + "13c", "wartości pracy własnej innych wspólników tej spółki będących osobami fizycznymi, a także ich małżonków i małoletnich dzieci", P, ZA,
  KOSZT + "wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej", "podatnik_wspolnikiem_spolki_nieosobowej wartosc_pracy_wlasnej_wspolnikow_osob_fizycznych_ich_malzonkow_i_dzieci")
N(W + "13c", "kosztem uzyskania przychodów jest jednak wynagrodzenie małżonków i małoletnich dzieci wspólników tej spółki", P, UP, KOSZT + "wartosci_pracy_wlasnej_wspolnikow_spolki_nieosobowej",
  "wynagrodzenie_malzonkow_i_malych_dzieci_wspolnikow_z_okreslonych_tytulow", wyj=[W + "13c"])
N(W + "13d", "odsetek od pożyczki partycypacyjnej", P, ZA, KOSZT + "odsetek_od_pozyczki_partycypacyjnej", "odsetki_od_pozyczki_partycypacyjnej")
N(W + "13e", "kosztów finansowania dłużnego w rozumieniu art. 15c ust. 12 uzyskanego w celu nabycia udziałów (akcji) spółki", P, ZA,
  KOSZT + "kosztow_finansowania_dluznego_na_nabycie_udzialow_spolki", "koszty_finansowania_dluznego_na_nabycie_udzialow_spolki czesc_pomniejszajaca_podstawe_z_przychodami_kontynuowanej_dzialalnosci", p="srednia")
N(W + "13f", "kosztów finansowania dłużnego w rozumieniu art. 15c ust. 12 uzyskanego przez spółkę albo spółkę niebędącą osobą prawną od podmiotu powiązanego", P, ZA,
  KOSZT + "kosztow_finansowania_dluznego_od_podmiotu_powiazanego_na_transakcje_kapitalowe", "finansowanie_dluzne_od_podmiotu_powiazanego czesc_przeznaczona_na_transakcje_kapitalowe", p="srednia")

# --- darowizny, podatki, kary, oplaty ---
N(W + "14", "darowizn i ofiar wszelkiego rodzaju, z wyjątkiem wpłat na rzecz Polskiej Organizacji Turystycznej", P, ZA, KOSZT + "darowizn_i_ofiar", "darowizna_lub_ofiara")
N(W + "14", "z wyjątkiem wpłat na rzecz Polskiej Organizacji Turystycznej", P, UP, KOSZT + "darowizn_i_ofiar", "wplata_na_rzecz_polskiej_organizacji_turystycznej", wyj=[W + "14"])
N(W + "15", "podatku dochodowego oraz wpłat z zysku określonych w odrębnych przepisach", P, ZA, KOSZT + "podatku_dochodowego_i_wplat_z_zysku", "podatek_dochodowy_lub_wplata_z_zysku")
N(W + "15a", "kwot wypłacanych tytułem podziału (rozliczenia) wyniku finansowego jednostki (zysku netto)", P, ZA, KOSZT + "kwot_wyplacanych_z_podzialu_zysku_netto", "podzial_wyniku_finansowego_jednostki")
N(W + "15b", "globalnego podatku wyrównawczego, krajowego podatku wyrównawczego, podatku wyrównawczego od niedostatecznie opodatkowanych zysków", P, ZA, KOSZT + "podatkow_wyrownawczych", "podatek_wyrownawczy_lub_rownowazny")
N(W + "16", "jednorazowych odszkodowań z tytułu wypadków przy pracy i chorób zawodowych w wysokości określonej przez właściwego ministra", P, ZA, KOSZT + "jednorazowych_odszkodowan_za_wypadki_przy_pracy", "jednorazowe_odszkodowanie_z_tytulu_wypadku_przy_pracy_lub_choroby_zawodowej")
N(W + "17", "kosztów egzekucyjnych związanych z niewykonaniem zobowiązań", P, ZA, KOSZT + "kosztow_egzekucyjnych", "koszt_egzekucyjny_zwiazany_z_niewykonaniem_zobowiazania")
N(W + "18", "grzywien i kar pieniężnych orzeczonych w postępowaniu karnym, karnym skarbowym, administracyjnym i w sprawach o wykroczenia oraz odsetek od tych grzywien i kar", P, ZA,
  KOSZT + "grzywien_i_kar_pienieznych_orzeczonych", "grzywna_lub_kara_pieniezna_orzeczona_w_postepowaniu_karnym_administracyjnym_lub_o_wykroczenia")
N(W + "19 lit. a", "nieprzestrzegania przepisów w zakresie ochrony środowiska", P, ZA, KOSZT + "kar_za_naruszenie_przepisow_o_ochronie_srodowiska", "kara_oplata_lub_odszkodowanie_za_nieprzestrzeganie_przepisow_o_ochronie_srodowiska")
N(W + "19 lit. b", "niewykonania nakazów właściwych organów nadzoru i kontroli dotyczących uchybień w dziedzinie bezpieczeństwa i higieny pracy", P, ZA,
  KOSZT + "kar_za_niewykonanie_nakazow_bhp", "kara_oplata_lub_odszkodowanie_za_niewykonanie_nakazow_organow_w_dziedzinie_bhp")
N(W + "19a", "dodatkowej opłaty produktowej, o której mowa w art. 17 ust. 2 ustawy z dnia 11 maja 2001 r. o obowiązkach przedsiębiorców", P, ZA, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach", "dodatkowa_oplata_produktowa_art_17_ust_2_ustawy_o_obowiazkach_przedsiebiorcow")
N(W + "19a", "z tym że kosztem uzyskania przychodów jest poniesiona opłata produktowa, o której mowa w art. 12 ust. 2 tej ustawy", P, UP, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_odpadach",
  "oplata_produktowa_art_12_ust_2_ustawy_o_obowiazkach_przedsiebiorcow", wyj=[W + "19a"])
N(W + "19b", "dodatkowej opłaty za brak sieci zbierania pojazdów, o której mowa w art. 17 ust. 2 ustawy z dnia 20 stycznia 2005 r.", P, ZA, KOSZT + "dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow", "dodatkowa_oplata_za_brak_sieci_zbierania_pojazdow")
N(W + "19b", "z tym że kosztem uzyskania przychodów są poniesione opłaty, o których mowa w art. 14 ust. 1 oraz art. 28a ust. 1 tej ustawy", P, UP, KOSZT + "dodatkowej_oplaty_za_brak_sieci_zbierania_pojazdow",
  "oplaty_z_art_14_ust_1_i_art_28a_ust_1_ustawy_o_recyklingu_pojazdow", wyj=[W + "19b"], p="srednia", u="Z wylaczeniem polowy oplaty z art. 28a ust. 4 (druga czesc wyjatku nie typowana osobno).")
N(W + "19c", "dodatkowej opłaty produktowej, o której mowa w art. 77 ust. 2 ustawy z dnia 11 września 2015 r. o zużytym sprzęcie elektrycznym i elektronicznym", P, ZA, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie", "dodatkowa_oplata_produktowa_art_77_ust_2_ustawy_o_zuzytym_sprzecie")
N(W + "19c", "z tym że kosztem uzyskania przychodów jest poniesiona opłata, o której mowa w art. 72 ust. 2 tej ustawy", P, UP, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_zuzytym_sprzecie",
  "oplata_art_72_ust_2_ustawy_o_zuzytym_sprzecie", wyj=[W + "19c"])
N(W + "19d", "dodatkowej opłaty produktowej, o której mowa w art. 42 ust. 2 ustawy z dnia 24 kwietnia 2009 r. o bateriach i akumulatorach", P, ZA, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach", "dodatkowa_oplata_produktowa_art_42_ust_2_ustawy_o_bateriach")
N(W + "19d", "z tym że kosztem uzyskania przychodów są poniesione wydatki, o których mowa w art. 37 ust. 4", P, UP, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_bateriach",
  "wydatki_art_37_ust_4_ustawy_o_bateriach_lub_oplaty_art_38_ust_2", wyj=[W + "19d"])
N(W + "19e", "dodatkowej opłaty produktowej, o której mowa w art. 37 ust. 2 ustawy z dnia 13 czerwca 2013 r. o gospodarce opakowaniami", P, ZA, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach", "dodatkowa_oplata_produktowa_art_37_ust_2_ustawy_o_opakowaniach")
N(W + "19e", "z tym że kosztem uzyskania przychodów jest poniesiona opłata produktowa, o której mowa w art. 34 ust. 2 tej ustawy", P, UP, KOSZT + "dodatkowej_oplaty_produktowej_z_ustawy_o_opakowaniach",
  "oplata_produktowa_art_34_ust_2_ustawy_o_opakowaniach", wyj=[W + "19e"])
N(W + "19f", "dodatkowej opłaty, o której mowa w art. 12i ust. 1 i 1a ustawy z dnia 11 września 2015 r. o zdrowiu publicznym", P, ZA, KOSZT + "dodatkowej_oplaty_z_ustawy_o_zdrowiu_publicznym", "dodatkowa_oplata_art_12i_ustawy_o_zdrowiu_publicznym")
N(W + "19g", "dodatkowej opłaty, o której mowa w art. 9^2 ust. 21 ustawy z dnia 26 października 1982 r. o wychowaniu w trzeźwości", P, ZA, KOSZT + "dodatkowej_oplaty_z_ustawy_o_wychowaniu_w_trzezwosci", "dodatkowa_oplata_art_92_ust_21_ustawy_o_wychowaniu_w_trzezwosci")

# --- wierzytelnosci, rezerwy, odpisy ---
N(W + "20", "wierzytelności odpisanych jako przedawnione", P, ZA, KOSZT + "wierzytelnosci_odpisanych_jako_przedawnione", "wierzytelnosc_odpisana_jako_przedawniona")
N(W + "21", "odsetek za zwłokę z tytułu nieterminowych wpłat należności budżetowych i innych należności, do których stosuje się przepisy Ordynacji podatkowej", P, ZA,
  KOSZT + "odsetek_za_zwloke_od_naleznosci_budzetowych", "odsetki_za_zwloke_z_tytulu_nieterminowych_wplat_naleznosci_budzetowych")
N(W + "22", "kar umownych i odszkodowań z tytułu wad dostarczonych towarów, wykonanych robót i usług oraz zwłoki w dostarczeniu towaru wolnego od wad", P, ZA,
  KOSZT + "kar_umownych_i_odszkodowan_za_wady_i_zwloke", "kara_umowna_lub_odszkodowanie_z_tytulu_wad_towarow_robot_uslug_lub_zwloki")
N(W + "23", "wydatków na wykup obligacji, pomniejszonych o kwotę dyskonta", P, ZA, KOSZT + "wydatkow_na_wykup_obligacji", "wydatek_na_wykup_obligacji")
N(W + "25", "wierzytelności odpisanych jako nieściągalne, z wyjątkiem", P, ZA, KOSZT + "wierzytelnosci_odpisanych_jako_niescigalne", "wierzytelnosc_odpisana_jako_niescigalna", p="srednia")
N(W + "25 lit. a", "wierzytelności, w części, w jakiej uprzednio zostały zarachowane do przychodów należnych i których nieściągalność została udokumentowana", P, UP,
  KOSZT + "wierzytelnosci_odpisanych_jako_niescigalne", "wierzytelnosc_uprzednio_zarachowana_do_przychodow_naleznych niescigalnosc_udokumentowana_wg_ust_2",
  wyj=[W + "25"], p="srednia")
N(W + "26", "rezerw tworzonych na pokrycie wierzytelności, których nieściągalność została uprawdopodobniona", P, ZA, KOSZT + "rezerw_na_wierzytelnosci_o_uprawdopodobnionej_niescigalnosci",
  "rezerwa_na_wierzytelnosc_o_uprawdopodobnionej_niescigalnosci", p="srednia", u="Wyjatki dla bankow w lit. a-c (z tiret i progami procentowymi) nie typowane osobno.")
N(W + "26a", "odpisów aktualizujących, z tym że kosztem uzyskania przychodów są odpisy aktualizujące wartość należności", P, ZA, KOSZT + "odpisow_aktualizujacych_wartosc_naleznosci", "odpis_aktualizujacy_wartosc_naleznosci")
N(W + "26a", "kosztem uzyskania przychodów są odpisy aktualizujące wartość należności, określone w ustawie o rachunkowości, od tej części należności, która była uprzednio zaliczona na podstawie art. 12 ust. 3 do przychodów należnych", P, UP,
  KOSZT + "odpisow_aktualizujacych_wartosc_naleznosci", "odpis_od_czesci_naleznosci_uprzednio_zaliczonej_do_przychodow_naleznych niescigalnosc_uprawdopodobniona_wg_ust_2a_pkt_1", wyj=[W + "26a"])
N(W + "27", "rezerw, odpisów na straty kredytowe oraz odpisów aktualizujących, innych niż wymienione w pkt 26–26c, jeżeli obowiązek ich tworzenia w ciężar kosztów nie wynika z innych ustaw", P, ZA,
  KOSZT + "pozostalych_rezerw_i_odpisow", "rezerwa_lub_odpis_inny_niz_z_pkt_26_26c brak_obowiazku_tworzenia_w_ciezar_kosztow_z_ustawy")
N(W + "28", "kosztów reprezentacji, w szczególności poniesionych na usługi gastronomiczne, zakup żywności oraz napojów, w tym alkoholowych", P, ZA, KOSZT + "kosztow_reprezentacji", "koszt_reprezentacji")
N(W + "29", "odpisów na fundusz rekultywacji w wysokości przekraczającej kwotę określoną przez podatnika na dany rok w planie rekultywacji", P, ZA,
  KOSZT + "odpisow_na_fundusz_rekultywacji_ponad_plan", "odpis_na_fundusz_rekultywacji wysokosc_przekracza_kwote_z_planu_rekultywacji")
N(W + "30 lit. a", "w celu odbycia podróży służbowej (jazdy zamiejscowe) – w wysokości przekraczającej kwotę ustaloną przy zastosowaniu stawek za jeden kilometr przebiegu pojazdu", P, ZA,
  KOSZT + "wydatkow_za_uzywanie_samochodow_pracownikow_ponad_stawke_w_jazdach_zamiejscowych", "wydatek_na_rzecz_pracownika_za_uzywanie_samochodu jazda_zamiejscowa kwota_przekracza_stawke_za_kilometr")
N(W + "30 lit. b", "w jazdach lokalnych – w wysokości przekraczającej wysokość miesięcznego ryczałtu pieniężnego albo w wysokości przekraczającej stawki za jeden kilometr przebiegu pojazdu", P, ZA,
  KOSZT + "wydatkow_za_uzywanie_samochodow_pracownikow_ponad_ryczalt_w_jazdach_lokalnych", "wydatek_na_rzecz_pracownika_za_uzywanie_samochodu jazda_lokalna kwota_przekracza_ryczalt_lub_stawke_za_kilometr")
N(W + "33", "kwot dodatkowych opłat rocznych za niezabudowanie bądź niezagospodarowanie gruntów w określonym terminie", P, ZA, KOSZT + "dodatkowych_oplat_rocznych_za_niezabudowanie_gruntow", "dodatkowa_oplata_roczna_za_niezabudowanie_lub_niezagospodarowanie_gruntow")
N(W + "36", "wpłat, o których mowa w art. 21 ust. 1 i w art. 23 ustawy z dnia 27 sierpnia 1997 r. o rehabilitacji zawodowej i społecznej", P, ZA, KOSZT + "wplat_na_pfron", "wplata_na_pfron_art_21_ust_1_i_art_23")
N(W + "37", "składek na rzecz organizacji, do których przynależność podatnika nie jest obowiązkowa, z wyjątkiem", P, ZA, KOSZT + "skladek_na_rzecz_organizacji_dobrowolnych", "skladka_na_rzecz_organizacji_o_nieobowiazkowej_przynaleznosci")
N(W + "37 lit. a", "składek organizacji spółdzielczych na rzecz związków rewizyjnych i Krajowej Rady Spółdzielczej", P, UP, KOSZT + "skladek_na_rzecz_organizacji_dobrowolnych", "skladka_organizacji_spoldzielczych_na_zwiazki_rewizyjne_i_krs", wyj=[W + "37"])
N(W + "37 lit. c", "składek na rzecz organizacji zrzeszających przedsiębiorców i pracodawców, działających na podstawie odrębnych ustaw – do wysokości łącznie nieprzekraczającej w roku podatkowym kwoty odpowiadającej 0,25 %", P, UP,
  KOSZT + "skladek_na_rzecz_organizacji_dobrowolnych", "skladka_na_rzecz_organizacji_przedsiebiorcow_i_pracodawcow lacznie_do_0_25_procent_wynagrodzen_z_poprzedniego_roku", wyj=[W + "37"])
N(W + "38", "wydatków związanych z dokonywaniem jednostronnych świadczeń na rzecz wspólników lub członków spółdzielni niebędących pracownikami", P, ZA,
  KOSZT + "wydatkow_na_jednostronne_swiadczenia_na_rzecz_wspolnikow_lub_czlonkow_spoldzielni", "jednostronne_swiadczenie_na_rzecz_wspolnika_lub_czlonka_spoldzielni_niebedacego_pracownikiem")
N(W + "38a", "wydatków na rzecz osób wchodzących w skład rad nadzorczych, komisji rewizyjnych lub organów stanowiących osób prawnych oraz spółki", P, ZA, KOSZT + "wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow", "wydatek_na_rzecz_czlonka_rady_nadzorczej_komisji_rewizyjnej_lub_organu_stanowiacego")
N(W + "38a", "z wyjątkiem wynagrodzeń wypłacanych z tytułu pełnionych funkcji", P, UP, KOSZT + "wydatkow_na_rzecz_czlonkow_rad_nadzorczych_i_organow", "wynagrodzenie_z_tytulu_pelnionej_funkcji", wyj=[W + "38a"])
N(W + "39", "strat z tytułu odpłatnego zbycia wierzytelności, w tym w sposób określony w art. 12 ust. 1 pkt 7, z wyjątkiem wierzytelności lub jej części", P, ZA, KOSZT + "strat_ze_zbycia_wierzytelnosci", "strata_z_odplatnego_zbycia_wierzytelnosci",
  )
N(W + "39", "do wysokości uprzednio zarachowanej jako przychód należny", P, UP, KOSZT + "strat_ze_zbycia_wierzytelnosci",
  "strata_z_odplatnego_zbycia_wierzytelnosci wierzytelnosc_uprzednio_zarachowana_jako_przychod_nalezny", wyj=[W + "39"], p="srednia",
  u="Wyjatek od zakazu pkt 39: strata do wysokosci uprzednio zarachowanej jako przychod nalezny. Druga norma pkt 39 od poprawki id_normy (sufiks ~2), wczesniej pomijana.")
N(W + "39a", "strat w części niepokrytej przychodami uzyskanymi z nabytych wierzytelności, w tym nabytego pakietu wierzytelności", P, ZA, KOSZT + "strat_z_nabytych_wierzytelnosci_ponad_przychody", "strata_w_czesci_niepokrytej_przychodami_z_nabytych_wierzytelnosci")
N(W + "39b", "wydatków na nabycie wierzytelności, jeżeli wierzytelność ta uprzednio została zbyta przez podatnika", P, ZA, KOSZT + "wydatkow_na_ponowne_nabycie_wierzytelnosci", "wierzytelnosc_uprzednio_zbyta_przez_podatnika wydatek_przekracza_przychod_z_uprzedniego_zbycia")
N(W + "40", "składek na ubezpieczenie społeczne oraz na Fundusz Pracy, Fundusz Solidarnościowy i na inne fundusze celowe utworzone na podstawie odrębnych ustaw – od nagród i premii", P, ZA,
  KOSZT + "skladek_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu", "skladka_od_nagrody_lub_premii nagroda_wyplacona_z_dochodu_po_opodatkowaniu")
N(W + "40a", "wpłat dokonywanych do pracowniczych planów kapitałowych, o których mowa w ustawie o pracowniczych planach kapitałowych – od nagród i premii", P, ZA,
  KOSZT + "wplat_do_ppk_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu", "wplata_do_ppk_od_nagrody_lub_premii nagroda_wyplacona_z_dochodu_po_opodatkowaniu")
N(W + "43", "umorzonych kredytów (pożyczek) bankowych, w tym nabytych wierzytelności banku hipotecznego, jeżeli ich umorzenie nie jest związane z", P, ZA,
  KOSZT + "umorzonych_kredytow_i_pozyczek_bankowych", "umorzony_kredyt_lub_pozyczka_bankowa brak_zwiazku_z_ugoda_restrukturyzacja_lub_programem", p="srednia", u="Zakaz z klauzula negatywna (lit. a-c) scalona w warunek brak_zwiazku.")
N(W + "44", "umorzonych wierzytelności, z wyjątkiem wierzytelności lub jej części, które uprzednio zostały zarachowane jako przychody należne", P, ZA, KOSZT + "umorzonych_wierzytelnosci", "umorzona_wierzytelnosc")
N(W + "44", "z wyjątkiem wierzytelności lub jej części, które uprzednio zostały zarachowane jako przychody należne – do wysokości zarachowanej jako przychód należny", P, UP,
  KOSZT + "umorzonych_wierzytelnosci", "wierzytelnosc_uprzednio_zarachowana_jako_przychod_nalezny", wyj=[W + "44"])
N(W + "45", "wydatków pracodawcy na działalność socjalną, o której mowa w przepisach o zakładowym funduszu świadczeń socjalnych", P, ZA, KOSZT + "wydatkow_pracodawcy_na_dzialalnosc_socjalna", "wydatek_pracodawcy_na_dzialalnosc_socjalna_zfss")
N(W + "45", "kosztem uzyskania przychodów są jednak świadczenia urlopowe wypłacone zgodnie z przepisami o zakładowym funduszu świadczeń socjalnych", P, UP, KOSZT + "wydatkow_pracodawcy_na_dzialalnosc_socjalna", "swiadczenie_urlopowe_wyplacone_zgodnie_z_przepisami_o_zfss", wyj=[W + "45"])
N(W + "46", "podatku od towarów i usług, z tym że jest kosztem uzyskania przychodów", P, ZA, KOSZT + "podatku_od_towarow_i_uslug", "podatek_od_towarow_i_uslug")
N(W + "46 lit. a", "podatek naliczony", P, UP, KOSZT + "podatku_od_towarow_i_uslug", "podatek_naliczony podatnik_zwolniony_z_vat_lub_towary_uslugi_na_cele_zwolnione", wyj=[W + "46"], p="srednia",
  u="Lit. a ma dwa tiret (zwolnienie z VAT; czesc bez prawa do odliczenia); scalone w jeden warunek, drugi tiret poza typowaniem.")
N(W + "46 lit. b", "podatek należny", P, UP, KOSZT + "podatku_od_towarow_i_uslug", "podatek_nalezny_z_importu_uslug_wnt_reprezentacji_reklamy_lub_nieodplatnych_przekazan", wyj=[W + "46"], p="srednia")
N(W + "47", "strat powstałych w wyniku nieobjętych zwolnieniem od podatku akcyzowego ubytków wyrobów akcyzowych oraz podatku akcyzowego od tych ubytków", P, ZA, KOSZT + "strat_z_ubytkow_wyrobow_akcyzowych", "ubytek_wyrobow_akcyzowych_nieobjety_zwolnieniem")
N(W + "48", "odpisów z tytułu zużycia środków trwałych oraz wartości niematerialnych i prawnych dokonywanych, według zasad określonych w art. 16a–16m, od tej części ich wartości", P, ZA,
  KOSZT + "odpisow_amortyzacyjnych_od_czesci_wartosci_odliczonej_od_podstawy", "odpis_amortyzacyjny czesc_wartosci_odliczona_od_podstawy_lub_zwrocona_podatnikowi", p="srednia")
N(W + "48a", "wydatków na nabycie lub wytworzenie środków trwałych lub odpisów z tytułu zużycia środków trwałych dokonywanych na podstawie art. 16a–16m", P, ZA,
  KOSZT + "wydatkow_i_odpisow_sfinansowanych_z_funduszu_art_15_ust_1hb", "wydatek_lub_odpis_czesci_sfinansowanej_ze_srodkow_funduszu_art_15_ust_1hb")
N(W + "48b", "odpisów na fundusz, o którym mowa w art. 15 ust. 1hb, w części wydatkowanej na opłaty, prowizje i inne koszty związane z prowadzeniem rachunku", P, ZA,
  KOSZT + "odpisow_na_fundusz_art_15_ust_1hb_wydatkowanych_na_koszty_rachunku", "odpis_na_fundusz_wydatkowany_na_oplaty_prowizje_i_koszty_rachunku")
N(W + "48c", "wydatków, odpisów, rezerw i innych kosztów poniesionych w okresie opodatkowania ryczałtem od dochodów spółek i uwzględnionych w wyniku finansowym netto", P, ZA,
  KOSZT + "kosztow_z_okresu_ryczaltu_od_dochodow_spolek", "koszt_poniesiony_w_okresie_ryczaltu_od_dochodow_spolek_i_ujety_w_wyniku_finansowym_netto")
N(W + "49", "składek na ubezpieczenie samochodu osobowego w wysokości przekraczającej ich część ustaloną w takiej proporcji", P, ZA,
  KOSZT + "skladek_na_ubezpieczenie_samochodu_osobowego_ponad_limit", "skladka_na_ubezpieczenie_samochodu_osobowego czesc_przekracza_proporcje_limitu_150000_do_wartosci_samochodu")
N(W + "49a", "dotyczących samochodu osobowego opłat wynikających z umowy leasingu, o której mowa w art. 17a pkt 1, umowy najmu, dzierżawy lub innej umowy o podobnym charakterze", P, ZA,
  KOSZT + "oplat_za_uzywanie_samochodu_osobowego_ponad_limit", "oplata_z_umowy_leasingu_najmu_lub_dzierzawy_samochodu_osobowego czesc_przekracza_proporcje_limitu_do_wartosci_samochodu")
N(W + "49a", "z wyjątkiem opłat z tytułu składek na ubezpieczenie samochodu osobowego", P, UP, KOSZT + "oplat_za_uzywanie_samochodu_osobowego_ponad_limit", "skladka_na_ubezpieczenie_samochodu_osobowego", wyj=[W + "49a"], p="srednia")
N(W + "50", "strat powstałych w wyniku utraty lub likwidacji samochodów oraz kosztów ich remontów powypadkowych, jeżeli samochody nie były objęte ubezpieczeniem dobrowolnym", P, ZA,
  KOSZT + "strat_z_utraty_lub_likwidacji_samochodow_nieubezpieczonych", "utrata_likwidacja_lub_remont_powypadkowy_samochodu brak_ubezpieczenia_dobrowolnego")
N(W + "51", "25 % poniesionych wydatków, z zastrzeżeniem pkt 30, z tytułu kosztów używania samochodu osobowego na potrzeby działalności gospodarczej", P, ZA,
  KOSZT + "25_procent_wydatkow_na_uzywanie_samochodu_osobowego", "samochod_osobowy_uzywany_rowniez_do_celow_niezwiazanych_z_dzialalnoscia", u="Zakaz ilosciowy: 25 % wydatkow poza kosztami.")
N(W + "52", "wydatków poniesionych na zakup zużywających się stopniowo rzeczowych składników majątku podatnika, niezaliczanych do środków trwałych", P, ZA,
  KOSZT + "wydatkow_na_skladniki_majatku_niewykorzystywane_dla_dzialalnosci", "skladnik_majatku_nie_wykorzystywany_dla_celow_dzialalnosci_lecz_sluzacy_celom_osobistym_lub_poza_siedziba")
N(W + "53", "dopłat, o których mowa w art. 12 ust. 4 pkt 11, oraz ich zwrotu", P, ZA, KOSZT + "doplat_i_ich_zwrotu", "doplata_z_art_12_ust_4_pkt_11_lub_jej_zwrot")
N(W + "54", "opłat sankcyjnych, które zgodnie z odrębnymi przepisami podlegają wpłacie do budżetu państwa lub budżetów jednostek samorządu terytorialnego", P, ZA, KOSZT + "oplat_sankcyjnych", "oplata_sankcyjna_wplacana_do_budzetu")
N(W + "54a", "dodatkowej opłaty wymierzanej przez Zakład Ubezpieczeń Społecznych na podstawie przepisów o systemie ubezpieczeń społecznych", P, ZA, KOSZT + "dodatkowej_oplaty_zus", "dodatkowa_oplata_zus")
N(W + "55", "kosztów utrzymania zakładowych obiektów socjalnych, w części pokrytej ze środków zakładowego funduszu świadczeń socjalnych", P, ZA, KOSZT + "kosztow_utrzymania_obiektow_socjalnych_pokrytych_z_zfss", "koszt_utrzymania_obiektu_socjalnego_pokryty_ze_srodkow_zfss")
N(W + "56", "strat (kosztów) powstałych w wyniku utraty dokonanych przedpłat (zaliczek, zadatków) w związku z niewykonaniem umowy", P, ZA, KOSZT + "strat_z_utraty_przedplat_przy_niewykonaniu_umowy", "utrata_przedplaty_zaliczki_lub_zadatku_przy_niewykonaniu_umowy")
N(W + "57", "niewypłaconych, niedokonanych lub niepostawionych do dyspozycji wypłat, świadczeń oraz innych należności z tytułów określonych w art. 12 ust. 1 i 6", P, ZA,
  KOSZT + "niewyplaconych_swiadczen_i_naleznosci_ze_stosunku_pracy", "swiadczenie_niewyplacone_niedokonane_lub_niepostawione_do_dyspozycji")
N(W + "57a", "nieopłaconych do Zakładu Ubezpieczeń Społecznych składek, z zastrzeżeniem pkt 40 oraz art. 15 ust. 4h", P, ZA, KOSZT + "nieoplaconych_skladek_zus_czesci_platnika", "skladka_zus_nieoplacona_w_czesci_finansowanej_przez_platnika_skladek")
N(W + "57aa", "niedokonanych wpłat do pracowniczych planów kapitałowych, o których mowa w ustawie o pracowniczych planach kapitałowych, w części finansowanej przez podmiot zatrudniający", P, ZA,
  KOSZT + "niedokonanych_wplat_do_ppk", "wplata_do_ppk_niedokonana_w_czesci_finansowanej_przez_podmiot_zatrudniajacy")
N(W + "57b", "należnych, wypłaconych, dokonanych lub postawionych do dyspozycji wypłat, świadczeń oraz innych należności z tytułów określonych w art. 12 ust. 1", P, ZA,
  KOSZT + "swiadczen_dla_cudzoziemca_bez_wymaganego_zezwolenia", "swiadczenie_na_rzecz_cudzoziemca_bez_waznego_zezwolenia_na_prace_lub_pobyt", p="srednia")
N(W + "57c", "wypłaconych, dokonanych lub postawionych do dyspozycji wypłat, świadczeń oraz innych należności z tytułu nielegalnego zatrudnienia", P, ZA,
  KOSZT + "swiadczen_z_tytulu_nielegalnego_zatrudnienia", "swiadczenie_z_tytulu_nielegalnego_zatrudnienia_nieujawnione_organom", p="srednia")
N(W + "58", "wydatków i kosztów bezpośrednio sfinansowanych z dochodów (przychodów), o których mowa w art. 17 ust. 1 pkt 14a, 23, 24, 42, 47, 48, 52, 53, 54a, 56, 56b–56m i 59", P, ZA,
  KOSZT + "wydatkow_sfinansowanych_z_dochodow_zwolnionych", "wydatek_bezposrednio_sfinansowany_z_dochodu_zwolnionego_z_art_17_ust_1")
N(W + "59", "składek opłaconych przez pracodawcę z tytułu zawartych lub odnowionych umów ubezpieczenia na rzecz pracowników", P, ZA, KOSZT + "skladek_pracodawcy_na_ubezpieczenia_pracownikow", "skladka_pracodawcy_na_ubezpieczenie_pracownikow", p="srednia", u="Zakaz z wyjatkiem dla okreslonych ryzyk i warunkow umowy (lit. a-c scalone w tresc).")
N(W + "63", "odpisów amortyzacyjnych od wartości początkowej środków trwałych oraz wartości niematerialnych i prawnych", P, ZA, KOSZT + "odpisow_amortyzacyjnych_skladnikow_nabytych_nieodplatnie_lub_oddanych_do_uzytkowania", "odpis_amortyzacyjny_skladnika_wskazanego_w_lit_a_c", p="srednia")
N(W + "64", "odpisów amortyzacyjnych od wartości początkowej wartości niematerialnych i prawnych wniesionych do spółki albo spółki niebędącej osobą prawną, w postaci wkładu niepieniężnego", P, ZA,
  KOSZT + "odpisow_amortyzacyjnych_od_know_how_wniesionego_aportem", "odpis_amortyzacyjny_know_how_wniesionego_jako_wklad_niepieniezny")
N(W + "64a", "odpisów amortyzacyjnych od wartości początkowej wartości niematerialnych i prawnych, o których mowa w art. 16b ust. 1 pkt 4–7", P, ZA,
  KOSZT + "odpisow_od_praw_uprzednio_zbytych_ponad_przychod_ze_zbycia", "prawo_uprzednio_nabyte_lub_wytworzone_a_zbyte czesc_przekracza_przychod_z_uprzedniego_zbycia")
N(W + "66", "poniesionych wydatków oraz wartości przekazanych rzeczy, praw lub wykonanych usług, wynikających z czynności, które nie mogą być przedmiotem prawnie skutecznej umowy", P, ZA,
  KOSZT + "wydatkow_z_czynnosci_niemogacych_byc_przedmiotem_umowy", "wydatek_z_czynnosci_niemogacej_byc_przedmiotem_prawnie_skutecznej_umowy")
N(W + "67", "podatku od wydobycia niektórych kopalin", P, ZA, KOSZT + "podatku_od_wydobycia_kopalin", "podatek_od_wydobycia_niektorych_kopalin")
N(W + "69", "rezerw techniczno-ubezpieczeniowych dla celów wypłacalności, o których mowa w rozdziale 9", P, ZA, KOSZT + "rezerw_techniczno_ubezpieczeniowych_dla_wyplacalnosci", "rezerwa_techniczno_ubezpieczeniowa_dla_celow_wyplacalnosci")
N(W + "70", "podatku, o którym mowa w ustawie z dnia 15 stycznia 2016 r. o podatku od niektórych instytucji finansowych", P, ZA, KOSZT + "podatku_od_instytucji_finansowych", "podatek_od_niektorych_instytucji_finansowych")
N(W + "71", "składki na fundusz gwarancyjny banków i składki na fundusz gwarancyjny kas", P, ZA, KOSZT + "skladek_na_fundusze_gwarancyjne_i_przymusowej_restrukturyzacji", "skladka_na_fundusz_gwarancyjny_lub_przymusowej_restrukturyzacji")
N(W + "71a", "środków wniesionych przez spółdzielcze kasy oszczędnościowo-kredytowe na fundusz stabilizacyjny", P, ZA, KOSZT + "srodkow_na_fundusz_stabilizacyjny_skok", "srodki_wniesione_przez_skok_na_fundusz_stabilizacyjny")
N(W + "72", "kwot wypłaconych przez fundusz inwestycyjny z tytułu odkupienia jednostek uczestnictwa albo wykupienia certyfikatów inwestycyjnych", P, ZA, KOSZT + "kwot_wyplaconych_przez_fundusz_inwestycyjny", "kwota_wyplacona_przez_fundusz_inwestycyjny_z_tytulu_odkupienia_lub_wyplaty_dochodow")
N(W + "73", "wszelkiego rodzaju opłat i należności za korzystanie lub prawo do korzystania z praw lub wartości, o których mowa w art. 16b ust. 1 pkt 4–7", P, ZA,
  KOSZT + "oplat_za_korzystanie_z_praw_uprzednio_zbytych_ponad_przychod", "prawo_uprzednio_nabyte_lub_wytworzone_a_zbyte czesc_przekracza_przychod_ze_zbycia")
N(W + "74", "podatku, o którym mowa w art. 24b", P, ZA, KOSZT + "podatku_z_art_24b", "podatek_z_art_24b")
N(W + "75", "poniesionych wydatków związanych z zamianą waluty wirtualnej na inną walutę wirtualną", P, ZA, KOSZT + "wydatkow_na_zamiane_waluty_wirtualnej", "zamiana_waluty_wirtualnej_na_inna_walute_wirtualna")
N(W + "76", "wpłat na Fundusz Wsparcia Kredytobiorców, o których mowa w art. 16a ust. 1 ustawy z dnia 9 października 2015 r.", P, ZA, KOSZT + "wplat_na_fundusz_wsparcia_kredytobiorcow", "wplata_na_fundusz_wsparcia_kredytobiorcow")
N(W + "77", "kwot, o których mowa w art. 8a ust. 7 ustawy z dnia 9 października 2015 r. o wsparciu kredytobiorców", P, ZA, KOSZT + "kwot_z_art_8a_ust_7_ustawy_o_wsparciu_kredytobiorcow", "kwota_z_art_8a_ust_7_ustawy_o_wsparciu_kredytobiorcow")

# --- art. 16 ust. 3-5: ograniczenia i wylaczenia ---
N("art. 16 § 3c", "Przepisów ust. 1 pkt 26, 26b i 26c nie stosuje się w przypadku rezerw, odpisów aktualizujących wartość należności ani odpisów na straty kredytowe utworzonych na pokrycie należności z tytułu udzielonych przez bank kredytów", OG, DE,
  "wylaczenie_zakazu_pkt_26_26b_26c_dla_kredytow_udzielonych_z_naruszeniem_prawa", "kredyt_udzielony_z_naruszeniem_prawa", p="srednia")
N("art. 16 § 5b", "Przepisu ust. 1 pkt 4 nie stosuje się do odpisów z tytułu zużycia samochodu osobowego, jeżeli ten samochód został oddany przez podatnika do odpłatnego używania", P, UP,
  KOSZT + "odpisow_amortyzacyjnych_samochodu_osobowego_powyzej_limitu", "samochod_oddany_do_odplatnego_uzywania_w_ramach_przedmiotu_dzialalnosci_podatnika", wyj=[W + "4"],
  u="Wylaczenie zakazu pkt 4 dla samochodow stanowiacych przedmiot dzialalnosci leasingowej lub wynajmu.")
N("art. 16 § 5d", "W przypadku gdy umowa najmu, dzierżawy lub inna umowa o podobnym charakterze została zawarta na okres krótszy niż 6 miesięcy, przez wartość samochodu, o której mowa w ust. 1 pkt 49a, rozumie się wartość przyjętą dla celów ubezpieczenia", OG, DE,
  "wartosc_samochodu_dla_umowy_krotszej_niz_6_miesiecy", "umowa_najmu_lub_dzierzawy_krotsza_niz_6_miesiecy")
N("art. 16 § 5f", "W przypadku nieprowadzenia przez podatnika ewidencji, o której mowa w art. 86a ust. 4 ustawy o podatku od towarów i usług, uznaje się, że samochód osobowy jest wykorzystywany również do celów niezwiązanych z działalnością gospodarczą", OG, DE,
  "uznanie_samochodu_za_uzywany_rowniez_prywatnie", "brak_ewidencji_przebiegu_z_art_86a_ust_4_ustawy_o_vat")
N("art. 16 § 5g", "Przepisu ust. 5f nie stosuje się, jeżeli podatnik na podstawie przepisów ustawy o podatku od towarów i usług nie jest obowiązany do prowadzenia takiej ewidencji", OG, DE,
  "wylaczenie_domniemania_uzywania_prywatnego_samochodu", "podatnik_niebedacy_obowiazany_do_prowadzenia_ewidencji_vat", wyj=["art. 16 § 5f"], p="srednia")
N("art. 16 § 5", "powinien być, z wyłączeniem ryczałtu pieniężnego, udokumentowany w ewidencji przebiegu pojazdu, potwierdzonej przez podatnika na koniec każdego miesiąca", P, OB,
  "udokumentowanie_przebiegu_pojazdu_w_ewidencji", "przebieg_pojazdu_z_pkt_30 brak_ryczaltu_pienieznego")

# --- art. 16c: skladniki niepodlegajace amortyzacji ---
N("art. 16c pkt 1", "grunty i prawa wieczystego użytkowania gruntów", P, ZA, "amortyzacja_gruntow_i_prawa_wieczystego_uzytkowania", "grunt_lub_prawo_wieczystego_uzytkowania_gruntu")
N("art. 16c pkt 2a", "budynki mieszkalne, lokale mieszkalne stanowiące odrębną nieruchomość, spółdzielcze własnościowe prawo do lokalu mieszkalnego", P, ZA, "amortyzacja_budynkow_i_lokali_mieszkalnych", "budynek_lub_lokal_mieszkalny_lub_spoldzielcze_prawo_do_lokalu_mieszkalnego")
N("art. 16c pkt 3", "dzieła sztuki i eksponaty muzealne", P, ZA, "amortyzacja_dziel_sztuki_i_eksponatow_muzealnych", "dzielo_sztuki_lub_eksponat_muzealny")
N("art. 16c pkt 4", "wartość firmy, jeżeli wartość ta powstała w inny sposób niż określony w art. 16b ust. 2 pkt 2 i 2a", P, ZA, "amortyzacja_wartosci_firmy_powstalej_inaczej_niz_z_nabycia", "wartosc_firmy_powstala_inaczej_niz_w_art_16b_ust_2_pkt_2_i_2a")
N("art. 16c pkt 5", "składniki majątku, które nie są używane na skutek zawieszenia wykonywania działalności gospodarczej", P, ZA, "amortyzacja_skladnikow_nieuzywanych_przy_zawieszeniu_dzialalnosci", "skladnik_nieuzywany_na_skutek_zawieszenia_lub_zaprzestania_dzialalnosci")
