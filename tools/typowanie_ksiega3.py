"""Reczne typowanie norm KC, ksiega III (zobowiazania), umowy nazwane poza sprzedaza:
dzielo i roboty budowlane (art. 627-658), najem (659-692), dzierzawa (693-709), leasing (709^1-709^18),
uzyczenie (710-719), pozyczka (720-724^1), zlecenie (734-750). Zrodlo danych dla `extract_norms.py --modul typowanie_ksiega3`.

Format jak w typowanie_kc.py: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=).
Cytat jest doslownym fragmentem jednostki wskazanej przez `przepis`; sprawdza to extract_norms.zloz
i tools/waliduj_normy.py. Konwencja warunkow: `brak_X` = negacja faktu `X`.
Zasada pokrycia: typujemy zdania normatywne o skutkach prawnych dla stron; definicje zakresu i przedawnienia pomijamy.
Art. 535-602 (sprzedaz) maja osobny plik kc_535_602.json (pilot, #11) i nie sa tu powtarzane.
"""

PLIK = "kc_ksiega3_umowy.json"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
WY, NA, ST, SA = "wynajmujący", "najemca", "strony", "sąd"
NAB = "inny:nabywca_rzeczy_najetej"

# --- Najem: art. 659-692 ---
NJ = "umowa_najmu"
LOK = "najem_lokalu"
N("art. 659 § 1", "wynajmujący zobowiązuje się oddać najemcy rzecz do używania", WY, OB, "oddanie_rzeczy_do_uzywania", NJ)
N("art. 659 § 1", "najemca zobowiązuje się płacić wynajmującemu umówiony czynsz", NA, OB, "placenie_czynszu", NJ)
N("art. 660", "Umowa najmu nieruchomości lub pomieszczenia na czas dłuższy niż rok powinna być zawarta na piśmie.", ST, OB,
  "zachowanie_formy_pisemnej_najmu", f"{NJ} najem_nieruchomosci_lub_pomieszczenia najem_na_czas_dluzszy_niz_rok", p="srednia",
  u="Skutek niezachowania formy (czas nieoznaczony) to osobna reguła wykładni w zd. 2.")
N("art. 662 § 1", "Wynajmujący powinien wydać najemcy rzecz w stanie przydatnym do umówionego użytku", WY, OB,
  "wydanie_rzeczy_w_stanie_przydatnym", NJ)
N("art. 662 § 1", "utrzymywać ją w takim stanie przez czas trwania najmu", WY, OB, "utrzymywanie_rzeczy_w_stanie_przydatnym", NJ)
N("art. 662 § 2", "Drobne nakłady połączone ze zwykłym używaniem rzeczy obciążają najemcę.", NA, OB, "ponoszenie_drobnych_nakladow", NJ)
N("art. 662 § 3", "wynajmujący nie ma obowiązku przywrócenia stanu poprzedniego", WY, UP, "odmowa_przywrocenia_stanu_poprzedniego",
  f"{NJ} rzecz_zniszczona_z_przyczyn_niezawinionych_przez_wynajmujacego")
N("art. 663", "najemca może wyznaczyć wynajmującemu odpowiedni termin do wykonania napraw", NA, UP, "wyznaczenie_terminu_do_napraw",
  f"{NJ} naprawy_obciazaja_wynajmujacego rzecz_nieprzydatna_bez_napraw")
N("art. 663", "najemca może dokonać koniecznych napraw na koszt wynajmującego", NA, UP, "naprawa_na_koszt_wynajmujacego",
  f"{NJ} naprawy_obciazaja_wynajmujacego rzecz_nieprzydatna_bez_napraw bezskuteczny_uplyw_terminu_do_napraw")
N("art. 664 § 1", "najemca może żądać odpowiedniego obniżenia czynszu za czas trwania wad", NA, UP, "obnizenie_czynszu_z_powodu_wad",
  f"{NJ} wady_ograniczajace_przydatnosc_rzeczy")
N("art. 664 § 2", "najemca może wypowiedzieć najem bez zachowania terminów wypowiedzenia", NA, UP, "wypowiedzenie_najmu_bez_terminow",
  f"{NJ} wady_uniemozliwiajace_uzywanie_rzeczy", u="Trzy alternatywne przesłanki (wada od wydania; wada późniejsza nieusunięta; wada nieusuwalna) sprowadzone do jednego faktu.")
N("art. 664 § 3", "Roszczenie o obniżenie czynszu z powodu wad rzeczy najętej", NA, ZA, "obnizenie_czynszu_z_powodu_wad",
  f"{NJ} najemca_wiedzial_o_wadach_przy_zawarciu_umowy", wyj=["art. 664 § 1"],
  u="Wyjątek od § 1 zapisany w tekście („nie przysługuje ..., jeżeli”).")
N("art. 664 § 3", "uprawnienie do niezwłocznego wypowiedzenia najmu nie przysługuje najemcy", NA, ZA, "wypowiedzenie_najmu_bez_terminow",
  f"{NJ} najemca_wiedzial_o_wadach_przy_zawarciu_umowy", wyj=["art. 664 § 2"],
  u="Wyjątek od § 2; art. 682 uchyla go dla wad zagrażających zdrowiu w najmie lokalu.")
N("art. 665", "najemca powinien niezwłocznie zawiadomić o tym wynajmującego", NA, OB, "zawiadomienie_o_roszczeniach_osoby_trzeciej",
  f"{NJ} osoba_trzecia_dochodzi_roszczen_dotyczacych_rzeczy")
N("art. 666 § 1", "Najemca powinien przez czas trwania najmu używać rzeczy najętej w sposób w umowie określony", NA, OB,
  "uzywanie_rzeczy_zgodnie_z_umowa", NJ)
N("art. 666 § 2", "najemca powinien zawiadomić go o tym niezwłocznie", NA, OB, "zawiadomienie_o_potrzebie_napraw",
  f"{NJ} potrzeba_napraw_obciazajacych_wynajmujacego")
N("art. 667 § 1", "Bez zgody wynajmującego najemca nie może czynić w rzeczy najętej zmian sprzecznych z umową lub z przeznaczeniem rzeczy.",
  NA, ZA, "czynienie_zmian_w_rzeczy", f"{NJ} zmiany_sprzeczne_z_umowa_lub_przeznaczeniem brak_zgody_wynajmujacego")
N("art. 667 § 2", "wynajmujący może wypowiedzieć najem bez zachowania terminów wypowiedzenia", WY, UP, "wypowiedzenie_najmu_bez_terminow",
  f"{NJ} uzywanie_sprzeczne_z_umowa_mimo_upomnienia", u="Dwie alternatywne przesłanki (używanie sprzeczne z umową mimo upomnienia; zaniedbanie rzeczy) sprowadzone do jednego faktu.")
N("art. 668 § 1", "Najemca może rzecz najętą oddać w całości lub części osobie trzeciej do bezpłatnego używania albo w podnajem, jeżeli umowa mu tego nie zabrania.",
  NA, UP, "oddanie_rzeczy_osobie_trzeciej", f"{NJ} brak_zakazu_w_umowie")
