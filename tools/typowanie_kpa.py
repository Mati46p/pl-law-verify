"""Reczne typowanie norm: Kodeks postepowania administracyjnego, doreczenia, wezwania, terminy (art. 39-66), tekst jednolity DU/2025/1691.
PIERWSZE typowanie (Refs #41), format jak tools/typowanie_kc.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kpa_doreczenia_terminy.json"
HTML = "samples/kpa_tj_art39-66.html"
PREFIKS = "kpa"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
ORG, STR, PE, PO = "organ", "strona", "inny:pelnomocnik", "inny:poczta_lub_operator"
OG = "inny:ogol_adresatow"

# --- normy ---
# --- art. 39-41 ---
N("art. 39 § 1", "Organ administracji publicznej doręcza pisma na adres do doręczeń elektronicznych", ORG, OB, "doreczenie_pisma_na_adres_elektroniczny",
  "doreczenie_pisma", u="Wyjątek w tekście: doręczenie na konto w systemie organu albo w siedzibie organu (poza typowaniem).", p="srednia")
N("art. 39 § 2", "organ administracji publicznej doręcza pisma za pokwitowaniem", ORG, OB, "doreczenie_pisma_za_pokwitowaniem",
  "doreczenie_pisma brak_mozliwosci_doreczenia_elektronicznego", p="srednia", u="Pkt 1 i 2 to alternatywne sposoby.")
N("art. 39 § 2 pkt 1", "przez operatora wyznaczonego z wykorzystaniem publicznej usługi hybrydowej", ORG, UP, "doreczenie_przez_operatora_wyznaczonego_hybrydowo",
  "doreczenie_pisma brak_mozliwosci_doreczenia_elektronicznego")
N("art. 39 § 2 pkt 2", "przez swoich pracowników lub przez inne upoważnione osoby lub organy", ORG, UP, "doreczenie_przez_pracownikow_lub_upowaznione_osoby",
  "doreczenie_pisma brak_mozliwosci_doreczenia_elektronicznego")
N("art. 39 § 3 pkt 1", "przesyłką rejestrowaną", ORG, UP, "doreczenie_przesylka_rejestrowana",
  "doreczenie_pisma brak_mozliwosci_doreczenia_elektronicznego brak_mozliwosci_doreczenia_hybrydowego")
N("art. 39 § 3 pkt 2", "przez swoich pracowników lub przez inne upoważnione osoby lub organy", ORG, UP, "doreczenie_przez_pracownikow_lub_upowaznione_osoby",
  "doreczenie_pisma brak_mozliwosci_doreczenia_elektronicznego brak_mozliwosci_doreczenia_hybrydowego")
N("art. 39 § 4", "organ administracji publicznej może doręczyć decyzję w sposób określony w § 3", ORG, UP, "doreczenie_decyzji_w_trybie_paragrafu_3",
  "doreczenie_decyzji decyzja_z_rygorem_natychmiastowej_wykonalnosci_lub_wazny_interes_publiczny", szcz=["art. 39 § 1", "art. 39 § 2"], p="srednia",
  u="Zdanie drugie wyłącza § 1 i § 2 pkt 1.")
N("art. 39^1 pkt 1", "adres do doręczeń elektronicznych wpisany do bazy adresów elektronicznych", ORG, OB, "doreczenie_na_adres_z_bazy_adresow",
  "doreczenie_elektroniczne strona_lub_uczestnik adres_wpisany_do_bazy", p="srednia")
N("art. 39^1 pkt 2", "adres do doręczeń elektronicznych powiązany z kwalifikowaną usługą rejestrowanego doręczenia elektronicznego", ORG, OB,
  "doreczenie_na_adres_powiazany_z_usluga_rejestrowanego_doreczenia", "doreczenie_elektroniczne strona_lub_uczestnik brak_adresu_w_bazie podanie_wniesione_ta_usluga", p="srednia")
N("art. 39^3 § 1", "doręczenie może polegać na doręczeniu wydruku pisma uzyskanego z tego systemu", ORG, UP, "doreczenie_wydruku_pisma_elektronicznego",
  "pismo_wydane_elektronicznie_w_systemie_teleinformatycznym pismo_podpisane_kwalifikowanie")
N("art. 39^3 § 2 pkt 1", "informację, że pismo zostało wydane w postaci elektronicznej", ORG, OB, "zamieszczenie_na_wydruku_informacji_o_postaci_elektronicznej",
  "doreczenie_wydruku_pisma_elektronicznego", p="srednia", u="Wyliczenie treści wydruku ujęte jako obowiązek organu.")
N("art. 39^3 § 2 pkt 2", "identyfikator tego pisma, nadawany przez system teleinformatyczny", ORG, OB, "zamieszczenie_na_wydruku_identyfikatora_pisma",
  "doreczenie_wydruku_pisma_elektronicznego", p="srednia")
N("art. 39^3 § 3", "może zawierać mechanicznie odtwarzany podpis osoby, która podpisała pismo", ORG, UP, "zamieszczenie_na_wydruku_odtworzonego_podpisu",
  "doreczenie_wydruku_pisma_elektronicznego")
N("art. 39^3 § 4", "stanowi dowód tego, co zostało stwierdzone w piśmie wydanym w postaci elektronicznej", OG, DE, "wydruk_jako_dowod_tresci_pisma",
  "doreczenie_wydruku_pisma_elektronicznego")
N("art. 39^4", "do ustalenia dnia doręczenia korespondencji stosuje się przepis art. 42 ustawy z dnia 18 listopada 2020 r. o doręczeniach elektronicznych", ORG, OB,
  "ustalenie_dnia_doreczenia_wedlug_ustawy_o_doreczeniach_elektronicznych", "doreczenie_na_adres_elektroniczny", p="srednia", u="Odesłanie z treścią normatywną (skutek dla terminów).")
N("art. 40 § 1", "Pisma doręcza się stronie, a gdy strona działa przez przedstawiciela – temu przedstawicielowi.", ORG, OB, "doreczenie_pisma_stronie_lub_przedstawicielowi",
  "doreczenie_pisma")
N("art. 40 § 2", "Jeżeli strona ustanowiła pełnomocnika, pisma doręcza się pełnomocnikowi.", ORG, OB, "doreczenie_pisma_pelnomocnikowi",
  "doreczenie_pisma strona_ustanowila_pelnomocnika")
N("art. 40 § 2", "Jeżeli ustanowiono kilku pełnomocników, doręcza się pisma tylko jednemu pełnomocnikowi.", ORG, OB, "doreczenie_pisma_tylko_jednemu_pelnomocnikowi",
  "doreczenie_pisma kilku_pelnomocnikow")
N("art. 40 § 2", "Strona może wskazać takiego pełnomocnika.", STR, UP, "wskazanie_pelnomocnika_do_doreczen", "kilku_pelnomocnikow")
N("art. 40 § 3", "pisma doręcza się wszystkim stronom", ORG, OB, "doreczenie_pisma_wszystkim_stronom",
  "doreczenie_pisma sprawa_wszczeta_podaniem_dwoch_lub_wiecej_stron brak_wskazania_jednej_strony_do_odbioru", p="srednia")
N("art. 40 § 3", "chyba że w podaniu wskazały jedną jako upoważnioną do odbioru pism", STR, UP, "wskazanie_jednej_strony_do_odbioru_pism",
  "sprawa_wszczeta_podaniem_dwoch_lub_wiecej_stron", p="srednia", u="Uprawnienie stron wyłączające regułę doręczania wszystkim.")
N("art. 40 § 4", "jest obowiązana wskazać w Rzeczypospolitej Polskiej pełnomocnika do doręczeń", STR, OB, "wskazanie_pelnomocnika_do_doreczen",
  "strona_bez_miejsca_zamieszkania_lub_siedziby_w_eog brak_pelnomocnika_w_rp brak_dzialania_przez_konsula brak_doreczenia_rejestrowanego_elektronicznego")
N("art. 40 § 5", "przeznaczone dla tej strony pisma pozostawia się w aktach sprawy ze skutkiem doręczenia", ORG, OB, "pozostawienie_pisma_w_aktach_ze_skutkiem_doreczenia",
  "niewskazanie_pelnomocnika_do_doreczen")
N("art. 40 § 5", "Stronę należy o tym pouczyć przy pierwszym doręczeniu.", ORG, OB, "pouczenie_strony_o_skutku_niewskazania_pelnomocnika",
  "pierwsze_doreczenie strona_wymagajaca_pelnomocnika_do_doreczen")
N("art. 41 § 1", "mają obowiązek zawiadomić organ administracji publicznej o każdej zmianie swojego adresu", STR, OB, "zawiadomienie_o_zmianie_adresu",
  "w_toku_postepowania zmiana_adresu")
N("art. 41 § 2", "doręczenie pisma pod dotychczasowym adresem ma skutek prawny", ORG, DE, "skutecznosc_doreczenia_pod_dotychczasowym_adresem",
  "zaniedbanie_obowiazku_zawiadomienia_o_zmianie_adresu")
# --- art. 42-45a ---
N("art. 42 § 1", "Pisma doręcza się osobom fizycznym w ich mieszkaniu lub miejscu pracy", ORG, OB, "doreczenie_osobie_fizycznej_w_mieszkaniu_lub_miejscu_pracy",
  "doreczenie_pisma adresat_osoba_fizyczna", p="srednia", u="Alternatywa z adresem do korespondencji z bazy adresów elektronicznych.")
N("art. 42 § 2", "Pisma mogą być doręczane również w lokalu organu administracji publicznej", ORG, UP, "doreczenie_w_lokalu_organu",
  "doreczenie_pisma brak_przepisu_szczegolnego_przeciwnego")
N("art. 42 § 3", "pisma doręcza się w każdym miejscu, gdzie się adresata zastanie", ORG, OB, "doreczenie_w_miejscu_zastania_adresata",
  "doreczenie_pisma niemoznosc_doreczenia_w_mieszkaniu_lub_lokalu_organu", p="srednia", u="Także w razie koniecznej potrzeby.")
N("art. 43", "pismo doręcza się, za pokwitowaniem, dorosłemu domownikowi, sąsiadowi lub dozorcy domu", ORG, OB, "doreczenie_domownikowi_sasiadowi_lub_dozorcy",
  "doreczenie_pisma nieobecnosc_adresata osoba_podjela_sie_oddania_pisma")
N("art. 43", "O doręczeniu pisma sąsiadowi lub dozorcy zawiadamia się adresata", ORG, OB, "zawiadomienie_adresata_o_doreczeniu_sasiadowi_lub_dozorcy",
  "doreczenie_pisma_sasiadowi_lub_dozorcy")
N("art. 44 § 1 pkt 1", "operator pocztowy w rozumieniu ustawy z dnia 23 listopada 2012 r. – Prawo pocztowe przechowuje pismo przez okres 14 dni w swojej placówce pocztowej",
  PO, OB, "przechowanie_pisma_14_dni_w_placowce", "niemoznosc_doreczenia_pisma doreczenie_przez_operatora_pocztowego")
N("art. 44 § 1 pkt 2", "pismo składa się na okres czternastu dni w urzędzie właściwej gminy (miasta)", ORG, OB, "zlozenie_pisma_na_14_dni_w_urzedzie_gminy",
  "niemoznosc_doreczenia_pisma doreczenie_przez_pracownika_urzedu_gminy_lub_upowaznionego")
N("art. 44 § 2", "Zawiadomienie o pozostawieniu pisma wraz z informacją o możliwości jego odbioru w terminie siedmiu dni", ORG, OB, "umieszczenie_zawiadomienia_o_pozostawieniu_pisma",
  "niemoznosc_doreczenia_pisma", p="srednia", u="Adresat obowiązku zależy od sposobu doręczenia (operator lub urząd); ujęto organ.")
N("art. 44 § 3", "pozostawia się powtórne zawiadomienie o możliwości odbioru przesyłki w terminie nie dłuższym niż czternaście dni od daty pierwszego zawiadomienia", ORG, OB,
  "pozostawienie_powtornego_zawiadomienia", "niepodjecie_przesylki_w_terminie_7_dni", p="srednia")
N("art. 44 § 4", "Doręczenie uważa się za dokonane z upływem ostatniego dnia okresu, o którym mowa w § 1", OG, DE, "domniemane_doreczenie_po_14_dniach",
  "niepodjecie_pisma_w_okresie_awizo")
N("art. 44 § 4", "pismo pozostawia się w aktach sprawy", ORG, OB, "pozostawienie_pisma_w_aktach", "niepodjecie_pisma_w_okresie_awizo")
N("art. 45", "Jednostkom organizacyjnym i organizacjom społecznym doręcza się pisma w lokalu ich siedziby do rąk osób uprawnionych do odbioru pism.", ORG, OB,
  "doreczenie_jednostce_organizacyjnej_w_siedzibie", "doreczenie_pisma adresat_jednostka_organizacyjna_lub_organizacja_spoleczna")
N("art. 45a § 1", "pismo doręcza się osobie fizycznej upoważnionej do reprezentowania adresata", ORG, OB, "doreczenie_osobie_upowaznionej_do_reprezentacji",
  "brak_mozliwosci_doreczenia_w_siedzibie adres_siedziby_nieistniejacy_lub_wykreslony_lub_niezgodny brak_mozliwosci_ustalenia_adresu_siedziby")
N("art. 45a § 2", "pismo doręcza się wszystkim osobom upoważnionym do reprezentowania adresata", ORG, OB, "doreczenie_wszystkim_osobom_reprezentacji_lacznej",
  "reprezentacja_laczna doreczenie_osobie_upowaznionej_do_reprezentacji")
N("art. 45a § 2", "Doręczenie uważa się za dokonane z chwilą najwcześniejszego doręczenia pisma osobie fizycznej upoważnionej do reprezentowania adresata.", OG, DE,
  "chwila_doreczenia_przy_reprezentacji_lacznej", "reprezentacja_laczna doreczenie_osobie_upowaznionej_do_reprezentacji")
N("art. 45a § 3", "pismo pozostawia się w aktach sprawy ze skutkiem doręczenia", ORG, OB, "pozostawienie_pisma_w_aktach_ze_skutkiem_doreczenia",
  "niemoznosc_ustalenia_adresu_osoby_upowaznionej_do_reprezentacji")
N("art. 45a § 4", "Uznanie doręczenia, o którym mowa w § 3, za dokonane następuje z dniem sporządzenia przez organ administracji publicznej adnotacji", OG, DE,
  "chwila_doreczenia_w_aktach_od_adnotacji", "niemoznosc_ustalenia_adresu_osoby_upowaznionej_do_reprezentacji")
N("art. 45a § 5", "Organ administracji publicznej jest obowiązany niezwłocznie sporządzić i utrwalić w aktach sprawy adnotację", ORG, OB,
  "sporzadzenie_adnotacji_o_niemoznosci_ustalenia_adresu", "niemoznosc_ustalenia_adresu_osoby_upowaznionej_do_reprezentacji")
# --- art. 46-49b ---
N("art. 46 § 1", "Odbierający pismo potwierdza doręczenie mu pisma swoim podpisem ze wskazaniem daty doręczenia.", "inny:odbierajacy_pismo", OB, "potwierdzenie_doreczenia_podpisem",
  "odbior_pisma")
N("art. 46 § 2", "doręczający sam stwierdza datę doręczenia oraz wskazuje osobę, która odebrała pismo, i przyczynę braku jej podpisu", "inny:doreczajacy", OB,
  "stwierdzenie_daty_doreczenia_przez_doreczajacego", "odbior_pisma odbierajacy_uchyla_sie_od_potwierdzenia_lub_nie_moze_potwierdzic")
N("art. 47 § 1", "pismo zwraca się nadawcy z adnotacją o odmowie jego przyjęcia i datą odmowy", "inny:doreczajacy", OB, "zwrot_pisma_nadawcy_z_adnotacja_o_odmowie",
  "adresat_odmawia_przyjecia_pisma", p="srednia", u="Adresat obowiązku nieokreślony w tekście (strona bierna).")
N("art. 47 § 1", "Pismo wraz z adnotacją włącza się do akt sprawy.", ORG, OB, "wlaczenie_pisma_z_adnotacja_do_akt", "adresat_odmawia_przyjecia_pisma")
N("art. 47 § 2", "uznaje się, że pismo doręczone zostało w dniu odmowy jego przyjęcia przez adresata", OG, DE, "chwila_doreczenia_przy_odmowie_przyjecia",
  "adresat_odmawia_przyjecia_pisma")
N("art. 48 § 1", "doręcza się przedstawicielowi ustanowionemu w myśl art. 34", ORG, OB, "doreczenie_przedstawicielowi_osoby_nieznanej_z_miejsca_pobytu",
  "doreczenie_pisma adresat_nieznany_z_miejsca_pobytu brak_przedstawiciela_wyznaczonego_przez_sad")
N("art. 48 § 2", "doręcza się w sposób przewidziany w przepisach szczególnych, w umowach i zwyczajach międzynarodowych", ORG, OB,
  "doreczenie_osobie_z_immunitetem_wedlug_przepisow_szczegolnych", "doreczenie_pisma adresat_z_immunitetem_dyplomatycznym_lub_konsularnym")
N("art. 49 § 1", "zawiadomienie stron o decyzjach i innych czynnościach organu administracji publicznej może nastąpić w formie publicznego obwieszczenia", ORG, UP,
  "zawiadomienie_stron_przez_obwieszczenie", "przepis_szczegolny_przewiduje_obwieszczenie")
N("art. 49 § 2", "Dzień, w którym nastąpiło publiczne obwieszczenie, inne publiczne ogłoszenie lub udostępnienie pisma w Biuletynie Informacji Publicznej wskazuje się w treści",
  ORG, OB, "wskazanie_dnia_obwieszczenia", "zawiadomienie_przez_obwieszczenie")
N("art. 49 § 2", "Zawiadomienie uważa się za dokonane po upływie czternastu dni od dnia, w którym nastąpiło publiczne obwieszczenie", OG, DE,
  "chwila_zawiadomienia_po_14_dniach_od_obwieszczenia", "zawiadomienie_przez_obwieszczenie")
N("art. 49a", "organ może dokonywać zawiadomienia o decyzjach i innych czynnościach organu administracji publicznej w formie, o której mowa w art. 49 § 1", ORG, UP,
  "zawiadomienie_przez_obwieszczenie", "wiecej_niz_dwadziescia_stron brak_przypadku_z_art_49", p="srednia")
N("art. 49a", "zawiadomienie jest w takim przypadku skuteczne wobec stron, które zostały na piśmie uprzedzone o zamiarze zawiadamiania ich w określony sposób", OG, DE,
  "skutecznosc_zawiadomienia_wobec_stron_uprzedzonych", "zawiadomienie_przez_obwieszczenie_przy_wielu_stronach brak_odmiennego_przepisu_szczegolnego strona_uprzedzona_na_pismie")
N("art. 49b § 1", "organ, który wydał decyzję lub postanowienie, niezwłocznie, nie później niż w terminie trzech dni od dnia otrzymania wniosku, udostępnia stronie odpis decyzji lub postanowienia",
  ORG, OB, "udostepnienie_odpisu_decyzji_lub_postanowienia", "zawiadomienie_przez_obwieszczenie rozstrzygniecie_podlega_zaskarzeniu wniosek_strony brak_technicznej_niemoznosci_udostepnienia",
  u="Termin: 3 dni.")
N("art. 49b § 2", "organ powiadamia o tym stronę i wskazuje, w jaki sposób lub jakiej formie odpis decyzji lub postanowienia może być niezwłocznie udostępniony", ORG, OB,
  "powiadomienie_strony_o_mozliwym_sposobie_udostepnienia_odpisu", "odpis_nie_moze_byc_udostepniony_w_sposobie_z_wniosku")
# --- art. 50-56 (wezwania) ---
N("art. 50 § 1", "Organ administracji publicznej może wzywać osoby do udziału w podejmowanych czynnościach i do złożenia wyjaśnień lub zeznań osobiście, przez pełnomocnika, na piśmie",
  ORG, UP, "wezwanie_osoby_do_udzialu_i_zlozenia_wyjasnien", "wezwanie_niezbedne_dla_rozstrzygniecia_sprawy_lub_czynnosci_urzedowych")
N("art. 50 § 2", "Organ obowiązany jest dołożyć starań, aby zadośćuczynienie wezwaniu nie było uciążliwe.", ORG, OB, "dolozenie_staran_by_wezwanie_nie_bylo_uciazliwe", "wezwanie_osoby")
N("art. 50 § 3", "organ może dokonać określonej czynności lub przyjąć wyjaśnienie albo przesłuchać osobę wezwaną w miejscu jej pobytu", ORG, UP,
  "dokonanie_czynnosci_w_miejscu_pobytu_wezwanego", "wezwany_nie_moze_sie_stawic_z_powodu_przeszkody pozwalaja_na_to_okolicznosci", p="srednia")
N("art. 51 § 1", "Do osobistego stawienia się wezwany jest obowiązany tylko w obrębie gminy lub miasta, w którym zamieszkuje albo przebywa.", "inny:wezwany", OB,
  "osobiste_stawiennictwo_na_wezwanie", "wezwanie_osoby wezwany_zamieszkuje_lub_przebywa_w_gminie_organu")
N("art. 51 § 2", "Obowiązek osobistego stawiennictwa dotyczy również wezwanego, zamieszkałego lub przebywającego w sąsiedniej gminie albo mieście.", "inny:wezwany", OB,
  "osobiste_stawiennictwo_na_wezwanie", "wezwanie_osoby wezwany_zamieszkuje_lub_przebywa_w_sasiedniej_gminie", p="srednia", u="Rozszerza zakres § 1.")
N("art. 52", "organ administracji publicznej zwraca się do właściwego terenowego organu administracji rządowej lub organu samorządu terytorialnego o wezwanie osoby", ORG, OB,
  "zwrocenie_sie_do_wlasciwego_organu_o_wezwanie_osoby", "w_toku_postepowania osoba_zamieszkuje_lub_przebywa_w_innej_gminie brak_obowiazku_stawiennictwa_przed_organem", p="srednia",
  u="Warunek ograniczający z art. 51 i 53 wnioskowany z systematyki.")
N("art. 52", "Organ prowadzący postępowanie oznaczy zarazem okoliczności będące przedmiotem wyjaśnień lub zeznań albo czynności, jakie mają być dokonane.", ORG, OB,
  "oznaczenie_okolicznosci_wyjasnien_lub_czynnosci", "zwrocenie_sie_do_wlasciwego_organu_o_wezwanie_osoby")
N("art. 53", "Przepisów art. 51 i 52 nie stosuje się w przypadkach, w których charakter sprawy lub czynności wymaga dokonania czynności przed organem administracji publicznej prowadzącym postępowanie.",
  ORG, DE, "wylaczenie_art_51_i_52", "charakter_sprawy_wymaga_czynnosci_przed_organem_prowadzacym", p="srednia", u="Norma wyłączająca; adresat: organ.")
N("art. 54 § 1 pkt 1", "nazwę i adres organu wzywającego", ORG, OB, "wskazanie_w_wezwaniu_organu_wzywajacego", "wezwanie_osoby")
N("art. 54 § 1 pkt 2", "imię i nazwisko wzywanego", ORG, OB, "wskazanie_w_wezwaniu_wzywanego", "wezwanie_osoby")
N("art. 54 § 1 pkt 3", "w jakiej sprawie oraz w jakim charakterze i w jakim celu zostaje wezwany", ORG, OB, "wskazanie_w_wezwaniu_sprawy_charakteru_i_celu", "wezwanie_osoby")
N("art. 54 § 1 pkt 4", "czy wezwany powinien się stawić osobiście lub przez pełnomocnika, czy też może złożyć wyjaśnienie lub zeznanie na piśmie", ORG, OB,
  "wskazanie_w_wezwaniu_sposobu_stawiennictwa", "wezwanie_osoby")
N("art. 54 § 1 pkt 5", "termin, do którego żądanie powinno być spełnione, albo dzień, godzinę i miejsce stawienia się wezwanego lub jego pełnomocnika", ORG, OB,
  "wskazanie_w_wezwaniu_terminu_lub_miejsca_stawiennictwa", "wezwanie_osoby")
N("art. 54 § 1 pkt 6", "skutki prawne niezastosowania się do wezwania", ORG, OB, "wskazanie_w_wezwaniu_skutkow_niezastosowania_sie", "wezwanie_osoby")
N("art. 54 § 1a", "W wezwaniu zawiera się również informacje, o których mowa w art. 13 ust. 1 i 2 rozporządzenia 2016/679", ORG, OB, "zawarcie_w_wezwaniu_informacji_rodo",
  "wezwanie_osoby brak_posiadania_informacji_rodo_przez_wezwanego", p="srednia", u="Zdanie z „chyba że”: odpowiednik fakt 'wezwany_posiada_informacje_rodo' zanegowany.")
N("art. 54 § 2", "Wezwanie powinno być opatrzone podpisem pracownika organu wzywającego, z podaniem imienia, nazwiska i stanowiska służbowego podpisującego.", ORG, OB,
  "opatrzenie_wezwania_podpisem_pracownika", "wezwanie_osoby")
N("art. 55 § 1", "wezwania można dokonać również telefonicznie albo przy użyciu innych środków łączności", ORG, UP, "wezwanie_telefoniczne_lub_innymi_srodkami_lacznosci",
  "wezwanie_osoby sprawa_niecierpiaca_zwloki")
N("art. 55 § 1", "z podaniem danych wymienionych w art. 54 § 1 oraz imienia, nazwiska i stanowiska służbowego pracownika organu wzywającego", ORG, OB,
  "podanie_danych_przy_wezwaniu_telefonicznym", "wezwanie_telefoniczne_lub_innymi_srodkami_lacznosci", p="srednia")
N("art. 55 § 2", "powoduje skutki prawne tylko wtedy, gdy nie ma wątpliwości, że dotarło do adresata we właściwej treści i w odpowiednim terminie", OG, DE,
  "skutecznosc_wezwania_telefonicznego", "wezwanie_telefoniczne_lub_innymi_srodkami_lacznosci brak_watpliwosci_ze_wezwanie_dotarlo_we_wlasciwej_tresci_i_terminie")
N("art. 56 § 1", "Osobie, która stawiła się na wezwanie, przyznaje się koszty podróży i inne należności", ORG, OB, "przyznanie_kosztow_podrozy_i_naleznosci",
  "osoba_stawila_sie_na_wezwanie")
N("art. 56 § 2", "Żądanie przyznania należności należy zgłosić organowi administracji publicznej, przed którym toczy się postępowanie, przed wydaniem decyzji, pod rygorem utraty roszczenia.",
  "inny:osoba_wezwana", OB, "zgloszenie_zadania_przyznania_naleznosci_przed_decyzja", "osoba_stawila_sie_na_wezwanie przed_wydaniem_decyzji")
# --- art. 57-60 (terminy) ---
N("art. 57 § 1", "przy obliczaniu tego terminu nie uwzględnia się dnia, w którym zdarzenie nastąpiło", OG, DE, "poczatek_biegu_terminu_dniowego",
  "termin_w_dniach poczatkiem_terminu_zdarzenie")
N("art. 57 § 1", "Upływ ostatniego z wyznaczonej liczby dni uważa się za koniec terminu.", OG, DE, "koniec_terminu_dniowego", "termin_w_dniach")
N("art. 57 § 2", "Terminy określone w tygodniach kończą się z upływem tego dnia w ostatnim tygodniu, który nazwą odpowiada początkowemu dniowi terminu.", OG, DE,
  "koniec_terminu_tygodniowego", "termin_w_tygodniach")
N("art. 57 § 3", "Terminy określone w miesiącach kończą się z upływem tego dnia w ostatnim miesiącu, który odpowiada początkowemu dniowi terminu", OG, DE,
  "koniec_terminu_miesiecznego", "termin_w_miesiacach")
N("art. 57 § 3a", "Terminy określone w latach kończą się z upływem tego dnia w ostatnim roku, który odpowiada początkowemu dniowi terminu", OG, DE,
  "koniec_terminu_rocznego", "termin_w_latach")
N("art. 57 § 4", "termin upływa następnego dnia, który nie jest dniem wolnym od pracy ani sobotą", OG, DE, "przesuniecie_konca_terminu_z_dnia_wolnego",
  "koniec_terminu_przypada_na_dzien_wolny_lub_sobote")
N("art. 57 § 5 pkt 1", "wysłane na adres do doręczeń elektronicznych organu administracji publicznej, a nadawca otrzymał dowód otrzymania", OG, DE,
  "zachowanie_terminu_przez_wyslanie_elektroniczne", "pismo_wyslane_przed_uplywem_terminu nadawca_otrzymal_dowod_otrzymania", p="srednia", u="Pkt 1-6: alternatywne zdarzenia zachowujące termin.")
N("art. 57 § 5 pkt 2", "nadane w polskiej placówce pocztowej operatora wyznaczonego", OG, DE, "zachowanie_terminu_przez_nadanie_w_placowce_pocztowej",
  "pismo_nadane_przed_uplywem_terminu", p="srednia")
N("art. 57 § 5 pkt 3", "złożone w polskim urzędzie konsularnym", OG, DE, "zachowanie_terminu_przez_zlozenie_w_urzedzie_konsularnym", "pismo_zlozone_przed_uplywem_terminu", p="srednia")
N("art. 57 § 5 pkt 4", "złożone przez żołnierza w dowództwie jednostki wojskowej", OG, DE, "zachowanie_terminu_przez_zlozenie_w_dowodztwie_jednostki",
  "pismo_zlozone_przed_uplywem_terminu zlozone_przez_zolnierza", p="srednia")
N("art. 57 § 5 pkt 5", "złożone przez członka załogi statku morskiego kapitanowi statku", OG, DE, "zachowanie_terminu_przez_zlozenie_kapitanowi_statku",
  "pismo_zlozone_przed_uplywem_terminu zlozone_przez_czlonka_zalogi", p="srednia")
N("art. 57 § 5 pkt 6", "złożone przez osobę pozbawioną wolności w administracji zakładu karnego", OG, DE, "zachowanie_terminu_przez_zlozenie_w_zakladzie_karnym",
  "pismo_zlozone_przed_uplywem_terminu zlozone_przez_osobe_pozbawiona_wolnosci", p="srednia")
N("art. 58 § 1", "należy przywrócić termin na prośbę zainteresowanego, jeżeli uprawdopodobni, że uchybienie nastąpiło bez jego winy", ORG, OB, "przywrocenie_terminu",
  "uchybienie_terminu prosba_zainteresowanego uchybienie_bez_winy_uprawdopodobnione")
N("art. 58 § 2", "Prośbę o przywrócenie terminu należy wnieść w ciągu siedmiu dni od dnia ustania przyczyny uchybienia terminu.", "inny:zainteresowany", OB,
  "wniesienie_prosby_o_przywrocenie_terminu_w_7_dni", "uchybienie_terminu ustanie_przyczyny_uchybienia")
N("art. 58 § 2", "Jednocześnie z wniesieniem prośby należy dopełnić czynności, dla której określony był termin.", "inny:zainteresowany", OB,
  "dopelnienie_czynnosci_wraz_z_prosba_o_przywrocenie", "wniesienie_prosby_o_przywrocenie_terminu")
N("art. 58 § 3", "Przywrócenie terminu do złożenia prośby przewidzianej w § 2 jest niedopuszczalne.", ORG, ZA, "przywrocenie_terminu_do_zlozenia_prosby_o_przywrocenie",
  "uchybienie_terminu_prosby_o_przywrocenie")
N("art. 59 § 1", "O przywróceniu terminu postanawia właściwy w sprawie organ administracji publicznej.", ORG, KO, "postanowienie_o_przywroceniu_terminu", "prosba_o_przywrocenie_terminu")
N("art. 59 § 1", "Od postanowienia o odmowie przywrócenia terminu służy zażalenie.", STR, UP, "zazalenie_na_odmowe_przywrocenia_terminu", "postanowienie_o_odmowie_przywrocenia_terminu")
N("art. 59 § 2", "O przywróceniu terminu do wniesienia odwołania lub zażalenia postanawia ostatecznie organ właściwy do rozpatrzenia odwołania lub zażalenia.", ORG, KO,
  "ostateczne_postanowienie_o_przywroceniu_terminu_do_odwolania_lub_zazalenia", "prosba_o_przywrocenie_terminu_do_odwolania_lub_zazalenia", szcz=["art. 59 § 1"])
N("art. 60", "organ administracji publicznej na żądanie strony może wstrzymać wykonanie decyzji lub postanowienia", ORG, UP, "wstrzymanie_wykonania_decyzji_lub_postanowienia",
  "przed_rozpatrzeniem_prosby_o_przywrocenie_terminu_do_odwolania_lub_zazalenia zadanie_strony")
# --- art. 61-66a ---
N("art. 61 § 1", "Postępowanie administracyjne wszczyna się na żądanie strony lub z urzędu.", ORG, DE, "wszczecie_postepowania_na_zadanie_lub_z_urzedu", "wszczecie_postepowania")
N("art. 61 § 2", "Organ administracji publicznej może ze względu na szczególnie ważny interes strony wszcząć z urzędu postępowanie także w sprawie, w której przepis prawa wymaga wniosku strony.",
  ORG, UP, "wszczecie_z_urzedu_postepowania_wymagajacego_wniosku", "szczegolnie_wazny_interes_strony")
N("art. 61 § 2", "Organ obowiązany jest uzyskać na to zgodę strony w toku postępowania", ORG, OB, "uzyskanie_zgody_strony_na_wszczecie_z_urzedu", "wszczecie_z_urzedu_postepowania_wymagajacego_wniosku")
N("art. 61 § 2", "a w razie nieuzyskania zgody – postępowanie umorzyć", ORG, OB, "umorzenie_postepowania", "wszczecie_z_urzedu_postepowania_wymagajacego_wniosku brak_zgody_strony")
N("art. 61 § 3", "Datą wszczęcia postępowania na żądanie strony jest dzień doręczenia żądania organowi administracji publicznej.", OG, DE, "data_wszczecia_postepowania_na_zadanie",
  "wszczecie_postepowania_na_zadanie_strony brak_wniesienia_elektronicznego", szcz=["art. 61 § 3a"], p="srednia")
N("art. 61 § 3a", "Datą wszczęcia postępowania na żądanie strony wniesione drogą elektroniczną jest dzień wystawienia dowodu otrzymania", OG, DE, "data_wszczecia_postepowania_wniesionego_elektronicznie",
  "wszczecie_postepowania_na_zadanie_strony wniesienie_elektroniczne")
N("art. 61 § 4", "O wszczęciu postępowania z urzędu lub na żądanie jednej ze stron należy zawiadomić wszystkie osoby będące stronami w sprawie.", ORG, OB, "zawiadomienie_stron_o_wszczeciu_postepowania",
  "wszczecie_postepowania_z_urzedu_lub_na_zadanie_jednej_ze_stron")
N("art. 61 § 5", "Organ administracji publicznej przekazuje informacje, o których mowa w art. 13 ust. 1 i 2 rozporządzenia 2016/679, przy pierwszej czynności skierowanej do strony", ORG, OB,
  "przekazanie_stronie_informacji_rodo", "pierwsza_czynnosc_skierowana_do_strony brak_posiadania_informacji_rodo_przez_strone")
N("art. 61a § 1", "organ administracji publicznej wydaje postanowienie o odmowie wszczęcia postępowania", ORG, OB, "wydanie_postanowienia_o_odmowie_wszczecia_postepowania",
  "zadanie_wniesione_przez_osobe_niebedaca_strona_lub_inna_uzasadniona_przyczyna_braku_wszczecia")
N("art. 61a § 2", "Na postanowienie, o którym mowa w § 1, służy zażalenie.", STR, UP, "zazalenie_na_odmowe_wszczecia_postepowania", "postanowienie_o_odmowie_wszczecia_postepowania")
N("art. 62", "można wszcząć i prowadzić jedno postępowanie dotyczące więcej niż jednej strony", ORG, UP, "prowadzenie_jednego_postepowania_dla_wielu_stron",
  "prawa_lub_obowiazki_z_tego_samego_stanu_faktycznego_i_podstawy_prawnej ten_sam_organ_wlasciwy")
N("art. 63 § 1", "Podania (żądania, wyjaśnienia, odwołania, zażalenia) wnosi się na piśmie, za pomocą telefaksu lub ustnie do protokołu.", STR, OB, "wniesienie_podania_pismem_faksem_lub_do_protokolu",
  "wniesienie_podania", p="srednia", u="Strona bierna; adresat strony lub wnoszący, ujęto stronę.")
N("art. 63 § 1", "Podania utrwalone w postaci elektronicznej wnosi się na adres do doręczeń elektronicznych lub za pośrednictwem konta w systemie teleinformatycznym organu administracji publicznej.",
  STR, OB, "wniesienie_podania_elektronicznego_na_adres_lub_konto", "wniesienie_podania podanie_w_postaci_elektronicznej", p="srednia")
N("art. 63 § 1", "podania wniesione na adres poczty elektronicznej organu administracji publicznej pozostawia się bez rozpoznania", ORG, OB, "pozostawienie_bez_rozpoznania_podania_na_poczte_elektroniczna",
  "podanie_wniesione_na_adres_poczty_elektronicznej_organu brak_odmiennych_przepisow_odrebnych")
N("art. 63 § 2", "Podanie powinno zawierać co najmniej wskazanie osoby, od której pochodzi, jej adres", STR, OB, "wskazanie_w_podaniu_osoby_i_adresu", "wniesienie_podania")
N("art. 63 § 2", "i żądanie oraz czynić zadość innym wymaganiom ustalonym w przepisach szczególnych", STR, OB, "zawarcie_w_podaniu_zadania_i_spelnienie_wymagan_szczegolnych", "wniesienie_podania")
N("art. 63 § 3", "Podanie wniesione na piśmie albo ustnie do protokołu powinno być podpisane przez wnoszącego", STR, OB, "podpisanie_podania_przez_wnoszacego",
  "podanie_na_pismie_lub_ustnie_do_protokolu")
N("art. 63 § 3", "podanie lub protokół podpisuje za nią inna osoba przez nią upoważniona, czyniąc o tym wzmiankę obok podpisu", "inny:osoba_upowazniona_przez_wnoszacego", OB,
  "podpisanie_podania_za_wnoszacego_z_wzmianka", "wnoszacy_nie_moze_lub_nie_umie_podpisac")
N("art. 63 § 3a", "zawiera dane w ustalonym formacie, zawartym we wzorze podania określonym w odrębnych przepisach", STR, OB, "zawarcie_w_podaniu_danych_wedlug_wzoru",
  "podanie_wniesione_elektronicznie przepisy_nakazuja_wzor_podania")
N("art. 63 § 4", "Organ administracji publicznej jest obowiązany potwierdzić wniesienie podania, jeżeli wnoszący tego zażąda.", ORG, OB, "potwierdzenie_wniesienia_podania", "zadanie_wnoszacego_potwierdzenia")
N("art. 64 § 1", "podanie pozostawia się bez rozpoznania", ORG, OB, "pozostawienie_podania_bez_rozpoznania",
  "brak_adresu_wnoszacego_w_podaniu brak_mozliwosci_ustalenia_adresu_z_posiadanych_danych")
N("art. 64 § 2", "należy wezwać wnoszącego do usunięcia braków w wyznaczonym terminie, nie krótszym niż siedem dni", ORG, OB, "wezwanie_do_usuniecia_brakow_podania",
  "podanie_nie_spelnia_wymagan_prawa", u="Termin nie krótszy niż 7 dni.")
N("art. 64 § 2", "z pouczeniem, że nieusunięcie tych braków spowoduje pozostawienie podania bez rozpoznania", ORG, OB, "pouczenie_o_skutku_nieusuniecia_brakow",
  "wezwanie_do_usuniecia_brakow_podania")
N("art. 65 § 1", "niezwłocznie przekazuje je do organu właściwego, zawiadamiając jednocześnie o tym wnoszącego podanie", ORG, OB, "przekazanie_podania_organowi_wlasciwemu",
  "podanie_wniesione_do_organu_niewlasciwego")
N("art. 65 § 1", "Zawiadomienie o przekazaniu powinno zawierać uzasadnienie.", ORG, OB, "uzasadnienie_zawiadomienia_o_przekazaniu", "przekazanie_podania_organowi_wlasciwemu")
N("art. 65 § 1a", "Zawiadomienie o przekazaniu sprawy zawiera również informacje, o których mowa w art. 13 ust. 1 i 2 rozporządzenia 2016/679", ORG, OB, "zawarcie_w_zawiadomieniu_o_przekazaniu_informacji_rodo",
  "przekazanie_podania_organowi_wlasciwemu brak_posiadania_informacji_rodo_przez_wnoszacego", p="srednia")
N("art. 65 § 2", "Podanie wniesione do organu niewłaściwego przed upływem przepisanego terminu uważa się za wniesione z zachowaniem terminu.", OG, DE,
  "zachowanie_terminu_przez_wniesienie_do_organu_niewlasciwego", "podanie_wniesione_do_organu_niewlasciwego_przed_uplywem_terminu")
N("art. 66 § 1", "organ administracji publicznej, do którego podanie wniesiono, uczyni przedmiotem rozpoznania sprawy należące do jego właściwości", ORG, OB,
  "rozpoznanie_spraw_nalezacych_do_wlasciwosci_organu", "podanie_dotyczy_kilku_spraw_roznych_organow")
N("art. 66 § 1", "Równocześnie zawiadomi wnoszącego podanie, że w sprawach innych powinien wnieść odrębne podanie do właściwego organu", ORG, OB,
  "zawiadomienie_o_koniecznosci_odrebnego_podania", "podanie_dotyczy_kilku_spraw_roznych_organow")
N("art. 66 § 2", "uważa się za złożone w dniu wniesienia pierwszego podania", OG, DE, "zachowanie_terminu_przez_odrebne_podanie",
  "odrebne_podanie_zlozone_zgodnie_z_zawiadomieniem odrebne_podanie_zlozone_w_14_dni_od_doreczenia_zawiadomienia")
N("art. 66 § 3", "organ, do którego podanie wniesiono, zwraca je wnoszącemu", ORG, OB, "zwrot_podania_wnoszacemu",
  "podanie_wniesione_do_organu_niewlasciwego brak_mozliwosci_ustalenia_organu_wlasciwego_lub_wlasciwy_sad_powszechny")
N("art. 66 § 3", "Zwrot podania następuje w drodze postanowienia, na które służy zażalenie.", ORG, OB, "zwrot_podania_w_drodze_postanowienia", "zwrot_podania_wnoszacemu")
N("art. 66 § 4", "Organ nie może jednak zwrócić podania z tej przyczyny, że właściwym w sprawie jest sąd powszechny, jeżeli w tej sprawie sąd uznał się już za niewłaściwy.", ORG, ZA,
  "zwrot_podania_wnoszacemu", "wlasciwy_sad_powszechny sad_uznal_sie_juz_za_niewlasciwy", wyj=["art. 66 § 3"])
N("art. 66a § 1", "W aktach sprawy zakłada się metrykę sprawy.", ORG, OB, "zalozenie_metryki_sprawy", "postepowanie_administracyjne")
N("art. 66a § 3", "i jest na bieżąco aktualizowana", ORG, OB, "biezaca_aktualizacja_metryki_sprawy", "metryka_sprawy_zalozona")
