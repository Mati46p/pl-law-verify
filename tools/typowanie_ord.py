"""Reczne typowanie norm: Ordynacja podatkowa, wygasniecie zobowiazan, ulgi, przedawnienie, nadplata (art. 66-72), tekst jednolity DU/2026/622.
PIERWSZE typowanie (Refs #55), format jak tools/typowanie_kp.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
Konwencja: organ "moze" = kompetencja, "jest obowiazany"/"zawiadamia"/"wydaje" = obowiazek; skutki prawne
(zobowiazanie nie powstaje, bieg terminu sie zawiesza, wygasa z mocy prawa) = definicja. Wyjatek (`wyj`) wskazuje norme zasadnicza.
"""

PLIK = "ord_przedawnienie_ulgi.json"
HTML = "samples/ord_tj_art66-72.html"
PREFIKS = "ord"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
ORG, POD, OG = "organ_podatkowy", "podatnik", "inny:ogol_adresatow"
STA, WOJ, MF, RM, SKAS = "inny:starosta", "inny:wojt_burmistrz_starosta_lub_marszalek", "inny:minister_finansow", "inny:rada_ministrow", "inny:szef_kas"
ZP = "zobowiazanie_podatkowe"

# --- art. 66: przeniesienie własności w zamian za zaległości ---
N("art. 66 § 1", "Szczególnym przypadkiem wygaśnięcia zobowiązania podatkowego jest przeniesienie własności rzeczy lub praw majątkowych", OG, DE, "wygasniecie_zobowiazania_przez_przeniesienie_wlasnosci", ZP)
N("art. 66 § 1 pkt 1", "Skarbu Państwa – w zamian za zaległości podatkowe z tytułu podatków stanowiących dochody budżetu państwa", OG, DE, "przeniesienie_wlasnosci_na_rzecz_skarbu_panstwa_w_zamian_za_zaleglosci",
  "zalegloscia_z_podatku_bedacego_dochodem_budzetu_panstwa")
N("art. 66 § 1 pkt 2", "gminy, powiatu lub województwa – w zamian za zaległości podatkowe z tytułu podatków stanowiących dochody ich budżetów", OG, DE, "przeniesienie_wlasnosci_na_rzecz_jst_w_zamian_za_zaleglosci",
  "zaleglosc_z_podatku_bedacego_dochodem_budzetu_jst")
N("art. 66 § 2 pkt 1", "na podstawie umowy zawartej na piśmie, za zgodą właściwego naczelnika urzędu skarbowego", STA, KO, "zawarcie_umowy_przeniesienia_wlasnosci_na_rzecz_skarbu_panstwa",
  "wniosek_podatnika przeniesienie_na_rzecz_skarbu_panstwa umowa_na_pismie zgoda_naczelnika_urzedu_skarbowego", u="Wstep par. 2: przeniesienie nastepuje na wniosek podatnika; strona umowy: starosta wykonujacy zadanie z zakresu administracji rzadowej.")
N("art. 66 § 2 pkt 1", "w przypadku gdy przedmiotem umowy jest przeniesienie akcji lub udziałów także za zgodą Prezesa Rady Ministrów", STA, DE, "wymog_zgody_prezesa_rady_ministrow_przy_przeniesieniu_akcji_lub_udzialow",
  "przeniesienie_na_rzecz_skarbu_panstwa przedmiotem_umowy_sa_akcje_lub_udzialy")
N("art. 66 § 2 pkt 2", "na podstawie umowy zawartej na piśmie między wójtem, burmistrzem (prezydentem miasta), starostą albo marszałkiem województwa a podatnikiem", WOJ, KO,
  "zawarcie_umowy_przeniesienia_wlasnosci_na_rzecz_jst", "wniosek_podatnika przeniesienie_na_rzecz_jst umowa_na_pismie")
N("art. 66 § 3a", "Starosta powiadamia właściwego naczelnika urzędu skarbowego o zawarciu umowy", STA, OB, "powiadomienie_naczelnika_o_zawarciu_umowy_przeniesienia", "zawarcie_umowy_z_art_66_2",
  u="Kopia umowy przesylana jednoczesnie.")
N("art. 66 § 3b", "Wyrażenie lub odmowa wyrażenia zgody, o której mowa w § 2 pkt 1, następuje w drodze postanowienia", ORG, OB, "wydanie_postanowienia_o_zgodzie_lub_odmowie_zgody_na_umowe", "wyrazenie_lub_odmowa_zgody_naczelnika",
  p="srednia", u="Strona bierna; adresat organ podatkowy (naczelnik urzedu skarbowego).")
N("art. 66 § 4", "za termin wygaśnięcia zobowiązania podatkowego uważa się dzień przeniesienia własności rzeczy lub praw majątkowych", OG, DE, "termin_wygasniecia_zobowiazania_to_dzien_przeniesienia_wlasnosci", "wygasniecie_zobowiazania_przez_przeniesienie_wlasnosci")
N("art. 66 § 5", "organ podatkowy pierwszej instancji wydaje decyzję stwierdzającą wygaśnięcie zobowiązania podatkowego", ORG, OB, "wydanie_decyzji_stwierdzajacej_wygasniecie_zobowiazania", "zawarcie_umowy_z_art_66_2")
N("art. 66 § 5", "Przepis art. 55 § 2 stosuje się odpowiednio", ORG, DE, "stosowanie_odpowiednie_art_55_2_do_decyzji_o_wygasnieciu", "wydanie_decyzji_stwierdzajacej_wygasniecie_zobowiazania", p="srednia")