N("art. 668 § 1", "zarówno najemca, jak i osoba trzecia są odpowiedzialni względem wynajmującego za to, że rzecz najęta będzie używana zgodnie z obowiązkami wynikającymi z umowy najmu",
  NA, OB, "odpowiedzialnosc_za_uzywanie_rzeczy_przez_osobe_trzecia", f"{NJ} rzecz_oddana_osobie_trzeciej", p="srednia")
N("art. 669 § 1", "Najemca obowiązany jest uiszczać czynsz w terminie umówionym.", NA, OB, "placenie_czynszu", NJ)
N("art. 669 § 2", "czynsz powinien być płacony z góry", NA, OB, "placenie_czynszu", f"{NJ} brak_terminu_platnosci_w_umowie",
  u="Terminy szczegółowe (miesięcznie do dziesiątego dnia) zostają w tekście przepisu.")
N("art. 670 § 1", "przysługuje wynajmującemu ustawowe prawo zastawu na rzeczach ruchomych najemcy wniesionych do przedmiotu najmu", WY, UP,
  "ustawowe_prawo_zastawu_wynajmujacego", f"{NJ} zaleglosc_z_czynszem_nie_dluzej_niz_rok brak_rzeczy_niepodlegajacych_zajeciu")
N("art. 671 § 2", "Wynajmujący może się sprzeciwić usunięciu rzeczy obciążonych zastawem i zatrzymać je na własne niebezpieczeństwo", WY, UP,
  "sprzeciw_usunieciu_rzeczy_obciazonych_zastawem", f"{NJ} rzeczy_obciazone_zastawem zalegly_czynsz_niezaplacony_i_niezabezpieczony")
N("art. 672", "wynajmujący może najem wypowiedzieć bez zachowania terminów wypowiedzenia", WY, UP, "wypowiedzenie_najmu_bez_terminow",
  f"{NJ} zwloka_z_czynszem_za_dwa_pelne_okresy_platnosci")
N("art. 673 § 1", "zarówno wynajmujący, jak i najemca mogą wypowiedzieć najem z zachowaniem terminów umownych", ST, UP,
  "wypowiedzenie_najmu_z_zachowaniem_terminow", f"{NJ} czas_najmu_nieoznaczony")
N("art. 673 § 2", "gdy czynsz jest płatny miesięcznie - na miesiąc naprzód na koniec miesiąca kalendarzowego", ST, UP,
  "wypowiedzenie_najmu_na_miesiac_naprzod", f"{NJ} czas_najmu_nieoznaczony czynsz_platny_miesiecznie brak_terminow_umownych",
  p="srednia", u="Jedna z czterech alternatyw terminów ustawowych; typowana ta, której dotyczy art. 688.")
N("art. 673 § 3", "zarówno wynajmujący, jak i najemca mogą wypowiedzieć najem w wypadkach określonych w umowie", ST, UP,
  "wypowiedzenie_najmu_w_wypadkach_z_umowy", f"{NJ} czas_najmu_oznaczony wypadek_okreslony_w_umowie")
N("art. 675 § 1", "Po zakończeniu najmu najemca obowiązany jest zwrócić rzecz w stanie niepogorszonym", NA, OB,
  "zwrot_rzeczy_w_stanie_niepogorszonym", f"{NJ} zakonczenie_najmu")
N("art. 675 § 2", "obowiązek powyższy ciąży także na tej osobie", "inny:osoba_trzecia_uzywajaca_rzeczy_najetej", OB,
  "zwrot_rzeczy_w_stanie_niepogorszonym", f"{NJ} zakonczenie_najmu rzecz_oddana_osobie_trzeciej")
N("art. 676", "wynajmujący, w braku odmiennej umowy, może według swego wyboru albo zatrzymać ulepszenia za zapłatą sumy odpowiadającej ich wartości w chwili zwrotu, albo żądać przywrócenia stanu poprzedniego",
  WY, UP, "zatrzymanie_ulepszen_lub_zadanie_przywrocenia_stanu", f"{NJ} najemca_ulepszyl_rzecz brak_odmiennej_umowy")
N("art. 678 § 1", "nabywca wstępuje w stosunek najmu na miejsce zbywcy", NAB, OB, "wstapienie_w_stosunek_najmu", f"{NJ} zbycie_rzeczy_najetej_w_czasie_najmu")
N("art. 678 § 1", "może jednak wypowiedzieć najem z zachowaniem ustawowych terminów wypowiedzenia", NAB, UP, "wypowiedzenie_najmu_przez_nabywce",
  f"{NJ} zbycie_rzeczy_najetej_w_czasie_najmu")
N("art. 678 § 2", "Powyższe uprawnienie do wypowiedzenia najmu nie przysługuje nabywcy", NAB, ZA, "wypowiedzenie_najmu_przez_nabywce",
  f"{NJ} zbycie_rzeczy_najetej_w_czasie_najmu najem_na_czas_oznaczony_z_forma_pisemna_i_data_pewna rzecz_wydana_najemcy",
  wyj=["art. 678 § 1#2"], u="Wyjątek od § 1 zapisany w tekście.")
N("art. 679 § 1", "może on żądać od zbywcy naprawienia szkody", NA, UP, "zadanie_naprawienia_szkody_od_zbywcy",
  f"{NJ} wypowiedzenie_najmu_przez_nabywce_zmusza_do_wczesniejszego_zwrotu")
N("art. 679 § 2", "Najemca powinien niezwłocznie zawiadomić zbywcę o przedwczesnym wypowiedzeniu przez nabywcę", NA, OB,
  "zawiadomienie_zbywcy_o_wypowiedzeniu_przez_nabywce", f"{NJ} wypowiedzenie_najmu_przez_nabywce")
N("art. 681", "Do drobnych nakładów, które obciążają najemcę lokalu, należą w szczególności", NA, OB, "ponoszenie_drobnych_nakladow",
  f"{NJ} {LOK}", p="srednia", u="Katalog drobnych nakładów dla lokalu; zdanie wprowadzające do wyliczenia.")
N("art. 682", "najemca może wypowiedzieć najem bez zachowania terminów wypowiedzenia, chociażby w chwili zawarcia umowy wiedział o wadach",
  NA, UP, "wypowiedzenie_najmu_bez_terminow", f"{NJ} {LOK} wady_lokalu_zagrazajace_zdrowiu",
  wyj=["art. 664 § 3#2"], u="„Chociażby wiedział o wadach” uchyla zakaz z art. 664 § 3 dla wad zagrażających zdrowiu.")
N("art. 683", "Najemca lokalu powinien stosować się do porządku domowego", NA, OB, "stosowanie_sie_do_porzadku_domowego", f"{NJ} {LOK}")
N("art. 684", "Najemca może założyć w najętym lokalu oświetlenie elektryczne, gaz, telefon, radio i inne podobne urządzenia", NA, UP,
  "zalozenie_urzadzen_w_lokalu", f"{NJ} {LOK} brak_sprzecznosci_z_przepisami_i_zagrozenia_bezpieczenstwa",
  u="„Chyba że” ujęte jako negatywne warunki.")
