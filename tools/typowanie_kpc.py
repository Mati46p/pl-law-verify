"""Reczne typowanie norm: Kodeks postepowania cywilnego, postepowanie zabezpieczajace (art. 730-752^6), tekst jednolity DU/2026/468.
PIERWSZE typowanie (Refs #57), format jak tools/typowanie_prd.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
Konwencja wyjatku jak w KC: `wyj` na normie WYJATKOWEJ wskazuje norme zasadnicza, od ktorej jest wyjatkiem.
Wyjatek od zakazu albo od uprawnienia typujemy jako norme przeciwna tej samej czynnosci (Z3 widzi pare i klasyfikuje ja jako pozorna_wyjatek),
wyjatek od obowiazku jako definicje (brak pary).
Wybor wycinka: postepowanie zabezpieczajace to najgestszy w KPC zbior obowiazkow sadu, zakazow, terminow (tydzien, dwa tygodnie, miesiac,
szesc miesiecy, rok) i wyjatkow (art. 731, 733 par. 2, 739 par. 2, 741 par. 1, 742 par. 4, 752^1 par. 2).
"""

PLIK = "kpc_zabezpieczenie.json"
HTML = "samples/kpc_tj_art730-752.html"
PREFIKS = "kpc"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
SAD, REF, KOM = "inny:sad", "inny:referendarz_sadowy", "inny:organ_wykonujacy_zabezpieczenie"
UPR, OBW, WN = "inny:uprawniony", "inny:obowiazany", "inny:wnioskodawca"
MAL, ZAR, SKW, SPO = "inny:malzonek_obowiazanego", "inny:zarzadca", "inny:sad_prowadzacy_ksiege_wieczysta", "inny:spoldzielnia_mieszkaniowa"
STR, OG = "inny:strona_lub_uczestnik_postepowania", "inny:ogol_adresatow"
PRZE = "inny:przewodniczacy"
PRZED = "zabezpieczenie_przed_wszczeciem_postepowania"
ZARZ = "zabezpieczenie_przez_zarzad_nad_przedsiebiorstwem_lub_gospodarstwem"
EGZ = "postanowienie_o_zabezpieczeniu_podlega_wykonaniu_w_drodze_egzekucji"
MIES = "zabezpieczenie_w_formie_miesiecznego_swiadczenia_na_utrzymanie"
P479 = "sprawa_o_prawo_wylaczne_art_479_89"

# --- art. 730-730^1: dopuszczalnosc, przeslanki ---
N("art. 730 § 1", "można żądać udzielenia zabezpieczenia", OG, UP, "zadanie_udzielenia_zabezpieczenia", "sprawa_cywilna_podlegajaca_rozpoznaniu_przez_sad_lub_sad_polubowny")
N("art. 730 § 2", "Sąd może udzielić zabezpieczenia przed wszczęciem postępowania lub w jego toku", SAD, UP, "udzielenie_zabezpieczenia_przed_wszczeciem_lub_w_toku_postepowania")
N("art. 730 § 2", "dopuszczalne jest udzielenie zabezpieczenia tylko wtedy, jeżeli ma ono na celu zabezpieczenie roszczenia o świadczenie, którego termin spełnienia jeszcze nie nastąpił",
  SAD, UP, "udzielenie_zabezpieczenia_po_uzyskaniu_tytulu_wykonawczego", "uzyskanie_tytulu_wykonawczego termin_spelnienia_swiadczenia_jeszcze_nie_nastapil")
N("art. 730 § 2", "dopuszczalne jest udzielenie zabezpieczenia tylko wtedy, jeżeli ma ono na celu zabezpieczenie roszczenia o świadczenie, którego termin spełnienia jeszcze nie nastąpił",
  SAD, ZA, "udzielenie_zabezpieczenia_po_uzyskaniu_tytulu_wykonawczego", "uzyskanie_tytulu_wykonawczego brak_termin_spelnienia_swiadczenia_jeszcze_nie_nastapil",
  u="Zdanie drugie ('tylko wtedy') rozbite na uprawnienie (gdy swiadczenie niewymagalne) i zakaz (w pozostalych razach); warunki sie wykluczaja.")
N("art. 730^1 § 1", "Udzielenia zabezpieczenia może żądać każda strona lub uczestnik postępowania, jeżeli uprawdopodobni roszczenie oraz interes prawny w udzieleniu zabezpieczenia",
  STR, UP, "zadanie_udzielenia_zabezpieczenia_przez_strone", "uprawdopodobnienie_roszczenia uprawdopodobnienie_interesu_prawnego")
N("art. 730^1 § 1^1", "bierze pod uwagę prawdopodobieństwo unieważnienia prawa wyłącznego w innym toczącym się postępowaniu", SAD, OB,
  "uwzglednienie_prawdopodobienstwa_uniewaznienia_prawa_wylacznego", f"{P479} ocena_uprawdopodobnienia_roszczenia")
N("art. 730^1 § 1^1", "Okoliczność tę ustala się w oparciu o informacje pochodzące od stron", SAD, OB, "ustalenie_prawdopodobienstwa_uniewaznienia_na_podstawie_informacji_stron",
  f"{P479} ocena_uprawdopodobnienia_roszczenia", u="Zdanie drugie par. 1^1; wyjatek ponizej.")
N("art. 730^1 § 1^1", "chyba że jest ona znana sądowi z urzędu", SAD, DE, "wylaczenie_ustalenia_na_podstawie_informacji_stron", f"{P479} okolicznosc_znana_sadowi_z_urzedu",
  wyj=["art. 730^1 § 1^1#2"])
N("art. 730^1 § 2", "Interes prawny w udzieleniu zabezpieczenia istnieje wtedy, gdy brak zabezpieczenia uniemożliwi lub poważnie utrudni wykonanie zapadłego w sprawie orzeczenia", OG, DE,
  "interes_prawny_w_udzieleniu_zabezpieczenia", "brak_zabezpieczenia_uniemozliwi_lub_utrudni_wykonanie_orzeczenia_lub_osiagniecie_celu_postepowania")
N("art. 730^1 § 2^1", "Interes prawny w udzieleniu zabezpieczenia uważa się za uprawdopodobniony, gdy żądającym zabezpieczenia jest powód dochodzący należności zapłaty z tytułu transakcji handlowej", OG, DE,
  "uprawdopodobnienie_interesu_prawnego_przy_transakcji_handlowej",
  "powod_dochodzacy_naleznosci_z_transakcji_handlowej wartosc_transakcji_nieprzekracza_75000_zl naleznosc_nieuregulowana uplyw_trzech_miesiecy_od_terminu_platnosci")
