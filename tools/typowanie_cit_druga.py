"""Reczne typowanie norm: ustawa o CIT, koszty uzyskania przychodow, amortyzacja, hybrydy (art. 16-16p), tekst jednolity DU/2026/554.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/cit_probka.json (Refs #57). Typowana od zera z tekstu jednostek
(samples/cit_tj_art16.html), bez zagladania do pierwszego typowania (tools/typowanie_cit.py); wspolny jest tylko format.
Naglowki-wprowadzenia bez wlasnej tresci normatywnej ("w przypadku okreslonym w ust. 1 pkt 26a, w szczegolnosci jezeli:",
"1. Jezeli podatnicy nabeda ...: [obowiazani]", "w razie nabycia w postaci wkladu ...:") nie dostaja normy.
Jednostka bedaca tylko skladnikiem warunku ("inwestora albo") dostaje norme zdania nadrzednego z tym warunkiem, pewnosc srednia.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
"""

PLIK = "cit_koszty_amortyzacja_druga.json"
KATALOG = "data/norms_druga"
HTML = "samples/cit_tj_art16.html"
PREFIKS = "cit"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
P, OG = "podatnik", "inny:ogol_adresatow"
KOSZT = "zaliczenie_do_kosztow_uzyskania_przychodow_"
W = "art. 16 § 1 pkt "

N(W + "1 lit. a", "nabycie gruntów lub prawa wieczystego użytkowania gruntów, z wyjątkiem opłat za wieczyste użytkowanie gruntów", P, ZA, KOSZT + "wydatkow_na_nabycie_gruntow", "wydatek_na_nabycie_gruntow_lub_prawa_wieczystego_uzytkowania brak_oplata_za_wieczyste_uzytkowanie",
  u="Wylaczenie oplat za wieczyste uzytkowanie ujete jako warunek negatywny jednego zakazu.")
N(W + "8c lit. a", "ustalonej na podstawie art. 15 ust. 1k – jeżeli udziały (akcje) w spółce przejmowanej lub dzielonej zostały objęte w zamian za wkład niepieniężny", P, UP, KOSZT + "wydatkow_udzialowca_na_udzialy_w_wysokosci_z_art_15_ust_1k",
  "odplatne_zbycie_udzialow_spolki_przejmujacej udzialy_objete_w_zamian_za_wklad_niepieniezny", p="srednia", u="Fragment zdania nadrzednego pkt 8c: wydatki stanowia koszt przy zbyciu w wysokosci wg lit. a.")
N(W + "8e", "wydatków poniesionych przez spółkę nabywającą przy wymianie udziałów", P, ZA, KOSZT + "wydatkow_spolki_nabywajacej_przy_wymianie_udzialow", "wydatek_spolki_nabywajacej_przy_wymianie_udzialow")
N(W + "8e", "są jednak kosztem uzyskania przychodu z odpłatnego zbycia tych udziałów (akcji)", P, UP, KOSZT + "wydatkow_przy_wymianie_udzialow_przy_odplatnym_zbyciu_udzialow", "odplatne_zbycie_nabytych_udzialow", wyj=[W + "8e"],
  u="Wysokosc: nominalna wartosc udzialow wydanych wspolnikom plus doplata gotowkowa z art. 12 ust. 4d.")