N("art. 685", "wynajmujący może wypowiedzieć najem bez zachowania terminów wypowiedzenia", WY, UP, "wypowiedzenie_najmu_bez_terminow",
  f"{NJ} {LOK} razace_lub_uporczywe_naruszanie_porzadku_domowego")
N("art. 685^1", "Wynajmujący lokal może podwyższyć czynsz, wypowiadając dotychczasową wysokość czynszu najpóźniej na miesiąc naprzód, na koniec miesiąca kalendarzowego.",
  WY, UP, "podwyzszenie_czynszu_za_lokal", f"{NJ} {LOK}")
N("art. 687", "powinien on uprzedzić najemcę na piśmie, udzielając mu dodatkowego terminu miesięcznego do zapłaty zaległego czynszu", WY, OB,
  "uprzedzenie_najemcy_przed_wypowiedzeniem_bez_terminow", f"{NJ} {LOK} zwloka_z_czynszem_za_dwa_pelne_okresy_platnosci zamiar_wypowiedzenia_bez_terminow")
N("art. 688", "najem można wypowiedzieć najpóźniej na trzy miesiące naprzód na koniec miesiąca kalendarzowego", ST, ZA,
  "wypowiedzenie_najmu_na_miesiac_naprzod", f"{NJ} {LOK} czas_najmu_nieoznaczony czynsz_platny_miesiecznie", szcz=["art. 673 § 2"], p="srednia",
  u="Lex specialis wobec 673 § 2: dla lokalu wypowiedzenie na miesiąc jest wyłączone, obowiązuje trzy miesiące.")
N("art. 688^1 § 1", "odpowiadają solidarnie z najemcą stale zamieszkujące z nim osoby pełnoletnie", "inny:osoba_pelnoletnia_zamieszkujaca_z_najemca", OB,
  "solidarna_odpowiedzialnosc_za_czynsz", f"{NJ} {LOK} staly_pobyt_z_najemca brak_zstepnego_na_utrzymaniu_niezdolnego_do_samodzielnego_bytu")
N("art. 688^2", "Bez zgody wynajmującego najemca nie może oddać lokalu lub jego części do bezpłatnego używania ani go podnająć.", NA, ZA,
  "oddanie_rzeczy_osobie_trzeciej", f"{NJ} {LOK} brak_zgody_wynajmujacego", szcz=["art. 668 § 1#1"],
  u="Lex specialis wobec 668 § 1: dla lokalu podnajem wymaga zgody niezależnie od braku zakazu w umowie.")
N("art. 688^2", "Zgoda wynajmującego nie jest wymagana co do osoby, względem której najemca jest obciążony obowiązkiem alimentacyjnym", NA, UP,
  "oddanie_rzeczy_osobie_trzeciej", f"{NJ} {LOK} osoba_trzecia_jest_alimentowana_przez_najemce", wyj=["art. 688^2#1"],
  u="Wyjątek od zakazu z zd. 1.")
N("art. 691 § 1", "w stosunek najmu lokalu wstępują", "inny:osoba_bliska_najemcy", OB, "wstapienie_w_stosunek_najmu_lokalu_mieszkalnego",
  f"{NJ} smierc_najemcy_lokalu_mieszkalnego stale_zamieszkiwanie_z_najemca_do_smierci", p="srednia")
N("art. 691 § 3", "stosunek najmu lokalu mieszkalnego wygasa", "inny:stosunek_najmu", DE, "wygasniecie_najmu_lokalu_mieszkalnego",
  f"{NJ} smierc_najemcy_lokalu_mieszkalnego brak_osob_wstepujacych")
N("art. 691 § 4", "mogą go wypowiedzieć z zachowaniem terminów ustawowych, chociażby umowa najmu była zawarta na czas oznaczony", "inny:osoba_wstepujaca_w_najem", UP,
  "wypowiedzenie_najmu_z_zachowaniem_terminow", f"{NJ} {LOK} wstapienie_w_stosunek_najmu_po_smierci_najemcy")
N("art. 692", "Przepisów o wypowiedzeniu najmu przez nabywcę rzeczy najętej nie stosuje się do najmu lokali mieszkalnych", NAB, ZA,
  "wypowiedzenie_najmu_przez_nabywce", f"{NJ} zbycie_rzeczy_najetej_w_czasie_najmu najem_lokalu_mieszkalnego najemca_objal_lokal", szcz=["art. 678 § 1#2"],
  u="Wyłączenie art. 678 § 1 dla lokali mieszkalnych, chyba że najemca nie objął lokalu (negacja w warunku `najemca_objal_lokal`).")

# --- Dzierzawa: art. 693-708 ---
DZ = "umowa_dzierzawy"
WD, DW = "wydzierżawiający", "dzierżawca"
N("art. 693 § 1", "wydzierżawiający zobowiązuje się oddać dzierżawcy rzecz do używania i pobierania pożytków", WD, OB, "oddanie_rzeczy_w_dzierzawe", DZ)
N("art. 693 § 1", "dzierżawca zobowiązuje się płacić wydzierżawiającemu umówiony czynsz", DW, OB, "placenie_czynszu_dzierzawnego", DZ)
N("art. 696", "Dzierżawca powinien wykonywać swoje prawo zgodnie z wymaganiami prawidłowej gospodarki", DW, OB, "wykonywanie_dzierzawy_zgodnie_z_prawidlowa_gospodarka", DZ)
N("art. 696", "nie może zmieniać przeznaczenia przedmiotu dzierżawy bez zgody wydzierżawiającego", DW, ZA, "zmiana_przeznaczenia_przedmiotu_dzierzawy",
  f"{DZ} brak_zgody_wydzierzawiajacego")
N("art. 697", "Dzierżawca ma obowiązek dokonywania napraw niezbędnych do zachowania przedmiotu dzierżawy w stanie niepogorszonym", DW, OB,
  "naprawy_niezbedne_do_zachowania_przedmiotu", DZ)
N("art. 698 § 1", "Bez zgody wydzierżawiającego dzierżawca nie może oddawać przedmiotu dzierżawy osobie trzeciej do bezpłatnego używania ani go poddzierżawiać.",
  DW, ZA, "oddanie_przedmiotu_dzierzawy_osobie_trzeciej", f"{DZ} brak_zgody_wydzierzawiajacego")
N("art. 698 § 2", "wydzierżawiający może dzierżawę wypowiedzieć bez zachowania terminów wypowiedzenia", WD, UP, "wypowiedzenie_dzierzawy_bez_terminow",
  f"{DZ} naruszenie_zakazu_oddania_przedmiotu_osobie_trzeciej")
N("art. 699", "czynsz jest płatny z dołu w terminie zwyczajowo przyjętym", DW, OB, "placenie_czynszu_dzierzawnego", f"{DZ} brak_terminu_platnosci_w_umowie",
  p="srednia", u="Odmiennie niż w najmie (z góry, art. 669 § 2) – z dołu.")
N("art. 700", "dzierżawca może żądać obniżenia czynszu przypadającego za dany okres gospodarczy", DW, UP, "obnizenie_czynszu_dzierzawnego",
  f"{DZ} znaczne_zmniejszenie_przychodu_z_przyczyn_niezaleznych_od_dzierzawcy")