N("art. 730^1 § 3", "Przy wyborze sposobu zabezpieczenia sąd uwzględni interesy stron lub uczestników postępowania", SAD, OB, "uwzglednienie_interesow_stron_przy_wyborze_sposobu_zabezpieczenia", "wybor_sposobu_zabezpieczenia")
N("art. 730^1 § 3", "obowiązanego nie obciążać ponad potrzebę", SAD, ZA, "obciazenie_obowiazanego_ponad_potrzebe_przy_wyborze_sposobu_zabezpieczenia", "wybor_sposobu_zabezpieczenia")
N("art. 731", "Zabezpieczenie nie może zmierzać do zaspokojenia roszczenia", SAD, ZA, "udzielenie_zabezpieczenia_zmierzajacego_do_zaspokojenia_roszczenia")
N("art. 731", "chyba że ustawa stanowi inaczej", SAD, UP, "udzielenie_zabezpieczenia_zmierzajacego_do_zaspokojenia_roszczenia", "ustawa_dopuszcza_zaspokojenie_w_zabezpieczeniu", wyj=["art. 731"])
N("art. 732", "Zabezpieczenie udzielane jest na wniosek", SAD, DE, "udzielenie_zabezpieczenia_na_wniosek", p="srednia", u="Zasada trybu; typowana jako definicja, bo zdanie nie wskazuje wyraznego nakazu.")
N("art. 732", "w wypadkach, w których postępowanie może być wszczęte z urzędu – także z urzędu", SAD, UP, "udzielenie_zabezpieczenia_z_urzedu", "postepowanie_moze_byc_wszczete_z_urzedu")

# --- art. 733-735^1: termin, wlasciwosc, sklad ---
N("art. 733 § 1", "sąd wyznacza termin, w którym pismo wszczynające postępowanie powinno być wniesione pod rygorem upadku zabezpieczenia", SAD, OB,
  "wyznaczenie_terminu_na_wniesienie_pisma_wszczynajacego_postepowanie", PRZED)
N("art. 733 § 1", "Termin ten nie może przekraczać dwóch tygodni", SAD, ZA, "wyznaczenie_terminu_przekraczajacego_dwa_tygodnie", PRZED)
N("art. 733 § 2", "wynosi sześć miesięcy", SAD, UP, "wyznaczenie_terminu_przekraczajacego_dwa_tygodnie", f"{PRZED} {MIES}", wyj=["art. 733 § 1#2"],
  u="Wyjatek od 2 tygodni: przy swiadczeniu miesiecznym na utrzymanie termin upadku to szesc miesiecy.")
N("art. 733 § 2", "może wskazać dłuższy termin", SAD, UP, "wskazanie_terminu_dluzszego_niz_szesc_miesiecy_do_roku", f"uzasadniony_wniosek_pelnomocnika {MIES}")
N("art. 734", "Do udzielenia zabezpieczenia właściwy jest sąd, do którego właściwości należy rozpoznanie sprawy w pierwszej instancji", SAD, KO,
  "wlasciwosc_sadu_pierwszej_instancji_do_udzielenia_zabezpieczenia", "mozliwosc_ustalenia_sadu_pierwszej_instancji")
N("art. 734", "Jeżeli nie można ustalić takiego sądu, właściwy jest sąd, w którego okręgu ma być wykonane postanowienie o udzieleniu zabezpieczenia", SAD, KO,
  "wlasciwosc_sadu_miejsca_wykonania_zabezpieczenia", "niemozliwosc_ustalenia_sadu_pierwszej_instancji wykonanie_w_okregu_jednego_sadu")
N("art. 734", "sąd rejonowy dla m.st. Warszawy", SAD, KO, "wlasciwosc_sadu_rejonowego_dla_m_st_warszawy",
  "niemozliwosc_ustalenia_sadu_pierwszej_instancji brak_podstawy_wlasciwosci_miejsca_wykonania_lub_wykonanie_w_okregach_roznych_sadow")
N("art. 734", "Wniosek o udzielenie zabezpieczenia zgłoszony w toku postępowania rozpoznaje sąd tej instancji, w której toczy się postępowanie", SAD, KO,
  "rozpoznanie_wniosku_zgloszonego_w_toku_przez_sad_instancji_w_ktorej_toczy_sie_postepowanie", "wniosek_zgloszony_w_toku_postepowania brak_postepowania_przed_sadem_najwyzszym")
N("art. 734", "o zabezpieczeniu orzeka sąd pierwszej instancji", SAD, KO, "orzeczenie_o_zabezpieczeniu_przez_sad_pierwszej_instancji", "wniosek_zgloszony_w_toku_postepowania postepowanie_przed_sadem_najwyzszym")
N("art. 735 § 2", "postanowienie w przedmiocie udzielenia zabezpieczenia może być wydane przez sąd w składzie jednego sędziego", SAD, UP,
  "wydanie_postanowienia_o_zabezpieczeniu_w_skladzie_jednego_sedziego", "sprawa_rozpoznawana_w_skladzie_trzech_sedziow przypadek_niecierpiacy_zwloki")
N("art. 735^1 § 1", "postanowienie w przedmiocie udzielenia zabezpieczenia może wydać także referendarz sądowy", REF, KO,
  "wydanie_postanowienia_o_zabezpieczeniu_przez_referendarza", "zabezpieczenie_roszczenia_pienieznego_powoda_z_transakcji_handlowej")
N("art. 735^1 § 1", "Referendarz sądowy nie może podejmować czynności zastrzeżonych dla sądu, o których mowa w art. 751", REF, ZA, "podjecie_czynnosci_zastrzezonych_dla_sadu_z_art_751")
N("art. 735^1 § 2", "Przepisu § 1 zdanie pierwsze nie stosuje się do zabezpieczenia, o którym mowa w art. 747 pkt 6", REF, DE, "wylaczenie_kompetencji_referendarza_przy_zarzadzie_przymusowym",
  "zabezpieczenie_przez_zarzad_przymusowy", wyj=["art. 735^1 § 1"])
