"""Reczne typowanie norm KC art. 535-602 (umowa sprzedazy). Zrodlo danych dla extract_norms.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, p=, u=)
  - przepis: jak w szkicu ("art. 543^1 § 1", "art. 549 pkt 2", "art. 556^1 § 1 pkt 1");
  - cytat: dosłowny fragment jednostki (test sprawdza, że jest podciągiem tekstu z parsera);
  - warunki: identyfikatory oddzielone spacjami; `brak_X` = negacja faktu `X` (konwencja:
    „brak_odmiennej_umowy" = nie zachodzi `odmiennej_umowy”);
  - szcz: przepisy norm, wobec których ta jest lex specialis (węższa, wyłącza ogólną w swoim zakresie);
    inaczej niż wyj nie wynika z sygnału w tekście ("chyba że", "z wyjątkiem"), tylko z zestawienia przepisów;
  - wyj: przepisy norm, od których ta jest wyjątkiem; "art. 558 § 1#2" = druga norma tej jednostki;
  - jedna norma = jedno zdanie normatywne albo jedna czynność w zdaniu złożonym (uwagi to notują).
Wyjątek wpisujemy tylko tam, gdzie tekst go sygnalizuje („chyba że”, „z zastrzeżeniem”, „jednakże”,
„nie stosuje się”, „może odmówić”); reszta relacji lex specialis zostaje jawnie niezaznaczona.
"""

S, K, ST, SA = "sprzedawca", "kupujący", "strony", "sąd"
OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
NORMY: list[dict] = []


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


US = "umowa_sprzedazy"
KON = "kupujacy_konsument"
WAD = "rzecz_ma_wade"
BOU = "brak_odmiennej_umowy"
RAT = "sprzedaz_na_raty"
WATP = "watpliwosci_co_do_woli_stron"
GAR = "udzielona_gwarancja"
PIER = "prawo_pierwokupu"
ODK = "prawo_odkupu"
GWA, UPG = "inny:gwarant", "inny:uprawniony_z_gwarancji"
ZOB, UPP = "inny:zobowiazany_z_pierwokupu", "inny:uprawniony_do_pierwokupu"
OG = "inny:ogol_adresatow"

# --- Dzial I: art. 535-545 ---
N("art. 535 § 1", "sprzedawca zobowiązuje się przenieść na kupującego własność rzeczy", S, OB, "przeniesienie_wlasnosci", US,
  u="Zdanie złożone: cztery świadczenia typowane osobno (535-1 .. 535-1d).")
N("art. 535 § 1", "wydać mu rzecz", S, OB, "wydanie_rzeczy", US)
N("art. 535 § 1", "kupujący zobowiązuje się rzecz odebrać", K, OB, "odebranie_rzeczy", US)
N("art. 535 § 1", "zapłacić sprzedawcy cenę", K, OB, "zaplata_ceny", US)
N("art. 536 § 1", "Cenę można określić przez wskazanie podstaw do jej ustalenia.", ST, UP, "okreslenie_ceny_przez_wskazanie_podstaw", US)
N("art. 536 § 2", "poczytuje się w razie wątpliwości, że chodziło o cenę w miejscu i czasie, w którym rzecz ma być kupującemu wydana",
  SA, DE, "wykladnia_ceny_wedlug_stosunkow_danego_rodzaju", f"{US} cena_przyjeta_w_stosunkach_danego_rodzaju {WATP}", p="srednia",
  u="Reguła interpretacyjna, adresat: sąd.")
N("art. 537 § 1", "cena ta wiąże strony bez względu na to, jaką cenę w umowie ustaliły", ST, OB, "stosowanie_ceny_sztywnej",
  f"{US} zarzadzenie_o_cenie_sztywnej")
N("art. 537 § 2", "Sprzedawca, który otrzymał cenę wyższą od ceny sztywnej, obowiązany jest zwrócić kupującemu pobraną różnicę", S, OB,
  "zwrot_roznicy_ceny", f"{US} zarzadzenie_o_cenie_sztywnej cena_otrzymana_wyzsza_od_regulowanej")
N("art. 537 § 3", "obowiązany jest zapłacić cenę sztywną tylko wtedy, gdy przed zużyciem lub odprzedaniem rzeczy znał cenę sztywną lub mógł ją znać przy zachowaniu należytej staranności",
  K, OB, "zaplata_ceny", f"{US} zarzadzenie_o_cenie_sztywnej umowna_cena_nizsza_od_sztywnej rzecz_zuzyta_lub_odprzedana znajomosc_ceny_sztywnej",
  u="Warunek „znał lub mógł znać” sprowadzony do jednego faktu.")
N("art. 537 § 3", "Kupujący, który rzeczy nie zużył ani nie odprzedał, może od umowy odstąpić.", K, UP, "odstapienie_od_umowy_o_cenie_sztywnej",
  f"{US} zarzadzenie_o_cenie_sztywnej umowna_cena_nizsza_od_sztywnej brak_rzecz_zuzyta_lub_odprzedana")
N("art. 538", "kupujący nie jest obowiązany do zapłaty ceny wyższej", K, UP, "odmowa_zaplaty_ceny_wyzszej_od_maksymalnej",
  f"{US} zarzadzenie_o_cenie_maksymalnej cena_zadana_wyzsza_od_maksymalnej", p="srednia", u="„Nie jest obowiązany” jako uprawnienie odmowy.")
N("art. 538", "sprzedawca, który otrzymał cenę wyższą, obowiązany jest zwrócić kupującemu pobraną różnicę", S, OB, "zwrot_roznicy_ceny",
  f"{US} zarzadzenie_o_cenie_maksymalnej cena_otrzymana_wyzsza_od_regulowanej")
N("art. 539", "sprzedawcy, który otrzymał cenę niższą, przysługuje roszczenie o dopłatę różnicy", S, UP, "roszczenie_o_doplate_roznicy_ceny",
  f"{US} zarzadzenie_o_cenie_minimalnej cena_otrzymana_nizsza_od_minimalnej")
N("art. 540 § 1", "stosuje się, zależnie od właściwości takiej ceny, bądź przepisy o cenie sztywnej, bądź przepisy o cenie maksymalnej",
  OG, DE, "stosowanie_przepisow_o_cenie_wynikowej", f"{US} cena_wynikowa", p="srednia")
N("art. 540 § 2", "cenę tę ustali sąd", SA, KO, "ustalenie_ceny_wynikowej", f"{US} cena_wynikowa spor_o_obliczenie_ceny_wynikowej")
N("art. 541", "przedawnia się z upływem roku od dnia zapłaty", "inny:wierzyciel_roszczenia_o_roznice_ceny", DE,
  "przedawnienie_roszczenia_o_roznice_ceny", f"{US} roszczenie_o_roznice_ceny_regulowanej")
N("art. 543", "uważa się za ofertę sprzedaży", OG, DE, "kwalifikacja_wystawienia_rzeczy_jako_oferty", "wystawienie_rzeczy_na_widok_publiczny_z_cena")
N("art. 543^1 § 1", "sprzedawca obowiązany jest niezwłocznie wydać rzecz kupującemu, nie później niż trzydzieści dni od dnia zawarcia umowy, chyba że umowa stanowi inaczej",
  S, OB, "wydanie_rzeczy", f"{US} {KON} {BOU}")
N("art. 543^1 § 2", "kupujący może wyznaczyć dodatkowy termin do wydania rzeczy", K, UP, "wyznaczenie_dodatkowego_terminu_wydania",
  f"{US} {KON} opoznienie_sprzedawcy_z_wydaniem")
N("art. 543^1 § 2", "po jego bezskutecznym upływie może od umowy odstąpić", K, UP, "odstapienie_od_umowy_przy_opoznieniu_wydania",
  f"{US} {KON} opoznienie_sprzedawcy_z_wydaniem bezskuteczny_uplyw_dodatkowego_terminu")
N("art. 544 § 1", "poczytuje się w razie wątpliwości, że wydanie zostało dokonane z chwilą, gdy w celu dostarczenia rzeczy na miejsce przeznaczenia sprzedawca powierzył ją przewoźnikowi",
  OG, DE, "moment_wydania_rzeczy", f"{US} przesylka_do_miejsca_innego_niz_miejsce_spelnienia {WATP}")
N("art. 544 § 2", "kupujący obowiązany jest zapłacić cenę dopiero po nadejściu rzeczy na miejsce przeznaczenia i po umożliwieniu mu zbadania rzeczy",
  K, OB, "zaplata_ceny", f"{US} przesylka_do_miejsca_innego_niz_miejsce_spelnienia rzecz_nadeszla_na_miejsce_przeznaczenia umozliwienie_zbadania_rzeczy",
  wyj=["art. 544 § 1"], p="srednia", u="„Jednakże” względem § 1; warunki określają, kiedy zapłata jest wymagalna.")
N("art. 545 § 1", "Sposób wydania i odebrania rzeczy sprzedanej powinien zapewnić jej całość i nienaruszalność", ST, OB,
  "zapewnienie_calosci_rzeczy_przy_wydaniu", US)
N("art. 545 § 2", "kupujący obowiązany jest zbadać przesyłkę w czasie i w sposób przyjęty przy przesyłkach tego rodzaju", K, OB,
  "zbadanie_przesylki", f"{US} rzecz_przeslana_za_posrednictwem_przewoznika")
N("art. 545 § 2", "obowiązany jest dokonać wszelkich czynności niezbędnych do ustalenia odpowiedzialności przewoźnika", K, OB,
  "ustalenie_odpowiedzialnosci_przewoznika", f"{US} rzecz_przeslana_za_posrednictwem_przewoznika ubytek_lub_uszkodzenie_w_czasie_przewozu")
N("art. 546 § 1", "Sprzedawca obowiązany jest przed zawarciem umowy udzielić kupującemu potrzebnych wyjaśnień o stosunkach prawnych i faktycznych dotyczących rzeczy",
  S, OB, "udzielenie_wyjasnien_o_rzeczy", "przed_zawarciem_umowy_sprzedazy")