N(W + "10 lit. a", "na spłatę pożyczek (kredytów), z wyjątkiem skapitalizowanych odsetek od tych pożyczek (kredytów)", P, ZA, KOSZT + "wydatkow_na_splate_pozyczek_i_kredytow", "wydatek_na_splate_pozyczki_lub_kredytu brak_skapitalizowanych_odsetek")
N(W + "10 lit. a", "kosztem uzyskania przychodów są wydatki na spłatę pożyczki (kredytu) w przypadku, gdy pożyczka (kredyt) była waloryzowana kursem waluty obcej", P, UP, KOSZT + "wydatkow_na_splate_pozyczki_waloryzowanej_kursem_waluty", "pozyczka_waloryzowana_kursem_waluty_obcej spelnione_warunki_z_tiret", wyj=[W + "10 lit. a"], p="srednia")
N(W + "13a", "odsetek od dopłat wnoszonych do spółki w trybie i na zasadach określonych w odrębnych przepisach, a także odsetek od dywidend i innych dochodów z udziału w zyskach osób prawnych", P, ZA, KOSZT + "odsetek_od_doplat_dywidend_i_dochodow_z_udzialu_w_zyskach", "odsetki_od_doplat_dywidend_lub_dochodow_z_udzialu_w_zyskach")
N(W + "13f lit. b", "przez bank lub spółdzielczą kasę oszczędnościowo-kredytową, mające siedzibę w państwie członkowskim Unii Europejskiej lub w innym państwie należącym do Europejskiego Obszaru Gospodarczego", P, UP, KOSZT + "kosztow_finansowania_dluznego_od_banku_lub_skok_z_ue_eog",
  "koszty_finansowania_dluznego_na_transakcje_kapitalowe finansowanie_udzielone_przez_bank_lub_skok_z_siedziba_w_ue_lub_eog", p="srednia", u="Wyjatek od zakazu z pkt 13f (chapeau poza probka, wiec bez wyj).")
N(W + "19e", "dodatkowej opłaty produktowej, o której mowa w art. 37 ust. 2 ustawy z dnia 13 czerwca 2013 r. o gospodarce opakowaniami i odpadami opakowaniowymi", P, ZA, KOSZT + "dodatkowej_oplaty_produktowej", "dodatkowa_oplata_produktowa_z_art_37_ust_2")
N(W + "19e", "kosztem uzyskania przychodów jest poniesiona opłata produktowa, o której mowa w art. 34 ust. 2 tej ustawy", P, UP, KOSZT + "oplaty_produktowej_z_art_34_ust_2", "poniesiona_oplata_produktowa_z_art_34_ust_2", wyj=[W + "19e"])
N(W + "37 lit. c", "składek na rzecz organizacji zrzeszających przedsiębiorców i pracodawców, działających na podstawie odrębnych ustaw – do wysokości łącznie nieprzekraczającej w roku podatkowym kwoty odpowiadającej 0,25 % kwoty wynagrodzeń", P, UP, KOSZT + "skladek_na_rzecz_organizacji_przedsiebiorcow_i_pracodawcow_do_limitu",
  "skladka_na_rzecz_organizacji_zrzeszajacej_przedsiebiorcow_lub_pracodawcow kwota_nie_przekracza_0_25_proc_wynagrodzen_z_poprzedniego_roku", p="srednia", u="Wyjatek od zakazu z pkt 37 (chapeau poza probka).")
N(W + "39a", "strat w części niepokrytej przychodami uzyskanymi z nabytych wierzytelności, w tym nabytego pakietu wierzytelności", P, ZA, KOSZT + "strat_z_nabytych_wierzytelnosci_ponad_przychody", "strata_niepokryta_przychodami_z_nabytych_wierzytelnosci")
N(W + "40a", "wpłat dokonywanych do pracowniczych planów kapitałowych, o których mowa w ustawie o pracowniczych planach kapitałowych – od nagród i premii wypłaconych z dochodu po opodatkowaniu podatkiem dochodowym", P, ZA, KOSZT + "wplat_do_ppk_od_nagrod_i_premii_z_dochodu_po_opodatkowaniu", "wplata_do_ppk_od_nagrod_i_premii_wyplaconych_z_dochodu_po_opodatkowaniu")
N(W + "54a", "dodatkowej opłaty wymierzanej przez Zakład Ubezpieczeń Społecznych na podstawie przepisów o systemie ubezpieczeń społecznych", P, ZA, KOSZT + "dodatkowej_oplaty_zus", "dodatkowa_oplata_wymierzona_przez_zus")
N(W + "57a", "nieopłaconych do Zakładu Ubezpieczeń Społecznych składek, z zastrzeżeniem pkt 40 oraz art. 15 ust. 4h, określonych w ustawie z dnia 13 października 1998 r. o systemie ubezpieczeń społecznych, w części finansowanej przez płatnika składek", P, ZA, KOSZT + "nieoplaconych_skladek_zus_w_czesci_platnika",
  "skladki_zus_nieoplacone czesc_finansowana_przez_platnika_skladek", p="srednia", u="Zastrzezenie pkt 40 i art. 15 ust. 4h wskazuje wyjatki poza probka.")