N("art. 735^1 § 3", "Do skargi na postanowienie referendarza sądowego stosuje się odpowiednio przepis art. 767^3a", OG, DE, "stosowanie_art_767_3a_do_skargi_na_postanowienie_referendarza", "skarga_na_postanowienie_referendarza")
N("art. 735^1 § 3", "Skarga podlega rozpoznaniu w terminie tygodnia od dnia jej wpływu do sądu", SAD, OB, "rozpoznanie_skargi_na_postanowienie_referendarza_w_terminie_tygodnia", "skarga_na_postanowienie_referendarza")

# --- art. 736-738: wniosek ---
N("art. 736 § 1", "Wniosek o udzielenie zabezpieczenia powinien odpowiadać wymaganiom przepisanym dla pisma procesowego", WN, OB, "spelnienie_wymagan_pisma_procesowego_przez_wniosek_o_zabezpieczenie", "wniosek_o_udzielenie_zabezpieczenia")
N("art. 736 § 1 pkt 1", "wskazanie sposobu zabezpieczenia", WN, OB, "wskazanie_sposobu_zabezpieczenia_we_wniosku", "wniosek_o_udzielenie_zabezpieczenia")
N("art. 736 § 1 pkt 1", "w sprawach o roszczenie pieniężne także wskazanie sumy zabezpieczenia", WN, OB, "wskazanie_sumy_zabezpieczenia_we_wniosku", "wniosek_o_udzielenie_zabezpieczenia roszczenie_pieniezne")
N("art. 736 § 1 pkt 2", "uprawdopodobnienie okoliczności uzasadniających wniosek", WN, OB, "uprawdopodobnienie_okolicznosci_uzasadniajacych_wniosek", "wniosek_o_udzielenie_zabezpieczenia")
N("art. 736 § 2", "należy nadto zwięźle przedstawić przedmiot sprawy", WN, OB, "zwiezle_przedstawienie_przedmiotu_sprawy_we_wniosku", f"wniosek_o_udzielenie_zabezpieczenia {PRZED}")
N("art. 736 § 3", "suma zabezpieczenia nie może być wyższa od dochodzonego roszczenia liczonego wraz z odsetkami do dnia wydania postanowienia o udzieleniu zabezpieczenia oraz z kosztami wykonania zabezpieczenia",
  WN, ZA, "wskazanie_sumy_zabezpieczenia_wyzszej_niz_roszczenie_z_odsetkami_i_kosztami_wykonania", "wskazanie_sumy_zabezpieczenia")
N("art. 736 § 3", "Suma ta może obejmować także przewidywane koszty postępowania", WN, UP, "objecie_sumy_zabezpieczenia_przewidywanymi_kosztami_postepowania", "wskazanie_sumy_zabezpieczenia")
N("art. 736 § 4", "sumę tę umieszcza na rachunku depozytowym Ministra Finansów", OBW, OB, "umieszczenie_sumy_zabezpieczenia_na_rachunku_depozytowym_MF",
  "zlozenie_sumy_zabezpieczenia_przez_obowiazanego brak_przepisu_szczegolnego_o_sumie", u="Wyjatek 'chyba ze przepis szczegolny stanowi inaczej' wlaczony jako warunek brak_.")
N("art. 736 § 5", "wniosek powinien zawierać ponadto informację, czy toczy lub toczyło się postępowanie w przedmiocie unieważnienia prawa wyłącznego", WN, OB,
  "zawarcie_informacji_o_postepowaniu_o_uniewaznienie_prawa_wylacznego_we_wniosku", f"wniosek_o_udzielenie_zabezpieczenia {P479}")
N("art. 737", "podlega rozpoznaniu bezzwłocznie, niepóźniej jednak niż w terminie tygodnia od dnia jego wpływu do sądu", SAD, OB, "rozpoznanie_wniosku_o_zabezpieczenie_w_terminie_tygodnia",
  "wplyw_wniosku_o_zabezpieczenie brak_przepisu_szczegolnego_o_terminie")
N("art. 737", "należy ją wyznaczyć tak, aby rozprawa mogła odbyć się w terminie miesięcznym od dnia wpływu wniosku", SAD, OB, "wyznaczenie_rozprawy_w_terminie_miesiaca_od_wplywu_wniosku",
  "wplyw_wniosku_o_zabezpieczenie ustawa_przewiduje_rozpoznanie_wniosku_na_rozprawie")
N("art. 738", "Sąd rozpoznaje wniosek o udzielenie zabezpieczenia w jego granicach, biorąc za podstawę orzeczenia materiał zebrany w sprawie", SAD, OB,
  "rozpoznanie_wniosku_o_zabezpieczenie_w_jego_granicach_na_podstawie_materialu_sprawy", "wniosek_o_udzielenie_zabezpieczenia")

# --- art. 739-740: kaucja, doreczenia ---
N("art. 739 § 1", "Wykonanie postanowienia o udzieleniu zabezpieczenia sąd może uzależnić od złożenia przez uprawnionego kaucji", SAD, UP, "uzaleznienie_wykonania_zabezpieczenia_od_kaucji", "wykonanie_postanowienia_o_zabezpieczeniu")
N("art. 739 § 1", "pierwszeństwo zaspokojenia przed innymi należnościami zaraz po kosztach egzekucyjnych", OBW, UP, "pierwszenstwo_zaspokojenia_z_kaucji_po_kosztach_egzekucyjnych", "zlozenie_kaucji_przez_uprawnionego")
N("art. 739 § 2", "gdy uprawnionym jest Skarb Państwa", SAD, ZA, "uzaleznienie_wykonania_zabezpieczenia_od_kaucji", "uprawniony_skarb_panstwa", wyj=["art. 739 § 1"])
N("art. 739 § 2", "w wypadku zabezpieczenia roszczeń alimentacyjnych, o rentę", SAD, ZA, "uzaleznienie_wykonania_zabezpieczenia_od_kaucji", "zabezpieczenie_roszczenia_alimentacyjnego_lub_o_rente", wyj=["art. 739 § 1"])
N("art. 739 § 2", "należności pracownika w sprawach z zakresu prawa pracy, w części nieprzekraczającej pełnego jednomiesięcznego wynagrodzenia pracownika", SAD, ZA, "uzaleznienie_wykonania_zabezpieczenia_od_kaucji",
  "zabezpieczenie_naleznosci_pracownika_w_czesci_do_jednomiesiecznego_wynagrodzenia", wyj=["art. 739 § 1"])