N("art. 546 § 2", "Sprzedawca obowiązany jest wydać posiadane przez siebie dokumenty, które dotyczą rzeczy", S, OB, "wydanie_dokumentow_dotyczacych_rzeczy",
  f"{US} sprzedawca_posiada_dokumenty_dotyczace_rzeczy")
N("art. 546 § 2", "sprzedawca obowiązany jest wydać uwierzytelniony wyciąg z dokumentu", S, OB, "wydanie_wyciagu_z_dokumentu",
  f"{US} sprzedawca_posiada_dokumenty_dotyczace_rzeczy dokument_dotyczy_takze_innych_rzeczy")
N("art. 546 § 2", "sprzedawca obowiązany jest załączyć instrukcję i udzielić wyjaśnień dotyczących sposobu korzystania z rzeczy", S, OB,
  "zalaczenie_instrukcji_i_wyjasnien", f"{US} instrukcja_potrzebna_do_nalezytego_korzystania_z_rzeczy")
N("art. 546^1 § 1", "sprzedawca jest obowiązany udzielić mu przed zawarciem umowy jasnych, zrozumiałych i niewprowadzających w błąd informacji w języku polskim",
  S, OB, "informowanie_konsumenta_przed_zawarciem_umowy", f"{US} {KON} przed_zawarciem_umowy_sprzedazy")
N("art. 546^1 § 2", "informacje, o których mowa w § 1, powinny znajdować się na rzeczy sprzedanej lub być z nią trwale połączone", S, OB,
  "umieszczenie_informacji_na_rzeczy", f"{US} {KON} rzecz_w_opakowaniu_jednostkowym_lub_zestawie")
N("art. 546^1 § 2", "sprzedawca jest obowiązany umieścić w miejscu sprzedaży informację", S, OB, "umieszczenie_informacji_w_miejscu_sprzedazy",
  f"{US} {KON} brak_rzecz_w_opakowaniu_jednostkowym_lub_zestawie")
N("art. 546^1 § 3", "Sprzedawca jest obowiązany zapewnić w miejscu sprzedaży odpowiednie warunki techniczno-organizacyjne", S, OB,
  "zapewnienie_warunkow_wyboru_i_sprawdzenia_rzeczy", US,
  u="Bez warunku konsumenta: tekst § 3 go nie zawiera (decyzja właściciela, #11).")
N("art. 546^1 § 4", "Na żądanie kupującego sprzedawca jest obowiązany wyjaśnić znaczenie poszczególnych postanowień umowy", S, OB,
  "wyjasnienie_postanowien_umowy", f"{US} {KON} zadanie_kupujacego_wyjasnienia_umowy", p="srednia")
N("art. 546^1 § 5", "Sprzedawca jest obowiązany wydać kupującemu wraz z rzeczą sprzedaną wszystkie elementy jej wyposażenia oraz sporządzone w języku polskim instrukcje",
  S, OB, "wydanie_wyposazenia_i_instrukcji_obslugi", f"{US} {KON}", p="srednia")
# --- koszty i ryzyko ---
N("art. 547 § 1", "sprzedawca ponosi koszty wydania", S, OB, "ponoszenie_kosztow_wydania", f"{US} {BOU}",
  u="Obejmuje m.in. opakowanie, ubezpieczenie za czas przewozu i przesłanie.")
N("art. 547 § 1", "a koszty odebrania ponosi kupujący", K, OB, "ponoszenie_kosztow_odebrania", f"{US} {BOU}")
N("art. 547 § 2", "koszty ubezpieczenia i przesłania ponosi kupujący", K, OB, "ponoszenie_kosztow_przesylki",
  f"{US} przesylka_do_miejsca_innego_niz_miejsce_spelnienia", wyj=["art. 547 § 1"], p="srednia",
  u="Odstępstwo od § 1; dyspozytywność dziedziczona z § 1, brak_odmiennej_umowy nie wpisany.")
N("art. 547 § 3", "Koszty niewymienione w paragrafach poprzedzających ponoszą obie strony po połowie", ST, OB, "ponoszenie_kosztow_pozostalych_po_polowie",
  f"{US} {BOU} koszt_niewymieniony_w_art_547")
N("art. 548 § 1", "przechodzą na kupującego korzyści i ciężary związane z rzeczą oraz niebezpieczeństwo przypadkowej utraty lub uszkodzenia rzeczy",
  OG, DE, "przejscie_korzysci_ciezarow_i_ryzyka", f"{US} wydanie_rzeczy_kupujacemu")
N("art. 548 § 2", "poczytuje się w razie wątpliwości, że niebezpieczeństwo przypadkowej utraty lub uszkodzenia rzeczy przechodzi na kupującego z tą samą chwilą",
  OG, DE, "przejscie_ryzyka_z_chwila_przejscia_korzysci", f"{US} zastrzezenie_innej_chwili_przejscia_korzysci {WATP}", wyj=["art. 548 § 1"])
N("art. 548 § 3", "niebezpieczeństwo przypadkowej utraty lub uszkodzenia rzeczy przechodzi na kupującego z chwilą jej wydania kupującemu", OG, DE,
  "przejscie_ryzyka_przy_przesylce_do_konsumenta", f"{US} {KON} przesylka_przez_sprzedawce", p="srednia")
N("art. 548 § 3", "Za wydanie rzeczy uważa się jej powierzenie przez sprzedawcę przewoźnikowi, jeżeli sprzedawca nie miał wpływu na wybór przewoźnika przez kupującego",
  OG, DE, "moment_wydania_rzeczy", f"{US} {KON} przesylka_przez_sprzedawce brak_wplyw_sprzedawcy_na_wybor_przewoznika")
N("art. 548 § 3", "Postanowienia mniej korzystne dla kupującego są nieważne.", ST, ZA, "postanowienia_mniej_korzystne_dla_konsumenta_w_art_548",
  f"{US} {KON} przesylka_przez_sprzedawce", p="srednia", u="Nieważność typowana jako zakaz zastrzegania.")
N("art. 549 pkt 1", "wykonać uprawnienia, które przysługują wierzycielowi w razie zwłoki dłużnika ze spełnieniem świadczenia wzajemnego", S, UP,
  "wykonanie_uprawnien_wierzyciela_przy_zwloce", f"{US} zastrzezenie_oznaczenia_przez_kupujacego zwloka_kupujacego_z_oznaczeniem")
N("art. 549 pkt 2", "dokonać sam oznaczenia i podać je do wiadomości kupującego", S, UP, "samodzielne_oznaczenie_wlasciwosci_rzeczy",
  f"{US} zastrzezenie_oznaczenia_przez_kupujacego zwloka_kupujacego_z_oznaczeniem")
N("art. 549 pkt 2", "po bezskutecznym upływie wyznaczonego terminu oznaczenie dokonane przez sprzedawcę staje się dla kupującego wiążące", OG, DE,
  "wiazaca_moc_oznaczenia_sprzedawcy", f"{US} zwloka_kupujacego_z_oznaczeniem bezskuteczny_uplyw_terminu_do_odmiennego_oznaczenia")
N("art. 550", "sprzedawca nie może w zakresie, w którym wyłączność została zastrzeżona, ani bezpośrednio, ani pośrednio zawierać umów sprzedaży, które mogłyby naruszyć wyłączność przysługującą kupującemu",
  S, ZA, "zawieranie_umow_naruszajacych_wylacznosc", f"{US} zastrzezona_wylacznosc_na_rzecz_kupujacego")
N("art. 551 § 1", "sprzedawca może oddać rzecz na przechowanie na koszt i niebezpieczeństwo kupującego", S, UP, "oddanie_rzeczy_na_przechowanie",
  f"{US} zwloka_kupujacego_z_odebraniem")
N("art. 551 § 2", "Sprzedawca może również sprzedać rzecz na rachunek kupującego", S, UP, "sprzedaz_rzeczy_na_rachunek_kupujacego",
  f"{US} zwloka_kupujacego_z_odebraniem")
N("art. 551 § 2", "powinien jednak uprzednio wyznaczyć kupującemu dodatkowy termin do odebrania, chyba że wyznaczenie terminu nie jest możliwe albo że rzecz jest narażona na zepsucie, albo że z innych względów groziłaby szkoda",
  S, OB, "wyznaczenie_dodatkowego_terminu_do_odebrania",
  f"{US} zwloka_kupujacego_z_odebraniem zamiar_sprzedazy_rzeczy_na_rachunek_kupujacego brak_niemozliwosc_wyznaczenia_terminu brak_rzecz_narazona_na_zepsucie brak_grozba_szkody_z_innych_wzgledow")
N("art. 551 § 2", "O dokonaniu sprzedaży sprzedawca obowiązany jest niezwłocznie zawiadomić kupującego", S, OB, "zawiadomienie_kupujacego_o_sprzedazy_rzeczy",
  f"{US} sprzedaz_rzeczy_na_rachunek_kupujacego_dokonana")
N("art. 552", "sprzedawca może powstrzymać się z dostarczeniem dalszych części rzeczy sprzedanych wyznaczając kupującemu odpowiedni termin do zabezpieczenia zapłaty",
  S, UP, "powstrzymanie_sie_z_dostawa_dalszych_czesci", f"{US} dostawa_czesciami zwloka_lub_watpliwa_zaplata_za_czesc_rzeczy",
  u="Dwie alternatywne przesłanki (zwłoka albo wątpliwa zapłata) zwinięte w jeden fakt.", p="srednia")
N("art. 552", "po bezskutecznym upływie wyznaczonego terminu może od umowy odstąpić", S, UP, "odstapienie_od_umowy_z_powodu_braku_zabezpieczenia_zaplaty",
  f"{US} dostawa_czesciami zwloka_lub_watpliwa_zaplata_za_czesc_rzeczy bezskuteczny_uplyw_terminu_do_zabezpieczenia_zaplaty")
N("art. 554", "przedawniają się z upływem lat dwóch", "inny:wierzyciel_roszczenia_ze_sprzedazy", DE, "przedawnienie_roszczen_ze_sprzedazy_w_dzialalnosci_gospodarczej",
  f"{US} sprzedaz_w_zakresie_dzialalnosci_przedsiebiorstwa_sprzedawcy", p="srednia")