N(W + "57d", "opłaconych do Zakładu Ubezpieczeń Społecznych składek, o których mowa w art. 16 ust. 1e ustawy z dnia 13 października 1998 r. o systemie ubezpieczeń społecznych", P, ZA, KOSZT + "oplaconych_skladek_zus_z_art_16_ust_1e", "skladki_zus_z_art_16_ust_1e_oplacone", p="srednia")
N(W + "64", "odpisów amortyzacyjnych od wartości początkowej wartości niematerialnych i prawnych wniesionych do spółki albo spółki niebędącej osobą prawną, w postaci wkładu niepieniężnego, stanowiących równowartość uzyskanych informacji związanych z wiedzą w dziedzinie przemysłowej, handlowej, naukowej lub organizacyjnej (know-how)", P, ZA,
  KOSZT + "odpisow_amortyzacyjnych_od_know_how_wniesionego_wkladem", "odpis_od_know_how_wniesionego_wkladem_niepieniezny_do_spolki")
N(W + "71a", "środków wniesionych przez spółdzielcze kasy oszczędnościowo-kredytowe na fundusz stabilizacyjny", P, ZA, KOSZT + "srodkow_wniesionych_przez_skok_na_fundusz_stabilizacyjny", "srodki_wniesione_przez_skok_na_fundusz_stabilizacyjny")
N("art. 16 § 2a pkt 1 lit. c", "wierzytelność została potwierdzona prawomocnym orzeczeniem sądu i skierowana na drogę postępowania egzekucyjnego", OG, DE, "uprawdopodobnienie_niescigalnosci_wierzytelnosci_z_pkt_26a", "wierzytelnosc_potwierdzona_prawomocnym_orzeczeniem_i_skierowana_do_egzekucji", p="srednia")
N("art. 16 § 3d", "Przepis art. 16 ust. 1 pkt 43 lit. c ma zastosowanie do banków uczestniczących w realizacji programu restrukturyzacji na podstawie odrębnych ustaw", OG, DE, "stosowanie_pkt_43_lit_c_do_bankow_w_programie_restrukturyzacji",
  "bank_uczestniczacy_w_programie_restrukturyzacji przeznaczenie_rownowartosci_100_proc_umorzonej_wierzytelnosci_na_nowe_kredyty", p="srednia")
N("art. 16 § 3f lit. b", "równowartość odpisów na straty kredytowe utworzonych na pokrycie tych należności lub wierzytelności banku hipotecznego", P, UP, KOSZT + "rownowartosci_odpisow_na_straty_kredytowe_banku_hipotecznego_do_25_proc",
  "naleznosc_w_kategorii_stracone_bez_uprawdopodobnienia_niescigalnosci odpis_nie_wiecej_niz_25_proc_kwoty_kredytu", p="srednia", u="Zdanie nadrzedne: za koszty uwaza sie (ust. 3f).")
N("art. 16 § 5a", "obejmują także podatek od towarów i usług, który zgodnie z przepisami o podatku od towarów i usług nie stanowi podatku naliczonego", OG, DE, "zakres_wydatkow_z_pkt_51_i_49a_obejmuje_vat_nienaliczony", "wydatki_z_pkt_51_lub_kwota_z_pkt_49a vat_nie_stanowi_podatku_naliczonego")
N("art. 16 § 5a", "oraz naliczony podatek od towarów i usług, w tej części, w której zgodnie z przepisami o podatku od towarów i usług podatnikowi nie przysługuje obniżenie kwoty lub zwrot różnicy podatku", OG, DE, "zakres_wydatkow_z_pkt_51_i_49a_obejmuje_vat_nieodliczony", "wydatki_z_pkt_51_lub_kwota_z_pkt_49a brak_prawa_do_obnizenia_lub_zwrotu_vat")
N("art. 16 § 5b", "Przepisu ust. 1 pkt 4 nie stosuje się do odpisów z tytułu zużycia samochodu osobowego, jeżeli ten samochód został oddany przez podatnika do odpłatnego używania", OG, DE, "wylaczenie_limitu_pkt_4_dla_samochodu_oddanego_w_odplatne_uzywanie",
  "samochod_oddany_do_odplatnego_uzywania_umowa_leasingu_najmu_dzierzawy oddawanie_w_uzywanie_jest_przedmiotem_dzialalnosci_podatnika")