N("art. 703", "wydzierżawiający może dzierżawę wypowiedzieć bez zachowania terminu wypowiedzenia", WD, UP, "wypowiedzenie_dzierzawy_bez_terminow",
  f"{DZ} zwloka_z_czynszem_za_dwa_pelne_okresy_platnosci", p="srednia", u="Wariant dla czynszu rocznego (zwłoka ponad trzy miesiące) pominięty.")
N("art. 703", "wydzierżawiający powinien uprzedzić dzierżawcę udzielając mu dodatkowego trzymiesięcznego terminu do zapłaty zaległego czynszu", WD, OB,
  "uprzedzenie_dzierzawcy_przed_wypowiedzeniem", f"{DZ} zwloka_z_czynszem_za_dwa_pelne_okresy_platnosci zamiar_wypowiedzenia_bez_terminu")
N("art. 705", "dzierżawca obowiązany jest, w braku odmiennej umowy, zwrócić przedmiot dzierżawy w takim stanie", DW, OB, "zwrot_przedmiotu_dzierzawy",
  f"{DZ} zakonczenie_dzierzawy brak_odmiennej_umowy")
N("art. 706", "dzierżawca gruntu rolnego pozostawia zgodnie ze swym obowiązkiem zasiewy, może on żądać zwrotu poczynionych na te zasiewy nakładów", DW, UP,
  "zwrot_nakladow_na_zasiewy", f"{DZ} dzierzawa_gruntu_rolnego zasiewy_pozostawione_przy_zakonczeniu brak_otrzymania_zasiewow_przy_rozpoczeciu", p="srednia")
N("art. 707", "dzierżawca obowiązany jest zapłacić czynsz w takim stosunku", DW, OB, "placenie_czynszu_dzierzawnego_proporcjonalnego",
  f"{DZ} zakonczenie_dzierzawy_przed_uplywem_roku_dzierzawnego")

# --- Leasing: art. 709^1-709^16 ---
LS = "umowa_leasingu"
FI, KZ = "finansujący", "korzystający"
N("art. 709^1", "finansujący zobowiązuje się, w zakresie działalności swego przedsiębiorstwa, nabyć rzecz od oznaczonego zbywcy", FI, OB,
  "nabycie_rzeczy_od_zbywcy", LS)
N("art. 709^1", "oddać tę rzecz korzystającemu do używania albo używania i pobierania pożytków", FI, OB, "oddanie_rzeczy_korzystajacemu", LS)
N("art. 709^1", "korzystający zobowiązuje się zapłacić finansującemu w uzgodnionych ratach wynagrodzenie pieniężne", KZ, OB, "placenie_rat_leasingowych", LS)
N("art. 709^2", "Umowa leasingu powinna być zawarta na piśmie pod rygorem nieważności.", ST, OB, "zachowanie_formy_pisemnej_leasingu", LS)
N("art. 709^3", "umówione terminy płatności rat pozostają niezmienione", KZ, OB, "placenie_rat_leasingowych",
  f"{LS} rzecz_niewydana_w_terminie_z_przyczyn_obciazajacych_korzystajacego")
N("art. 709^4 § 1", "Finansujący powinien wydać korzystającemu rzecz w takim stanie, w jakim znajdowała się ona w chwili wydania finansującemu przez zbywcę", FI, OB,
  "wydanie_rzeczy_korzystajacemu_w_stanie_z_chwili_wydania_finansujacemu", LS)
N("art. 709^4 § 2", "Finansujący nie odpowiada wobec korzystającego za przydatność rzeczy do umówionego użytku.", FI, ZA,
  "odpowiedzialnosc_za_przydatnosc_rzeczy", LS)
N("art. 709^4 § 3", "Finansujący obowiązany jest wydać korzystającemu razem z rzeczą odpis umowy ze zbywcą", FI, OB, "wydanie_odpisu_umowy_ze_zbywca", LS)
N("art. 709^5 § 2", "Korzystający powinien niezwłocznie zawiadomić finansującego o utracie rzeczy.", KZ, OB, "zawiadomienie_o_utracie_rzeczy",
  f"{LS} utrata_rzeczy_po_wydaniu")
N("art. 709^5 § 3", "finansujący może żądać od korzystającego natychmiastowego zapłacenia wszystkich przewidzianych w umowie a niezapłaconych rat", FI, UP,
  "zadanie_natychmiastowej_zaplaty_pozostalych_rat", f"{LS} wygasniecie_leasingu_wskutek_utraty_rzeczy")
N("art. 709^7 § 1", "Korzystający obowiązany jest utrzymywać rzecz w należytym stanie", KZ, OB, "utrzymywanie_rzeczy_w_nalezytym_stanie", LS)
N("art. 709^7 § 2", "korzystający powinien niezwłocznie zawiadomić finansującego o konieczności dokonania istotnej naprawy rzeczy", KZ, OB,
  "zawiadomienie_o_koniecznosci_istotnej_naprawy", f"{LS} brak_zastrzezenia_napraw_przez_osobe_z_kwalifikacjami")
N("art. 709^7 § 3", "Korzystający obowiązany jest umożliwić finansującemu sprawdzenie rzeczy", KZ, OB, "umozliwienie_sprawdzenia_rzeczy", LS)
N("art. 709^8 § 1", "Finansujący nie odpowiada wobec korzystającego za wady rzeczy", FI, ZA, "odpowiedzialnosc_za_wady_rzeczy", LS)
N("art. 709^8 § 1", "chyba że wady te powstały na skutek okoliczności, za które finansujący ponosi odpowiedzialność", FI, OB,
  "odpowiedzialnosc_za_wady_rzeczy", f"{LS} wady_z_okolicznosci_obciazajacych_finansujacego", wyj=["art. 709^8 § 1#1"],
  u="Wyjątek od zakazu odpowiedzialności z zd. 1.")
N("art. 709^9", "Korzystający powinien używać rzeczy i pobierać jej pożytki w sposób określony w umowie leasingu", KZ, OB,
  "uzywanie_rzeczy_zgodnie_z_umowa_leasingu", LS)
N("art. 709^10", "Bez zgody finansującego korzystający nie może czynić w rzeczy zmian, chyba że wynikają one z przeznaczenia rzeczy.", KZ, ZA,
  "czynienie_zmian_w_rzeczy_leasingowej", f"{LS} brak_zgody_finansujacego brak_zmian_wynikajacych_z_przeznaczenia")
N("art. 709^11", "finansujący może wypowiedzieć umowę leasingu ze skutkiem natychmiastowym", FI, UP, "wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym",
  f"{LS} naruszenie_obowiazkow_mimo_upomnienia_na_pismie brak_uzgodnionego_terminu_wypowiedzenia")
N("art. 709^12 § 1", "Bez zgody finansującego korzystający nie może oddać rzeczy do używania osobie trzeciej.", KZ, ZA, "oddanie_rzeczy_leasingowej_osobie_trzeciej",
  f"{LS} brak_zgody_finansujacego")
