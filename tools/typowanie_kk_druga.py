"""Reczne typowanie norm: Kodeks karny, zasady odpowiedzialnosci karnej i kary (art. 1-44), tekst jednolity DU/2026/1342.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/kk_probka.json (Refs #41). Typowana od zera, bez wgladu w pierwsze typowanie (tools/typowanie_kk.py).

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
"""

PLIK = "kk_zasady_kary_druga.json"
KATALOG = "data/norms_druga"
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
N("art. 1 § 3", "Nie popełnia przestępstwa sprawca czynu zabronionego, jeżeli nie można mu przypisać winy w czasie czynu", SP, DE,
  "brak_przestepstwa", "czyn_zabroniony brak_mozliwosci_przypisania_winy_w_czasie_czynu")
N("art. 2", "Odpowiedzialności karnej za przestępstwo skutkowe popełnione przez zaniechanie podlega ten tylko, na kim ciążył prawny, szczególny obowiązek zapobiegnięcia skutkowi",
  SP, DE, "odpowiedzialnosc_za_przestepstwo_skutkowe_przez_zaniechanie", "przestepstwo_skutkowe_przez_zaniechanie prawny_szczegolny_obowiazek_zapobiegniecia_skutkowi")
N("art. 4 § 1", "stosuje się ustawę nową", SA, OB, "stosowanie_ustawy_nowej", "zmiana_ustawy_miedzy_czynem_a_orzekaniem")
N("art. 4 § 1", "należy stosować ustawę obowiązującą poprzednio, jeżeli jest względniejsza dla sprawcy", SA, OB, "stosowanie_ustawy_poprzedniej",
  "zmiana_ustawy_miedzy_czynem_a_orzekaniem ustawa_poprzednia_wzgledniejsza_dla_sprawcy", wyj=["art. 4 § 1#1"])
N("art. 5", "Ustawę karną polską stosuje się do sprawcy, który popełnił czyn zabroniony na terytorium Rzeczypospolitej Polskiej, jak również na polskim statku wodnym lub powietrznym",
  SA, OB, "stosowanie_polskiej_ustawy_karnej", "czyn_zabroniony_na_terytorium_RP_lub_polskim_statku brak_odmiennej_umowy_miedzynarodowej")
N("art. 7 § 3", "Występkiem jest czyn zabroniony zagrożony grzywną powyżej 30 stawek dziennych albo powyżej 5000 złotych, karą ograniczenia wolności przekraczającą miesiąc albo karą pozbawienia wolności przekraczającą miesiąc",
  OG, DE, "kwalifikacja_czynu_jako_wystepek", "czyn_zabroniony_zagrozony_grzywna_powyzej_30_stawek_lub_ograniczeniem_lub_pozbawieniem_wolnosci_powyzej_miesiaca")
N("art. 9 § 2", "Czyn zabroniony popełniony jest nieumyślnie, jeżeli sprawca nie mając zamiaru jego popełnienia, popełnia go jednak na skutek niezachowania ostrożności wymaganej w danych okolicznościach",
  SP, DE, "nieumyslnosc_czynu", "brak_zamiaru niezachowanie_ostroznosci_wymaganej mozliwosc_przewidzenia_popelnienia")
N("art. 9 § 3", "Sprawca ponosi surowszą odpowiedzialność, którą ustawa uzależnia od określonego następstwa czynu zabronionego, jeżeli następstwo to przewidywał albo mógł przewidzieć",
  SP, DE, "surowsza_odpowiedzialnosc_za_nastepstwo_czynu", "ustawa_uzalezniajaca_surowsza_odpowiedzialnosc_od_nastepstwa sprawca_przewidywal_lub_mogl_przewidziec_nastepstwo")
N("art. 11 § 3", "sąd wymierza karę na podstawie przepisu przewidującego karę najsurowszą", SA, OB, "wymierzenie_kary_z_przepisu_najsurowszego", "zbieg_przepisow_przy_jednym_czynie")
N("art. 11 § 3", "co nie stoi na przeszkodzie orzeczeniu innych środków przewidzianych w ustawie na podstawie wszystkich zbiegających się przepisów",
  SA, UP, "orzeczenie_innych_srodkow_z_zbiegajacych_sie_przepisow", "zbieg_przepisow_przy_jednym_czynie")
N("art. 12 § 2", "Odpowiada jak za jeden czyn zabroniony wyczerpujący znamiona przestępstwa ten, kto w krótkich odstępach czasu, przy wykorzystaniu tej samej albo takiej samej sposobności lub w podobny sposób popełnia dwa lub więcej umyślnych wykroczeń przeciwko mieniu",
  SP, DE, "odpowiedzialnosc_jak_za_jedno_przestepstwo_przy_zbiegu_wykroczen", "dwa_lub_wiecej_umyslnych_wykroczen_przeciwko_mieniu krotkie_odstepy_czasu ta_sama_sposobnosc_lub_podobny_sposob laczna_wartosc_mienia_uzasadnia_odpowiedzialnosc_za_przestepstwo")