N("art. 16 § 5c", "ograniczenie, o którym mowa w ust. 1 pkt 49a, stosuje się do tej części opłaty, która stanowi spłatę wartości samochodu osobowego", OG, DE, "zakres_ograniczenia_pkt_49a_do_czesci_oplaty_stanowiacej_splate_wartosci", "samochod_osobowy_oddany_do_uzywania_na_podstawie_leasingu")
N("art. 16a § 2 pkt 4", "tabor transportu morskiego w budowie, sklasyfikowany w Polskiej Klasyfikacji Wyrobów i Usług (PKWiU)", P, UP, "amortyzacja_taboru_transportu_morskiego_w_budowie", "tabor_transportu_morskiego_w_budowie_pkwiu_ex_30_11", p="srednia", u="Zdanie nadrzedne: amortyzacji podlegaja rowniez (z zastrzezeniem art. 16c).")
N("art. 16c pkt 3", "dzieła sztuki i eksponaty muzealne", P, ZA, "amortyzacja_dziel_sztuki_i_eksponatow_muzealnych", "skladnik_jest_dzielem_sztuki_lub_eksponatem_muzealnym", u="Zdanie nadrzedne: amortyzacji nie podlegaja.")
N("art. 16e § 1 pkt 1", "zaliczyć te składniki do środków trwałych albo wartości niematerialnych i prawnych, przyjmując je do ewidencji w cenie nabycia albo koszcie wytworzenia", P, OB, "zaliczenie_skladnikow_do_srodkow_trwalych_i_przyjecie_do_ewidencji",
  "skladnik_o_wartosci_ponad_10000_zl_nie_zaliczony_do_srodkow_trwalych faktyczny_okres_uzywania_przekroczyl_rok pierwszy_miesiac_po_uplywie_roku")