N("art. 740 § 1", "sąd doręcza tylko uprawnionemu", SAD, OB, "doreczenie_postanowienia_wylacznie_uprawnionemu",
  "postanowienie_o_zabezpieczeniu_wydane_na_posiedzeniu_niejawnym_lub_podlegajace_wykonaniu_przez_organ_egzekucyjny brak_przepisu_szczegolnego_o_doreczeniu")
N("art. 740 § 1", "dokonuje ten organ równocześnie z przystąpieniem do wykonania tego postanowienia", KOM, OB, "doreczenie_obowiazanemu_postanowienia_rownoczesnie_z_przystapieniem_do_wykonania",
  "postanowienie_o_udzieleniu_zabezpieczenia_podlega_wykonaniu_przez_organ_egzekucyjny")
N("art. 740 § 2", "obowiązanemu nie doręcza się również zażalenia uprawnionego ani postanowienia sądu drugiej instancji rozstrzygającego o tym zażaleniu", SAD, ZA,
  "doreczenie_obowiazanemu_zazalenia_uprawnionego_i_postanowienia_sadu_drugiej_instancji", "postanowienie_objete_zasada_doreczenia_tylko_uprawnionemu")
N("art. 740 § 3", "doręczenia obowiązanemu postanowienia o udzieleniu zabezpieczenia dokonuje zarządca ustanowiony przez sąd", ZAR, OB, "doreczenie_obowiazanemu_postanowienia_przez_zarzadce", ZARZ)
N("art. 740 § 3", "doręczenia postanowienia o zabezpieczeniu dokonuje komornik", KOM, OB, "doreczenie_postanowienia_o_zabezpieczeniu_przez_komornika",
  f"{ZARZ} obowiazany_odmawia_przyjecia_lub_zarzadca_wprowadzony_przez_komornika")
N("art. 740 § 4", "dokonuje sąd prowadzący księgę wieczystą równocześnie z doręczeniem orzeczenia w przedmiocie wniosku o wpis hipoteki", SKW, OB,
  "doreczenie_obowiazanemu_postanowienia_o_hipotece_przymusowej", "zabezpieczenie_przez_obciazenie_nieruchomosci_hipoteka_przymusowa")

# --- art. 741-742: zazalenie, uchylenie ---
N("art. 741 § 1", "Na postanowienie sądu pierwszej instancji w przedmiocie zabezpieczenia przysługuje zażalenie", STR, UP, "wniesienie_zazalenia_na_postanowienie_sadu_pierwszej_instancji_o_zabezpieczeniu")
N("art. 741 § 1", "Zażalenie przysługuje także na postanowienie sądu drugiej instancji o udzieleniu zabezpieczenia", STR, UP, "wniesienie_zazalenia_na_postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia",
  "postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia")
N("art. 741 § 1", "z wyjątkiem postanowienia wydanego w wyniku rozpoznania zażalenia na postanowienie sądu pierwszej instancji", STR, ZA,
  "wniesienie_zazalenia_na_postanowienie_sadu_drugiej_instancji_o_udzieleniu_zabezpieczenia", "postanowienie_wydane_w_wyniku_rozpoznania_zazalenia_na_postanowienie_sadu_pierwszej_instancji", wyj=["art. 741 § 1#2"])
N("art. 741 § 2", "Zażalenie na postanowienie sądu pierwszej instancji rozpoznaje sąd drugiej instancji", SAD, KO, "rozpoznanie_zazalenia_na_postanowienie_sadu_pierwszej_instancji_o_zabezpieczeniu")
N("art. 741 § 2", "Na postanowienie sądu drugiej instancji przysługuje zażalenie do innego składu tego sądu", STR, UP, "wniesienie_zazalenia_do_innego_skladu_sadu_drugiej_instancji")
N("art. 741 § 3", "Sąd może uchylić zaskarżone postanowienie tylko gdy zachodzi nieważność postępowania", SAD, UP, "uchylenie_zaskarzonego_postanowienia_o_zabezpieczeniu", "niewaznosc_postepowania",
  p="srednia", u="'Tylko gdy' = uprawnienie warunkowe; brak osobnego zakazu poza warunkiem.")
N("art. 742 § 1", "Obowiązany może w każdym czasie żądać uchylenia lub zmiany prawomocnego postanowienia, którym udzielono zabezpieczenia, gdy odpadnie lub zmieni się przyczyna zabezpieczenia", OBW, UP,
  "zadanie_uchylenia_lub_zmiany_prawomocnego_postanowienia_o_zabezpieczeniu", "odpadniecie_lub_zmiana_przyczyny_zabezpieczenia")
N("art. 742 § 1", "złoży na rachunek depozytowy Ministra Finansów sumę zabezpieczenia żądaną przez uprawnionego we wniosku o udzielenie zabezpieczenia, zabezpieczenie upada", OG, DE,
  "upadek_zabezpieczenia_po_zlozeniu_sumy_zabezpieczenia", "zlozenie_przez_obowiazanego_sumy_zabezpieczenia_na_rachunku_depozytowym_MF")
N("art. 742 § 2", "Przed wydaniem postanowienia w przedmiocie uchylenia lub ograniczenia zabezpieczenia sąd wysłucha uprawnionego", SAD, OB, "wysluchanie_uprawnionego_przed_uchyleniem_lub_ograniczeniem_zabezpieczenia")
N("art. 742 § 3", "Wniesienie zażalenia na postanowienie uchylające lub zmieniające postanowienie o udzieleniu zabezpieczenia wstrzymuje wykonanie postanowienia", OG, DE,
  "wstrzymanie_wykonania_postanowienia_uchylajacego_przez_zazalenie", "wniesienie_zazalenia_na_postanowienie_uchylajace_lub_zmieniajace_zabezpieczenie")
N("art. 742 § 4", "Przepisów § 2 i § 3 nie stosuje się, gdy uchylenie postanowienia o udzieleniu zabezpieczenia nastąpiło na skutek złożenia przez obowiązanego na rachunek depozytowy Ministra Finansów sumy wystarczającej do zabezpieczenia",
  SAD, DE, "wylaczenie_obowiazku_wysluchania_uprawnionego", "uchylenie_na_skutek_zlozenia_sumy_wystarczajacej_do_zabezpieczenia", wyj=["art. 742 § 2"])