N("art. 555", "Przepisy o sprzedaży rzeczy stosuje się odpowiednio do sprzedaży energii, praw oraz wody", OG, DE,
  "stosowanie_przepisow_o_sprzedazy_rzeczy_odpowiednio", "sprzedaz_energii_praw_lub_wody")
# --- rekojmia ---
N("art. 556", "Sprzedawca jest odpowiedzialny względem kupującego, jeżeli rzecz sprzedana ma wadę (rękojmia)", S, OB, "odpowiedzialnosc_z_tytulu_rekojmi",
  f"{US} {WAD}")
N("art. 556^1 § 1", "Wada polega na niezgodności rzeczy sprzedanej z umową.", OG, DE, "wada_jako_niezgodnosc_z_umowa", US)
N("art. 556^1 § 1 pkt 1", "nie ma właściwości, które rzecz tego rodzaju powinna mieć ze względu na cel w umowie oznaczony albo wynikający z okoliczności lub przeznaczenia",
  OG, DE, "niezgodnosc_rzeczy_z_umowa", f"{US} rzecz_bez_wlasciwosci_wynikajacych_z_celu")
N("art. 556^1 § 1 pkt 2", "nie ma właściwości, o których istnieniu sprzedawca zapewnił kupującego", OG, DE, "niezgodnosc_rzeczy_z_umowa",
  f"{US} rzecz_bez_zapewnionych_wlasciwosci")
N("art. 556^1 § 1 pkt 3", "nie nadaje się do celu, o którym kupujący poinformował sprzedawcę przy zawarciu umowy, a sprzedawca nie zgłosił zastrzeżenia", OG, DE,
  "niezgodnosc_rzeczy_z_umowa", f"{US} rzecz_nie_nadaje_sie_do_celu_podanego_przez_kupujacego brak_zastrzezenie_sprzedawcy_co_do_przeznaczenia")
N("art. 556^1 § 1 pkt 4", "została kupującemu wydana w stanie niezupełnym", OG, DE, "niezgodnosc_rzeczy_z_umowa", f"{US} rzecz_wydana_w_stanie_niezupelnym")
N("art. 556^1 § 2", "na równi z zapewnieniem sprzedawcy traktuje się publiczne zapewnienia producenta lub jego przedstawiciela", OG, DE,
  "rownowaznosc_publicznych_zapewnien_producenta_z_zapewnieniem_sprzedawcy", f"{US} {KON}")
N("art. 556^1 § 3", "Rzecz sprzedana ma wadę także w razie nieprawidłowego jej zamontowania i uruchomienia", OG, DE, "wada_z_powodu_nieprawidlowego_zamontowania",
  f"{US} nieprawidlowe_zamontowanie_lub_uruchomienie_przez_odpowiedzialny_podmiot")
N("art. 556^2", "domniemywa się, że wada lub jej przyczyna istniała w chwili przejścia niebezpieczeństwa na kupującego", SA, DE,
  "domniemanie_istnienia_wady_w_chwili_przejscia_ryzyka", f"{US} {KON} wada_stwierdzona_przed_uplywem_roku_od_wydania")
N("art. 556^3", "Rzecz dotknięta jest wadą prawną, jeżeli stanowi własność osoby trzeciej, jest obciążona prawem osoby trzeciej albo ograniczenie w korzystaniu lub rozporządzaniu rzeczą wynika z decyzji lub orzeczenia właściwego organu",
  OG, DE, "wada_prawna", US)
N("art. 556^3", "Pozostałe wady stanowią wady fizyczne.", OG, DE, "wada_fizyczna", f"{US} {WAD} brak_wada_prawna")
N("art. 556^4", "stosuje się do osoby fizycznej zawierającej umowę bezpośrednio związaną z jej działalnością gospodarczą, gdy z treści tej umowy wynika, że nie posiada ona dla tej osoby charakteru zawodowego",
  OG, DE, "rozszerzenie_pojecia_konsumenta_na_osobe_fizyczna_przedsiebiorce", f"{US} umowa_bez_charakteru_zawodowego_dla_osoby_fizycznej",
  p="srednia", u="Z wyjątkiem art. 558 § 1 zd. 2 (wyłączenie zapisane w uwagach, nie w wyjatki_od, bo dotyczy zakresu stosowania).")
N("art. 556^5", "Przepisów art. 563 oraz art. 567 § 2 dotyczących kupującego nie stosuje się do osoby fizycznej zawierającej umowę bezpośrednio związaną z jej działalnością gospodarczą",
  OG, DE, "wylaczenie_art_563_i_567_par_2_wobec_osoby_fizycznej", f"{US} umowa_bez_charakteru_zawodowego_dla_osoby_fizycznej",
  wyj=["art. 563 § 1", "art. 567 § 2"])
N("art. 557 § 1", "Sprzedawca jest zwolniony od odpowiedzialności z tytułu rękojmi, jeżeli kupujący wiedział o wadzie w chwili zawarcia umowy", S, DE,
  "zwolnienie_od_odpowiedzialnosci_z_rekojmi", f"{US} {WAD} wiedza_kupujacego_o_wadzie_w_chwili_zawarcia_umowy", wyj=["art. 556"])
N("art. 557 § 2", "sprzedawca jest zwolniony od odpowiedzialności z tytułu rękojmi, jeżeli kupujący wiedział o wadzie w chwili wydania rzeczy", S, DE,
  "zwolnienie_od_odpowiedzialnosci_z_rekojmi", f"{US} {WAD} rzecz_oznaczona_co_do_gatunku_lub_przyszla wiedza_kupujacego_o_wadzie_w_chwili_wydania", wyj=["art. 556"])
N("art. 557 § 3", "Sprzedawca nie jest odpowiedzialny względem kupującego będącego konsumentem za to, że rzecz sprzedana nie ma właściwości wynikających z publicznych zapewnień",
  S, DE, "zwolnienie_od_odpowiedzialnosci_z_rekojmi", f"{US} {KON} publiczne_zapewnienia_nieznane_lub_bez_wplywu_lub_sprostowane", wyj=["art. 556"], p="srednia")
N("art. 558 § 1", "Strony mogą odpowiedzialność z tytułu rękojmi rozszerzyć, ograniczyć lub wyłączyć.", ST, UP, "modyfikacja_odpowiedzialnosci_z_rekojmi", US)
N("art. 558 § 1", "Jeżeli kupującym jest konsument, ograniczenie lub wyłączenie odpowiedzialności z tytułu rękojmi jest dopuszczalne tylko w przypadkach określonych w przepisach szczególnych",
  ST, ZA, "modyfikacja_odpowiedzialnosci_z_rekojmi", f"{US} {KON} brak_przepis_szczegolny_dopuszczajacy_modyfikacje", wyj=["art. 558 § 1#1"])
N("art. 558 § 2", "Wyłączenie lub ograniczenie odpowiedzialności z tytułu rękojmi jest bezskuteczne, jeżeli sprzedawca zataił podstępnie wadę przed kupującym",
  ST, DE, "bezskutecznosc_modyfikacji_rekojmi_przy_podstepie", f"{US} sprzedawca_zatail_podstepnie_wade", wyj=["art. 558 § 1#1"])
N("art. 559", "Sprzedawca jest odpowiedzialny z tytułu rękojmi za wady fizyczne, które istniały w chwili przejścia niebezpieczeństwa na kupującego", S, OB,
  "odpowiedzialnosc_z_tytulu_rekojmi", f"{US} wada_fizyczna wada_istniala_w_chwili_przejscia_ryzyka")
N("art. 560 § 1", "kupujący może złożyć oświadczenie o obniżeniu ceny albo odstąpieniu od umowy, chyba że sprzedawca niezwłocznie i bez nadmiernych niedogodności dla kupującego wymieni rzecz wadliwą na wolną od wad albo wadę usunie",
  K, UP, "obnizenie_ceny_z_powodu_wady", f"{US} {WAD} brak_niezwloczna_wymiana_lub_naprawa_przez_sprzedawce",
  u="Zdanie złożone: obniżenie ceny i odstąpienie typowane osobno.")
N("art. 560 § 1", "kupujący może złożyć oświadczenie o obniżeniu ceny albo odstąpieniu od umowy, chyba że sprzedawca niezwłocznie i bez nadmiernych niedogodności dla kupującego wymieni rzecz wadliwą na wolną od wad albo wadę usunie",
  K, UP, "odstapienie_od_umowy_z_powodu_wady", f"{US} {WAD} brak_niezwloczna_wymiana_lub_naprawa_przez_sprzedawce")
N("art. 560 § 1", "Ograniczenie to nie ma zastosowania, jeżeli rzecz była już wymieniona lub naprawiana przez sprzedawcę albo sprzedawca nie uczynił zadość obowiązkowi wymiany rzeczy na wolną od wad lub usunięcia wady",
  OG, DE, "wylaczenie_ograniczenia_prawa_obnizenia_i_odstapienia", f"{US} {WAD} rzecz_juz_wymieniona_lub_naprawiana_albo_obowiazek_niewykonany", p="srednia",
  u="Zdejmuje „chyba że” z zdania 1; nie da się tego wyrazić przez wyjatki_od, bo dotyczy warunku, nie całej normy.")
N("art. 560 § 3", "Obniżona cena powinna pozostawać w takiej proporcji do ceny wynikającej z umowy, w jakiej wartość rzeczy z wadą pozostaje do wartości rzeczy bez wady",
  OG, DE, "sposob_obliczenia_obnizonej_ceny", f"{US} obnizenie_ceny_z_powodu_wady_zlozone")
N("art. 560 § 4", "Kupujący nie może odstąpić od umowy, jeżeli wada jest nieistotna", K, ZA, "odstapienie_od_umowy_z_powodu_wady",
  f"{US} {WAD} wada_nieistotna", p="srednia", szcz=["art. 560 § 1#2", "art. 568 § 3"],
  u="Brak sygnału wyjątku w tekście, więc wyjatki_od puste; §4 zawęża §1 i art. 568 § 3 (lex specialis, pole szczegolna_wobec).")