N("art. 13 § 1", "Odpowiada za usiłowanie, kto w zamiarze popełnienia czynu zabronionego swoim zachowaniem bezpośrednio zmierza do jego dokonania, które jednak nie następuje",
  SP, DE, "odpowiedzialnosc_za_usilowanie", "zamiar_popelnienia_czynu_zabronionego bezposrednie_zmierzanie_do_dokonania brak_dokonania")
N("art. 13 § 2", "Usiłowanie zachodzi także wtedy, gdy sprawca nie uświadamia sobie, że dokonanie jest niemożliwe ze względu na brak przedmiotu nadającego się do popełnienia na nim czynu zabronionego lub ze względu na użycie środka nie nadającego się do popełnienia czynu zabronionego",
  SP, DE, "usilowanie_nieudolne", "sprawca_nie_uswiadamia_sobie_niemozliwosci_dokonania brak_przedmiotu_lub_uzycie_nieodpowiedniego_srodka")
N("art. 15 § 1", "Nie podlega karze za usiłowanie, kto dobrowolnie odstąpił od dokonania lub zapobiegł skutkowi stanowiącemu znamię czynu zabronionego",
  SP, DE, "niekaralnosc_usilowania", "dobrowolne_odstapienie_od_dokonania_lub_zapobiezenie_skutkowi", wyj=["art. 13 § 1"])
N("art. 22 § 1", "podmiot określony w art. 18 § 2 i 3 odpowiada jak za usiłowanie", "inny:podzegacz_lub_pomocnik", DE,
  "odpowiedzialnosc_jak_za_usilowanie", "czyn_zabroniony_tylko_usilowany")
N("art. 25 § 1", "Nie popełnia przestępstwa, kto w obronie koniecznej odpiera bezpośredni, bezprawny zamach na jakiekolwiek dobro chronione prawem",
  SP, DE, "brak_przestepstwa_w_obronie_koniecznej", "odpieranie_bezposredniego_bezprawnego_zamachu_na_dobro_chronione")
N("art. 26 § 2", "Nie popełnia przestępstwa także ten, kto, ratując dobro chronione prawem w warunkach określonych w § 1, poświęca dobro, które nie przedstawia wartości oczywiście wyższej od dobra ratowanego",
  SP, DE, "brak_przestepstwa_w_stanie_wyzszej_koniecznosci", "ratowanie_dobra_w_warunkach_stanu_wyzszej_koniecznosci poswiecone_dobro_nie_przedstawia_wartosci_oczywiscie_wyzszej")
N("art. 31 § 1", "Nie popełnia przestępstwa, kto, z powodu choroby psychicznej, upośledzenia umysłowego lub innego zakłócenia czynności psychicznych, nie mógł w czasie czynu rozpoznać jego znaczenia lub pokierować swoim postępowaniem",
  SP, DE, "brak_przestepstwa_przy_niepoczytalnosci", "choroba_psychiczna_lub_uposledzenie_lub_zaklocenie_czynnosci_psychicznych niemoznosc_rozpoznania_znaczenia_lub_pokierowania_postepowaniem")
N("art. 33 § 1a pkt 3", "150 stawek – w przypadku czynu zagrożonego karą pozbawienia wolności przekraczającą 2 lata", SA, OB, "wymierzenie_grzywny_nie_nizszej_niz_150_stawek",
  "przestepstwo_zagrozone_grzywna_i_pozbawieniem_wolnosci czyn_zagrozony_pozbawieniem_wolnosci_powyzej_2_lat brak_odmiennego_przepisu_ustawy")
N("art. 34 § 1aa pkt 1", "2 miesięcy – w przypadku czynu zagrożonego karą pozbawienia wolności nieprzekraczającą roku", SA, OB, "wymierzenie_ograniczenia_wolnosci_nie_nizszego_niz_2_miesiace",
  "przestepstwo_zagrozone_ograniczeniem_i_pozbawieniem_wolnosci czyn_zagrozony_pozbawieniem_wolnosci_do_roku brak_odmiennego_przepisu_ustawy")
N("art. 38 § 2", "Kara nadzwyczajnie obostrzona nie może przekroczyć 810 stawek dziennych grzywny, 2 lat ograniczenia wolności lub 30 lat pozbawienia wolności",
  SA, ZA, "przekroczenie_granicy_kary_nadzwyczajnie_obostrzonej", "kara_nadzwyczajnie_obostrzona")