N("art. 742 § 4", "Przepisów § 2 i § 3 nie stosuje się, gdy uchylenie postanowienia o udzieleniu zabezpieczenia nastąpiło na skutek złożenia przez obowiązanego na rachunek depozytowy Ministra Finansów sumy wystarczającej do zabezpieczenia",
  OG, DE, "wylaczenie_wstrzymania_wykonania_przez_zazalenie", "uchylenie_na_skutek_zlozenia_sumy_wystarczajacej_do_zabezpieczenia", wyj=["art. 742 § 3"])

# --- art. 743-743^1: wykonanie ---
N("art. 743 § 1", "do wykonania tego postanowienia stosuje się odpowiednio przepisy o postępowaniu egzekucyjnym", OG, DE, "stosowanie_przepisow_o_egzekucji_do_wykonania_zabezpieczenia", EGZ)
N("art. 743 § 1", "sąd nadaje postanowieniu o udzieleniu zabezpieczenia klauzulę wykonalności z urzędu", SAD, OB, "nadanie_klauzuli_wykonalnosci_z_urzedu_postanowieniu_o_zabezpieczeniu", EGZ)
N("art. 743 § 1", "przepisy art. 773 i art. 774 nie mają zastosowania, z wyjątkiem wypadków przewidzianych w art. 751", OG, DE, "wylaczenie_art_773_774_przy_zbiegu_zabezpieczen",
  "zbieg_zabezpieczenia_sadu_i_organu_administracyjnego brak_wypadku_z_art_751")
N("art. 743 § 2", "stosuje się odpowiednio przepisy dotyczące tego sposobu", OG, DE, "stosowanie_przepisow_o_innym_sposobie_wykonania_zabezpieczenia", "postanowienie_podlega_wykonaniu_w_inny_sposob_niz_egzekucja")
N("art. 743 § 2", "postanowienie zaopatrzone z urzędu przez przewodniczącego we wzmiankę o wykonalności", PRZE, OB, "zaopatrzenie_postanowienia_we_wzmianke_o_wykonalnosci_z_urzedu",
  "postanowienie_podlega_wykonaniu_w_inny_sposob_niz_egzekucja", p="srednia", u="Zdanie wskazuje podstawe postepowania; obowiazek przewodniczacego wynika posrednio.")
N("art. 743 § 3", "sąd nadaje mu klauzulę wykonalności albo przewodniczący zaopatruje je we wzmiankę o wykonalności, po złożeniu kaucji", SAD, OB, "nadanie_klauzuli_lub_wzmianki_o_wykonalnosci_po_zlozeniu_kaucji",
  "wykonanie_zabezpieczenia_uzaleznione_od_kaucji zlozenie_kaucji_przez_uprawnionego")
N("art. 743^1 § 1", "stanowi podstawę do podjęcia czynności związanych z wykonaniem zabezpieczenia na mieniu wchodzącym w skład majątku wspólnego", OG, DE, "podstawa_wykonania_zabezpieczenia_na_majatku_wspolnym",
  "postanowienie_wydane_przeciwko_osobie_pozostajacej_w_zwiazku_malzenskim")
N("art. 743^1 § 2", "małżonek obowiązanego może sprzeciwić się wykonaniu postanowienia o udzieleniu zabezpieczenia", MAL, UP, "sprzeciw_malzonka_wobec_wykonania_zabezpieczenia", "termin_tygodnia_od_pierwszej_czynnosci_wykonawczej")
N("art. 743^1 § 2", "o czym organ wykonujący zabezpieczenie niezwłocznie zawiadamia uprawnionego", KOM, OB, "zawiadomienie_uprawnionego_o_sprzeciwie_malzonka", "sprzeciw_malzonka_obowiazanego")
N("art. 743^1 § 3", "Sprzeciw małżonka obowiązanego, o którym mowa w § 2, nie wstrzymuje wykonania zabezpieczenia", OG, DE, "brak_wstrzymania_wykonania_zabezpieczenia_przez_sprzeciw_malzonka", "sprzeciw_malzonka_obowiazanego")
N("art. 743^1 § 3", "wstrzymuje się wypłatę pieniędzy uzyskanych w postępowaniu zabezpieczającym", KOM, OB, "wstrzymanie_wyplaty_pieniedzy_uzyskanych_w_postepowaniu_zabezpieczajacym",
  "sprzeciw_malzonka_obowiazanego zabezpieczenie_prowadzi_do_zaspokojenia_uprawnionego")
N("art. 743^1 § 4", "uprawniony może w terminie dwóch tygodni od dnia zawiadomienia", UPR, UP, "wystapienie_o_klauzule_wykonalnosci_przeciwko_malzonkowi_obowiazanego",
  "sprzeciw_malzonka_obowiazanego zawiadomienie_uprawnionego termin_dwoch_tygodni", u="Termin zawity pod rygorem upadku (nastepna norma).")
N("art. 743^1 § 4", "pod rygorem upadku zabezpieczenia w zakresie wykonania na mieniu wchodzącym w skład majątku wspólnego", OG, DE, "upadek_zabezpieczenia_na_majatku_wspolnym_przy_niewystapieniu_o_klauzule",
  "sprzeciw_malzonka_obowiazanego brak_wystapienia_uprawnionego_w_terminie_dwoch_tygodni")
N("art. 743^1 § 4", "Upadek, o którym mowa w zdaniu pierwszym, następuje również w razie oddalenia wniosku o nadanie klauzuli wykonalności", OG, DE, "upadek_zabezpieczenia_na_majatku_wspolnym_po_oddaleniu_wniosku_o_klauzule",
  "oddalenie_wniosku_o_klauzule_wykonalnosci_przeciwko_malzonkowi")

# --- art. 744-746: upadek zabezpieczenia, koszty, szkoda ---
N("art. 744 § 1", "W razie prawomocnego zwrotu albo odrzucenia pozwu lub wniosku, oddalenia powództwa lub wniosku albo umorzenia postępowania, zabezpieczenie upada", OG, DE,
  "upadek_zabezpieczenia_po_prawomocnym_zakonczeniu_sprawy_bez_uwzglednienia_roszczenia", "prawomocny_zwrot_odrzucenie_pozwu_oddalenie_powodztwa_lub_umorzenie_postepowania")