N("art. 561 § 1", "kupujący może żądać wymiany rzeczy na wolną od wad albo usunięcia wady", K, UP, "zadanie_wymiany_lub_naprawy", f"{US} {WAD}")
N("art. 561 § 2", "Sprzedawca jest obowiązany wymienić rzecz wadliwą na wolną od wad lub usunąć wadę w rozsądnym czasie bez nadmiernych niedogodności dla kupującego",
  S, OB, "wymiana_lub_naprawa_rzeczy", f"{US} {WAD} zadanie_wymiany_lub_naprawy_przez_kupujacego")
N("art. 561 § 3", "Sprzedawca może odmówić zadośćuczynienia żądaniu kupującego, jeżeli doprowadzenie do zgodności z umową rzeczy wadliwej w sposób wybrany przez kupującego jest niemożliwe albo w porównaniu z drugim możliwym sposobem doprowadzenia do zgodności z umową wymagałoby nadmiernych kosztów",
  S, UP, "odmowa_wymiany_lub_naprawy", f"{US} {WAD} zadanie_wymiany_lub_naprawy_przez_kupujacego sposob_wybrany_niemozliwy_lub_nadmiernie_kosztowny", wyj=["art. 561 § 2"])
N("art. 561 § 3", "Jeżeli kupującym jest przedsiębiorca, sprzedawca może odmówić wymiany rzeczy na wolną od wad lub usunięcia wady także wtedy, gdy koszty zadośćuczynienia temu obowiązkowi przewyższają cenę rzeczy sprzedanej",
  S, UP, "odmowa_wymiany_lub_naprawy", f"{US} {WAD} kupujacy_przedsiebiorca zadanie_wymiany_lub_naprawy_przez_kupujacego koszty_przewyzszaja_cene_rzeczy", wyj=["art. 561 § 2"])
N("art. 561^1 § 1", "kupujący może żądać od sprzedawcy demontażu i ponownego zamontowania po dokonaniu wymiany na wolną od wad lub usunięciu wady", K, UP,
  "zadanie_demontazu_i_ponownego_zamontowania", f"{US} {WAD} rzecz_wadliwa_zostala_zamontowana")
N("art. 561^1 § 1", "kupujący jest upoważniony do dokonania tych czynności na koszt i niebezpieczeństwo sprzedawcy", K, UP,
  "demontaz_i_zamontowanie_przez_kupujacego_na_koszt_sprzedawcy", f"{US} {WAD} rzecz_wadliwa_zostala_zamontowana niewykonanie_obowiazku_demontazu_przez_sprzedawce")
N("art. 561^1 § 2", "Sprzedawca może odmówić demontażu i ponownego zamontowania, jeżeli koszt tych czynności przewyższa cenę rzeczy sprzedanej", S, UP,
  "odmowa_demontazu_i_ponownego_zamontowania", f"{US} {WAD} koszt_demontazu_przewyzsza_cene_rzeczy", wyj=["art. 561^3"], p="srednia",
  u="Wyjątek od ponoszenia kosztów (561^3 „z zastrzeżeniem”).")
N("art. 561^2 § 1", "Kupujący, który wykonuje uprawnienia z tytułu rękojmi, jest obowiązany na koszt sprzedawcy dostarczyć rzecz wadliwą do miejsca oznaczonego w umowie sprzedaży",
  K, OB, "dostarczenie_rzeczy_wadliwej_do_miejsca_wskazanego", f"{US} {WAD} wykonywanie_uprawnien_z_rekojmi")
N("art. 561^2 § 2", "kupujący obowiązany jest udostępnić rzecz sprzedawcy w miejscu, w którym rzecz się znajduje", K, OB, "udostepnienie_rzeczy_w_miejscu_jej_polozenia",
  f"{US} {WAD} wykonywanie_uprawnien_z_rekojmi dostarczenie_nadmiernie_utrudnione", wyj=["art. 561^2 § 1"], p="srednia")
N("art. 561^2 § 3", "Przepisy § 1 i 2 stosuje się do zwrotu rzeczy w razie odstąpienia od umowy i wymiany rzeczy na wolną od wad", OG, DE,
  "stosowanie_art_561_2_par_1_i_2_do_zwrotu_rzeczy", f"{US} odstapienie_od_umowy_lub_wymiana_rzeczy")
N("art. 561^3", "koszty wymiany lub naprawy ponosi sprzedawca", S, OB, "ponoszenie_kosztow_wymiany_lub_naprawy", f"{US} {WAD} wymiana_lub_naprawa_rzeczy")
N("art. 561^3", "W szczególności obejmuje to koszty demontażu i dostarczenia rzeczy, robocizny, materiałów oraz ponownego zamontowania i uruchomienia", OG, DE,
  "zakres_kosztow_wymiany_lub_naprawy", f"{US} {WAD} wymiana_lub_naprawa_rzeczy")
N("art. 561^4", "Sprzedawca obowiązany jest przyjąć od kupującego rzecz wadliwą w razie wymiany rzeczy na wolną od wad lub odstąpienia od umowy", S, OB,
  "przyjecie_rzeczy_wadliwej", f"{US} {WAD} wymiana_rzeczy_lub_odstapienie_od_umowy")
N("art. 561^5", "uważa się, że żądanie to uznał za uzasadnione", S, DE, "uznanie_zadania_konsumenta_za_uzasadnione",
  f"{US} {KON} zadanie_wymiany_naprawy_lub_obnizenia_ceny_zglosone brak_ustosunkowanie_sprzedawcy_w_14_dni")
N("art. 562 § 1", "kupujący może od umowy odstąpić także co do części rzeczy, które mają być dostarczone później", K, UP, "odstapienie_od_umowy_co_do_pozniejszych_czesci",
  f"{US} dostawa_czesciami brak_dostawa_rzeczy_wolnych_od_wad_mimo_zadania")
N("art. 563 § 1", "kupujący traci uprawnienia z tytułu rękojmi, jeżeli nie zbadał rzeczy w czasie i w sposób przyjęty przy rzeczach tego rodzaju i nie zawiadomił niezwłocznie sprzedawcy o wadzie",
  K, DE, "utrata_uprawnien_z_rekojmi", f"{US} sprzedaz_miedzy_przedsiebiorcami {WAD} brak_zbadanie_rzeczy_w_przyjetym_czasie_i_sposobie brak_niezwloczne_zawiadomienie_o_wadzie")
N("art. 563 § 2", "Do zachowania powyższego terminu wystarczy wysłanie przed jego upływem zawiadomienia o wadzie", K, DE, "zachowanie_terminu_zawiadomienia_o_wadzie",
  f"{US} sprzedaz_miedzy_przedsiebiorcami wyslanie_zawiadomienia_przed_uplywem_terminu")
N("art. 564", "utrata uprawnień z tytułu rękojmi za wady fizyczne rzeczy nie następuje mimo niezachowania terminów do zbadania rzeczy przez kupującego lub do zawiadomienia sprzedawcy o wadzie, jeżeli sprzedawca wiedział o wadzie albo zapewnił kupującego, że wady nie istnieją",
  K, DE, "zachowanie_uprawnien_z_rekojmi_mimo_uchybienia_terminom", f"{US} sprzedaz_miedzy_przedsiebiorcami wada_fizyczna sprzedawca_wiedzial_o_wadzie_lub_zapewnil_brak_wad",
  wyj=["art. 563 § 1"])
N("art. 565", "uprawnienie kupującego do odstąpienia od umowy ogranicza się do rzeczy wadliwych", K, ZA, "odstapienie_od_umowy_co_do_rzeczy_wolnych_od_wad",
  f"{US} {WAD} tylko_niektore_rzeczy_wadliwe_i_odlaczalne_bez_szkody", p="srednia", u="Ograniczenie zakresu uprawnienia typowane jako zakaz.")
N("art. 566 § 1", "może on żądać naprawienia szkody, którą poniósł przez to, że zawarł umowę, nie wiedząc o istnieniu wady", K, UP,
  "zadanie_naprawienia_szkody_z_powodu_zawarcia_umowy", f"{US} wada_fizyczna oswiadczenie_o_odstapieniu_lub_obnizeniu_ceny_zlozone kupujacy_nie_wiedzial_o_wadzie")
N("art. 566 § 1", "Nie uchybia to przepisom o obowiązku naprawienia szkody na zasadach ogólnych.", OG, DE, "zachowanie_odpowiedzialnosci_na_zasadach_ogolnych", US)
N("art. 566 § 2", "Przepis § 1 stosuje się odpowiednio w razie dostarczenia rzeczy wolnej od wad zamiast rzeczy wadliwej albo usunięcia wady przez sprzedawcę", OG, DE,
  "stosowanie_art_566_par_1_przy_wymianie_lub_naprawie", f"{US} wada_fizyczna wymiana_lub_naprawa_rzeczy")
N("art. 567 § 1", "kupujący może odesłać rzecz na koszt i niebezpieczeństwo sprzedawcy", K, UP, "odeslanie_rzeczy_sprzedawcy",
  f"{US} zwloka_sprzedawcy_z_odebraniem_rzeczy")
N("art. 567 § 2", "kupujący jest uprawniony, a gdy interes sprzedawcy tego wymaga - obowiązany sprzedać rzecz z zachowaniem należytej staranności", K, UP,
  "sprzedaz_rzeczy_przez_kupujacego", f"{US} sprzedaz_miedzy_przedsiebiorcami zwloka_sprzedawcy_z_odebraniem_rzeczy niebezpieczenstwo_pogorszenia_rzeczy")
N("art. 567 § 2", "kupujący jest uprawniony, a gdy interes sprzedawcy tego wymaga - obowiązany sprzedać rzecz z zachowaniem należytej staranności", K, OB,
  "sprzedaz_rzeczy_przez_kupujacego", f"{US} sprzedaz_miedzy_przedsiebiorcami zwloka_sprzedawcy_z_odebraniem_rzeczy niebezpieczenstwo_pogorszenia_rzeczy interes_sprzedawcy_wymaga_sprzedazy")
