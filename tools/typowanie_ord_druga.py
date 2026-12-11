"""Reczne typowanie norm: Ordynacja podatkowa, wygasniecie zobowiazan, ulgi, przedawnienie, nadplata (art. 66-72), tekst jednolity DU/2026/622.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/ord_probka.json (Refs #55). Typowana od zera z tekstu jednostek,
bez zagladania do pierwszego typowania (tools/typowanie_ord.py); wspolny jest tylko slownik podmiotow (ORG, OG).
Naglowki-wprowadzenia bez wlasnej tresci ("roku kalendarzowego:", "Pkt 3 wyliczenia") nie dostaja normy.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
"""

PLIK = "ord_przedawnienie_ulgi_druga.json"
KATALOG = "data/norms_druga"
HTML = "samples/ord_tj_art66-72.html"
PREFIKS = "ord"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
ORG, OG = "organ_podatkowy", "inny:ogol_adresatow"

N("art. 66 § 2", "Przeniesienie następuje na wniosek podatnika", OG, DE, "przeniesienie_wlasnosci_na_wniosek_podatnika", "wniosek_podatnika")
N("art. 66 § 2 pkt 1", "na podstawie umowy zawartej na piśmie, za zgodą właściwego naczelnika urzędu skarbowego", OG, DE, "przeniesienie_na_rzecz_skarbu_panstwa_na_podstawie_umowy_za_zgoda_naczelnika",
  "przeniesienie_na_rzecz_skarbu_panstwa umowa_na_pismie zgoda_naczelnika_urzedu_skarbowego", p="srednia", u="Opis formy czynnosci (umowa, zgoda), nie obowiazek ani uprawnienie strony.")
