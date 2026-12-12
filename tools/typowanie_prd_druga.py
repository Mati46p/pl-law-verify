"""Reczne typowanie norm: Prawo o ruchu drogowym, zasady ruchu (art. 19-30), tekst jednolity DU/2024/1251.
DRUGA, NIEZALEZNA lektura: tylko przepisy z data/norms_druga/prd_probka.json (Refs #55). Typowana od zera z tekstu jednostek,
bez zagladania do pierwszego typowania (tools/typowanie_prd.py); wspolny jest tylko slownik podmiotow (K, OZ, OR, OG, KW).
Naglowki-wprowadzenia bez wlasnej tresci ("Kierujacy pojazdem jest obowiazany:", "Zabrania sie:") nie dostaja normy.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
"""

PLIK = "prd_zasady_ruchu_druga.json"
KATALOG = "data/norms_druga"
HTML = "samples/prd_tj_art19-30.html"
PREFIKS = "prd"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
K, OZ, OR, OG, KW = "kierujacy", "inny:organ_zarzadzajacy_ruchem", "inny:organ_rejestrujacy_pojazd", "inny:ogol_adresatow", "kierujacy_wyprzedzany"

N("art. 19 § 3", "jest obowiązany utrzymywać taki odstęp od pojazdu silnikowego znajdującego się przed nim", K, OB, "odstep_od_pojazdu_przed_soba_umozliwiajacy_wjazd_wyprzedzajacych",
  "poza_obszarem_zabudowanym jezdnia_dwukierunkowa_dwa_pasy pojazd_z_ograniczeniem_indywidualnym_lub_dluzszy_niz_7_m brak_przystepowania_do_wyprzedzania brak_zakazu_wyprzedzania")
N("art. 19 § 4 pkt 1", "50 m – jeżeli kieruje pojazdem o dopuszczalnej masie całkowitej nieprzekraczającej 3,5 t lub autobusem", K, OB, "odstep_50_m_w_tunelu",
  "poza_obszarem_zabudowanym tunel_ponad_500_m pojazd_do_3_5_t_lub_autobus")