N("art. 567 § 2", "O zamiarze sprzedaży kupujący powinien w miarę możliwości zawiadomić sprzedawcę", K, OB, "zawiadomienie_sprzedawcy_o_zamiarze_sprzedazy",
  f"{US} sprzedaz_miedzy_przedsiebiorcami zamiar_sprzedazy_rzeczy_przez_kupujacego zawiadomienie_mozliwe", p="srednia")
N("art. 567 § 2", "w każdym zaś razie powinien wysłać mu zawiadomienie niezwłocznie po dokonaniu sprzedaży", K, OB, "zawiadomienie_sprzedawcy_o_dokonanej_sprzedazy",
  f"{US} sprzedaz_miedzy_przedsiebiorcami sprzedaz_rzeczy_przez_kupujacego_dokonana")
N("art. 567 § 2", "Kupujący może również odesłać rzecz sprzedawcy na jego koszt i niebezpieczeństwo", K, UP, "odeslanie_rzeczy_sprzedawcy",
  f"{US} sprzedaz_miedzy_przedsiebiorcami zwloka_sprzedawcy_z_odebraniem_rzeczy")
N("art. 568 § 1", "Sprzedawca odpowiada z tytułu rękojmi, jeżeli wada fizyczna zostanie stwierdzona przed upływem dwóch lat, a gdy chodzi o wady nieruchomości - przed upływem pięciu lat od dnia wydania rzeczy kupującemu",
  S, OB, "odpowiedzialnosc_z_tytulu_rekojmi", f"{US} wada_fizyczna wada_stwierdzona_w_terminie_rekojmi", u="Terminy 2 i 5 lat zwinięte w jeden fakt.")
N("art. 568 § 2", "Roszczenie o usunięcie wady lub wymianę rzeczy sprzedanej na wolną od wad przedawnia się z upływem roku, licząc od dnia stwierdzenia wady", OG, DE,
  "przedawnienie_roszczenia_o_wymiane_lub_naprawe", f"{US} {WAD}")
N("art. 568 § 2", "Jeżeli kupującym jest konsument, bieg terminu przedawnienia nie może zakończyć się przed upływem terminów określonych w § 1 zdanie pierwsze", OG, DE,
  "przedawnienie_roszczenia_o_wymiane_lub_naprawe", f"{US} {KON} {WAD}", wyj=["art. 568 § 2#1"])
N("art. 568 § 3", "kupujący może złożyć oświadczenie o odstąpieniu od umowy albo obniżeniu ceny z powodu wady rzeczy sprzedanej", K, UP,
  "odstapienie_od_umowy_z_powodu_wady", f"{US} {WAD} w_terminach_z_art_568_par_2", u="Zdanie złożone: odstąpienie i obniżenie osobno.")
N("art. 568 § 3", "kupujący może złożyć oświadczenie o odstąpieniu od umowy albo obniżeniu ceny z powodu wady rzeczy sprzedanej", K, UP,
  "obnizenie_ceny_z_powodu_wady", f"{US} {WAD} w_terminach_z_art_568_par_2")
N("art. 568 § 3", "bieg terminu do złożenia oświadczenia o odstąpieniu od umowy albo obniżeniu ceny rozpoczyna się z chwilą bezskutecznego upływu terminu do wymiany rzeczy lub usunięcia wady",
  OG, DE, "poczatek_biegu_terminu_na_odstapienie_lub_obnizenie_ceny", f"{US} {WAD} zadanie_wymiany_lub_naprawy_przez_kupujacego bezskuteczny_uplyw_terminu_do_wymiany_lub_naprawy")
N("art. 568 § 4", "termin do wykonania innych uprawnień, przysługujących kupującemu z tego tytułu, ulega zawieszeniu do czasu prawomocnego zakończenia postępowania", OG, DE,
  "zawieszenie_terminu_do_wykonania_innych_uprawnien_z_rekojmi", f"{US} dochodzenie_uprawnienia_z_rekojmi_przed_sadem_lub_sadem_polubownym")
N("art. 568 § 5", "Przepis § 4 stosuje się odpowiednio do postępowania mediacyjnego", OG, DE, "stosowanie_art_568_par_4_do_mediacji", f"{US} postepowanie_mediacyjne")
N("art. 568 § 6", "Upływ terminu do stwierdzenia wady nie wyłącza wykonania uprawnień z tytułu rękojmi, jeżeli sprzedawca wadę podstępnie zataił", OG, DE,
  "zachowanie_uprawnien_z_rekojmi_po_uplywie_terminu", f"{US} sprzedawca_zatail_podstepnie_wade", wyj=["art. 568 § 1"])
N("art. 568^1", "sprzedawca odpowiada z tytułu rękojmi za wady fizyczne tej rzeczy stwierdzone przed upływem tego terminu", S, OB, "odpowiedzialnosc_z_tytulu_rekojmi",
  f"{US} wada_fizyczna termin_przydatnosci_konczy_sie_po_dwoch_latach_od_wydania wada_stwierdzona_przed_koncem_terminu_przydatnosci")
N("art. 568^1", "Przepis art. 568 § 6 stosuje się", OG, DE, "stosowanie_art_568_par_6", f"{US} wada_fizyczna")
N("art. 573", "obowiązany jest niezwłocznie zawiadomić o tym sprzedawcę i wezwać go do wzięcia udziału w sprawie", K, OB,
  "zawiadomienie_sprzedawcy_o_roszczeniach_osoby_trzeciej", f"{US} osoba_trzecia_dochodzi_roszczen_dotyczacych_rzeczy")
N("art. 573", "sprzedawca zostaje zwolniony od odpowiedzialności z tytułu rękojmi za wadę prawną o tyle, o ile jego udział w postępowaniu był potrzebny do wykazania, że roszczenia osoby trzeciej były całkowicie lub częściowo bezzasadne",
  S, DE, "zwolnienie_od_odpowiedzialnosci_z_rekojmi", f"{US} wada_prawna brak_zawiadomienie_sprzedawcy_o_roszczeniach_osoby_trzeciej orzeczenie_korzystne_dla_osoby_trzeciej udzial_sprzedawcy_byl_potrzebny",
  wyj=["art. 556"])
N("art. 574 § 1", "może on żądać naprawienia szkody, którą poniósł przez to, że zawarł umowę, nie wiedząc o istnieniu wady", K, UP,
  "zadanie_naprawienia_szkody_z_powodu_zawarcia_umowy", f"{US} wada_prawna oswiadczenie_o_odstapieniu_lub_obnizeniu_ceny_zlozone kupujacy_nie_wiedzial_o_wadzie")
N("art. 574 § 1", "Nie uchybia to przepisom o obowiązku naprawienia szkody na zasadach ogólnych.", OG, DE, "zachowanie_odpowiedzialnosci_na_zasadach_ogolnych", US)
N("art. 574 § 2", "Przepis § 1 stosuje się odpowiednio w razie dostarczenia rzeczy wolnej od wad zamiast rzeczy wadliwej", OG, DE,
  "stosowanie_art_574_par_1_przy_wymianie_rzeczy", f"{US} wada_prawna wymiana_rzeczy")
N("art. 575", "umowne wyłączenie odpowiedzialności z tytułu rękojmi nie zwalnia sprzedawcy od obowiązku zwrotu otrzymanej ceny, chyba że kupujący wiedział, iż prawa sprzedawcy były sporne, albo że nabył rzecz na własne niebezpieczeństwo",
  S, OB, "zwrot_ceny", f"{US} wada_prawna kupujacy_zmuszony_wydac_rzecz_osobie_trzeciej brak_wiedza_kupujacego_o_spornosci_praw brak_nabycie_na_wlasne_niebezpieczenstwo",
  wyj=["art. 558 § 1#1"])
N("art. 575^1", "sprzedawca może zwolnić się od odpowiedzialności z tytułu rękojmi, zwracając kupującemu zapłaconą sumę lub wartość spełnionego świadczenia wraz z odsetkami i kosztami",
  S, UP, "zwolnienie_sie_od_odpowiedzialnosci_przez_zwrot_swiadczenia", f"{US} wada_prawna kupujacy_uniknal_utraty_rzeczy_przez_swiadczenie_na_rzecz_osoby_trzeciej")
N("art. 576", "stosuje się przepisy art. 568 § 2-5, z tym że bieg terminu, o którym mowa w art. 568 § 2, rozpoczyna się od dnia, w którym kupujący dowiedział się o istnieniu wady",
  OG, DE, "stosowanie_art_568_par_2_5_do_wady_prawnej", f"{US} wada_prawna")
# --- gwarancja ---
N("art. 577 § 1", "Udzielenie gwarancji następuje przez złożenie oświadczenia gwarancyjnego", GWA, DE, "udzielenie_gwarancji", US)
N("art. 577 § 1", "Oświadczenie gwarancyjne może zostać złożone w reklamie.", GWA, UP, "zlozenie_oswiadczenia_gwarancyjnego_w_reklamie", f"{US} {GAR}")
N("art. 577 § 2", "Obowiązki gwaranta mogą w szczególności polegać na zwrocie zapłaconej ceny, wymianie rzeczy bądź jej naprawie oraz zapewnieniu innych usług", GWA, DE,
  "zakres_obowiazkow_gwaranta", f"{US} {GAR}")
N("art. 577 § 3", "poczytuje się w razie wątpliwości, że gwarant jest obowiązany do usunięcia wady fizycznej rzeczy lub do dostarczenia rzeczy wolnej od wad", GWA, OB,
  "usuniecie_wady_lub_dostarczenie_rzeczy_wolnej_od_wad_przez_gwaranta", f"{US} {GAR} gwarancja_co_do_jakosci_rzeczy wada_ujawniona_w_terminie_gwarancji {WATP}", p="srednia")
N("art. 577 § 4", "termin gwarancji wynosi dwa lata licząc od dnia, kiedy rzecz została kupującemu wydana", GWA, DE, "termin_gwarancji", f"{US} {GAR} {BOU}")
N("art. 577^1 § 1", "Gwarant formułuje oświadczenie gwarancyjne w sposób jasny i zrozumiały", GWA, OB, "formulowanie_oswiadczenia_gwarancyjnego_jasno", f"{US} {GAR}")
N("art. 577^1 § 1", "oświadczenie gwarancyjne sporządza się w języku polskim", GWA, OB, "sporzadzenie_oswiadczenia_gwarancyjnego_po_polsku",
  f"{US} {GAR} rzecz_wprowadzana_do_obrotu_w_rp")