N("art. 38 § 3", "kara wymierzona za przestępstwo zagrożone karą dożywotniego pozbawienia wolności nie może przekroczyć 30 lat pozbawienia wolności",
  SA, ZA, "przekroczenie_30_lat_pozbawienia_wolnosci", "ustawa_przewiduje_obnizenie_gornej_granicy_zagrozenia przestepstwo_zagrozone_dozywociem")
N("art. 41 § 1ab", "sąd może orzec zakaz, o którym mowa w § 1aa", SA, UP, "orzeczenie_zakazu_zajmowania_stanowisk_wobec_innej_osoby",
  "skazanie_innej_osoby_za_przestepstwa_wymienione_w_przepisie")
N("art. 41a § 3a", "sąd orzeka na ten sam okres zakaz zbliżania się do pokrzywdzonego", SA, OB, "orzeczenie_zakazu_zblizania_sie_do_pokrzywdzonego",
  "orzeczenie_nakazu_okresowego_opuszczenia_lokalu przestepstwo_z_rozdzialu_XXV_lub_XXVI")
N("art. 41b § 5", "sąd może orzec, że po upływie okresu, na który orzeczono obowiązek określony w § 3, skazany będzie obowiązany do stawiennictwa w czasie trwania niektórych imprez masowych objętych zakazem w jednostce organizacyjnej Policji lub w miejscu określonym",
  SA, UP, "orzeczenie_obowiazku_stawiennictwa_po_uplywie_okresu_dozoru", "szczegolnie_uzasadniony_wypadek uplyw_okresu_obowiazku_z_par_3")
N("art. 41b § 7", "w miejsce tego obowiązku orzeka się obowiązek stawiennictwa skazanego w czasie trwania niektórych imprez masowych objętych zakazem",
  SA, OB, "orzeczenie_obowiazku_stawiennictwa_zamiast_dozoru", "wykonanie_obowiazku_z_par_3_niemozliwe_lub_orzeczenie_oczywiscie_niecelowe")
N("art. 42 § 2", "Sąd orzeka, na okres nie krótszy niż 3 lata, zakaz prowadzenia wszelkich pojazdów albo pojazdów określonego rodzaju",
  SA, OB, "orzeczenie_zakazu_prowadzenia_pojazdow_na_co_najmniej_3_lata",
  "przestepstwo_z_par_1 sprawca_nietrzezwy_lub_pod_wplywem_srodka_odurzajacego_lub_zbiegl_z_miejsca_zdarzenia_lub_spozywal_alkohol_po_zdarzeniu")
N("art. 43c", "zawiadamia o tym właściwy sąd rodzinny", SA, OB, "zawiadomienie_sadu_rodzinnego",
  "celowosc_pozbawienia_lub_ograniczenia_praw_rodzicielskich_lub_opiekunczych przestepstwo_na_szkode_maloletniego_lub_we_wspoldzialaniu_z_nim")
N("art. 44 § 3", "sąd zamiast przepadku może orzec nawiązkę na rzecz Skarbu Państwa", SA, UP, "orzeczenie_nawiazki_zamiast_przepadku",
  "przepadek_z_par_2_niewspolmierny_do_wagi_czynu")
N("art. 44a § 1", "sąd może orzec przepadek przedsiębiorstwa stanowiącego własność sprawcy albo jego równowartości", SA, UP, "orzeczenie_przepadku_przedsiebiorstwa_sprawcy",
  "skazanie_za_przestepstwo sprawca_osiagnal_korzysc_majatkowa_znacznej_wartosci przedsiebiorstwo_sluzylo_do_popelnienia_lub_ukrycia_korzysci")
N("art. 44a § 4", "Przepadku, o którym mowa w § 1 i 2, nie orzeka się, jeżeli byłoby to niewspółmierne do wagi popełnionego przestępstwa, stopnia zawinienia oskarżonego lub motywacji i sposobu zachowania się właściciela przedsiębiorstwa",
  SA, ZA, "orzeczenie_przepadku_przedsiebiorstwa", "przepadek_niewspolmierny_do_wagi_przestepstwa_lub_zawinienia_lub_motywacji", wyj=["art. 44a § 1"])
N("art. 44a § 5", "nie orzeka się, jeżeli szkoda wyrządzona przestępstwem lub wartość ukrytej korzyści nie jest znaczna wobec rozmiaru działalności przedsiębiorstwa",
  SA, ZA, "orzeczenie_przepadku_przedsiebiorstwa", "szkoda_lub_ukryta_korzysc_nieznaczna_wobec_rozmiaru_dzialalnosci", wyj=["art. 44a § 1"])
N("art. 44b § 1", "sąd może orzec przepadek pojazdu mechanicznego prowadzonego przez sprawcę w ruchu lądowym, wodnym lub powietrznym", SA, UP,
  "orzeczenie_przepadku_pojazdu_mechanicznego", "skazanie_za_przestepstwo_z_art_178a_178c_178d_244_lub_sprawca_z_art_178")