# --- art. 67a-67e: ulgi w spłacie zobowiązań ---
N("art. 67a § 1", "w przypadkach uzasadnionych ważnym interesem podatnika lub interesem publicznym, może", ORG, KO, "udzielenie_ulgi_w_splacie_zobowiazan", "wniosek_podatnika wazny_interes_podatnika_lub_interes_publiczny",
  u="Wstep par. 1 z zastrzezeniem art. 67b; rodzaje ulg w pkt 1-3.")
N("art. 67a § 1 pkt 1", "odroczyć termin płatności podatku lub rozłożyć zapłatę podatku na raty", ORG, KO, "odroczenie_terminu_platnosci_lub_rozlozenie_podatku_na_raty", "wniosek_podatnika wazny_interes_podatnika_lub_interes_publiczny")
N("art. 67a § 1 pkt 2", "odroczyć lub rozłożyć na raty zapłatę zaległości podatkowej wraz z odsetkami za zwłokę lub odsetki od nieuregulowanych w terminie zaliczek na podatek", ORG, KO,
  "odroczenie_lub_rozlozenie_zaleglosci_wraz_z_odsetkami", "wniosek_podatnika wazny_interes_podatnika_lub_interes_publiczny")
N("art. 67a § 1 pkt 3", "umorzyć w całości lub w części zaległości podatkowe, odsetki za zwłokę lub opłatę prolongacyjną", ORG, KO, "umorzenie_zaleglosci_odsetek_lub_oplaty_prolongacyjnej",
  "wniosek_podatnika wazny_interes_podatnika_lub_interes_publiczny")
N("art. 67a § 2", "Umorzenie zaległości podatkowej powoduje również umorzenie odsetek za zwłokę w całości lub w takiej części, w jakiej została umorzona zaległość podatkowa", OG, DE,
  "umorzenie_odsetek_wraz_z_umorzeniem_zaleglosci", "umorzenie_zaleglosci_podatkowej")
N("art. 67b § 1", "może udzielać ulg w spłacie zobowiązań podatkowych, określonych w art. 67a", ORG, KO, "udzielenie_ulgi_podatnikowi_prowadzacemu_dzialalnosc_gospodarcza",
  "wniosek_podatnika podatnik_prowadzi_dzialalnosc_gospodarcza")
N("art. 67b § 1 pkt 1", "które nie stanowią pomocy publicznej", ORG, KO, "udzielenie_ulgi_niestanowiacej_pomocy_publicznej", "wniosek_podatnika podatnik_prowadzi_dzialalnosc_gospodarcza ulga_nie_stanowi_pomocy_publicznej")
N("art. 67b § 1 pkt 2", "które stanowią pomoc de minimis", ORG, KO, "udzielenie_ulgi_stanowiacej_pomoc_de_minimis", "wniosek_podatnika podatnik_prowadzi_dzialalnosc_gospodarcza ulga_stanowi_pomoc_de_minimis")
N("art. 67b § 1 pkt 3", "które stanowią pomoc publiczną", ORG, KO, "udzielenie_ulgi_stanowiacej_pomoc_publiczna", "wniosek_podatnika podatnik_prowadzi_dzialalnosc_gospodarcza ulga_stanowi_pomoc_publiczna_na_cel_z_art_67b_1_pkt_3",
  u="Lit. a-m (cele pomocy) zebrane w jednym warunku.")
N("art. 67b § 2", "mogą być udzielane jako pomoc indywidualna albo w ramach programów pomocowych określonych w odrębnych przepisach", ORG, KO, "udzielenie_ulgi_jako_pomocy_indywidualnej_lub_w_programie_pomocowym_na_szkody_z_klesk",
  "ulga_stanowi_pomoc_publiczna_na_naprawienie_szkod_z_kleski_zywiolowej", p="srednia")
N("art. 67b § 3", "mogą być udzielane jako pomoc indywidualna zgodna z programami rządowymi lub samorządowymi albo udzielane w ramach programów pomocowych określonych w odrębnych przepisach", ORG, KO,
  "udzielenie_ulgi_jako_pomocy_zgodnej_z_programami_lub_w_programie_pomocowym", "ulga_stanowi_pomoc_publiczna_na_cel_z_art_67b_1_pkt_3_lit_b_do_l", p="srednia")
N("art. 67b § 6", "Rada Ministrów może określić, w drodze rozporządzeń, inne niż określone w § 1 pkt 3 lit. a–l, przeznaczenia pomocy udzielanej w formie ulg w spłacie zobowiązań podatkowych", RM, KO,
  "okreslenie_innych_przeznaczen_pomocy_w_formie_ulg_rozporzadzeniem", "")
N("art. 67c § 1", "Przepisy art. 67a § 1 pkt 1 i 2 oraz art. 67b stosuje się odpowiednio do należności przypadających od płatników lub inkasentów", OG, DE, "stosowanie_odpowiednie_ulg_do_naleznosci_platnikow_i_inkasentow", "naleznosc_platnika_lub_inkasenta")
N("art. 67c § 2", "Przepisy art. 67a oraz art. 67b stosuje się odpowiednio do należności przypadających od spadkobierców podatnika lub płatnika oraz osób trzecich", OG, DE,
  "stosowanie_odpowiednie_ulg_do_naleznosci_spadkobiercow_i_osob_trzecich", "naleznosc_spadkobiercy_lub_osoby_trzeciej")
N("art. 67d § 1", "Organ podatkowy może z urzędu udzielać ulg w spłacie zobowiązań podatkowych, o których mowa w art. 67a § 1 pkt 3", ORG, KO, "udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci",
  "przeslanka_art_67d_1_pkt_1_do_4", u="Pkt 1-4 to alternatywne przeslanki, typowane osobno nizej.")