N("art. 16g § 3", "Za cenę nabycia uważa się kwotę należną zbywcy, powiększoną o koszty związane z zakupem naliczone do dnia przekazania środka trwałego lub wartości niematerialnej i prawnej do używania", OG, DE, "definicja_ceny_nabycia", "nabycie_srodka_trwalego_lub_wartosci_niematerialnej")
N("art. 16g § 3", "W przypadku importu cena nabycia obejmuje cło i podatek akcyzowy od importu składników majątku", OG, DE, "cena_nabycia_przy_imporcie_obejmuje_clo_i_akcyze", "import_skladnikow_majatku")
N("art. 16j § 6 pkt 1", "odwiertów rozpoznawczych lub wydobywczych", P, UP, "indywidualne_ustalenie_stawek_amortyzacyjnych_dla_odwiertow", "odwierty_rozpoznawcze_lub_wydobywcze_wprowadzone_po_raz_pierwszy_do_ewidencji okres_amortyzacji_nie_krotszy_niz_60_miesiecy", p="srednia", u="Zdanie nadrzedne: podatnicy moga indywidualnie ustalic stawki.")
N("art. 16j § 9 pkt 1", "uprawomocniła się decyzja o pozwoleniu na budowę", OG, DE, "miesiac_ustalenia_spelnienia_warunkow_z_ust_7_uprawomocnienie_pozwolenia_na_budowe", "uprawomocnienie_decyzji_o_pozwoleniu_na_budowe", p="srednia")
N("art. 16k § 3", "podatnik może stosować do końca tego roku podwyższone stawki amortyzacyjne", P, UP, "stosowanie_podwyzszonych_stawek_do_konca_roku_po_wylaczeniu_gminy", "gmina_wylaczona_z_wykazu_w_trakcie_roku_podatkowego")
N("art. 16k § 16", "Kwotę jednorazowego odpisu amortyzacyjnego, o której mowa w ust. 14, pomniejsza się o wysokość zaliczonej do kosztów uzyskania przychodów wpłaty na poczet nabycia środka trwałego", P, OB, "pomniejszenie_jednorazowego_odpisu_o_wplate_na_poczet_nabycia", "wplata_na_poczet_nabycia_zaliczona_do_kosztow", p="srednia")
N("art. 16k § 21 pkt 1 lit. a", "zlikwidował działalność gospodarczą", P, OB, "zwiekszenie_przychodow_o_wplate_na_poczet_nabycia_srodka_trwalego", "wplata_zaliczona_do_kosztow przed_nabyciem_srodka_trwalego likwidacja_dzialalnosci_gospodarczej", p="srednia", u="Skutek (zwiekszenie przychodow) jest w zakonczeniu pkt 2.")
N("art. 16k § 21 pkt 2 lit. b", "zbył odpłatnie środek trwały", P, OB, "zwiekszenie_przychodow_o_wplate_na_poczet_nabycia_srodka_trwalego", "wplata_zaliczona_do_kosztow po_nabyciu_srodka_trwalego odplatne_zbycie_srodka_trwalego", p="srednia")
N("art. 16l § 1", "Odpisów amortyzacyjnych od taboru transportu morskiego w budowie, wymienionego w art. 16a ust. 2 pkt 4, dokonuje się w ratach co miesiąc przy zastosowaniu stawek amortyzacyjnych określonych dla taboru pływającego", P, OB, "odpisy_amortyzacyjne_taboru_w_budowie_w_ratach_miesiecznych", "tabor_transportu_morskiego_w_budowie", p="srednia")
N("art. 16o § 1 pkt 2 lit. a", "inwestora", P, ZA, KOSZT + "kosztow_podlegajacych_podwojnemu_odliczeniu", "koszty_podlegaja_podwojnemu_odliczeniu rzeczpospolita_jest_panstwem_inwestora", p="srednia", u="Skladnik warunku ust. 1 pkt 2 (RP jest panstwem inwestora albo platnika).")
N("art. 16p § 1 pkt 1 lit. c", "świadczenie dokonane na rzecz podmiotu nietransparentnego posiadającego zagraniczny zakład skutkuje odliczeniem bez opodatkowania", P, ZA, KOSZT + "kosztow_podlegajacych_odliczeniu_bez_opodatkowania", "koszty_podlegaja_odliczeniu_bez_opodatkowania swiadczenie_na_rzecz_podmiotu_nietransparentnego_z_zagranicznym_zakladem", p="srednia")
N("art. 16p § 1 pkt 1 lit. f", "hipotetyczne świadczenie między podmiotem nietransparentnym a jego zagranicznym zakładem lub między zagranicznymi zakładami skutkuje odliczeniem bez opodatkowania", P, ZA, KOSZT + "kosztow_podlegajacych_odliczeniu_bez_opodatkowania", "koszty_podlegaja_odliczeniu_bez_opodatkowania hipotetyczne_swiadczenie_miedzy_podmiotem_a_zakladem_pominiete_przez_panstwo_odbiorcy", p="srednia")
N("art. 16p § 2 pkt 3", "Rzeczpospolita Polska jest państwem odbiorcy", OG, DE, "niestosowanie_przepisow_art_12_ust_4_do_swiadczen_odliczonych_bez_opodatkowania", "rzeczpospolita_jest_panstwem_odbiorcy panstwo_platnika_przyznalo_prawo_do_odliczenia", p="srednia", u="Skladnik warunkow laczacych ust. 2; norma zdania nadrzednego.")
N("art. 16p § 3", "Przez świadczenie, o którym mowa w ust. 1 pkt 1 lit. a–f, rozumie się jakikolwiek tytuł dający podstawę do zaliczenia danej wartości do kosztów uzyskania przychodów, w tym odpis amortyzacyjny", OG, DE, "definicja_swiadczenia_z_ust_1_pkt_1", "swiadczenie_z_art_16p_ust_1_pkt_1")
