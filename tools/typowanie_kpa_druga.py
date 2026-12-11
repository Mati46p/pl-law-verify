"""Reczne typowanie norm: Kodeks postepowania administracyjnego, doreczenia, wezwania, terminy (art. 39-66), tekst jednolity DU/2025/1691.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/kpa_probka.json (Refs #41). Typowana od zera, bez wgladu w pierwsze typowanie (tools/typowanie_kpa.py).

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kpa_doreczenia_terminy_druga.json"
KATALOG = "data/norms_druga"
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
N("art. 39 § 2", "organ administracji publicznej doręcza pisma za pokwitowaniem", ORG, OB, "doreczac_pisma_za_pokwitowaniem", "brak_mozliwosci_doreczenia_na_adres_do_doreczen_elektronicznych")
N("art. 39^1 pkt 2", "adres do doręczeń elektronicznych powiązany z kwalifikowaną usługą rejestrowanego doręczenia elektronicznego, za pomocą której wniesiono podanie", ORG, OB, "doreczac_pisma_na_adres_powiazany_z_usluga_rde_podania", "doreczenie_na_adres_do_doreczen_elektronicznych adres_strony_nie_wpisany_do_bazy_adresow")
N("art. 39^3 § 1", "doręczenie może polegać na doręczeniu wydruku pisma uzyskanego z tego systemu", ORG, UP, "doreczyc_wydruk_pisma_elektronicznego", "pismo_wydane_elektronicznie_w_systemie_teleinformatycznym pismo_opatrzone_podpisem_lub_pieczecia_elektroniczna")
N("art. 39^3 § 2", "Wydruk pisma, o którym mowa w § 1, zawiera", ORG, OB, "zamiescic_w_wydruku_informacje_o_formie_elektronicznej_i_identyfikator", "doreczenie_wydruku_pisma_elektronicznego")
N("art. 39^3 § 4", "Wydruk pisma, o którym mowa w § 1, stanowi dowód tego, co zostało stwierdzone w piśmie wydanym w postaci elektronicznej", OG, DE, "wydruk_pisma_stanowi_dowod_tresci_pisma_elektronicznego", "doreczenie_wydruku_pisma_elektronicznego")
N("art. 40 § 3", "pisma doręcza się wszystkim stronom", ORG, OB, "doreczac_pisma_wszystkim_stronom", "sprawa_wszczeta_podaniem_dwoch_lub_wiecej_stron brak_wskazania_w_podaniu_jednej_strony_do_odbioru_pism")
N("art. 45a § 1", "pismo doręcza się osobie fizycznej upoważnionej do reprezentowania adresata", ORG, OB, "doreczyc_pismo_osobie_upowaznionej_do_reprezentowania_adresata", "brak_mozliwosci_doreczenia_jednostce_organizacyjnej_z_powodu_adresu_siedziby brak_mozliwosci_ustalenia_adresu_siedziby")
N("art. 45a § 2", "pismo doręcza się wszystkim osobom upoważnionym do reprezentowania adresata", ORG, OB, "doreczyc_pismo_wszystkim_osobom_upowaznionym", "reprezentacja_laczna_z_innymi_osobami_fizycznymi")
N("art. 45a § 2", "Doręczenie uważa się za dokonane z chwilą najwcześniejszego doręczenia pisma osobie fizycznej upoważnionej do reprezentowania adresata", OG, DE, "doreczenie_dokonane_z_chwila_najwczesniejszego_doreczenia", "reprezentacja_laczna_z_innymi_osobami_fizycznymi")
N("art. 45a § 3", "pismo pozostawia się w aktach sprawy ze skutkiem doręczenia", ORG, OB, "pozostawic_pismo_w_aktach_ze_skutkiem_doreczenia", "brak_mozliwosci_ustalenia_adresu_osoby_upowaznionej_do_reprezentowania_adresata")
N("art. 45a § 4", "Uznanie doręczenia, o którym mowa w § 3, za dokonane następuje z dniem sporządzenia przez organ administracji publicznej adnotacji o niemożności ustalenia adresu osoby fizycznej upoważnionej do reprezentowania adresata", OG, DE, "uznanie_doreczenia_za_dokonane_z_dniem_adnotacji", "pismo_pozostawione_w_aktach_ze_skutkiem_doreczenia")
N("art. 46 § 2", "doręczający sam stwierdza datę doręczenia oraz wskazuje osobę, która odebrała pismo, i przyczynę braku jej podpisu", "inny:doreczajacy", OB, "stwierdzic_date_doreczenia_osobe_odbierajaca_i_przyczyne_braku_podpisu", "odbierajacy_uchyla_sie_od_potwierdzenia_doreczenia_lub_nie_moze_go_potwierdzic")
N("art. 48 § 2", "Pisma kierowane do osób korzystających ze szczególnych uprawnień wynikających z immunitetu dyplomatycznego lub konsularnego doręcza się w sposób przewidziany w przepisach szczególnych, w umowach i zwyczajach międzynarodowych", ORG, OB, "doreczac_w_sposob_przewidziany_w_przepisach_szczegolnych_i_umowach_miedzynarodowych", "adresat_korzysta_z_immunitetu_dyplomatycznego_lub_konsularnego")
N("art. 49 § 2", "Dzień, w którym nastąpiło publiczne obwieszczenie, inne publiczne ogłoszenie lub udostępnienie pisma w Biuletynie Informacji Publicznej wskazuje się w treści tego obwieszczenia, ogłoszenia lub w Biuletynie Informacji Publicznej", ORG, OB, "wskazac_dzien_obwieszczenia_ogloszenia_lub_udostepnienia_w_bip", "zawiadomienie_przez_obwieszczenie_ogloszenie_lub_bip")
N("art. 49 § 2", "Zawiadomienie uważa się za dokonane po upływie czternastu dni od dnia, w którym nastąpiło publiczne obwieszczenie, inne publiczne ogłoszenie lub udostępnienie pisma w Biuletynie Informacji Publicznej", OG, DE, "zawiadomienie_dokonane_po_14_dniach_od_obwieszczenia", "zawiadomienie_przez_obwieszczenie_ogloszenie_lub_bip")
N("art. 51 § 1", "Do osobistego stawienia się wezwany jest obowiązany tylko w obrębie gminy lub miasta, w którym zamieszkuje albo przebywa", "inny:wezwany", OB, "stawic_sie_osobiscie", "wezwanie_do_osobistego_stawienia_sie miejsce_w_obrebie_gminy_lub_miasta_zamieszkania_lub_pobytu")
N("art. 54 § 1", "W wezwaniu należy wskazać", ORG, OB, "wskazac_w_wezwaniu_wymagane_elementy", "wezwanie")
N("art. 54 § 1 pkt 3", "w jakiej sprawie oraz w jakim charakterze i w jakim celu zostaje wezwany", ORG, OB, "wskazac_w_wezwaniu_sprawe_charakter_i_cel", "wezwanie")
N("art. 54 § 1 pkt 4", "czy wezwany powinien się stawić osobiście lub przez pełnomocnika, czy też może złożyć wyjaśnienie lub zeznanie na piśmie", ORG, OB, "wskazac_w_wezwaniu_forme_stawiennictwa_lub_zlozenia_wyjasnien", "wezwanie")
N("art. 54 § 1 pkt 6", "skutki prawne niezastosowania się do wezwania", ORG, OB, "wskazac_w_wezwaniu_skutki_prawne_niezastosowania_sie", "wezwanie")
N("art. 55 § 2", "Wezwanie dokonane w sposób określony w § 1 powoduje skutki prawne tylko wtedy, gdy nie ma wątpliwości, że dotarło do adresata we właściwej treści i w odpowiednim terminie", OG, DE, "wezwanie_telefoniczne_wywoluje_skutki_prawne_tylko_bez_watpliwosci_co_do_dotarcia", "wezwanie_telefoniczne_lub_innymi_srodkami_lacznosci")
N("art. 56 § 1", "Osobie, która stawiła się na wezwanie, przyznaje się koszty podróży i inne należności", ORG, OB, "przyznac_koszty_podrozy_i_inne_naleznosci", "osoba_stawila_sie_na_wezwanie")
N("art. 56 § 1", "Dotyczy to również kosztów osobistego stawiennictwa stron, gdy postępowanie zostało wszczęte z urzędu albo gdy strona bez swojej winy została błędnie wezwana do stawienia się", ORG, OB, "przyznac_koszty_osobistego_stawiennictwa_stron", "postepowanie_wszczete_z_urzedu_lub_strona_bez_winy_blednie_wezwana")
N("art. 56 § 2", "Żądanie przyznania należności należy zgłosić organowi administracji publicznej, przed którym toczy się postępowanie, przed wydaniem decyzji, pod rygorem utraty roszczenia", "inny:osoba_wezwana", OB, "zglosic_zadanie_przyznania_naleznosci_przed_wydaniem_decyzji", "przed_wydaniem_decyzji", u="Rygor utraty roszczenia.")
N("art. 57 § 2", "Terminy określone w tygodniach kończą się z upływem tego dnia w ostatnim tygodniu, który nazwą odpowiada początkowemu dniowi terminu", OG, DE, "koniec_terminu_okreslonego_w_tygodniach", "termin_okreslony_w_tygodniach")
N("art. 57 § 3", "Terminy określone w miesiącach kończą się z upływem tego dnia w ostatnim miesiącu, który odpowiada początkowemu dniowi terminu, a gdyby takiego dnia w ostatnim miesiącu nie było – w ostatnim dniu tego miesiąca", OG, DE, "koniec_terminu_okreslonego_w_miesiacach", "termin_okreslony_w_miesiacach")
N("art. 57 § 5 pkt 1", "wysłane na adres do doręczeń elektronicznych organu administracji publicznej, a nadawca otrzymał dowód otrzymania", OG, DE, "termin_zachowany_przez_wyslanie_na_adres_do_doreczen_elektronicznych_organu", "przed_uplywem_terminu nadawca_otrzymal_dowod_otrzymania")
N("art. 57 § 5 pkt 4", "złożone przez żołnierza w dowództwie jednostki wojskowej", OG, DE, "termin_zachowany_przez_zlozenie_w_dowodztwie_jednostki_wojskowej", "przed_uplywem_terminu pismo_zlozone_przez_zolnierza")
N("art. 57 § 5 pkt 5", "złożone przez członka załogi statku morskiego kapitanowi statku", OG, DE, "termin_zachowany_przez_zlozenie_kapitanowi_statku", "przed_uplywem_terminu pismo_zlozone_przez_czlonka_zalogi_statku_morskiego")
N("art. 58 § 1", "należy przywrócić termin na prośbę zainteresowanego, jeżeli uprawdopodobni, że uchybienie nastąpiło bez jego winy", ORG, OB, "przywrocic_termin", "uchybienie_terminu prosba_zainteresowanego uprawdopodobnienie_braku_winy")
N("art. 59 § 2", "O przywróceniu terminu do wniesienia odwołania lub zażalenia postanawia ostatecznie organ właściwy do rozpatrzenia odwołania lub zażalenia", ORG, KO, "postanowic_ostatecznie_o_przywroceniu_terminu_do_wniesienia_odwolania_lub_zazalenia", "termin_do_wniesienia_odwolania_lub_zazalenia")
N("art. 60", "organ administracji publicznej na żądanie strony może wstrzymać wykonanie decyzji lub postanowienia", ORG, UP, "wstrzymac_wykonanie_decyzji_lub_postanowienia", "zadanie_strony przed_rozpatrzeniem_prosby_o_przywrocenie_terminu_do_wniesienia_odwolania_lub_zazalenia")
N("art. 61 § 2", "Organ administracji publicznej może ze względu na szczególnie ważny interes strony wszcząć z urzędu postępowanie także w sprawie, w której przepis prawa wymaga wniosku strony", ORG, UP, "wszczac_z_urzedu_postepowanie_wymagajace_wniosku_strony", "szczegolnie_wazny_interes_strony")
N("art. 61 § 2", "Organ obowiązany jest uzyskać na to zgodę strony w toku postępowania", ORG, OB, "uzyskac_zgode_strony_w_toku_postepowania", "postepowanie_wszczete_z_urzedu_mimo_wymogu_wniosku_strony")
N("art. 61 § 2", "w razie nieuzyskania zgody – postępowanie umorzyć", ORG, OB, "umorzyc_postepowanie", "brak_zgody_strony postepowanie_wszczete_z_urzedu_mimo_wymogu_wniosku_strony")
N("art. 61 § 4", "O wszczęciu postępowania z urzędu lub na żądanie jednej ze stron należy zawiadomić wszystkie osoby będące stronami w sprawie", ORG, OB, "zawiadomic_wszystkie_strony_o_wszczeciu_postepowania", "postepowanie_wszczete_z_urzedu_lub_na_zadanie_jednej_ze_stron")
N("art. 61 § 5", "Organ administracji publicznej przekazuje informacje, o których mowa w art. 13 ust. 1 i 2 rozporządzenia 2016/679, przy pierwszej czynności skierowanej do strony", ORG, OB, "przekazac_informacje_rodo_przy_pierwszej_czynnosci", "brak_posiadania_informacji_przez_strone_lub_zmiana_ich_zakresu_lub_tresci")
N("art. 63 § 2", "Podanie powinno zawierać co najmniej wskazanie osoby, od której pochodzi, jej adres, również w przypadku złożenia podania w postaci elektronicznej, i żądanie", "inny:wnoszacy_podanie", OB, "zawrzec_w_podaniu_osobe_adres_i_zadanie", "podanie")
N("art. 66 § 1", "organ administracji publicznej, do którego podanie wniesiono, uczyni przedmiotem rozpoznania sprawy należące do jego właściwości", ORG, OB, "rozpoznac_sprawy_nalezace_do_wlasciwosci_organu", "podanie_dotyczy_kilku_spraw_dla_roznych_organow")
N("art. 66 § 1", "Równocześnie zawiadomi wnoszącego podanie, że w sprawach innych powinien wnieść odrębne podanie do właściwego organu, i poinformuje go o treści § 2", ORG, OB, "zawiadomic_wnoszacego_o_odrebnym_podaniu_i_poinformowac_o_art_66_par_2", "podanie_dotyczy_kilku_spraw_dla_roznych_organow")
N("art. 66 § 2", "Odrębne podanie złożone zgodnie z zawiadomieniem, o którym mowa w § 1, w terminie czternastu dni od daty doręczenia zawiadomienia uważa się za złożone w dniu wniesienia pierwszego podania", OG, DE, "odrebne_podanie_uwazane_za_zlozone_w_dniu_pierwszego_podania", "podanie_zlozone_zgodnie_z_zawiadomieniem termin_14_dni_od_doreczenia_zawiadomienia")
N("art. 66a § 1", "W aktach sprawy zakłada się metrykę sprawy", ORG, OB, "zalozyc_metryke_sprawy", "")
N("art. 66a § 2", "W treści metryki sprawy wskazuje się wszystkie osoby, które uczestniczyły w podejmowaniu czynności w postępowaniu administracyjnym oraz określa się wszystkie podejmowane przez te osoby czynności", ORG, OB, "wskazac_w_metryce_osoby_i_czynnosci", "metryka_sprawy")
N("art. 66a § 5", "Minister właściwy do spraw administracji publicznej określa, w drodze rozporządzenia, rodzaje spraw, w których obowiązek prowadzenia metryki sprawy jest wyłączony", "inny:minister_wlasciwy_do_spraw_administracji_publicznej", KO, "okreslic_rozporzadzeniem_rodzaje_spraw_wylaczone_z_metryki", "nieproporcjonalnosc_nakladu_do_prostego_i_powtarzalnego_charakteru_spraw")
N("art. 44 § 4", "Doręczenie uważa się za dokonane z upływem ostatniego dnia okresu, o którym mowa w § 1", OG, DE, "doreczenie_dokonane_z_uplywem_okresu_przechowywania_pisma", "niepodjecie_pisma_w_okresie_awizo")
N("art. 44 § 4", "a pismo pozostawia się w aktach sprawy", ORG, OB, "pozostawic_pismo_w_aktach_sprawy", "doreczenie_uznane_za_dokonane_po_awizo")