N("art. 67d § 1 pkt 1", "zachodzi uzasadnione przypuszczenie, że w postępowaniu egzekucyjnym nie uzyska się kwoty przewyższającej wydatki egzekucyjne", ORG, KO, "udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci",
  "uzasadnione_przypuszczenie_ze_egzekucja_nie_przewyzszy_wydatkow")
N("art. 67d § 1 pkt 2", "kwota zaległości podatkowej nie przekracza pięciokrotnej wartości kosztów upomnienia w postępowaniu egzekucyjnym", ORG, KO, "udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci",
  "zaleglosc_nie_przekracza_pieciokrotnosci_kosztow_upomnienia")
N("art. 67d § 1 pkt 3", "kwota zaległości podatkowej nie została zaspokojona w zakończonym lub umorzonym postępowaniu likwidacyjnym lub upadłościowym albo sąd oddalił wniosek o ogłoszenie upadłości", ORG, KO,
  "udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci", "zaleglosc_niezaspokojona_w_postepowaniu_likwidacyjnym_lub_upadlosciowym_lub_oddalenie_wniosku_o_upadlosc")
N("art. 67d § 1 pkt 4", "podatnik zmarł, nie pozostawiając żadnego majątku", ORG, KO, "udzielenie_ulgi_z_urzedu_w_formie_umorzenia_zaleglosci", "podatnik_zmarl_bez_majatku_lub_z_majatkiem_nieegzekwowalnym_i_brak_spadkobiercow_oraz_osob_trzecich",
  p="srednia", u="Pkt 4 zawiera alternatywy majatkowe i warunki dodatkowe; scalone w jeden warunek.")
N("art. 67d § 2", "decyzję umarzającą zaległość podatkową pozostawia się w aktach sprawy", ORG, OB, "pozostawienie_decyzji_umarzajacej_w_aktach_sprawy", "umorzenie_zaleglosci_w_przypadku_z_art_67d_1_pkt_3_lub_4")
N("art. 67d § 3", "Przepisy § 1 pkt 3 i 4 i § 2 stosuje się odpowiednio do umarzania zaległości płatnika lub inkasenta", OG, DE, "stosowanie_odpowiednie_art_67d_do_zaleglosci_platnika_i_inkasenta", "zaleglosc_platnika_lub_inkasenta")
N("art. 67d § 4", "organ podatkowy może umorzyć zaległość podatkową, jeżeli umorzenie nie będzie stanowiło pomocy publicznej lub będzie stanowiło pomoc de minimis", ORG, KO,
  "umorzenie_zaleglosci_w_przypadku_z_art_67d_1_pkt_3_przy_braku_pomocy_publicznej", "zaleglosc_niezaspokojona_w_postepowaniu_likwidacyjnym_lub_upadlosciowym_lub_oddalenie_wniosku_o_upadlosc umorzenie_nie_jest_pomoca_publiczna_lub_jest_de_minimis")
N("art. 67da § 1 pkt 1", "odroczeniu terminu płatności podatku lub zaległości podatkowej wraz z odsetkami za zwłokę – w całości", OG, DE, "wygasniecie_decyzji_o_odroczeniu_z_mocy_prawa", "niedotrzymanie_terminu_platnosci_odroczonego_podatku_lub_zaleglosci")
N("art. 67da § 1 pkt 2", "rozłożeniu na raty zapłaty podatku lub zaległości podatkowej – w części dotyczącej raty niezapłaconej w terminie płatności", OG, DE, "wygasniecie_decyzji_o_rozlozeniu_na_raty_w_czesci_niezaplaconej_raty",
  "niedotrzymanie_terminu_platnosci_jednej_z_rat")
N("art. 67da § 2", "następuje z mocy prawa wygaśnięcie decyzji o rozłożeniu na raty zapłaty podatku lub zaległości podatkowej w zakresie wszystkich niezapłaconych rat", OG, DE,
  "wygasniecie_decyzji_o_rozlozeniu_na_raty_w_zakresie_wszystkich_niezaplaconych_rat", "niedotrzymanie_terminu_platnosci_trzech_rat")
N("art. 67da § 3", "Przepisy § 1 i 2 stosuje się odpowiednio do odroczonych lub rozłożonych na raty", OG, DE, "stosowanie_odpowiednie_art_67da_do_naleznosci_platnikow_odsetek_i_spadkobiercow", "odroczenie_lub_rozlozenie_na_raty_naleznosci_z_art_67da_3")
N("art. 67e", "Minister właściwy do spraw finansów publicznych określi, w drodze rozporządzenia, właściwość rzeczową poszczególnych organów podatkowych w sprawach stosowania ulg w spłacie zobowiązań podatkowych", MF, OB,
  "okreslenie_rozporzadzeniem_wlasciwosci_rzeczowej_organow_w_sprawach_ulg", "", p="srednia", u="'Okresli' = obowiazek wydania rozporzadzenia (delegacja obligatoryjna).")

# --- art. 68-69: terminy do wydania decyzji ---
N("art. 68 § 1", "Zobowiązanie podatkowe, o którym mowa w art. 21 § 1 pkt 2, nie powstaje, jeżeli decyzja ustalająca to zobowiązanie została doręczona po upływie 3 lat, licząc od końca roku kalendarzowego, w którym powstał obowiązek podatkowy", OG, DE,
  "niepowstanie_zobowiazania_po_3_latach_od_konca_roku_obowiazku", "decyzja_ustalajaca_doreczona_po_3_latach_od_konca_roku_powstania_obowiazku")