N("art. 744 § 2", "Zabezpieczenie upada również, gdy zostało udzielone przed wszczęciem postępowania, jeżeli uprawniony nie wystąpił we wszczętym postępowaniu w sprawie o całość roszczenia", OG, DE,
  "upadek_zabezpieczenia_udzielonego_przed_wszczeciem_postepowania", f"{PRZED} uprawniony_nie_wystapil_o_cale_roszczenie_lub_wystapil_o_inne_roszczenie")
N("art. 744 § 3", "przepis art. 754^1 § 3 stosuje się odpowiednio", OG, DE, "stosowanie_art_754_1_par_3_przy_upadku_zabezpieczenia", "upadek_zabezpieczenia", p="srednia")
N("art. 745 § 1", "O kosztach postępowania zabezpieczającego sąd rozstrzyga w orzeczeniu kończącym postępowanie w sprawie", SAD, OB, "rozstrzygniecie_o_kosztach_zabezpieczenia_w_orzeczeniu_konczacym_postepowanie")
N("art. 745 § 1", "o kosztach postępowania zabezpieczającego później powstałych rozstrzyga na wniosek strony sąd, który udzielił zabezpieczenia", SAD, OB, "rozstrzygniecie_o_pozniej_powstalych_kosztach_zabezpieczenia_na_wniosek",
  "wniosek_strony koszty_zabezpieczenia_powstale_pozniej")
N("art. 745 § 2", "obowiązany może w terminie dwóch tygodni od upływu tego terminu złożyć wniosek o przyznanie mu kosztów", OBW, UP, "zlozenie_wniosku_o_przyznanie_kosztow_zabezpieczenia",
  f"{PRZED} uprawniony_nie_zachowal_terminu_do_wszczecia_sprawy termin_dwoch_tygodni_od_uplywu_terminu")
N("art. 745 § 2", "wniosek taki może zgłosić uprawniony, jeżeli nie wytoczył sprawy dlatego, że obowiązany zaspokoił jego roszczenie", UPR, UP, "zlozenie_wniosku_o_przyznanie_kosztow_zabezpieczenia_przez_uprawnionego",
  "obowiazany_zaspokoil_roszczenie_przed_wytoczeniem_sprawy termin_dwoch_tygodni_od_uplywu_terminu")
N("art. 746 § 1", "obowiązanemu przysługuje przeciwko uprawnionemu roszczenie o naprawienie szkody wyrządzonej wykonaniem zabezpieczenia", OBW, UP, "roszczenie_o_naprawienie_szkody_wyrzadzonej_wykonaniem_zabezpieczenia",
  "niewniesienie_pisma_w_terminie_cofniecie_lub_zakonczenie_sprawy_bez_uwzglednienia_roszczenia")
N("art. 746 § 1", "Roszczenie wygasa, jeżeli nie będzie dochodzone w ciągu roku od dnia jego powstania", OG, DE, "wygasniecie_roszczenia_o_naprawienie_szkody_z_zabezpieczenia", "niedochodzenie_roszczenia_w_ciagu_roku")
N("art. 746 § 1^1", "termin, o którym mowa w § 1, rozpoczyna bieg w dniu prawomocnego zakończenia postępowania wywołanego jej wniesieniem", OG, DE, "poczatek_biegu_terminu_roku_po_skardze_kasacyjnej", "wniesienie_skargi_kasacyjnej")
N("art. 746 § 2", "ponoszą solidarną odpowiedzialność za wyrządzoną szkodę", UPR, OB, "ponoszenie_solidarnej_odpowiedzialnosci_za_szkode_z_zabezpieczenia", "wspolne_uzyskanie_zabezpieczenia_przez_wielu_uprawnionych")
N("art. 746 § 3", "sąd zwraca uprawnionemu, na jego wniosek, kaucję złożoną na zabezpieczenie roszczenia", SAD, OB, "zwrot_kaucji_uprawnionemu", "wniosek_uprawnionego niewytoczenie_powodztwa_przez_obowiazanego_w_terminie_miesiaca")

# --- art. 747-752^6: sposoby i skutki zabezpieczenia ---
N("art. 747 pkt 1", "zajęcie ruchomości, wynagrodzenia za pracę, wierzytelności z rachunku bankowego albo innej wierzytelności lub innego prawa majątkowego", SAD, UP, "zabezpieczenie_roszczenia_pienieznego_przez_zajecie_ruchomosci_lub_wierzytelnosci", "roszczenie_pieniezne")
N("art. 747 pkt 2", "obciążenie nieruchomości obowiązanego hipoteką przymusową", SAD, UP, "zabezpieczenie_roszczenia_pienieznego_przez_hipoteke_przymusowa", "roszczenie_pieniezne")
N("art. 747 pkt 3", "ustanowienie zakazu zbywania lub obciążania nieruchomości, która nie ma urządzonej księgi wieczystej lub której księga wieczysta zaginęła lub uległa zniszczeniu", SAD, UP,
  "zabezpieczenie_roszczenia_pienieznego_przez_zakaz_zbywania_nieruchomosci_bez_ksiegi", "roszczenie_pieniezne")
N("art. 747 pkt 4", "obciążenie statku albo statku w budowie hipoteką morską", SAD, UP, "zabezpieczenie_roszczenia_pienieznego_przez_hipoteke_morska", "roszczenie_pieniezne")
N("art. 747 pkt 5", "ustanowienie zakazu zbywania spółdzielczego własnościowego prawa do lokalu", SAD, UP, "zabezpieczenie_roszczenia_pienieznego_przez_zakaz_zbywania_prawa_do_lokalu", "roszczenie_pieniezne")
N("art. 747 pkt 6", "ustanowienie zarządu przymusowego nad przedsiębiorstwem lub gospodarstwem rolnym obowiązanego albo zakładem wchodzącym w skład przedsiębiorstwa lub jego częścią albo częścią gospodarstwa rolnego obowiązanego",
  SAD, UP, "zabezpieczenie_roszczenia_pienieznego_przez_zarzad_przymusowy", "roszczenie_pieniezne")