N("art. 709^12 § 2", "finansujący może wypowiedzieć umowę leasingu ze skutkiem natychmiastowym", FI, UP, "wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym",
  f"{LS} naruszenie_zakazu_oddania_rzeczy_osobie_trzeciej brak_uzgodnionego_terminu_wypowiedzenia")
N("art. 709^13 § 1", "Korzystający obowiązany jest płacić raty w terminach umówionych.", KZ, OB, "placenie_rat_leasingowych", LS)
N("art. 709^13 § 2", "finansujący powinien wyznaczyć na piśmie korzystającemu odpowiedni termin dodatkowy do zapłacenia zaległości", FI, OB,
  "wyznaczenie_terminu_dodatkowego_do_zaplaty_zaleglosci", f"{LS} zwloka_z_zaplata_co_najmniej_jednej_raty")
N("art. 709^13 § 2", "może wypowiedzieć umowę leasingu ze skutkiem natychmiastowym", FI, UP, "wypowiedzenie_leasingu_ze_skutkiem_natychmiastowym",
  f"{LS} zwloka_z_zaplata_co_najmniej_jednej_raty bezskuteczny_uplyw_terminu_dodatkowego brak_uzgodnionego_terminu_wypowiedzenia")
N("art. 709^14 § 1", "nabywca wstępuje w stosunek leasingu na miejsce finansującego", "inny:nabywca_rzeczy_leasingowej", OB, "wstapienie_w_stosunek_leasingu",
  f"{LS} zbycie_rzeczy_przez_finansujacego")
N("art. 709^14 § 2", "Finansujący powinien niezwłocznie zawiadomić korzystającego o zbyciu rzeczy.", FI, OB, "zawiadomienie_o_zbyciu_rzeczy",
  f"{LS} zbycie_rzeczy_przez_finansujacego")
N("art. 709^15", "finansujący może żądać od korzystającego natychmiastowego zapłacenia wszystkich przewidzianych w umowie a niezapłaconych rat", FI, UP,
  "zadanie_natychmiastowej_zaplaty_pozostalych_rat", f"{LS} wypowiedzenie_leasingu_z_przyczyn_obciazajacych_korzystajacego")
N("art. 709^16", "korzystający może żądać przeniesienia własności rzeczy w terminie miesiąca od upływu tego czasu", KZ, UP,
  "zadanie_przeniesienia_wlasnosci_rzeczy_po_leasingu", f"{LS} zobowiazanie_finansujacego_do_przeniesienia_wlasnosci_bez_dodatkowego_swiadczenia uplyw_czasu_leasingu")

# --- Uzyczenie: art. 710-719 ---
UZ = "umowa_uzyczenia"
UZY, BI = "użyczający", "biorący do używania"
N("art. 710", "użyczający zobowiązuje się zezwolić biorącemu, przez czas oznaczony lub nieoznaczony, na bezpłatne używanie oddanej mu w tym celu rzeczy", UZY, OB,
  "zezwolenie_na_bezplatne_uzywanie_rzeczy", UZ)
N("art. 711", "użyczający obowiązany jest do naprawienia szkody, którą wyrządził biorącemu przez to, że wiedząc o wadach nie zawiadomił go o nich", UZY, OB,
  "naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach", f"{UZ} rzecz_uzyczona_ma_wady uzyczajacy_wiedzial_o_wadach")
N("art. 711", "Przepisu powyższego nie stosuje się, gdy biorący mógł wadę z łatwością zauważyć.", UZY, ZA, "naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach",
  f"{UZ} bioracy_mogl_latwo_zauwazyc_wade", wyj=["art. 711#1"], u="Wyjątek zapisany w tekście.")
N("art. 712 § 2", "Bez zgody użyczającego biorący nie może oddać rzeczy użyczonej osobie trzeciej do używania.", BI, ZA, "oddanie_rzeczy_uzyczonej_osobie_trzeciej",
  f"{UZ} brak_zgody_uzyczajacego")
N("art. 713", "Biorący do używania ponosi zwykłe koszty utrzymania rzeczy użyczonej.", BI, OB, "ponoszenie_zwyklych_kosztow_utrzymania", UZ)
N("art. 714", "Biorący do używania jest odpowiedzialny za przypadkową utratę lub uszkodzenie rzeczy", BI, OB, "odpowiedzialnosc_za_przypadkowa_utrate_rzeczy",
  f"{UZ} uzywanie_sprzeczne_z_umowa_lub_przeznaczeniem", p="srednia", u="Dwie alternatywne przesłanki sprowadzone do jednego faktu.")
N("art. 716", "użyczający może żądać zwrotu rzeczy, chociażby umowa była zawarta na czas oznaczony", UZY, UP, "zadanie_zwrotu_rzeczy_uzyczonej",
  f"{UZ} uzywanie_sprzeczne_z_umowa_lub_przeznaczeniem", u="Trzy alternatywne przesłanki sprowadzone do jednej (najbardziej typowej).")
N("art. 718 § 1", "obowiązany jest zwrócić użyczającemu rzecz w stanie niepogorszonym", BI, OB, "zwrot_rzeczy_uzyczonej_w_stanie_niepogorszonym",
  f"{UZ} zakonczenie_uzyczenia")

# --- Pozyczka: art. 720-724 ---
PZ = "umowa_pozyczki"
DP, BP = "dający pożyczkę", "biorący pożyczkę"
N("art. 720 § 1", "dający pożyczkę zobowiązuje się przenieść na własność biorącego określoną ilość pieniędzy", DP, OB, "przeniesienie_wlasnosci_przedmiotu_pozyczki", PZ)
N("art. 720 § 1", "biorący zobowiązuje się zwrócić tę samą ilość pieniędzy", BP, OB, "zwrot_pozyczki", PZ)
N("art. 720 § 2", "Umowa pożyczki, której wartość przekracza tysiąc złotych, wymaga zachowania formy dokumentowej.", ST, OB, "zachowanie_formy_dokumentowej_pozyczki",
  f"{PZ} wartosc_pozyczki_powyzej_tysiaca_zlotych", p="srednia")
N("art. 720^2 § 1", "łączna wysokość pozaodsetkowych kosztów nie może przekraczać maksymalnej wysokości pozaodsetkowych kosztów określonej wzorem", DP, ZA,
  "pobranie_pozaodsetkowych_kosztow_ponad_limit", f"{PZ} pozyczka_pieniezna_osoba_fizyczna_niezwiazana_z_dzialalnoscia brak_przepisu_szczegolnego")
N("art. 720^2 § 2", "w całym okresie spłaty pożyczki nie mogą być wyższe od 25% całkowitej kwoty pożyczki", DP, ZA,
  "pobranie_pozaodsetkowych_kosztow_ponad_limit", f"{PZ} pozyczka_pieniezna_osoba_fizyczna_niezwiazana_z_dzialalnoscia pozaodsetkowe_koszty_powyzej_25_proc_kwoty_pozyczki")