N("art. 68 § 2", "zobowiązanie podatkowe, o którym mowa w § 1, nie powstaje, pod warunkiem że decyzja ustalająca wysokość tego zobowiązania została doręczona po upływie 5 lat, licząc od końca roku kalendarzowego, w którym powstał obowiązek podatkowy", OG, DE,
  "niepowstanie_zobowiazania_po_5_latach_od_konca_roku_obowiazku", "decyzja_doreczona_po_5_latach_od_konca_roku_powstania_obowiazku podatnik_nie_zlozyl_deklaracji_lub_nie_ujawnil_danych", p="srednia",
  szcz=["art. 68 § 1"], u="Pkt 1-2: alternatywne przyczyny (nie zlozyl deklaracji w terminie albo nie ujawnil wszystkich danych) scalone w jeden warunek. Lex specialis wobec par. 1 (5 lat zamiast 3).")
N("art. 68 § 3", "Dodatkowe zobowiązanie podatkowe w podatku od towarów i usług nie powstaje, jeżeli decyzja ustalająca to zobowiązanie została doręczona po upływie 5 lat, licząc od końca roku kalendarzowego, w którym powstał obowiązek podatkowy", OG, DE,
  "niepowstanie_dodatkowego_zobowiazania_vat_po_5_latach", "dodatkowe_zobowiazanie_vat decyzja_doreczona_po_5_latach_od_konca_roku_powstania_obowiazku")
N("art. 68 § 3a pkt 1", "terminu przedawnienia zobowiązania podatkowego – w przypadku określenia wysokości zobowiązania podatkowego, straty podatkowej, wysokości nadpłaty lub zwrotu podatku", OG, DE,
  "niepowstanie_dodatkowego_zobowiazania_po_terminie_przedawnienia_zobowiazania", "dodatkowe_zobowiazanie_z_rozdzialu_6a decyzja_z_art_58a_1_doreczona_po_terminie_przedawnienia_zobowiazania", p="srednia")
N("art. 68 § 3a pkt 2", "terminu określonego w § 1 i 2, do którego ustawa dopuszcza powstanie zobowiązania podatkowego – w przypadku ustalenia zobowiązania podatkowego albo w przypadku umorzenia postępowania w tej sprawie", OG, DE,
  "niepowstanie_dodatkowego_zobowiazania_po_terminie_z_art_68_1_i_2", "dodatkowe_zobowiazanie_z_rozdzialu_6a decyzja_z_art_58a_1_doreczona_po_terminie_z_art_68_1_i_2", p="srednia")
N("art. 68 § 3a pkt 3", "terminów wskazanych w art. 118 § 1 – w przypadku orzeczenia o odpowiedzialności osoby trzeciej albo w przypadku umorzenia postępowania w tej sprawie", OG, DE,
  "niepowstanie_dodatkowego_zobowiazania_po_terminach_z_art_118_1", "dodatkowe_zobowiazanie_z_rozdzialu_6a decyzja_z_art_58a_1_doreczona_po_terminie_z_art_118_1", p="srednia")
N("art. 68 § 3a pkt 4", "3 lat, licząc od końca roku kalendarzowego, w którym upłynął termin przedawnienia zobowiązania podatkowego – w przypadku rozpatrzenia wniosku o stwierdzenie nadpłaty lub zwrot podatku", OG, DE,
  "niepowstanie_dodatkowego_zobowiazania_po_3_latach_od_przedawnienia", "dodatkowe_zobowiazanie_z_rozdzialu_6a decyzja_z_art_58a_1_doreczona_po_3_latach_od_konca_roku_przedawnienia", p="srednia")
N("art. 68 § 4a", "Zobowiązanie podatkowe z tytułu opodatkowania przychodów nieznajdujących pokrycia w ujawnionych źródłach lub pochodzących ze źródeł nieujawnionych nie powstaje, jeżeli decyzja ustalająca to zobowiązanie została doręczona po upływie 5 lat", OG, DE,
  "niepowstanie_zobowiazania_od_przychodow_nieujawnionych_po_5_latach", "przychody_bez_pokrycia_lub_ze_zrodel_nieujawnionych decyzja_doreczona_po_5_latach_od_konca_roku_powstania_obowiazku")
N("art. 68 § 5", "Bieg terminu przedawnienia zawiesza się, jeżeli wydanie decyzji jest uzależnione od rozstrzygnięcia zagadnienia wstępnego przez inny organ lub sąd", OG, DE,
  "zawieszenie_biegu_terminu_z_art_68_przy_zagadnieniu_wstepnym", "wydanie_decyzji_uzalezniono_od_zagadnienia_wstepnego_innego_organu_lub_sadu")
N("art. 68 § 5", "niedłużej jednak niż przez 2 lata", OG, DE, "ograniczenie_zawieszenia_z_art_68_5_do_2_lat", "zawieszenie_biegu_terminu_z_art_68_przy_zagadnieniu_wstepnym", p="srednia")
N("art. 69 § 1", "prawo do wydania decyzji ustalającej zobowiązanie podatkowe powstaje w dniu, w którym nastąpiło zdarzenie powodujące utratę prawa do ulgi", OG, DE,
  "powstanie_prawa_do_wydania_decyzji_w_dniu_utraty_prawa_do_ulgi", "niedopelnienie_przez_podatnika_warunkow_uprawniajacych_do_ulgi")
N("art. 69 § 2", "Termin do wydania decyzji, o której mowa w § 1, wynosi 3 lata od końca roku podatkowego, w którym nastąpiło zdarzenie powodujące utratę prawa do ulgi podatkowej", OG, DE,
  "termin_3_lat_na_wydanie_decyzji_po_utracie_prawa_do_ulgi", "niedopelnienie_przez_podatnika_warunkow_uprawniajacych_do_ulgi brak_niezgloszenia_utraty_ulgi_na_2_miesiace_przed_uplywem_terminu")