N("art. 20 § 1", "Prędkość dopuszczalna pojazdu lub zespołu pojazdów na obszarze zabudowanym wynosi 50 km/h", OG, DE, "limit_50_w_obszarze_zabudowanym", "obszar_zabudowany brak_strefy_zamieszkania")
N("art. 20 § 2", "Prędkość dopuszczalna pojazdu lub zespołu pojazdów w strefie zamieszkania wynosi 20 km/h", OG, DE, "limit_20_w_strefie_zamieszkania", "strefa_zamieszkania")
N("art. 20 § 3 pkt 1 lit. b", "na drodze ekspresowej dwujezdniowej – 120 km/h", OG, DE, "limit_120_ekspresowa_dwujezdniowa", "poza_obszarem_zabudowanym samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t droga_ekspresowa_dwujezdniowa")
N("art. 20 § 3 pkt 1 lit. d", "na pozostałych drogach – 90 km/h", OG, DE, "limit_90_pozostale_drogi", "poza_obszarem_zabudowanym samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t pozostala_droga")
N("art. 20 § 6 pkt 3", "motocykla (również z przyczepą), czterokołowca i motoroweru, którymi przewozi się dziecko w wieku do 7 lat – 40 km/h", OG, DE, "limit_40_przy_przewozie_dziecka", "motocykl_czterokolowiec_lub_motorower przewoz_dziecka_do_7_lat")
N("art. 20 § 6 pkt 4", "hulajnogi elektrycznej i urządzenia transportu osobistego – 20 km/h", OG, DE, "limit_20_hulajnoga_elektryczna", "hulajnoga_elektryczna_lub_urzadzenie_transportu_osobistego")
N("art. 21 § 1", "Organ zarządzający ruchem na drogach może zmniejszyć lub zwiększyć, za pomocą znaków drogowych, prędkość dopuszczalną pojazdów", OZ, KO, "zmiana_limitu_predkosci_w_obszarze_zabudowanym", "obszar_zabudowany znaki_drogowe")
N("art. 21 § 2 pkt 1", "zmniejszona – jeżeli warunki bezpieczeństwa ruchu na drodze lub jej odcinku za tym przemawiają", OZ, KO, "zmniejszenie_limitu_w_obszarze_zabudowanym", "obszar_zabudowany warunki_bezpieczenstwa_przemawiaja_za_zmniejszeniem")
N("art. 21 § 2 pkt 2", "zwiększona – jeżeli warunki ruchu na drodze lub jej odcinku zapewniają zachowanie bezpieczeństwa ruchu", OZ, KO, "zwiekszenie_limitu_w_obszarze_zabudowanym", "obszar_zabudowany warunki_ruchu_zapewniaja_bezpieczenstwo")
N("art. 21 § 4", "Organ rejestrujący pojazd może ustalić dla indywidualnego pojazdu dopuszczalną prędkość niższą niż określona w art. 20", OR, KO, "ustalenie_nizszego_limitu_dla_pojazdu", "konstrukcja_lub_stan_techniczny_uzasadniaja")
N("art. 21 § 4", "Ograniczenie prędkości należy uwidocznić na znaku umieszczonym z tyłu pojazdu", OG, OB, "oznaczenie_ograniczenia_znakiem_z_tylu_pojazdu", "indywidualne_ograniczenie_predkosci", p="srednia", u="Adresat zdania nieokreslony.")
N("art. 22 § 4", "jest obowiązany ustąpić pierwszeństwa pojazdowi jadącemu po pasie ruchu, na który zamierza wjechać", K, OB, "ustapienie_pierwszenstwa_przy_zmianie_pasa", "zmiana_pasa_ruchu brak_sytuacji_z_art_22_4a_i_4b")
N("art. 23 § 1 pkt 3 lit. b", "upewnić się, czy za pojazdem nie znajduje się przeszkoda", K, OB, "upewnienie_sie_o_braku_przeszkody_za_pojazdem", "cofanie")
N("art. 23 § 1 pkt 3 lit. b", "w razie trudności w osobistym upewnieniu się kierujący jest obowiązany zapewnić sobie pomoc innej osoby", K, OB, "zapewnienie_pomocy_innej_osoby_przy_cofaniu", "cofanie trudnosc_w_osobistym_upewnieniu_sie")
N("art. 24 § 1 pkt 2", "kierujący, jadący za nim, nie rozpoczął wyprzedzania", K, OB, "upewnienie_sie_ze_nastepny_nie_wyprzedza", "zamiar_wyprzedzania")
N("art. 24 § 1 pkt 3", "kierujący, jadący przed nim na tym samym pasie ruchu, nie zasygnalizował zamiaru wyprzedzania innego pojazdu, zmiany kierunku jazdy lub zmiany pasa ruchu", K, OB, "upewnienie_sie_ze_poprzedzajacy_nie_sygnalizowal_manewru", "zamiar_wyprzedzania")
N("art. 24 § 4", "Pojazd szynowy może być wyprzedzany tylko z prawej strony", K, ZA, "wyprzedzanie_pojazdu_szynowego_z_lewej_strony", "wyprzedzanie_pojazdu_szynowego brak_polozenia_torow_uniemozliwiajacego_oraz_brak_jezdni_jednokierunkowej", p="srednia",
  u="'Tylko z prawej' odczytane jako zakaz wyprzedzania z lewej; 'chyba ze' jako warunki brak_.")
N("art. 24 § 6", "Kierującemu pojazdem wyprzedzanym zabrania się w czasie wyprzedzania i bezpośrednio po nim zwiększania prędkości", KW, ZA, "zwiekszanie_predkosci_przez_wyprzedzanego", "wyprzedzanie_lub_chwila_po_nim")
N("art. 24 § 6", "Kierujący pojazdem wolnobieżnym, ciągnikiem rolniczym lub pojazdem bez silnika jest obowiązany zjechać jak najbardziej na prawo w celu ułatwienia wyprzedzania", KW, OB, "zjechanie_na_prawo_dla_ulatwienia_wyprzedzania", "pojazd_wolnobiezny_ciagnik_lub_bez_silnika")
N("art. 24 § 7", "Zabrania się wyprzedzania pojazdu silnikowego jadącego po jezdni", K, ZA, "wyprzedzanie_pojazdu_silnikowego_w_miejscach_z_ust_7", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni miejsce_z_art_24_7_pkt_1_do_3",
  u="Wstep wyliczenia (miejsca w pkt 1-3).")