N("art. 749", "Zabezpieczenie roszczeń pieniężnych przeciwko Skarbowi Państwa jest niedopuszczalne", SAD, ZA, "zabezpieczenie_roszczenia_pienieznego_przeciwko_skarbowi_panstwa", "obowiazany_skarb_panstwa")
N("art. 750", "Zabezpieczenie nie może obejmować rzeczy, wierzytelności i praw, z których egzekucja jest wyłączona", SAD, ZA, "objecie_zabezpieczeniem_skladnikow_wylaczonych_z_egzekucji", "skladnik_wylaczony_z_egzekucji")
N("art. 751 § 1", "Rzeczy ulegające szybkiemu zepsuciu mogą stanowić przedmiot zabezpieczenia, gdy obowiązany nie ma innego mienia, które mogłoby zabezpieczyć roszczenia uprawnionego", SAD, UP,
  "objecie_zabezpieczeniem_rzeczy_ulegajacych_szybkiemu_zepsuciu", "obowiazany_nie_ma_innego_mienia_zabezpieczajacego mozliwosc_niezwlocznej_sprzedazy_rzeczy")
N("art. 751 § 2", "Sprzedaż rzeczy wymienionych w § 1 powinna nastąpić niezwłocznie, według przepisów o sprzedaży w trybie egzekucji z ruchomości", KOM, OB, "niezwloczna_sprzedaz_rzeczy_ulegajacych_szybkiemu_zepsuciu",
  "zabezpieczenie_obejmuje_rzeczy_ulegajace_szybkiemu_zepsuciu")
N("art. 751 § 3", "Na wniosek obowiązanego sąd rejonowy może po wysłuchaniu uprawnionego polecić komornikowi sprzedaż każdej zajętej ruchomości, wierzytelności lub prawa", SAD, UP,
  "polecenie_komornikowi_sprzedazy_zajetego_skladnika", "wniosek_obowiazanego wysluchanie_uprawnionego")
N("art. 751 § 4", "Cenę uzyskaną ze sprzedaży składa się na rachunek depozytowy Ministra Finansów", KOM, OB, "zlozenie_ceny_ze_sprzedazy_na_rachunek_depozytowy_MF", "sprzedaz_skladnika_zabezpieczenia")
N("art. 752 § 1", "Zajęte ruchomości nie mogą być oddane pod dozór uprawnionemu", OG, ZA, "oddanie_zajetych_ruchomosci_pod_dozor_uprawnionemu", "zajecie_ruchomosci_w_zabezpieczeniu")
N("art. 752 § 1", "Zajęte pieniądze składa się na rachunek depozytowy Ministra Finansów", KOM, OB, "zlozenie_zajetych_pieniedzy_na_rachunek_depozytowy_MF", "zajecie_pieniedzy_w_zabezpieczeniu")
N("art. 752 § 1", "zajęte papiery wartościowe sąd składa w banku", SAD, OB, "zlozenie_zajetych_papierow_wartosciowych_w_banku", "zajecie_papierow_wartosciowych_w_zabezpieczeniu")
N("art. 752^1 § 1", "obowiązany w terminie trzech miesięcy od dnia zajęcia może zlecić ich sprzedaż", OBW, UP, "zlecenie_sprzedazy_instrumentow_finansowych_zajetych_w_zabezpieczeniu",
  "zajecie_praw_z_instrumentow_finansowych termin_trzech_miesiecy_od_zajecia")
N("art. 752^1 § 1", "Sumę uzyskaną ze sprzedaży umieszcza się na rachunku depozytowym Ministra Finansów", OG, OB, "umieszczenie_sumy_ze_sprzedazy_instrumentow_na_rachunku_depozytowym_MF", "sprzedaz_instrumentow_zlecona_przez_obowiazanego")
N("art. 752^1 § 1", "Obowiązany może także zlecić, by znajdujące się na rachunku sumy pieniężne zostały wpłacone na rachunek depozytowy Ministra Finansów", OBW, UP,
  "zlecenie_wplaty_sum_pienieznych_z_rachunku_na_rachunek_depozytowy_MF", "zajecie_praw_z_instrumentow_finansowych")
N("art. 752^1 § 2", "Przepisu § 1 nie stosuje się do rachunku zbiorczego", OG, DE, "wylaczenie_zlecenia_sprzedazy_dla_rachunku_zbiorczego", "rachunek_zbiorczy", wyj=["art. 752^1 § 1", "art. 752^1 § 1#3"])
N("art. 752^2 § 1", "sąd na wniosek obowiązanego złożony w terminie tygodniowym od dnia doręczenia mu postanowienia o zabezpieczeniu określa, jakie kwoty można pobierać na bieżące wypłaty wynagrodzeń za pracę", SAD, OB,
  "okreslenie_kwot_do_pobrania_z_zajetego_rachunku_na_biezace_wyplaty", "zajecie_rachunku_bankowego_przedsiebiorcy_lub_rolnika wniosek_obowiazanego_w_terminie_tygodnia")
N("art. 752^2 § 2", "Udzielając zabezpieczenia, sąd może określić korzystanie z zajętego rachunku bankowego w inny sposób", SAD, UP, "okreslenie_innego_sposobu_korzystania_z_zajetego_rachunku", "udzielenie_zabezpieczenia_przez_zajecie_rachunku")
N("art. 752^2 § 3", "Sumę uzyskaną z zajętego rachunku bankowego umieszcza się na rachunku depozytowym Ministra Finansów", OG, OB, "umieszczenie_sumy_z_zajetego_rachunku_na_rachunku_depozytowym_MF",
  "zajecie_rachunku_bankowego brak_zabezpieczenia_przez_zobowiazanie_obowiazanego_do_zaplaty_sumy")
N("art. 752^2 § 4", "Przepis § 3 stosuje się odpowiednio, gdy w ramach zabezpieczenia zajęto inne wierzytelności i prawa majątkowe", OG, DE, "stosowanie_art_752_2_par_3_do_innych_wierzytelnosci", "zajecie_innych_wierzytelnosci_i_praw_majatkowych")
N("art. 752^3 § 1", "stanowi podstawę wpisu w księdze wieczystej ostrzeżenia o zakazie zbywania tego prawa", OG, DE, "podstawa_wpisu_ostrzezenia_o_zakazie_zbywania_prawa_do_lokalu",
  "postanowienie_ustanawiajace_zakaz_zbywania_spoldzielczego_prawa_do_lokalu")