N("art. 69 § 2", "termin do wydania decyzji, o której mowa w § 1, wynosi 5 lat", OG, DE, "termin_5_lat_na_wydanie_decyzji_po_utracie_prawa_do_ulgi",
  "niedopelnienie_przez_podatnika_warunkow_uprawniajacych_do_ulgi niezgloszenie_utraty_ulgi_na_2_miesiace_przed_uplywem_terminu", szcz=["art. 69 § 2"],
  u="Drugi czlon zdania: szczegolny przypadek wzgledem 3 lat (niezgloszenie utraty ulgi co najmniej 2 miesiace przed uplywem).")
N("art. 69 § 3", "Ustalenie wysokości zobowiązania podatkowego następuje na podstawie stanu prawnego obowiązującego w dniu powstania obowiązku podatkowego", ORG, OB,
  "ustalenie_zobowiazania_wedlug_stanu_prawnego_z_dnia_powstania_obowiazku", "ustalenie_wysokosci_zobowiazania_po_utracie_prawa_do_ulgi", p="srednia")
N("art. 69 § 4", "decyzja, o której mowa w § 1, wydawana jest na podstawie stanu prawnego obowiązującego w dniu nabycia prawa do ulgi", ORG, OB,
  "wydanie_decyzji_wedlug_stanu_prawnego_z_dnia_nabycia_prawa_do_ulgi", "zobowiazanie_ustalane_na_rok_kalendarzowy_lub_inny_okres", szcz=["art. 69 § 3"], p="srednia",
  u="Szczegolna wzgledem par. 3 (inny okres rozliczenia); rozne czynnosci, wiec Z3 pary nie tworzy; relacja informacyjna.")

# --- art. 70: przedawnienie zobowiązania ---
N("art. 70 § 1", "Zobowiązanie podatkowe przedawnia się z upływem 5 lat, licząc od końca roku kalendarzowego, w którym upłynął termin płatności podatku", OG, DE, "przedawnienie_zobowiazania_po_5_latach", ZP)
N("art. 70 § 1a", "przedawnia się z upływem 5 lat, licząc od końca", OG, DE, "przedawnienie_zobowiazania_pod_cit_w_ryczalcie_od_dochodow_spolek", "zobowiazanie_cit_z_okresu_ryczaltu_od_dochodow_spolek",
  szcz=["art. 70 § 1"], u="Pkt 1-3 okreslaja poczatek biegu (koniec roku); nie rozbijam na osobne normy.")
N("art. 70 § 1b", "przedawnia się z upływem 5 lat, licząc od końca roku kalendarzowego, w którym upłynął termin płatności podatku wynikającego z tego opodatkowania wyrównawczego", OG, DE,
  "przedawnienie_zobowiazania_z_opodatkowania_wyrownawczego", "podatnik_cit_podlegajacy_opodatkowaniu_wyrownawczemu", szcz=["art. 70 § 1"])
N("art. 70 § 2 pkt 1", "od dnia wydania decyzji, o których mowa w art. 67a § 1 pkt 1 lub 2, do dnia terminu płatności odroczonego podatku lub zaległości podatkowej, ostatniej raty podatku lub ostatniej raty zaległości podatkowej", OG, DE,
  "zawieszenie_biegu_przedawnienia_na_czas_odroczenia_lub_rat", "wydanie_decyzji_o_odroczeniu_lub_rozlozeniu_na_raty", u="Wstep par. 2: bieg nie rozpoczyna sie, a rozpoczety ulega zawieszeniu.")
N("art. 70 § 2 pkt 2", "od dnia wejścia w życie rozporządzenia w sprawie przedłużenia terminu płatności podatku, wydanego przez ministra właściwego do spraw finansów publicznych, do dnia upływu przedłużonego terminu", OG, DE,
  "zawieszenie_biegu_przedawnienia_na_czas_przedluzonego_terminu_platnosci", "rozporzadzenie_o_przedluzeniu_terminu_platnosci_podatku")
N("art. 70 § 3", "Bieg terminu przedawnienia przerywa ogłoszenie upadłości", OG, DE, "przerwanie_biegu_przedawnienia_ogloszeniem_upadlosci", "ogloszenie_upadlosci")
N("art. 70 § 3", "biegnie on na nowo od dnia następującego po dniu uprawomocnienia się postanowienia o zakończeniu lub umorzeniu postępowania upadłościowego", OG, DE,
  "bieg_przedawnienia_na_nowo_po_zakonczeniu_postepowania_upadlosciowego", "przerwanie_biegu_przedawnienia_ogloszeniem_upadlosci prawomocne_zakonczenie_lub_umorzenie_postepowania_upadlosciowego")
N("art. 70 § 3a", "bieg terminu przedawnienia rozpoczyna się od dnia następującego po dniu uprawomocnienia się postanowienia o zakończeniu lub umorzeniu postępowania upadłościowego", OG, DE,
  "rozpoczecie_biegu_przedawnienia_po_zakonczeniu_postepowania_upadlosciowego", "ogloszenie_upadlosci_przed_rozpoczeciem_biegu prawomocne_zakonczenie_lub_umorzenie_postepowania_upadlosciowego")
N("art. 70 § 4", "Bieg terminu przedawnienia zostaje przerwany wskutek zastosowania środka egzekucyjnego, o którym podatnik został zawiadomiony", OG, DE, "przerwanie_biegu_przedawnienia_srodkiem_egzekucyjnym",
  "zastosowanie_srodka_egzekucyjnego podatnik_zawiadomiony_o_srodku")