N("art. 66 § 3b", "Wyrażenie lub odmowa wyrażenia zgody, o której mowa w § 2 pkt 1, następuje w drodze postanowienia", OG, DE, "forma_zgody_lub_odmowy_zgody_postanowienie", "zgoda_lub_odmowa_zgody_naczelnika")
N("art. 66 § 4", "za termin wygaśnięcia zobowiązania podatkowego uważa się dzień przeniesienia własności rzeczy lub praw majątkowych", OG, DE, "termin_wygasniecia_dzien_przeniesienia_wlasnosci", "wygasniecie_zobowiazania_przez_przeniesienie_wlasnosci")
N("art. 66 § 5", "organ podatkowy pierwszej instancji wydaje decyzję stwierdzającą wygaśnięcie zobowiązania podatkowego", ORG, OB, "wydanie_decyzji_o_wygasnieciu_zobowiazania", "zawarcie_umowy_o_przeniesienie_wlasnosci")
N("art. 66 § 5", "Przepis art. 55 § 2 stosuje się odpowiednio", OG, DE, "odpowiednie_stosowanie_art_55_2", "decyzja_o_wygasnieciu_zobowiazania", p="srednia")
N("art. 67a § 1 pkt 3", "umorzyć w całości lub w części zaległości podatkowe, odsetki za zwłokę lub opłatę prolongacyjną", ORG, KO, "umorzenie_zaleglosci_odsetek_lub_oplaty_prolongacyjnej", "wniosek_podatnika wazny_interes_podatnika_lub_interes_publiczny")
N("art. 67a § 2", "Umorzenie zaległości podatkowej powoduje również umorzenie odsetek za zwłokę w całości lub w takiej części, w jakiej została umorzona zaległość podatkowa", OG, DE, "umorzenie_odsetek_proporcjonalnie_do_zaleglosci", "umorzenie_zaleglosci")
N("art. 67b § 1", "Organ podatkowy na wniosek podatnika prowadzącego działalność gospodarczą może udzielać ulg w spłacie zobowiązań podatkowych", ORG, KO, "udzielanie_ulg_podatnikowi_prowadzacemu_dzialalnosc", "wniosek_podatnika dzialalnosc_gospodarcza")
N("art. 67b § 1 pkt 3", "które stanowią pomoc publiczną", ORG, KO, "udzielanie_ulg_stanowiacych_pomoc_publiczna", "wniosek_podatnika dzialalnosc_gospodarcza ulga_jest_pomoca_publiczna")
N("art. 67b § 1 pkt 3 lit. b", "udzielaną w celu zapobieżenia lub likwidacji poważnych zakłóceń w gospodarce o charakterze ponadsektorowym", ORG, KO, "ulga_jako_pomoc_na_zapobieganie_zaklocenia_w_gospodarce", "wniosek_podatnika dzialalnosc_gospodarcza ulga_jest_pomoca_publiczna cel_zaklocenia_w_gospodarce")
N("art. 67b § 1 pkt 3 lit. c", "udzielaną w celu wsparcia krajowych przedsiębiorców działających w ramach przedsięwzięcia gospodarczego podejmowanego w interesie europejskim", ORG, KO, "ulga_jako_pomoc_na_przedsiewziecie_w_interesie_europejskim", "wniosek_podatnika dzialalnosc_gospodarcza ulga_jest_pomoca_publiczna cel_interes_europejski")
N("art. 67b § 1 pkt 3 lit. e", "będącą rekompensatą za realizację usług świadczonych w ogólnym interesie gospodarczym powierzonych na podstawie odrębnych przepisów", ORG, KO, "ulga_jako_rekompensata_za_uslugi_w_ogolnym_interesie", "wniosek_podatnika dzialalnosc_gospodarcza ulga_jest_pomoca_publiczna cel_rekompensata_uslug")
N("art. 67b § 1 pkt 3 lit. i", "na restrukturyzację", ORG, KO, "ulga_jako_pomoc_na_restrukturyzacje", "wniosek_podatnika dzialalnosc_gospodarcza ulga_jest_pomoca_publiczna cel_restrukturyzacja")
N("art. 67d § 1 pkt 1", "zachodzi uzasadnione przypuszczenie, że w postępowaniu egzekucyjnym nie uzyska się kwoty przewyższającej wydatki egzekucyjne", ORG, KO, "umorzenie_zaleglosci_z_urzedu", "egzekucja_nie_przewyzszy_wydatkow")
N("art. 67d § 2", "decyzję umarzającą zaległość podatkową pozostawia się w aktach sprawy", ORG, OB, "pozostawienie_decyzji_umarzajacej_w_aktach", "umorzenie_w_przypadku_z_art_67d_1_pkt_3_lub_4")
N("art. 67da § 3 pkt 3", "należności przypadających od spadkobierców podatnika lub płatnika oraz osób trzecich", OG, DE, "stosowanie_wygasniecia_decyzji_do_naleznosci_spadkobiercow_i_osob_trzecich", "odroczenie_lub_rozlozenie_naleznosci_spadkobiercow_lub_osob_trzecich")
N("art. 68 § 3a pkt 2", "terminu określonego w § 1 i 2, do którego ustawa dopuszcza powstanie zobowiązania podatkowego", OG, DE, "niepowstanie_dodatkowego_zobowiazania_po_terminie_z_art_68_1_i_2", "doreczenie_decyzji_po_terminie_z_art_68_1_i_2 ustalenie_zobowiazania_lub_umorzenie_postepowania")
N("art. 68 § 5", "Bieg terminu przedawnienia zawiesza się, jeżeli wydanie decyzji jest uzależnione od rozstrzygnięcia zagadnienia wstępnego przez inny organ lub sąd", OG, DE, "zawieszenie_biegu_przy_zagadnieniu_wstepnym", "decyzja_uzalezniona_od_zagadnienia_wstepnego")
N("art. 68 § 5", "niedłużej jednak niż przez 2 lata", OG, DE, "limit_zawieszenia_2_lata", "zawieszenie_biegu_przy_zagadnieniu_wstepnym")
N("art. 69 § 4", "decyzja, o której mowa w § 1, wydawana jest na podstawie stanu prawnego obowiązującego w dniu nabycia prawa do ulgi", ORG, OB, "wydanie_decyzji_wg_stanu_prawnego_z_dnia_nabycia_ulgi", "zobowiazanie_ustalane_na_rok_kalendarzowy_lub_inny_okres")
N("art. 70 § 1a pkt 1", "roku kalendarzowego, w którym upłynął termin płatności tego ryczałtu od dochodu z tytułu ukrytych zysków", OG, DE, "poczatek_biegu_przedawnienia_ryczaltu_od_ukrytych_zyskow", "ryczalt_od_dochodow_spolek_ukryte_zyski_lub_podobne")
N("art. 70 § 1a pkt 3 lit. b", "następującego po roku podatkowym, w którym podatnik zakończył opodatkowanie ryczałtem od dochodów spółek", OG, DE, "poczatek_biegu_przedawnienia_przy_jednorazowej_zaplacie_ryczaltu", "zakonczenie_opodatkowania_ryczaltem ryczalt_zaplacony_jednorazowo")
N("art. 70 § 2", "Bieg terminu przedawnienia nie rozpoczyna się, a rozpoczęty ulega zawieszeniu", OG, DE, "nierozpoczecie_lub_zawieszenie_biegu_przedawnienia", "zdarzenie_z_art_70_2_pkt_1_lub_2")
N("art. 70 § 2 pkt 1", "od dnia wydania decyzji, o których mowa w art. 67a § 1 pkt 1 lub 2, do dnia terminu płatności odroczonego podatku", OG, DE, "zawieszenie_od_decyzji_o_odroczeniu_do_terminu_platnosci", "decyzja_o_odroczeniu_lub_rozlozeniu_na_raty")
N("art. 70 § 3", "Bieg terminu przedawnienia przerywa ogłoszenie upadłości", OG, DE, "przerwanie_biegu_ogloszeniem_upadlosci", "ogloszenie_upadlosci")
N("art. 70 § 3", "Po przerwaniu biegu terminu przedawnienia biegnie on na nowo od dnia następującego po dniu uprawomocnienia się postanowienia o zakończeniu lub umorzeniu postępowania upadłościowego", OG, DE, "bieg_na_nowo_po_zakonczeniu_postepowania_upadlosciowego", "przerwanie_biegu_ogloszeniem_upadlosci prawomocne_zakonczenie_postepowania_upadlosciowego")
N("art. 70 § 3a", "bieg terminu przedawnienia rozpoczyna się od dnia następującego po dniu uprawomocnienia się postanowienia o zakończeniu lub umorzeniu postępowania upadłościowego", OG, DE, "rozpoczecie_biegu_po_zakonczeniu_postepowania_upadlosciowego", "upadlosc_ogloszona_przed_rozpoczeciem_biegu prawomocne_zakonczenie_postepowania_upadlosciowego")
N("art. 70 § 6 pkt 3", "wniesienia żądania ustalenia przez sąd powszechny istnienia lub nieistnienia stosunku prawnego lub prawa", OG, DE, "zawieszenie_biegu_zadaniem_ustalenia_przed_sadem_powszechnym", "wniesienie_zadania_ustalenia_przed_sadem_powszechnym")
N("art. 70 § 6 pkt 5", "doręczenia zawiadomienia o przystąpieniu do zabezpieczenia w przypadkach określonych w art. 32a § 3 i art. 35 § 2", OG, DE, "zawieszenie_biegu_doreczeniem_zawiadomienia_o_zabezpieczeniu", "doreczenie_zawiadomienia_o_przystapieniu_do_zabezpieczenia")
N("art. 70 § 7 pkt 1", "prawomocnego zakończenia postępowania w sprawie o przestępstwo skarbowe lub wykroczenie skarbowe", OG, DE, "wznowienie_biegu_po_zakonczeniu_postepowania_karnoskarbowego", "prawomocne_zakonczenie_postepowania_karnoskarbowego")
N("art. 70 § 7 pkt 2", "doręczenia organowi podatkowemu odpisu orzeczenia sądu administracyjnego, ze stwierdzeniem jego prawomocności", OG, DE, "wznowienie_biegu_po_orzeczeniu_sadu_administracyjnego", "doreczenie_odpisu_prawomocnego_orzeczenia_sadu_administracyjnego")
N("art. 70 § 7 pkt 4", "wygaśnięcia decyzji o zabezpieczeniu", OG, DE, "wznowienie_biegu_po_wygasnieciu_decyzji_o_zabezpieczeniu", "wygasniecie_decyzji_o_zabezpieczeniu")
N("art. 70a § 1a", "ulega zawieszeniu w przypadku wszczęcia procedury wzajemnego porozumiewania na podstawie ratyfikowanej umowy o unikaniu podwójnego opodatkowania", OG, DE, "zawieszenie_biegu_na_czas_procedury_wzajemnego_porozumiewania", "wszczecie_procedury_wzajemnego_porozumiewania umowa_nie_przewiduje_wprowadzenia_porozumienia_bez_wzgledu_na_przedawnienie")
N("art. 70a § 1a", "jednak trwa niedłużej niż przez okres 3 lat", OG, DE, "limit_zawieszenia_procedura_wzajemnego_porozumiewania_3_lata", "zawieszenie_biegu_na_czas_procedury_wzajemnego_porozumiewania")
N("art. 70a § 3", "okres łącznego zawieszenia terminu przedawnienia nie może przekroczyć 3 lat", OG, DE, "limit_lacznego_zawieszenia_3_lata", "wielokrotne_zawieszenie", p="srednia")
N("art. 70d pkt 2", "umowie o unikaniu podwójnego opodatkowania lub innej ratyfikowanej umowie międzynarodowej, której stroną jest Rzeczpospolita Polska, jeżeli umowa ta przewiduje możliwość wprowadzenia w życie rozstrzygnięcia bez względu na upływ terminu przedawnienia", OG, DE,
  "brak_wplywu_przedawnienia_przy_umowie_miedzynarodowej", "umowa_przewiduje_wprowadzenie_rozstrzygniecia_bez_wzgledu_na_przedawnienie", p="srednia")