N("art. 720^4", "dający pożyczkę informuje biorącego pożyczkę w sposób jednoznaczny i zrozumiały o łącznej wysokości pozaodsetkowych kosztów", DP, OB,
  "informacja_o_kosztach_przed_zawarciem_umowy", f"{PZ} pozyczka_pieniezna_osoba_fizyczna_niezwiazana_z_dzialalnoscia")
N("art. 720^5 § 1", "przed terminem określonym w umowie nie można żądać odsetek za okres pozostały do zakończenia okresu", DP, ZA, "zadanie_odsetek_za_okres_po_splacie",
  f"{PZ} pozyczka_pieniezna_osoba_fizyczna_niezwiazana_z_dzialalnoscia splata_przed_terminem")
N("art. 721", "Dający pożyczkę może odstąpić od umowy i odmówić wydania przedmiotu pożyczki, jeżeli zwrot pożyczki jest wątpliwy z powodu złego stanu majątkowego drugiej strony.",
  DP, UP, "odstapienie_od_umowy_pozyczki_z_powodu_stanu_majatkowego", f"{PZ} zwrot_pozyczki_watpliwy_z_powodu_stanu_majatkowego")
N("art. 721", "Uprawnienie to nie przysługuje dającemu pożyczkę, jeżeli w chwili zawarcia umowy o złym stanie majątkowym drugiej strony wiedział lub z łatwością mógł się dowiedzieć.",
  DP, ZA, "odstapienie_od_umowy_pozyczki_z_powodu_stanu_majatkowego", f"{PZ} dajacy_wiedzial_lub_mogl_sie_dowiedziec_o_stanie_majatkowym",
  wyj=["art. 721#1"], u="Wyjątek zapisany w tekście („Uprawnienie to nie przysługuje”).")
N("art. 723", "dłużnik obowiązany jest zwrócić pożyczkę w ciągu sześciu tygodni po wypowiedzeniu przez dającego pożyczkę", BP, OB, "zwrot_pozyczki",
  f"{PZ} brak_terminu_zwrotu wypowiedzenie_przez_dajacego_pozyczke")
N("art. 724", "dający pożyczkę obowiązany jest do naprawienia szkody, którą wyrządził biorącemu przez to, że wiedząc o wadach nie zawiadomił go o nich", DP, OB,
  "naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach_pozyczki", f"{PZ} rzeczy_maja_wady dajacy_wiedzial_o_wadach")
N("art. 724", "Przepisu powyższego nie stosuje się w wypadku, gdy biorący mógł z łatwością wadę zauważyć.", DP, ZA,
  "naprawienie_szkody_z_tytulu_niezawiadomienia_o_wadach_pozyczki", f"{PZ} bioracy_mogl_latwo_zauwazyc_wade", wyj=["art. 724#1"],
  u="Wyjątek zapisany w tekście.")

# --- Zlecenie: art. 734-750 ---
ZL = "umowa_zlecenia"
PZ_, DZL = "przyjmujący zlecenie", "dający zlecenie"
N("art. 734 § 1", "przyjmujący zlecenie zobowiązuje się do dokonania określonej czynności prawnej dla dającego zlecenie", PZ_, OB, "dokonanie_czynnosci_prawnej_dla_dajacego_zlecenie", ZL)
N("art. 735 § 1", "za wykonanie zlecenia należy się wynagrodzenie", DZL, OB, "zaplata_wynagrodzenia_za_zlecenie",
  f"{ZL} brak_zobowiazania_do_wykonania_bez_wynagrodzenia", p="srednia")
N("art. 737", "Przyjmujący zlecenie może bez uprzedniej zgody dającego zlecenie odstąpić od wskazanego przez niego sposobu wykonania zlecenia", PZ_, UP,
  "odstapienie_od_wskazanego_sposobu_wykonania", f"{ZL} brak_mozliwosci_uzyskania_zgody uzasadnione_przypuszczenie_ze_dajacy_zgodzilby_sie")
N("art. 738 § 1", "Przyjmujący zlecenie może powierzyć wykonanie zlecenia osobie trzeciej tylko wtedy, gdy to wynika z umowy lub ze zwyczaju albo gdy jest do tego zmuszony przez okoliczności.",
  PZ_, UP, "powierzenie_wykonania_zlecenia_osobie_trzeciej", f"{ZL} powierzenie_wynika_z_umowy_zwyczaju_lub_okolicznosci")
N("art. 738 § 1", "obowiązany jest zawiadomić niezwłocznie dającego zlecenie o osobie i o miejscu zamieszkania swego zastępcy", PZ_, OB,
  "zawiadomienie_o_zastepcy", f"{ZL} powierzenie_wykonania_zlecenia_osobie_trzeciej")
N("art. 740", "Przyjmujący zlecenie powinien udzielać dającemu zlecenie potrzebnych wiadomości o przebiegu sprawy", PZ_, OB, "informowanie_o_przebiegu_sprawy", ZL)
N("art. 740", "po wykonaniu zlecenia lub po wcześniejszym rozwiązaniu umowy złożyć mu sprawozdanie", PZ_, OB, "zlozenie_sprawozdania",
  f"{ZL} wykonanie_lub_wczesniejsze_rozwiazanie_zlecenia")
N("art. 741", "Przyjmującemu zlecenie nie wolno używać we własnym interesie rzeczy i pieniędzy dającego zlecenie.", PZ_, ZA, "uzywanie_rzeczy_i_pieniedzy_dajacego_zlecenie", ZL)
N("art. 742", "Dający zlecenie powinien zwrócić przyjmującemu zlecenie wydatki, które ten poczynił w celu należytego wykonania zlecenia", DZL, OB,
  "zwrot_wydatkow_przyjmujacemu_zlecenie", ZL)
N("art. 743", "dający zlecenie powinien na żądanie przyjmującego udzielić mu odpowiedniej zaliczki", DZL, OB, "udzielenie_zaliczki",
  f"{ZL} wykonanie_zlecenia_wymaga_wydatkow zadanie_zaliczki_przez_przyjmujacego")
N("art. 744", "wynagrodzenie należy się przyjmującemu dopiero po wykonaniu zlecenia, chyba że co innego wynika z umowy lub z przepisów szczególnych", DZL, OB,
  "zaplata_wynagrodzenia_za_zlecenie", f"{ZL} zlecenie_odplatne zlecenie_wykonane brak_odmiennej_umowy_lub_przepisu_szczegolnego", p="srednia",
  u="Termin płatności (po wykonaniu) ujęty jako warunek wymagalności.")
N("art. 746 § 1", "Dający zlecenie może je wypowiedzieć w każdym czasie.", DZL, UP, "wypowiedzenie_zlecenia", ZL)
N("art. 746 § 2", "Przyjmujący zlecenie może je wypowiedzieć w każdym czasie.", PZ_, UP, "wypowiedzenie_zlecenia", ZL)
N("art. 746 § 3", "Nie można zrzec się z góry uprawnienia do wypowiedzenia zlecenia z ważnych powodów.", ST, ZA, "zrzeczenie_sie_z_gory_wypowiedzenia_z_waznych_powodow",
  f"{ZL} wypowiedzenie_z_waznych_powodow")