N("art. 577^1 § 1", "Wymagania używania języka polskiego nie stosuje się do nazw własnych, znaków towarowych, nazw handlowych, oznaczeń pochodzenia towarów oraz zwyczajowo stosowanej terminologii naukowej i technicznej",
  GWA, DE, "wylaczenie_wymogu_jezyka_polskiego_dla_nazw_i_terminologii", f"{US} {GAR} element_to_nazwa_wlasna_lub_terminologia", wyj=["art. 577^1 § 1#2"])
N("art. 577^1 § 2 pkt 1", "wyraźne stwierdzenie, że w przypadku braku zgodności rzeczy sprzedanej z umową kupującemu z mocy prawa przysługują środki ochrony prawnej", GWA, OB,
  "zawarcie_w_oswiadczeniu_gwarancyjnym", f"{US} {GAR}", u="Pkt 1-5: ten sam obowiązek treści oświadczenia.")
N("art. 577^1 § 2 pkt 2", "nazwę i adres gwaranta", GWA, OB, "zawarcie_w_oswiadczeniu_gwarancyjnym", f"{US} {GAR}")
N("art. 577^1 § 2 pkt 3", "opis procedury, której uprawniony ma przestrzegać, aby móc skorzystać z gwarancji", GWA, OB, "zawarcie_w_oswiadczeniu_gwarancyjnym", f"{US} {GAR}")
N("art. 577^1 § 2 pkt 4", "wskazanie rzeczy, których dotyczy gwarancja", GWA, OB, "zawarcie_w_oswiadczeniu_gwarancyjnym", f"{US} {GAR}")
N("art. 577^1 § 2 pkt 5", "warunki gwarancji", GWA, OB, "zawarcie_w_oswiadczeniu_gwarancyjnym", f"{US} {GAR}")
N("art. 577^1 § 3", "nie wpływa na ważność oświadczenia gwarancyjnego i nie pozbawia wynikających z niego uprawnień", GWA, DE, "waznosc_oswiadczenia_gwarancyjnego_mimo_uchybien",
  f"{US} {GAR} uchybienie_wymaganiom_art_577_1")
N("art. 577^2", "Uprawniony z gwarancji może żądać od gwaranta wydania oświadczenia gwarancyjnego utrwalonego na papierze lub innym trwałym nośniku", UPG, UP,
  "zadanie_dokumentu_gwarancyjnego", f"{US} {GAR}")
N("art. 577^3", "Sprzedawca wydaje kupującemu wraz z rzeczą sprzedaną dokument gwarancyjny", S, OB, "wydanie_dokumentu_gwarancyjnego", f"{US} {GAR}")
N("art. 577^3", "sprawdza zgodność znajdujących się na rzeczy oznaczeń z danymi zawartymi w dokumencie gwarancyjnym oraz stan plomb i innych umieszczonych na rzeczy zabezpieczeń",
  S, OB, "sprawdzenie_oznaczen_i_zabezpieczen_rzeczy", f"{US} {GAR}")
N("art. 578", "odpowiedzialność z tytułu gwarancji obejmuje tylko wady powstałe z przyczyn tkwiących w sprzedanej rzeczy", GWA, DE, "zakres_odpowiedzialnosci_gwaranta",
  f"{US} {GAR} {BOU}", u="„Jeżeli w gwarancji inaczej nie zastrzeżono” = brak_odmiennej_umowy (odmiennej_umowy = odmienne zastrzeżenie w gwarancji).")
N("art. 579 § 1", "Kupujący może wykonywać uprawnienia z tytułu niezgodności rzeczy sprzedanej z umową niezależnie od uprawnień wynikających z gwarancji", K, UP,
  "wykonywanie_uprawnien_z_rekojmi", f"{US} {WAD} {GAR}")
N("art. 579 § 2", "Wykonanie uprawnień z gwarancji nie wpływa na odpowiedzialność sprzedawcy z tytułu niezgodności rzeczy sprzedanej z umową", S, DE,
  "niezaleznosc_odpowiedzialnosci_z_rekojmi_od_gwarancji", f"{US} {GAR} wykonanie_uprawnien_z_gwarancji")
N("art. 579 § 3", "bieg terminu do wykonania uprawnień z tytułu niezgodności rzeczy sprzedanej z umową ulega zawieszeniu z dniem zawiadomienia sprzedawcy o wadzie", OG, DE,
  "zawieszenie_terminu_rekojmi_w_czasie_wykonywania_gwarancji", f"{US} {GAR} wykonywanie_uprawnien_z_gwarancji zawiadomienie_sprzedawcy_o_wadzie")
N("art. 579 § 3", "Termin ten biegnie dalej od dnia odmowy przez gwaranta wykonania obowiązków wynikających z gwarancji albo bezskutecznego upływu czasu na ich wykonanie", OG, DE,
  "wznowienie_biegu_terminu_rekojmi", f"{US} {GAR} odmowa_lub_bezskuteczny_uplyw_czasu_na_wykonanie_gwarancji")
N("art. 580 § 1", "powinien dostarczyć rzecz na koszt gwaranta do miejsca wskazanego w gwarancji lub do miejsca, w którym rzecz została wydana przy udzieleniu gwarancji, chyba że z okoliczności wynika, iż wada powinna być usunięta w miejscu, w którym rzecz znajdowała się w chwili ujawnienia wady",
  UPG, OB, "dostarczenie_rzeczy_gwarantowi", f"{US} {GAR} wykonywanie_uprawnien_z_gwarancji brak_wada_ma_byc_usunieta_w_miejscu_polozenia_rzeczy")
N("art. 580 § 2", "Gwarant jest obowiązany wykonać swoje obowiązki w terminie określonym w treści oświadczenia gwarancyjnego, a gdy go nie określono - niezwłocznie, ale nie później niż w terminie czternastu dni",
  GWA, OB, "wykonanie_obowiazkow_gwaranta_w_terminie", f"{US} {GAR} dostarczenie_rzeczy_przez_uprawnionego_z_gwarancji")
N("art. 580 § 2", "dostarczyć mu rzecz na swój koszt do miejsca wskazanego w § 1", GWA, OB, "dostarczenie_rzeczy_uprawnionemu_z_gwarancji",
  f"{US} {GAR} dostarczenie_rzeczy_przez_uprawnionego_z_gwarancji")
N("art. 580 § 3", "Niebezpieczeństwo przypadkowej utraty lub uszkodzenia rzeczy w czasie od wydania jej gwarantowi do jej odebrania przez uprawnionego z gwarancji ponosi gwarant",
  GWA, OB, "ponoszenie_niebezpieczenstwa_utraty_rzeczy_przez_gwaranta", f"{US} {GAR} rzecz_wydana_gwarantowi")
N("art. 581 § 1", "termin gwarancji biegnie na nowo od chwili dostarczenia rzeczy wolnej od wad lub zwrócenia rzeczy naprawionej", GWA, DE, "bieg_terminu_gwarancji_na_nowo",
  f"{US} {GAR} wymiana_lub_istotna_naprawa_rzeczy_przez_gwaranta")
N("art. 581 § 1", "przepis powyższy stosuje się odpowiednio do części wymienionej", GWA, DE, "bieg_terminu_gwarancji_na_nowo_dla_wymienionej_czesci",
  f"{US} {GAR} wymiana_czesci_rzeczy_przez_gwaranta")
N("art. 581 § 2", "termin gwarancji ulega przedłużeniu o czas, w ciągu którego wskutek wady rzeczy objętej gwarancją uprawniony z gwarancji nie mógł z niej korzystać", GWA, DE,
  "przedluzenie_terminu_gwarancji", f"{US} {GAR} brak_wymiana_lub_istotna_naprawa_rzeczy_przez_gwaranta")
# --- sprzedaz na raty ---
N("art. 583 § 1", "Sprzedażą na raty jest dokonana w zakresie działalności przedsiębiorstwa sprzedaż rzeczy ruchomej osobie fizycznej za cenę płatną w określonych ratach",
  OG, DE, "sprzedaz_na_raty", f"{US} sprzedaz_w_zakresie_dzialalnosci_przedsiebiorstwa_sprzedawcy rzecz_ruchoma kupujacy_osoba_fizyczna cena_platna_w_ratach rzecz_wydana_przed_zaplata_calej_ceny")
N("art. 583 § 2", "Wystawienie przez kupującego weksli na pokrycie lub zabezpieczenie ceny kupna nie wyłącza stosowania przepisów rozdziału niniejszego", OG, DE,
  "stosowanie_przepisow_o_sprzedazy_na_raty_mimo_weksli", f"{US} {RAT} wystawienie_weksli_przez_kupujacego")
N("art. 584 § 1", "Odpowiedzialność sprzedawcy z tytułu rękojmi za wady rzeczy sprzedanej na raty może być przez umowę wyłączona lub ograniczona tylko w wypadkach przewidzianych przez przepisy szczególne",
  ST, ZA, "modyfikacja_odpowiedzialnosci_z_rekojmi", f"{US} {RAT} brak_przepis_szczegolny_dopuszczajacy_modyfikacje", p="srednia",
  szcz=["art. 558 § 1"], u="Brak sygnału wyjątku w tekście; to lex specialis względem art. 558 § 1 (sprzedaż na raty).")
N("art. 584 § 2", "Umowa nie może utrudnić kupującemu wykonania uprawnień z tytułu rękojmi", ST, ZA, "utrudnienie_wykonania_uprawnien_z_rekojmi", f"{US} {RAT}")
N("art. 585", "Kupujący może płacić raty przed terminem płatności", K, UP, "przedterminowa_zaplata_raty", f"{US} {RAT}")
N("art. 585", "kupujący może odliczyć kwotę, która odpowiada wysokości stopy procentowej obowiązującej dla danego rodzaju kredytów Narodowego Banku Polskiego", K, UP,
  "odliczenie_odsetek_przy_przedterminowej_zaplacie", f"{US} {RAT} przedterminowa_zaplata_raty")