N("art. 24 § 7 pkt 2", "na zakręcie oznaczonym znakami ostrzegawczymi", K, ZA, "wyprzedzanie_na_zakrecie_oznaczonym", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni zakret_oznaczony_znakami_ostrzegawczymi")
N("art. 24 § 8", "Dopuszcza się wyprzedzanie w miejscach, o których mowa w ust. 7 pkt 1 i 2", K, UP, "wyprzedzanie_w_miejscach_z_ust_7_pkt_1_i_2", "miejsce_z_art_24_7_pkt_1_lub_2 jezdnia_z_pkt_1_lub_2", wyj=["art. 24 § 7"],
  u="Wstep wyliczenia (rodzaje jezdni w pkt 1-2).")
N("art. 24 § 8 pkt 2", "dwukierunkowej na odcinku z wyznaczonymi pasami ruchu, pod warunkiem że kierujący nie wjeżdża na część jezdni przeznaczoną do ruchu w kierunku przeciwnym", K, UP,
  "wyprzedzanie_na_jezdni_dwukierunkowej_z_pasami_w_miejscach_z_ust_7", "jezdnia_dwukierunkowa_z_wyznaczonymi_pasami brak_wjazdu_na_czesc_dla_przeciwnego_kierunku", wyj=["art. 24 § 7"])
N("art. 24 § 13", "zabrania się wyprzedzania pojazdu samochodowego na autostradzie i drodze ekspresowej o wyłącznie dwóch pasach ruchu przeznaczonych dla danego kierunku ruchu", K, ZA,
  "wyprzedzanie_samochodu_przez_n2_lub_n3_na_autostradzie_i_ekspresowej", "pojazd_n2_lub_n3 autostrada_lub_ekspresowa_dwa_pasy_na_kierunek brak_znacznie_wolniejszego_pojazdu")
N("art. 25 § 1", "jest obowiązany zachować szczególną ostrożność i ustąpić pierwszeństwa pojazdowi nadjeżdżającemu z prawej strony", K, OB, "ostroznosc_i_ustapienie_pierwszenstwa_z_prawej_na_skrzyzowaniu", "zblizanie_sie_do_skrzyzowania")
N("art. 25 § 1", "a jeżeli skręca w lewo – także jadącemu z kierunku przeciwnego na wprost lub skręcającemu w prawo", K, OB, "ustapienie_pierwszenstwa_z_przeciwka_przy_skrecie_w_lewo", "zblizanie_sie_do_skrzyzowania skret_w_lewo")
N("art. 26 § 2", "jest obowiązany ustąpić pierwszeństwa pieszemu przechodzącemu na skrzyżowaniu przez jezdnię drogi, na którą wjeżdża", K, OB, "ustapienie_pierwszenstwa_pieszemu_przy_skrecie_w_droge_poprzeczna", "skret_w_droge_poprzeczna pieszy_na_jezdni_drogi_poprzecznej")
N("art. 26 § 4", "jest obowiązany jechać powoli i ustąpić pierwszeństwa pieszemu", K, OB, "powolna_jazda_i_ustapienie_pierwszenstwa_na_drodze_dla_pieszych", "przejezdzanie_przez_droge_dla_pieszych_lub_pieszych_i_rowerow")
N("art. 26 § 6", "jest obowiązany zachować szczególną ostrożność przy przejeżdżaniu obok oznaczonego przystanku tramwajowego", K, OB, "ostroznosc_przy_przystanku_tramwajowym", "przystanek_tramwajowy_oznaczony_poza_drogami_dla_pieszych")
N("art. 26 § 6", "kierujący jest obowiązany zatrzymać pojazd w takim miejscu i na taki czas, aby zapewnić pieszemu swobodne dojście do tramwaju", K, OB, "zatrzymanie_pojazdu_dla_dojscia_do_tramwaju", "przystanek_bez_wysepki tramwaj_wjezdza_lub_stoi")
N("art. 27 § 1", "jest obowiązany zachować szczególną ostrożność i ustąpić pierwszeństwa kierującemu rowerem, hulajnogą elektryczną lub urządzeniem transportu osobistego", K, OB, "ostroznosc_i_pierwszenstwo_na_przejezdzie_dla_rowerow", "zblizanie_sie_do_przejazdu_dla_rowerow uczestnik_na_przejezdzie")
N("art. 28 § 3 pkt 1", "objeżdżania opuszczonych zapór lub półzapór oraz wjeżdżania na przejazd, jeżeli opuszczanie ich zostało rozpoczęte lub podnoszenie nie zostało zakończone", K, ZA, "objezdzanie_zapor_i_wjazd_przy_zaporach_w_ruchu", "przejazd_kolejowy zapory_opuszczone_lub_w_ruchu")
N("art. 28 § 4", "kierujący jest obowiązany niezwłocznie usunąć go z przejazdu", K, OB, "usuniecie_pojazdu_z_przejazdu", "unieruchomienie_na_przejezdzie_kolejowym", p="srednia")
N("art. 28 § 4", "a jeżeli nie jest to możliwe, ostrzec kierującego pojazdem szynowym o niebezpieczeństwie", K, OB, "ostrzezenie_kierujacego_pojazdem_szynowym", "unieruchomienie_na_przejezdzie_kolejowym niemozliwosc_usuniecia")
N("art. 28 § 5", "jest obowiązany upewnić się, czy w czasie potrzebnym na przejechanie przez ten przejazd nie nadjedzie pojazd szynowy, lub uzgodnić czas tego przejazdu z dróżnikiem kolejowym", K, OB,
  "upewnienie_lub_uzgodnienie_przejazdu_pojazdu_dlugiego_i_wolnego", "pojazd_ponad_10_m_nie_rozwija_wiecej_niz_6_km_h wjazd_na_przejazd_kolejowy", p="srednia")
N("art. 29 § 2 pkt 2", "używania sygnału dźwiękowego na obszarze zabudowanym, chyba że jest to konieczne w związku z bezpośrednim niebezpieczeństwem", OG, ZA, "uzywanie_sygnalu_dzwiekowego_w_obszarze_zabudowanym", "obszar_zabudowany brak_bezposredniego_niebezpieczenstwa")
N("art. 30 § 1", "jest obowiązany zachować szczególną ostrożność w czasie jazdy w warunkach zmniejszonej przejrzystości powietrza", K, OB, "ostroznosc_przy_zmniejszonej_przejrzystosci_powietrza", "zmniejszona_przejrzystosc_powietrza")
N("art. 30 § 1 pkt 1 lit. a", "włączyć światła mijania lub przeciwmgłowe przednie albo oba te światła jednocześnie", K, OB, "wlaczenie_swiatel_mijania_lub_przeciwmglowych", "zmniejszona_przejrzystosc_powietrza pojazd_silnikowy")
N("art. 30 § 1 pkt 1 lit. b", "poza obszarem zabudowanym podczas mgły dawać krótkotrwałe sygnały dźwiękowe w czasie wyprzedzania lub omijania", K, OB, "sygnaly_dzwiekowe_przy_wyprzedzaniu_we_mgle",
  "zmniejszona_przejrzystosc_powietrza pojazd_silnikowy poza_obszarem_zabudowanym mgla wyprzedzanie_lub_omijanie")
N("art. 30 § 3", "Kierujący pojazdem może używać tylnych świateł przeciwmgłowych, jeżeli zmniejszona przejrzystość powietrza ogranicza widoczność na odległość mniejszą niż 50 m", K, UP, "uzywanie_tylnych_swiatel_przeciwmglowych", "widocznosc_ponizej_50_m")
N("art. 30 § 3", "W razie poprawy widoczności kierujący pojazdem jest obowiązany niezwłocznie wyłączyć te światła", K, OB, "wylaczenie_tylnych_swiatel_przeciwmglowych", "poprawa_widocznosci tylne_swiatla_przeciwmglowe_wlaczone")