N("art. 752^3 § 2", "przekazuje to postanowienie sądowi dokonującemu wpisu ostrzeżenia w księdze wieczystej", SAD, OB, "przekazanie_postanowienia_sadowi_dokonujacemu_wpisu_ostrzezenia", "postanowienie_ustanawiajace_zakaz_zbywania_spoldzielczego_prawa_do_lokalu")
N("art. 752^3 § 2", "Wpisu dokonuje się z urzędu", SKW, OB, "wpis_ostrzezenia_o_zakazie_zbywania_z_urzedu", "postanowienie_ustanawiajace_zakaz_zbywania_spoldzielczego_prawa_do_lokalu")
N("art. 752^3 § 3", "doręcza postanowienie, o którym mowa w § 1, obowiązanemu i spółdzielni mieszkaniowej", SKW, OB, "doreczenie_postanowienia_obowiazanemu_i_spoldzielni_mieszkaniowej", "dokonanie_wpisu_ostrzezenia_w_ksiedze_wieczystej")
N("art. 752^3 § 4", "ponosi odpowiedzialność za szkodę spowodowaną czynnościami zmierzającymi do zbycia spółdzielczego własnościowego prawa do lokalu mimo ustanowionego zakazu", SPO, OB,
  "ponoszenie_odpowiedzialnosci_za_szkode_z_czynnosci_zmierzajacych_do_zbycia_mimo_zakazu", "czynnosci_zmierzajace_do_zbycia_prawa_do_lokalu_mimo_zakazu")
N("art. 752^3a § 1", "jest nieważna", OG, DE, "niewaznosc_czynnosci_prawnej_wbrew_zakazowi_zbywania_nieruchomosci_bez_ksiegi", "czynnosc_prawna_obowiazanego_wbrew_zakazowi_zbywania_lub_obciazania_nieruchomosci_bez_ksiegi")
N("art. 752^3a § 2", "jest nieważna, jeżeli dokonano wpisu w księdze wieczystej ostrzeżenia o zakazie zbywania tego prawa", OG, DE, "niewaznosc_czynnosci_prawnej_wbrew_zakazowi_zbywania_prawa_do_lokalu",
  "czynnosc_prawna_wbrew_zakazowi_zbywania_prawa_do_lokalu wpis_ostrzezenia_w_ksiedze_wieczystej")
N("art. 752^4 § 1", "wykonuje się według przepisów o zarządzie w toku egzekucji z nieruchomości", OG, DE, "wykonanie_zarzadu_przymusowego_wedlug_przepisow_o_zarzadzie_w_egzekucji", "zarzad_przymusowy_ustanowiony_w_zabezpieczeniu")
N("art. 752^4 § 1^1", "Zarządcę ustanawia sąd wydający postanowienie o udzieleniu zabezpieczenia", SAD, OB, "ustanowienie_zarzadcy_przez_sad_wydajacy_postanowienie_o_zabezpieczeniu", "zarzad_przymusowy_ustanowiony_w_zabezpieczeniu")
N("art. 752^4 § 1^1", "Zarządcą nie może być obowiązany", OBW, ZA, "pelnienie_funkcji_zarzadcy_przez_obowiazanego", "zarzad_przymusowy_ustanowiony_w_zabezpieczeniu")
N("art. 752^4 § 2", "sąd może, za zgodą uprawnionego i obowiązanego, zezwolić na wykonywanie zarządu w inny sposób", SAD, UP, "zezwolenie_na_wykonywanie_zarzadu_w_inny_sposob", "zgoda_uprawnionego zgoda_obowiazanego")
N("art. 752^4 § 3", "Za zgodą obowiązanego sąd postanowi, że dochód uzyskiwany z zarządu przeznaczony będzie na zaspokojenie uprawnionego", SAD, OB, "przeznaczenie_dochodu_z_zarzadu_na_zaspokojenie_uprawnionego", "zgoda_obowiazanego",
  p="srednia", u="Sformulowanie 'sad postanowi' przy zgodzie typowane jako obowiazek warunkowy; zgoda nie jest potrzebna w sprawach z art. 753, 753^1 i 754 (nastepna norma).")
N("art. 752^4 § 3", "Zgoda taka nie jest potrzebna w sprawach wymienionych w art. 753, art. 753^1 i art. 754", SAD, OB, "przeznaczenie_dochodu_z_zarzadu_na_zaspokojenie_uprawnionego", "sprawa_wymieniona_w_art_753_753_1_lub_754",
  p="srednia", u="Wyjatek od wymogu zgody ujety jako alternatywna przeslanka tego samego obowiazku.")
N("art. 752^4 § 3", "sąd określi wysokość kwoty, do której wierzyciel winien być zaspokojony", SAD, OB, "okreslenie_kwoty_zaspokojenia_wierzyciela_z_dochodu_zarzadu",
  "postanowienie_o_przekazywaniu_dochodu_na_zaspokojenie_uprawnionego brak_okreslenia_kwoty_w_postanowieniu_o_zabezpieczeniu")
N("art. 752^4 § 4", "przepisy art. 753^2 stosuje się odpowiednio", OG, DE, "stosowanie_art_753_2_przy_zaspokojeniu_uprawnionego_z_dochodu_zarzadu", "zgoda_na_zaspokojenie_uprawnionego_z_dochodu_zarzadu")
N("art. 752^4 § 5", "orzeka sąd wydający postanowienie o zabezpieczeniu", SAD, KO, "orzekanie_w_sprawach_zarzadu_przez_sad_wydajacy_postanowienie_o_zabezpieczeniu", "sprawa_z_art_752_4_par_2_4")
N("art. 752^5", "Czynności prawne obowiązanego dotyczące majątku objętego zarządem przymusowym podjęte po ustanowieniu zarządu są nieważne", OG, DE, "niewaznosc_czynnosci_obowiazanego_dotyczacych_majatku_pod_zarzadem",
  "czynnosc_prawna_obowiazanego_po_ustanowieniu_zarzadu_przymusowego")
N("art. 752^6 § 1", "dalsze postępowanie prowadzone będzie według przepisów o egzekucji przez zarząd przymusowy", OG, DE, "dalsze_postepowanie_wedlug_przepisow_o_egzekucji_przez_zarzad_przymusowy", "egzekucja_skierowana_do_skladnikow_mienia_pod_zarzadem_przymusowym")
N("art. 752^6 § 2", "przepis art. 1064^14 stosuje się odpowiednio", OG, DE, "stosowanie_art_1064_14_przy_egzekucji_przez_sprzedaz_przedsiebiorstwa", "egzekucja_przez_sprzedaz_przedsiebiorstwa_lub_gospodarstwa_pod_zarzadem")