N("art. 586 § 1", "Zastrzeżenie natychmiastowej wymagalności nieuiszczonej ceny na wypadek uchybienia terminom poszczególnych rat jest skuteczne tylko wtedy, gdy było uczynione na piśmie przy zawarciu umowy, a kupujący jest w zwłoce z zapłatą co najmniej dwóch rat, łączna zaś suma zaległych rat przewyższa jedną piątą część umówionej ceny",
  ST, DE, "skutecznosc_zastrzezenia_natychmiastowej_wymagalnosci", f"{US} {RAT} zastrzezenie_na_pismie_przy_zawarciu_umowy zwloka_z_co_najmniej_dwoma_ratami zalegle_raty_ponad_jedna_piata_ceny")
N("art. 586 § 2", "Sprzedawca może odstąpić od umowy z powodu niezapłacenia ceny tylko wtedy, gdy kupujący jest w zwłoce z zapłatą co najmniej dwóch rat, a łączna suma zaległych rat przewyższa jedną piątą część umówionej ceny",
  S, UP, "odstapienie_od_umowy_z_powodu_niezaplacenia_ceny", f"{US} {RAT} zwloka_z_co_najmniej_dwoma_ratami zalegle_raty_ponad_jedna_piata_ceny bezskuteczny_uplyw_terminu_dodatkowego_do_zaplaty")
N("art. 586 § 2", "sprzedawca powinien wyznaczyć kupującemu odpowiedni termin dodatkowy do zapłacenia zaległości", S, OB, "wyznaczenie_terminu_dodatkowego_do_zaplaty_zaleglosci",
  f"{US} {RAT} zwloka_z_co_najmniej_dwoma_ratami zalegle_raty_ponad_jedna_piata_ceny zamiar_odstapienia_od_umowy")
N("art. 586 § 3", "Postanowienia umowne mniej korzystne dla kupującego są nieważne.", ST, ZA, "postanowienia_mniej_korzystne_dla_kupujacego_w_art_586", f"{US} {RAT}",
  p="srednia", u="Nieważność typowana jako zakaz zastrzegania.")
N("art. 586 § 3", "Zamiast nich stosuje się przepisy niniejszego artykułu", OG, DE, "stosowanie_art_586_zamiast_postanowien_umownych", f"{US} {RAT} postanowienie_mniej_korzystne_dla_kupujacego")
N("art. 587", "Przepisów rozdziału niniejszego nie stosuje się do sprzedaży na raty, jeżeli kupujący nabył rzecz w zakresie działalności swego przedsiębiorstwa", OG, DE,
  "wylaczenie_przepisow_o_sprzedazy_na_raty", f"{US} {RAT} kupujacy_nabyl_rzecz_w_zakresie_dzialalnosci_przedsiebiorstwa",
  wyj=["art. 584 § 1", "art. 584 § 2", "art. 585", "art. 585#2", "art. 586 § 1", "art. 586 § 2", "art. 586 § 2#2", "art. 586 § 3"])
N("art. 588 § 1", "Przepisy rozdziału niniejszego stosuje się odpowiednio w wypadkach, gdy rzecz ruchoma zostaje sprzedana osobie fizycznej korzystającej z kredytu udzielonego w tym celu przez bank",
  OG, DE, "stosowanie_przepisow_o_sprzedazy_na_raty_do_sprzedazy_kredytowanej", f"{US} rzecz_ruchoma kupujacy_osoba_fizyczna kredyt_bankowy_splacany_ratami rzecz_wydana_przed_calkowita_splata_kredytu")
N("art. 588 § 2", "przysługuje mu ustawowe prawo zastawu na rzeczy sprzedanej, dopóki rzecz znajduje się u kupującego", "inny:bank_kredytujacy", UP,
  "ustawowe_prawo_zastawu_banku", f"{US} kredyt_bankowy_splacany_ratami rzecz_znajduje_sie_u_kupujacego")
N("art. 588 § 3", "Odpowiedzialność z tytułu rękojmi za wady rzeczy ponosi wyłącznie sprzedawca", S, OB, "odpowiedzialnosc_z_tytulu_rekojmi",
  f"{US} {WAD} kredyt_bankowy_splacany_ratami", p="srednia", u="„Wyłącznie” zawęża krąg odpowiedzialnych; typowane jako obowiązek sprzedawcy.")
# --- zastrzezenie wlasnosci, proba, odkup, pierwokup ---
N("art. 589", "poczytuje się w razie wątpliwości, że przeniesienie własności rzeczy nastąpiło pod warunkiem zawieszającym", OG, DE,
  "przeniesienie_wlasnosci_pod_warunkiem_zawieszajacym", f"{US} rzecz_ruchoma zastrzezenie_wlasnosci_do_uiszczenia_ceny {WATP}")
N("art. 590 § 1", "zastrzeżenie własności powinno być stwierdzone pismem", ST, OB, "stwierdzenie_zastrzezenia_wlasnosci_pismem", f"{US} rzecz_wydana_kupujacemu zastrzezenie_wlasnosci_do_uiszczenia_ceny")
N("art. 590 § 1", "Jest ono skuteczne względem wierzycieli kupującego, jeżeli pismo ma datę pewną", ST, DE, "skutecznosc_zastrzezenia_wlasnosci_wobec_wierzycieli",
  f"{US} zastrzezenie_wlasnosci_do_uiszczenia_ceny pismo_ma_date_pewna")
N("art. 591", "sprzedawca odbierając rzecz może żądać odpowiedniego wynagrodzenia za zużycie lub uszkodzenie rzeczy", S, UP, "zadanie_wynagrodzenia_za_zuzycie_lub_uszkodzenie_rzeczy",
  f"{US} zastrzezenie_wlasnosci_do_uiszczenia_ceny odbior_rzeczy_przez_sprzedawce")
N("art. 592 § 1", "poczytuje się w razie wątpliwości za zawartą pod warunkiem zawieszającym, że kupujący uzna przedmiot sprzedaży za dobry", OG, DE,
  "warunek_zawieszajacy_uznania_przedmiotu_za_dobry", f"{US} sprzedaz_na_probe_lub_z_zastrzezeniem_zbadania {WATP}")
N("art. 592 § 1", "sprzedawca może wyznaczyć kupującemu odpowiedni termin", S, UP, "wyznaczenie_terminu_proby_lub_zbadania", f"{US} sprzedaz_na_probe_lub_z_zastrzezeniem_zbadania brak_termin_proby_oznaczony_w_umowie")
N("art. 592 § 2", "uważa się, że uznał przedmiot sprzedaży za dobry", K, DE, "uznanie_przedmiotu_sprzedazy_za_dobry",
  f"{US} sprzedaz_na_probe_lub_z_zastrzezeniem_zbadania rzecz_odebrana_przez_kupujacego brak_oswiadczenie_kupujacego_w_terminie")
N("art. 593 § 1", "Prawo odkupu może być zastrzeżone na czas nieprzenoszący lat pięciu", ST, UP, "zastrzezenie_prawa_odkupu", US)
N("art. 593 § 1", "termin dłuższy ulega skróceniu do lat pięciu", ST, DE, "skrocenie_terminu_odkupu_do_pieciu_lat", f"{US} {ODK} termin_odkupu_dluzszy_niz_piec_lat")
N("art. 593 § 2", "Prawo odkupu wykonywa się przez oświadczenie sprzedawcy złożone kupującemu", S, KO, "wykonanie_prawa_odkupu", f"{US} {ODK}")
N("art. 593 § 2", "oświadczenie o wykonaniu prawa odkupu powinno być złożone w tej samej formie", S, OB, "zachowanie_formy_oswiadczenia_o_odkupie",
  f"{US} {ODK} zawarcie_umowy_sprzedazy_wymagalo_szczegolnej_formy")
N("art. 594 § 1", "kupujący obowiązany jest przenieść z powrotem na sprzedawcę własność kupionej rzeczy za zwrotem ceny i kosztów sprzedaży oraz za zwrotem nakładów", K, OB,
  "przeniesienie_wlasnosci", f"{US} {ODK} wykonanie_prawa_odkupu")
N("art. 594 § 1", "zwrot nakładów, które nie stanowiły nakładów koniecznych, należy się kupującemu tylko w granicach istniejącego zwiększenia wartości rzeczy", K, DE,
  "zwrot_nakladow_niekoniecznych_w_granicach_zwiekszenia_wartosci", f"{US} {ODK} wykonanie_prawa_odkupu naklady_nie_byly_konieczne")
N("art. 594 § 2", "sprzedawca może żądać obniżenia ceny odkupu do wartości rzeczy w chwili wykonania prawa odkupu", S, UP, "zadanie_obnizenia_ceny_odkupu",
  f"{US} {ODK} cena_odkupu_przenosi_cene_i_koszty_sprzedazy")
N("art. 595 § 1", "Prawo odkupu jest niezbywalne i niepodzielne.", S, ZA, "zbycie_lub_podzial_prawa_odkupu", f"{US} {ODK}", u="Niezbywalność i niepodzielność w jednym zakazie.")
N("art. 595 § 2", "pozostali mogą je wykonać w całości", "inny:wspoluprawniony_do_odkupu", UP, "wykonanie_prawa_odkupu_w_calosci",
  f"{US} {ODK} kilku_uprawnionych_do_odkupu niektorzy_uprawnieni_nie_wykonuja_prawa")
N("art. 596", "stosuje się w braku przepisów szczególnych przepisy niniejszego rozdziału", OG, DE, "stosowanie_przepisow_o_prawie_odkupu_do_pierwokupu",
  f"{PIER} brak_przepis_szczegolny")
N("art. 597 § 1", "Rzecz, której dotyczy prawo pierwokupu, może być sprzedana osobie trzeciej tylko pod warunkiem, że uprawniony do pierwokupu swego prawa nie wykona", ZOB, ZA,
  "sprzedaz_rzeczy_osobie_trzeciej_bezwarunkowo", PIER)