# --- Dzielo: art. 627-646 ---
DL = "umowa_o_dzielo"
PRZ, ZAM = "przyjmujący zamówienie", "zamawiający"
KSZ = "wynagrodzenie_kosztorysowe"
RYC = "brak_wynagrodzenie_ryczaltowe"
N("art. 627", "przyjmujący zamówienie zobowiązuje się do wykonania oznaczonego dzieła", PRZ, OB, "wykonanie_dziela", DL)
N("art. 627", "zamawiający do zapłaty wynagrodzenia", ZAM, OB, "zaplata_wynagrodzenia_za_dzielo", DL)
N("art. 629", "każda ze stron może żądać odpowiedniej zmiany umówionego wynagrodzenia", ST, UP, "zadanie_zmiany_wynagrodzenia_kosztorysowego",
  f"{DL} {KSZ} zmiana_cen_lub_stawek_zarzadzeniem_organu_w_toku_wykonywania", p="srednia")
N("art. 630 § 1", "przyjmujący zamówienie może żądać odpowiedniego podwyższenia umówionego wynagrodzenia", PRZ, UP, "zadanie_podwyzszenia_wynagrodzenia",
  f"{DL} {KSZ} {RYC} prace_nieprzewidziane_w_zestawieniu zestawienie_sporzadzil_zamawiajacy",
  u="Brak wynagrodzenia ryczałtowego dopisany jako warunek: ryczałt (art. 632 § 1) i kosztorys to alternatywne sposoby określenia wynagrodzenia.")
N("art. 630 § 1", "może on żądać podwyższenia wynagrodzenia tylko wtedy, gdy mimo zachowania należytej staranności nie mógł przewidzieć konieczności prac dodatkowych",
  PRZ, UP, "zadanie_podwyzszenia_wynagrodzenia",
  f"{DL} {KSZ} {RYC} prace_nieprzewidziane_w_zestawieniu zestawienie_sporzadzil_przyjmujacy brak_mozliwosci_przewidzenia_prac_przy_nalezytej_starannosci")
N("art. 630 § 2", "Przyjmujący zamówienie nie może żądać podwyższenia wynagrodzenia, jeżeli wykonał prace dodatkowe bez uzyskania zgody zamawiającego.",
  PRZ, ZA, "zadanie_podwyzszenia_wynagrodzenia", f"{DL} prace_dodatkowe_wykonane_bez_zgody_zamawiajacego",
  wyj=["art. 630 § 1#1", "art. 630 § 1#2"], u="Wyjątek od § 1 (obu zdań).")
N("art. 631", "zamawiający może od umowy odstąpić, powinien jednak uczynić to niezwłocznie i zapłacić przyjmującemu zamówienie odpowiednią część umówionego wynagrodzenia",
  ZAM, UP, "odstapienie_od_umowy_o_dzielo_przy_znacznym_podwyzszeniu_wynagrodzenia", f"{DL} {KSZ} znaczne_podwyzszenie_wynagrodzenia_kosztorysowego")
N("art. 632 § 1", "przyjmujący zamówienie nie może żądać podwyższenia wynagrodzenia", PRZ, ZA, "zadanie_podwyzszenia_wynagrodzenia",
  f"{DL} wynagrodzenie_ryczaltowe", u="Pozostaje w napięciu z art. 630 tylko wtedy, gdy ryczałt i kosztorys współistnieją (wyłączone warunkiem `brak_wynagrodzenie_ryczaltowe`).")
N("art. 633", "przyjmujący zamówienie powinien ich użyć w sposób odpowiedni oraz złożyć rachunek i zwrócić niezużytą część", PRZ, OB,
  "uzycie_materialow_zamawiajacego_i_rozliczenie", f"{DL} materialy_dostarcza_zamawiajacy")
N("art. 634", "przyjmujący zamówienie powinien niezwłocznie zawiadomić o tym zamawiającego", PRZ, OB, "zawiadomienie_o_przeszkodach_w_wykonaniu_dziela",
  f"{DL} material_nieodpowiedni_lub_inne_okolicznosci_przeszkadzajace")
N("art. 635", "zamawiający może bez wyznaczenia terminu dodatkowego od umowy odstąpić jeszcze przed upływem terminu do wykonania dzieła", ZAM, UP,
  "odstapienie_od_umowy_o_dzielo_przy_opoznieniu", f"{DL} opoznienie_przyjmujacego_czyniace_ukonczenie_w_terminie_nieprawdopodobnym")
N("art. 636 § 1", "zamawiający może wezwać go do zmiany sposobu wykonania i wyznaczyć mu w tym celu odpowiedni termin", ZAM, UP,
  "wezwanie_do_zmiany_sposobu_wykonania_dziela", f"{DL} dzielo_wykonywane_wadliwie_lub_sprzecznie_z_umowa")
N("art. 636 § 1", "Po bezskutecznym upływie wyznaczonego terminu zamawiający może od umowy odstąpić", ZAM, UP, "odstapienie_od_umowy_o_dzielo_przy_wadliwym_wykonaniu",
  f"{DL} dzielo_wykonywane_wadliwie_lub_sprzecznie_z_umowa bezskuteczny_uplyw_terminu_do_zmiany_sposobu")
N("art. 636^1", "stosuje się przepisy art. 543^1, art. 546^1 i art. 548", "inny:ogol_adresatow", DE, "stosowanie_przepisow_o_sprzedazy_konsumenckiej_do_dziela",
  f"{DL} konsument_zamowil_dzielo_bedace_rzecza_ruchoma", p="srednia")
N("art. 638 § 1", "Do odpowiedzialności za wady dzieła stosuje się odpowiednio przepisy o rękojmi przy sprzedaży.", PRZ, OB, "odpowiedzialnosc_za_wady_dziela", DL, p="srednia",
  u="Odesłanie do rękojmi przy sprzedaży (art. 556 i n.) potraktowane jako obowiązek odpowiedzialności.")
N("art. 638 § 1", "Odpowiedzialność przyjmującego zamówienie jest wyłączona, jeżeli wada dzieła powstała z przyczyny tkwiącej w materiale dostarczonym przez zamawiającego.",
  PRZ, ZA, "odpowiedzialnosc_za_wady_dziela", f"{DL} wada_z_materialu_dostarczonego_przez_zamawiajacego",
  wyj=["art. 638 § 1#2"], u="Wyjątek od odesłania do rękojmi zapisany w tekście (zd. 2).")
N("art. 639", "Zamawiający nie może odmówić zapłaty wynagrodzenia mimo niewykonania dzieła", ZAM, ZA, "odmowa_zaplaty_wynagrodzenia_mimo_niewykonania_dziela",
  f"{DL} przyjmujacy_gotow_wykonac_dzielo przeszkoda_z_przyczyn_dotyczacych_zamawiajacego")
N("art. 640", "przyjmujący zamówienie może wyznaczyć zamawiającemu odpowiedni termin z zagrożeniem, iż po bezskutecznym upływie wyznaczonego terminu będzie uprawniony do odstąpienia od umowy",
  PRZ, UP, "wyznaczenie_terminu_do_wspoldzialania", f"{DL} brak_wspoldzialania_zamawiajacego_potrzebnego_do_wykonania_dziela")