N("art. 70 § 4", "biegnie on na nowo od dnia następującego po dniu, w którym zastosowano środek egzekucyjny", OG, DE, "bieg_przedawnienia_na_nowo_po_zastosowaniu_srodka_egzekucyjnego",
  "przerwanie_biegu_przedawnienia_srodkiem_egzekucyjnym")
N("art. 70 § 6 pkt 1", "wszczęcia postępowania w sprawie o przestępstwo skarbowe lub wykroczenie skarbowe, o którym podatnik został zawiadomiony", OG, DE, "zawieszenie_biegu_przedawnienia_wszczeciem_postepowania_karnoskarbowego",
  "wszczecie_postepowania_o_przestepstwo_lub_wykroczenie_skarbowe podatnik_zawiadomiony podejrzenie_zwiazane_z_niewykonaniem_zobowiazania", u="Wstep par. 6: bieg nie rozpoczyna sie, a rozpoczety ulega zawieszeniu.")
N("art. 70 § 6 pkt 2", "wniesienia skargi do sądu administracyjnego na decyzję dotyczącą tego zobowiązania", OG, DE, "zawieszenie_biegu_przedawnienia_wniesieniem_skargi_do_sadu_administracyjnego", "wniesienie_skargi_do_sadu_administracyjnego_na_decyzje_o_zobowiazaniu")
N("art. 70 § 6 pkt 3", "wniesienia żądania ustalenia przez sąd powszechny istnienia lub nieistnienia stosunku prawnego lub prawa", OG, DE, "zawieszenie_biegu_przedawnienia_zadaniem_ustalenia_przed_sadem_powszechnym", "wniesienie_zadania_ustalenia_istnienia_stosunku_prawnego_lub_prawa")
N("art. 70 § 6 pkt 3a", "przekazania do sądu powszechnego odwołania od decyzji w sprawie stwierdzenia istnienia stosunku pracy", OG, DE, "zawieszenie_biegu_przedawnienia_przekazaniem_odwolania_do_sadu_pracy", "przekazanie_do_sadu_odwolania_od_decyzji_pip_o_stosunku_pracy")
N("art. 70 § 6 pkt 3b", "skierowania do właściwego sądu pracy powództwa o ustalenie istnienia lub treści stosunku pracy", OG, DE, "zawieszenie_biegu_przedawnienia_skierowaniem_powodztwa_do_sadu_pracy", "skierowanie_powodztwa_o_ustalenie_stosunku_pracy_do_sadu_pracy")
N("art. 70 § 6 pkt 4", "doręczenia postanowienia o przyjęciu zabezpieczenia, o którym mowa w art. 33d § 2, lub doręczenia zarządzenia zabezpieczenia", OG, DE, "zawieszenie_biegu_przedawnienia_doreczeniem_zabezpieczenia", "doreczenie_postanowienia_o_przyjeciu_lub_zarzadzenia_zabezpieczenia")
N("art. 70 § 6 pkt 5", "doręczenia zawiadomienia o przystąpieniu do zabezpieczenia w przypadkach określonych w art. 32a § 3 i art. 35 § 2", OG, DE, "zawieszenie_biegu_przedawnienia_zawiadomieniem_o_przystapieniu_do_zabezpieczenia", "doreczenie_zawiadomienia_o_przystapieniu_do_zabezpieczenia")
N("art. 70 § 6 pkt 6", "wystąpienia przez Szefa Krajowej Administracji Skarbowej, na wniosek strony, o którym mowa w art. 119h § 2, o opinię Rady do Spraw Przeciwdziałania Unikaniu Opodatkowania", OG, DE,
  "zawieszenie_biegu_przedawnienia_wystapieniem_o_opinie_rady", "wystapienie_szefa_kas_o_opinie_rady_na_wniosek_strony")
N("art. 70 § 7 pkt 1", "prawomocnego zakończenia postępowania w sprawie o przestępstwo skarbowe lub wykroczenie skarbowe", OG, DE, "wznowienie_biegu_przedawnienia_po_zakonczeniu_postepowania_karnoskarbowego",
  "prawomocne_zakonczenie_postepowania_karnoskarbowego", u="Wstep par. 7: bieg rozpoczyna sie, a po zawieszeniu biegnie dalej, od dnia nastepujacego po dniu.")
N("art. 70 § 7 pkt 2", "doręczenia organowi podatkowemu odpisu orzeczenia sądu administracyjnego, ze stwierdzeniem jego prawomocności", OG, DE, "wznowienie_biegu_przedawnienia_po_orzeczeniu_sadu_administracyjnego", "doreczenie_organowi_odpisu_prawomocnego_orzeczenia_sadu_administracyjnego")
N("art. 70 § 7 pkt 3", "uprawomocnienia się orzeczenia sądu powszechnego w sprawie ustalenia istnienia lub nieistnienia stosunku prawnego lub prawa", OG, DE, "wznowienie_biegu_przedawnienia_po_orzeczeniu_sadu_powszechnego", "uprawomocnienie_orzeczenia_sadu_powszechnego_o_ustaleniu")
N("art. 70 § 7 pkt 4", "wygaśnięcia decyzji o zabezpieczeniu", OG, DE, "wznowienie_biegu_przedawnienia_po_wygasnieciu_decyzji_o_zabezpieczeniu", "wygasniecie_decyzji_o_zabezpieczeniu")
N("art. 70 § 7 pkt 5", "zakończenia postępowania zabezpieczającego w trybie przepisów o postępowaniu egzekucyjnym w administracji", OG, DE, "wznowienie_biegu_przedawnienia_po_zakonczeniu_postepowania_zabezpieczajacego", "zakonczenie_postepowania_zabezpieczajacego")
N("art. 70 § 7 pkt 6", "doręczenia stronie opinii Rady wydanej po wystąpieniu przez Szefa Krajowej Administracji Skarbowej", OG, DE, "wznowienie_biegu_przedawnienia_po_doreczeniu_opinii_rady", "doreczenie_stronie_opinii_rady_lub_uplyw_terminu_na_jej_wydanie")
N("art. 70 § 8", "Nie ulegają przedawnieniu zobowiązania podatkowe zabezpieczone hipoteką lub zastawem skarbowym", OG, DE, "nieprzedawnianie_sie_zobowiazan_zabezpieczonych_hipoteka_lub_zastawem", "zobowiazanie_zabezpieczone_hipoteka_lub_zastawem_skarbowym")
N("art. 70 § 8", "po upływie terminu przedawnienia zobowiązania te mogą być egzekwowane tylko z przedmiotu hipoteki lub zastawu", ORG, UP, "egzekwowanie_zobowiazania_zabezpieczonego_po_terminie_przedawnienia",
  "zobowiazanie_zabezpieczone_hipoteka_lub_zastawem_skarbowym uplyw_terminu_przedawnienia egzekucja_z_przedmiotu_zabezpieczenia")