N("art. 597 § 2", "Prawo pierwokupu wykonywa się przez oświadczenie złożone zobowiązanemu", UPP, KO, "wykonanie_prawa_pierwokupu", PIER)
N("art. 597 § 2", "oświadczenie o wykonaniu prawa pierwokupu powinno być złożone w tej samej formie", UPP, OB, "zachowanie_formy_oswiadczenia_o_pierwokupie",
  f"{PIER} zawarcie_umowy_sprzedazy_wymagalo_szczegolnej_formy")
N("art. 598 § 1", "Zobowiązany z tytułu prawa pierwokupu powinien niezwłocznie zawiadomić uprawnionego o treści umowy sprzedaży zawartej z osobą trzecią", ZOB, OB,
  "zawiadomienie_uprawnionego_o_umowie_z_osoba_trzecia", f"{PIER} umowa_sprzedazy_z_osoba_trzecia_zawarta")
N("art. 598 § 2", "Prawo pierwokupu co do nieruchomości można wykonać w ciągu miesiąca, a co do innych rzeczy - w ciągu tygodnia od otrzymania zawiadomienia o sprzedaży, chyba że zostały zastrzeżone inne terminy",
  UPP, UP, "wykonanie_prawa_pierwokupu", f"{PIER} otrzymanie_zawiadomienia_o_sprzedazy {BOU}")
N("art. 599 § 1", "ponosi on odpowiedzialność za wynikłą stąd szkodę", ZOB, OB, "naprawienie_szkody_uprawnionego_z_pierwokupu",
  f"{PIER} sprzedaz_bezwarunkowa_albo_brak_lub_falszywe_zawiadomienie_o_sprzedazy")
N("art. 599 § 2", "sprzedaż dokonana bezwarunkowo jest nieważna", ZOB, DE, "niewaznosc_sprzedazy_bezwarunkowej",
  f"{PIER} pierwokup_z_mocy_ustawy_dla_skarbu_panstwa_jst_wspolwlasciciela_lub_dzierzawcy sprzedaz_bezwarunkowa",
  wyj=["art. 599 § 1"])
N("art. 600 § 1", "dochodzi do skutku między zobowiązanym a uprawnionym umowa sprzedaży tej samej treści, co umowa zawarta przez zobowiązanego z osobą trzecią, chyba że przepis szczególny stanowi inaczej",
  OG, DE, "zawarcie_umowy_sprzedazy_przez_wykonanie_pierwokupu", f"{PIER} wykonanie_prawa_pierwokupu brak_przepis_szczegolny")
N("art. 600 § 1", "postanowienia umowy z osobą trzecią, mające na celu udaremnienie prawa pierwokupu, są względem uprawnionego bezskuteczne", OG, DE,
  "bezskutecznosc_postanowien_udaremniajacych_pierwokup", f"{PIER} postanowienie_umowy_z_osoba_trzecia_udaremnia_pierwokup")
N("art. 600 § 2", "może on swe prawo wykonać uiszczając wartość tych świadczeń", UPP, UP, "wykonanie_prawa_pierwokupu",
  f"{PIER} swiadczenia_dodatkowe_w_umowie_z_osoba_trzecia_niemozliwe_do_spelnienia_przez_uprawnionego")
N("art. 600 § 2", "takie świadczenie dodatkowe uważa się za niezastrzeżone", OG, DE, "uznanie_swiadczenia_dodatkowego_za_niezastrzezone",
  f"{PIER} pierwokup_z_mocy_ustawy_dla_skarbu_panstwa_lub_jst swiadczenia_dodatkowe_w_umowie_z_osoba_trzecia_niemozliwe_do_spelnienia_przez_uprawnionego",
  wyj=["art. 600 § 2"])
N("art. 601", "uprawniony do pierwokupu może z tego terminu skorzystać tylko wtedy, gdy zabezpieczy zapłatę ceny", UPP, UP, "skorzystanie_z_pozniejszego_terminu_zaplaty_ceny",
  f"{PIER} cena_platna_w_terminie_pozniejszym zabezpieczenie_zaplaty_ceny")
N("art. 601", "Przepisu tego nie stosuje się, gdy uprawnionym jest państwowa jednostka organizacyjna", OG, DE, "wylaczenie_wymogu_zabezpieczenia_zaplaty_ceny",
  f"{PIER} uprawniony_jest_panstwowa_jednostka_organizacyjna", wyj=["art. 601"])
N("art. 602 § 1", "Prawo pierwokupu jest niezbywalne.", UPP, ZA, "zbycie_prawa_pierwokupu", PIER)
N("art. 602 § 1", "Jest ono niepodzielne, chyba że przepisy szczególne zezwalają na częściowe wykonanie tego prawa", UPP, ZA, "podzial_prawa_pierwokupu",
  f"{PIER} brak_przepis_szczegolny_zezwalajacy_na_czesciowe_wykonanie")
N("art. 602 § 2", "pozostali mogą wykonać je w całości", UPP, UP, "wykonanie_prawa_pierwokupu_w_calosci", f"{PIER} kilku_uprawnionych_do_pierwokupu niektorzy_uprawnieni_nie_wykonuja_prawa")

OPISY = {
    "umowa_sprzedazy": "Zawarta umowa sprzedaży (art. 535).",
    "kupujacy_konsument": "Kupujący jest konsumentem.",
    "kupujacy_przedsiebiorca": "Kupujący jest przedsiębiorcą.",
    "rzecz_ma_wade": "Rzecz sprzedana ma wadę (fizyczną lub prawną).",
    "wada_fizyczna": "Wada rzeczy jest wadą fizyczną.",
    "wada_prawna": "Wada rzeczy jest wadą prawną (art. 556^3).",
    "odmiennej_umowy": "Umowa (lub gwarancja) stanowi inaczej; `brak_odmiennej_umowy` = przepis dyspozytywny.",
    "sprzedaz_na_raty": "Sprzedaż na raty w rozumieniu art. 583.",
    "watpliwosci_co_do_woli_stron": "Występują wątpliwości co do woli stron („w razie wątpliwości”).",
    "udzielona_gwarancja": "Udzielono gwarancji (art. 577).",
    "prawo_pierwokupu": "Zastrzeżone albo ustawowe prawo pierwokupu.",
    "prawo_odkupu": "Zastrzeżone prawo odkupu.",
    "sprzedaz_miedzy_przedsiebiorcami": "Sprzedaż między przedsiębiorcami.",
    "przed_zawarciem_umowy_sprzedazy": "Etap przed zawarciem umowy sprzedaży.",
    "przesylka_do_miejsca_innego_niz_miejsce_spelnienia": "Rzecz ma być przesłana do miejsca innego niż miejsce spełnienia świadczenia.",
    "zwloka_kupujacego_z_odebraniem": "Kupujący jest w zwłoce z odebraniem rzeczy.",
    "dostawa_czesciami": "Dostawa rzeczy ma następować częściami.",
    "przesylka_przez_sprzedawce": "Rzecz ma zostać przesłana przez sprzedawcę kupującemu.",
    "wykonywanie_uprawnien_z_rekojmi": "Kupujący wykonuje uprawnienia z tytułu rękojmi.",
    "zadanie_wymiany_lub_naprawy_przez_kupujacego": "Kupujący zażądał wymiany rzeczy lub usunięcia wady.",
    "wymiana_lub_naprawa_rzeczy": "Dokonywana jest wymiana rzeczy lub usunięcie wady.",
    "zwloka_sprzedawcy_z_odebraniem_rzeczy": "Sprzedawca jest w zwłoce z odebraniem rzeczy.",
    "wykonywanie_uprawnien_z_gwarancji": "Uprawniony wykonuje uprawnienia z gwarancji.",
    "rzecz_ruchoma": "Przedmiotem sprzedaży jest rzecz ruchoma.",
    "zastrzezenie_wlasnosci_do_uiszczenia_ceny": "Sprzedawca zastrzegł własność do chwili uiszczenia ceny.",
    "sprzedaz_na_probe_lub_z_zastrzezeniem_zbadania": "Sprzedaż na próbę albo z zastrzeżeniem zbadania rzeczy.",
    "brak_przepis_szczegolny": "Brak przepisu szczególnego (negacja `przepis_szczegolny`).",
}
OPISY_CZYNNOSCI = {
    "przeniesienie_wlasnosci": "Przeniesienie własności rzeczy (sprzedawca → kupujący; przy odkupie kupujący → sprzedawca).",
    "wydanie_rzeczy": "Wydanie rzeczy sprzedanej kupującemu.",
    "odebranie_rzeczy": "Odebranie rzeczy przez kupującego.",
    "zaplata_ceny": "Zapłata ceny przez kupującego (także warunki wymagalności).",
    "odpowiedzialnosc_z_tytulu_rekojmi": "Ponoszenie odpowiedzialności z tytułu rękojmi za wady.",
    "modyfikacja_odpowiedzialnosci_z_rekojmi": "Umowne rozszerzenie, ograniczenie lub wyłączenie odpowiedzialności z rękojmi.",
    "odstapienie_od_umowy_z_powodu_wady": "Odstąpienie od umowy przez kupującego z powodu wady rzeczy.",
    "obnizenie_ceny_z_powodu_wady": "Obniżenie ceny przez kupującego z powodu wady rzeczy.",
    "wymiana_lub_naprawa_rzeczy": "Wymiana rzeczy wadliwej na wolną od wad albo usunięcie wady.",
    "zwrot_roznicy_ceny": "Zwrot kupującemu różnicy między pobraną a dopuszczalną ceną regulowaną.",
    "zwolnienie_od_odpowiedzialnosci_z_rekojmi": "Zwolnienie sprzedawcy od odpowiedzialności z rękojmi (wyjątek od art. 556).",
    "moment_wydania_rzeczy": "Ustalenie chwili wydania rzeczy.",
    "wykonanie_prawa_pierwokupu": "Wykonanie prawa pierwokupu przez uprawnionego.",
    "wykonanie_prawa_odkupu": "Wykonanie prawa odkupu przez sprzedawcę.",
    "zawarcie_w_oswiadczeniu_gwarancyjnym": "Zamieszczenie w oświadczeniu gwarancyjnym elementów z art. 577^1 § 2.",
}