N("art. 641 § 1", "Niebezpieczeństwo przypadkowej utraty lub uszkodzenia materiału na wykonanie dzieła obciąża tego, kto materiału dostarczył.", "inny:dostawca_materialu", OB,
  "ponoszenie_niebezpieczenstwa_utraty_materialu", DL)
N("art. 641 § 2", "przyjmujący zamówienie może żądać za wykonaną pracę umówionego wynagrodzenia lub jego odpowiedniej części", PRZ, UP,
  "zadanie_wynagrodzenia_za_zniszczone_dzielo", f"{DL} dzielo_zniszczone_wskutek_wadliwosci_materialu_zamawiajacego_lub_jego_wskazowek przyjmujacy_uprzedzil_zamawiajacego")
N("art. 642 § 1", "W braku odmiennej umowy przyjmującemu zamówienie należy się wynagrodzenie w chwili oddania dzieła.", ZAM, OB, "zaplata_wynagrodzenia_za_dzielo",
  f"{DL} oddanie_dziela brak_odmiennej_umowy")
N("art. 642 § 2", "wynagrodzenie należy się z chwilą spełnienia każdego ze świadczeń częściowych", ZAM, OB, "zaplata_wynagrodzenia_za_dzielo",
  f"{DL} dzielo_oddawane_czesciami wynagrodzenie_obliczone_za_kazda_czesc spelnienie_swiadczenia_czesciowego", szcz=["art. 642 § 1"], p="srednia")
N("art. 643", "Zamawiający obowiązany jest odebrać dzieło", ZAM, OB, "odebranie_dziela", f"{DL} przyjmujacy_wydaje_dzielo_zgodnie_ze_zobowiazaniem")
N("art. 644", "Dopóki dzieło nie zostało ukończone, zamawiający może w każdej chwili od umowy odstąpić płacąc umówione wynagrodzenie.", ZAM, UP,
  "odstapienie_od_umowy_o_dzielo_przed_ukonczeniem", f"{DL} dzielo_nieukonczone")
N("art. 645 § 1", "rozwiązuje się wskutek jego śmierci lub niezdolności do pracy", "inny:umowa_o_dzielo", DE, "rozwiazanie_umowy_o_dzielo_wskutek_smierci_przyjmujacego",
  f"{DL} dzielo_zalezy_od_osobistych_przymiotow_przyjmujacego smierc_lub_niezdolnosc_przyjmujacego")

# --- Roboty budowlane: art. 647-658 ---
RB = "umowa_o_roboty_budowlane"
WYK, INW = "wykonawca", "inwestor"
N("art. 647", "wykonawca zobowiązuje się do oddania przewidzianego w umowie obiektu, wykonanego zgodnie z projektem i z zasadami wiedzy technicznej", WYK, OB,
  "oddanie_obiektu", RB)
N("art. 647", "inwestor zobowiązuje się do dokonania wymaganych przez właściwe przepisy czynności związanych z przygotowaniem robót", INW, OB,
  "przygotowanie_robot_przez_inwestora", RB)
N("art. 647", "do odebrania obiektu i zapłaty umówionego wynagrodzenia", INW, OB, "odebranie_obiektu_i_zaplata_wynagrodzenia", RB)
N("art. 647^1 § 1", "Inwestor odpowiada solidarnie z wykonawcą (generalnym wykonawcą) za zapłatę wynagrodzenia należnego podwykonawcy", INW, OB,
  "solidarna_odpowiedzialnosc_za_wynagrodzenie_podwykonawcy",
  f"{RB} roboty_podwykonawcy_zgloszone_inwestorowi_przed_rozpoczeciem brak_sprzeciwu_inwestora_w_ciagu_trzydziestu_dni", p="srednia",
  u="Zgłoszenie z § 1 albo umowa pisemna z § 2 sprowadzone do jednego warunku.")
N("art. 647^1 § 3", "Inwestor ponosi odpowiedzialność za zapłatę podwykonawcy wynagrodzenia w wysokości ustalonej w umowie między podwykonawcą a wykonawcą", INW, OB,
  "zaplata_wynagrodzenia_podwykonawcy_w_wysokosci_z_umowy", f"{RB} roboty_podwykonawcy_zgloszone_inwestorowi_przed_rozpoczeciem brak_przekroczenia_wynagrodzenia_wykonawcy")
N("art. 647^1 § 6", "Postanowienia umowne sprzeczne z treścią § 1-5 są nieważne.", ST, ZA, "postanowienia_sprzeczne_z_przepisami_o_odpowiedzialnosci_inwestora", RB)
N("art. 648 § 1", "Umowa o roboty budowlane powinna być stwierdzona pismem.", ST, OB, "stwierdzenie_umowy_o_roboty_budowlane_pismem", RB)
N("art. 651", "wykonawca powinien niezwłocznie zawiadomić o tym inwestora", WYK, OB, "zawiadomienie_o_przeszkodach_w_wykonaniu_robot",
  f"{RB} dokumentacja_lub_urzadzenia_inwestora_nieodpowiednie_lub_inne_przeszkody")
N("art. 654", "inwestor obowiązany jest na żądanie wykonawcy przyjmować wykonane roboty częściowo, w miarę ich ukończenia, za zapłatą odpowiedniej części wynagrodzenia", INW, OB,
  "przyjmowanie_robot_czesciowo", f"{RB} zadanie_wykonawcy brak_odmiennego_postanowienia_umowy")
N("art. 649^2 § 1", "Nie można przez czynność prawną wyłączyć ani ograniczyć prawa wykonawcy (generalnego wykonawcy) do żądania od inwestora gwarancji zapłaty.", ST, ZA,
  "wylaczenie_lub_ograniczenie_prawa_do_gwarancji_zaplaty", RB)
N("art. 649^3 § 1", "może w każdym czasie żądać od inwestora gwarancji zapłaty do wysokości ewentualnego roszczenia z tytułu wynagrodzenia", WYK, UP,
  "zadanie_gwarancji_zaplaty", RB)
N("art. 649^4 § 1", "uprawniony jest do odstąpienia od umowy z winy inwestora ze skutkiem na dzień odstąpienia", WYK, UP, "odstapienie_od_umowy_z_winy_inwestora",
  f"{RB} brak_gwarancji_zaplaty_w_terminie_nie_krotszym_niz_45_dni")
N("art. 649^4 § 3", "Inwestor nie może odmówić zapłaty wynagrodzenia mimo niewykonania robót budowlanych", INW, ZA,
  "odmowa_zaplaty_wynagrodzenia_mimo_niewykonania_robot", f"{RB} wykonawca_gotow_wykonac_roboty przeszkoda_z_przyczyn_dotyczacych_inwestora")
N("art. 655", "wykonawca może żądać umówionego wynagrodzenia lub jego odpowiedniej części", WYK, UP, "zadanie_wynagrodzenia_za_zniszczony_obiekt",
  f"{RB} obiekt_zniszczony_wskutek_wadliwosci_materialow_inwestora_lub_jego_wskazowek wykonawca_uprzedzil_inwestora", p="srednia")