N("art. 70e § 1", "ulega zawieszeniu w przypadku wszczęcia postępowania w sprawie wydania decyzji określającej warunki cofnięcia skutków unikania opodatkowania", OG, DE, "zawieszenie_biegu_na_czas_postepowania_o_cofniecie_skutkow_unikania", "wszczecie_postepowania_o_cofniecie_skutkow_unikania_opodatkowania")
N("art. 71 pkt 1", "należności płatników lub inkasentów", OG, DE, "stosowanie_odpowiednie_art_70_do_naleznosci_platnikow_i_inkasentow", "naleznosc_platnika_lub_inkasenta")
N("art. 72 § 1 pkt 1", "nadpłaconego lub nienależnie zapłaconego podatku", OG, DE, "nadplata_nadplacony_lub_nienaleznie_zaplacony_podatek", "nadplacony_lub_nienaleznie_zaplacony_podatek")
N("art. 72 § 1 pkt 2", "podatku pobraną przez płatnika nienależnie lub w wysokości większej od należnej", OG, DE, "nadplata_podatek_pobrany_nienaleznie_przez_platnika", "podatek_pobrany_przez_platnika_nienaleznie_lub_zawyzony")
N("art. 72 § 2 pkt 2 lit. b", "odsetki za zwłokę od nieuregulowanych w terminie zaliczek na podatek", OG, DE, "rownie_z_nadplata_nienaleznie_zaplacone_odsetki_od_zaliczek", "nienaleznie_zaplacone_odsetki_od_zaliczek")
N("art. 72 § 2 pkt 2 lit. c", "opłatę prolongacyjną", OG, DE, "rownie_z_nadplata_nienaleznie_zaplacona_oplata_prolongacyjna", "nienaleznie_zaplacona_oplata_prolongacyjna")