N("art. 70 § 8", "tylko z przedmiotu hipoteki lub zastawu", ORG, ZA, "egzekwowanie_zobowiazania_zabezpieczonego_po_terminie_przedawnienia",
  "zobowiazanie_zabezpieczone_hipoteka_lub_zastawem_skarbowym uplyw_terminu_przedawnienia brak_egzekucja_z_przedmiotu_zabezpieczenia", p="srednia", u="'Tylko z' ujete jako zakaz egzekucji z innego majatku (negacja warunku uprawnienia).")

# --- art. 70a-70e: zawieszenie w szczególnych sytuacjach ---
N("art. 70a § 1", "ulega zawieszeniu, jeżeli możliwość ustalenia lub określenia zobowiązania podatkowego wynika z umów o unikaniu podwójnego opodatkowania lub innych ratyfikowanych umów międzynarodowych", OG, DE,
  "zawieszenie_biegu_przedawnienia_do_czasu_uzyskania_informacji_od_organow_innego_panstwa", "ustalenie_zobowiazania_wynika_z_umowy_miedzynarodowej uzaleznienie_ustalenia_od_informacji_organow_innego_panstwa")
N("art. 70a § 1a", "ulega zawieszeniu w przypadku wszczęcia procedury wzajemnego porozumiewania na podstawie ratyfikowanej umowy o unikaniu podwójnego opodatkowania", OG, DE,
  "zawieszenie_biegu_przedawnienia_na_czas_procedury_wzajemnego_porozumiewania", "wszczecie_procedury_wzajemnego_porozumiewania umowa_nie_przewiduje_wprowadzenia_porozumienia_bez_wzgledu_na_przedawnienie")
N("art. 70a § 2", "Zawieszenie terminu przedawnienia, o którym mowa w § 1, następuje od dnia wystąpienia przez organ podatkowy z wnioskiem do organu innego państwa do dnia uzyskania przez organ podatkowy żądanej informacji", OG, DE,
  "okres_zawieszenia_od_wniosku_do_uzyskania_informacji", "zawieszenie_biegu_przedawnienia_do_czasu_uzyskania_informacji_od_organow_innego_panstwa", u="Limit 3 lat w tym samym zdaniu: niedluzej niz przez 3 lata.")
N("art. 70a § 3", "okres łącznego zawieszenia terminu przedawnienia nie może przekroczyć 3 lat", OG, DE, "limit_laczny_zawieszenia_3_lata", "wielokrotne_zawieszenie_z_art_70a_1_i_1a", p="srednia")
N("art. 70c", "zawiadamia podatnika o nierozpoczęciu lub zawieszeniu biegu terminu przedawnienia zobowiązania podatkowego w przypadku, o którym mowa w art. 70 § 6 pkt 1, najpóźniej z upływem terminu przedawnienia", ORG, OB,
  "zawiadomienie_podatnika_o_nierozpoczeciu_lub_zawieszeniu_biegu_przedawnienia", "zobowiazanie_z_podejrzeniem_przestepstwa_lub_wykroczenia_skarbowego zawieszenie_z_art_70_6_pkt_1")
N("art. 70c", "oraz o rozpoczęciu lub dalszym biegu terminu przedawnienia po upływie okresu zawieszenia", ORG, OB, "zawiadomienie_podatnika_o_rozpoczeciu_lub_dalszym_biegu_przedawnienia", "zobowiazanie_z_podejrzeniem_przestepstwa_lub_wykroczenia_skarbowego upyw_okresu_zawieszenia",
  p="srednia")
N("art. 70ca", "zawiadamia podatnika o nierozpoczęciu lub zawieszeniu biegu terminu przedawnienia zobowiązania podatkowego w przypadkach, o których mowa w art. 70 § 6 pkt 3a i 3b", ORG, OB,
  "zawiadomienie_podatnika_pit_o_nierozpoczeciu_lub_zawieszeniu_biegu_przedawnienia", "sprawa_opodatkowania_pit zawieszenie_z_art_70_6_pkt_3a_lub_3b")
N("art. 70d", "Upływ terminu przedawnienia pozostaje bez wpływu na wprowadzenie w życie rozstrzygnięcia zapadłego w ramach procedury rozstrzygania sporów dotyczących podwójnego opodatkowania", OG, DE,
  "brak_wplywu_przedawnienia_na_wprowadzenie_rozstrzygniecia_sporu_o_podwojne_opodatkowanie", "uplyw_terminu_przedawnienia rozstrzygniecie_w_procedurze_sporow_o_podwojne_opodatkowanie", p="srednia")
N("art. 70e § 1", "ulega zawieszeniu w przypadku wszczęcia postępowania w sprawie wydania decyzji określającej warunki cofnięcia skutków unikania opodatkowania", OG, DE,
  "zawieszenie_biegu_przedawnienia_na_czas_postepowania_o_cofniecie_skutkow_unikania_opodatkowania", "wszczecie_postepowania_o_decyzje_okreslajaca_warunki_cofniecia_skutkow_unikania_opodatkowania")
N("art. 70e § 2", "następuje z dniem złożenia wniosku o wydanie decyzji określającej warunki cofnięcia skutków unikania opodatkowania", OG, DE,
  "poczatek_zawieszenia_z_art_70e_w_dniu_zlozenia_wniosku", "zawieszenie_biegu_przedawnienia_na_czas_postepowania_o_cofniecie_skutkow_unikania_opodatkowania zlozenie_wniosku")

# --- art. 71-72: odpowiednie stosowanie i nadpłata ---
N("art. 71", "stosuje się odpowiednio do:", OG, DE, "stosowanie_odpowiednie_art_70_do_naleznosci_platnikow_i_zaleglosci", "naleznosc_platnika_lub_inkasenta_lub_zaleglosc_z_art_52_i_52a", p="srednia", u="Wstep zawiera dublet (stara i nowa wersja wyliczenia); pkt 1-2 nizej.")
N("art. 71 pkt 2", "z tym że bieg terminu przedawnienia liczy się od końca roku kalendarzowego, w którym organ podatkowy dokonał zwrotu lub zaliczenia nienależnej kwoty lub płatnik pobrał nienależne wynagrodzenie", OG, DE,
  "poczatek_biegu_przedawnienia_zaleglosci_z_art_52_i_52a", "zaleglosc_z_art_52_lub_52a", p="srednia")
N("art. 72 § 1 pkt 1", "nadpłaconego lub nienależnie zapłaconego podatku", OG, DE, "nadplata_to_kwota_nadplaconego_lub_nienaleznie_zaplaconego_podatku", "nadplacony_lub_nienaleznie_zaplacony_podatek", u="Wstep par. 1: za nadplate uwaza sie kwote.")
N("art. 72 § 1 pkt 2", "podatku pobraną przez płatnika nienależnie lub w wysokości większej od należnej", OG, DE, "nadplata_to_podatek_pobrany_przez_platnika_nienaleznie_lub_w_zawyzonej_wysokosci", "podatek_pobrany_nienaleznie_lub_w_zawyzonej_wysokosci_przez_platnika")
N("art. 72 § 1 pkt 3", "zobowiązania zapłaconego przez płatnika lub inkasenta, jeżeli w decyzji, o której mowa w art. 30 § 4, określono je nienależnie lub w wysokości większej od należnej", OG, DE,
  "nadplata_to_zobowiazanie_zaplacone_przez_platnika_lub_inkasenta_wg_decyzji_z_art_30_4", "zobowiazanie_zaplacone_przez_platnika_lub_inkasenta decyzja_z_art_30_4_okreslila_nienaleznie_lub_w_zawyzonej_wysokosci")
N("art. 72 § 1 pkt 4", "zobowiązania zapłaconego przez osobę trzecią lub spadkobiercę, jeżeli w decyzji o ich odpowiedzialności podatkowej", OG, DE,
  "nadplata_to_zobowiazanie_zaplacone_przez_osobe_trzecia_lub_spadkobierce", "zobowiazanie_zaplacone_przez_osobe_trzecia_lub_spadkobierce decyzja_o_odpowiedzialnosci_okreslila_nienaleznie_lub_w_zawyzonej_wysokosci")
N("art. 72 § 1a", "Na równi z nadpłatą traktuje się kwotę stanowiącą różnicę określoną zgodnie z art. 27f ust. 8–10 ustawy z dnia 26 lipca 1991 r. o podatku dochodowym od osób fizycznych", OG, DE,
  "traktowanie_roznicy_z_art_27f_pit_na_rowni_z_nadplata", "roznica_z_art_27f_8_10_pit_wykazana_w_zeznaniu_lub_wynikajaca_z_decyzji")
N("art. 72 § 1b", "Na równi z nadpłatą traktuje się kwotę przysługującą podatnikowi na podstawie art. 26ea ust. 1 i 2 ustawy z dnia 26 lipca 1991 r. o podatku dochodowym od osób fizycznych", OG, DE,
  "traktowanie_kwoty_z_art_26ea_pit_i_art_18da_cit_na_rowni_z_nadplata", "kwota_przysluguje_na_podstawie_art_26ea_pit_lub_art_18da_cit wykazana_w_zeznaniu_lub_wynikajaca_z_decyzji")
N("art. 72 § 2 pkt 1", "część wpłaty, która została zaliczona na poczet odsetek za zwłokę, jeżeli wpłata ta dotyczyła zaległości podatkowej", OG, DE, "traktowanie_czesci_wplaty_zaliczonej_na_odsetki_na_rowni_z_nadplata", "wplata_dotyczyla_zaleglosci_podatkowej czesc_zaliczona_na_odsetki_za_zwloke")
N("art. 72 § 2 pkt 2", "nienależnie zapłacone:", OG, DE, "traktowanie_nienaleznie_zaplaconych_zaleglosci_odsetek_i_oplaty_prolongacyjnej_na_rowni_z_nadplata", "nienaleznie_zaplacona_zaleglosc_z_art_52_i_52a_odsetki_od_zaliczek_lub_oplata_prolongacyjna",
  u="Lit. a-c (zaleglosci z art. 52 i 52a, odsetki od zaliczek, oplata prolongacyjna) zebrane w jednym warunku.")
