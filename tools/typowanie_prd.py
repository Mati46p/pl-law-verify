"""Reczne typowanie norm: Prawo o ruchu drogowym, zasady ruchu (art. 19-30), tekst jednolity DU/2024/1251.
PIERWSZE typowanie (Refs #55), format jak tools/typowanie_kp.py.

Wiersz: N(przepis, cytat, podmiot, modalnosc, czynnosc, warunki, wyj=, szcz=, p=, u=)  (opis pol w typowanie_kc.py).
Cytat jest doslownym fragmentem jednostki wskazanej przez przepis (sprawdza to extract_norms.zloz i tools/waliduj_normy.py).
Konwencja wyjatku jak w KC: `wyj` na normie WYJATKOWEJ wskazuje norme zasadnicza, od ktorej jest wyjatkiem.
Wyjatek od zakazu typujemy jako uprawnienie tej samej czynnosci (Z3 widzi pare i klasyfikuje ja jako pozorna_wyjatek),
wyjatek od obowiazku jako definicje (brak pary).
"""

PLIK = "prd_zasady_ruchu.json"
HTML = "samples/prd_tj_art19-30.html"
PREFIKS = "prd"
NORMY: list[dict] = []
OPISY: dict[str, str] = {}
OPISY_CZYNNOSCI: dict[str, str] = {}


def N(przepis, cytat, podmiot, mod, czyn, warunki="", wyj=(), p="wysoka", u="", szcz=()):
    NORMY.append({"przepis": przepis, "cytat": cytat, "podmiot": podmiot, "modalnosc": mod, "czynnosc": czyn,
                  "warunki": warunki.split(), "wyj": list(wyj), "szcz": list(szcz), "pewnosc": p, "uwagi": u})


OB, ZA, UP, DE, KO = "obowiazek", "zakaz", "uprawnienie", "definicja", "kompetencja"
K, OZ, OR, RM, OG = "kierujacy", "inny:organ_zarzadzajacy_ruchem", "inny:organ_rejestrujacy_pojazd", "inny:rada_ministrow", "inny:ogol_adresatow"
KW = "kierujacy_wyprzedzany"
POZ = "poza_obszarem_zabudowanym"
OBZ = "obszar_zabudowany"

# --- art. 19: prędkość i odstępy ---
N("art. 19 § 1", "jest obowiązany jechać z prędkością zapewniającą panowanie nad pojazdem", K, OB, "jazda_z_predkoscia_zapewniajaca_panowanie_nad_pojazdem", "kierowanie_pojazdem")
N("art. 19 § 2 pkt 1", "jechać z prędkością nieutrudniającą jazdy innym kierującym", K, OB, "jazda_z_predkoscia_nieutrudniajaca_jazdy_innym", "kierowanie_pojazdem")
N("art. 19 § 2 pkt 2", "hamować w sposób niepowodujący zagrożenia bezpieczeństwa ruchu lub jego utrudnienia", K, OB, "hamowanie_bez_zagrozenia_ruchu", "kierowanie_pojazdem")
N("art. 19 § 2 pkt 3", "utrzymywać odstęp niezbędny do uniknięcia zderzenia w razie hamowania lub zatrzymania się poprzedzającego pojazdu", K, OB, "utrzymywanie_odstepu_niezbednego_do_uniknieca_zderzenia", "kierowanie_pojazdem")
N("art. 19 § 3", "jest obowiązany utrzymywać taki odstęp od pojazdu silnikowego znajdującego się przed nim, aby inne wyprzedzające pojazdy mogły bezpiecznie wjechać w lukę", K, OB,
  "utrzymywanie_odstepu_umozliwiajacego_wjazd_wyprzedzajacym",
  f"{POZ} jezdnia_dwukierunkowa_o_dwoch_pasach pojazd_z_indywidualnym_ograniczeniem_predkosci_lub_dluzszy_niz_7_m brak_przystepowania_do_wyprzedzania brak_zakazu_wyprzedzania",
  u="Zdanie drugie (wyjatek: przystepuje do wyprzedzania albo wyprzedzanie zabronione) wlaczone jako dwa warunki brak_.")
N("art. 19 § 3a", "jest obowiązany zachować minimalny odstęp między pojazdem, którym kieruje, a pojazdem jadącym przed nim na tym samym pasie ruchu", K, OB,
  "zachowanie_minimalnego_odstepu_na_autostradzie_i_ekspresowej", "przejazd_autostrada_lub_droga_ekspresowa brak_manewru_wyprzedzania", u="Zdanie trzecie: nie stosuje sie podczas wyprzedzania.")
N("art. 19 § 4 pkt 1", "50 m – jeżeli kieruje pojazdem o dopuszczalnej masie całkowitej nieprzekraczającej 3,5 t lub autobusem", K, OB, "utrzymywanie_odstepu_50_m_w_tunelu",
  f"{POZ} tunel_dluzszy_niz_500_m pojazd_do_3_5_t_lub_autobus")
N("art. 19 § 4 pkt 2", "80 m – jeżeli kieruje zespołem pojazdów lub pojazdem niewymienionym w pkt 1", K, OB, "utrzymywanie_odstepu_80_m_w_tunelu",
  f"{POZ} tunel_dluzszy_niz_500_m brak_pojazdu_do_3_5_t_lub_autobusu")
N("art. 19 § 5", "może zmniejszyć lub zwiększyć za pomocą znaków drogowych dopuszczalny odstęp", OZ, KO, "zmiana_dopuszczalnego_odstepu_w_tunelu", "tunel_dluzszy_niz_500_m znaki_drogowe")

# --- art. 20: prędkość dopuszczalna ---
N("art. 20 § 1", "Prędkość dopuszczalna pojazdu lub zespołu pojazdów na obszarze zabudowanym wynosi 50 km/h", OG, DE, "predkosc_dopuszczalna_50_w_obszarze_zabudowanym",
  f"{OBZ} brak_strefy_zamieszkania", u="Limit typowany jako definicja; zakaz przekroczenia wynika z limitu i nie ma osobnego zdania.")
N("art. 20 § 2", "Prędkość dopuszczalna pojazdu lub zespołu pojazdów w strefie zamieszkania wynosi 20 km/h", OG, DE, "predkosc_dopuszczalna_20_w_strefie_zamieszkania", "strefa_zamieszkania")
N("art. 20 § 3 pkt 1 lit. a", "na autostradzie – 140 km/h", OG, DE, "predkosc_dopuszczalna_140_autostrada_pojazd_lekki", f"{POZ} samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t autostrada")
N("art. 20 § 3 pkt 1 lit. b", "na drodze ekspresowej dwujezdniowej – 120 km/h", OG, DE, "predkosc_dopuszczalna_120_ekspresowa_dwujezdniowa_pojazd_lekki", f"{POZ} samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t droga_ekspresowa_dwujezdniowa")
N("art. 20 § 3 pkt 1 lit. c", "na drodze ekspresowej jednojezdniowej oraz na drodze dwujezdniowej co najmniej o dwóch pasach przeznaczonych dla każdego kierunku ruchu – 100 km/h", OG, DE,
  "predkosc_dopuszczalna_100_ekspresowa_jednojezdniowa_pojazd_lekki", f"{POZ} samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t ekspresowa_jednojezdniowa_lub_dwujezdniowa_min_dwa_pasy_na_kierunek")
N("art. 20 § 3 pkt 1 lit. d", "na pozostałych drogach – 90 km/h", OG, DE, "predkosc_dopuszczalna_90_pozostale_drogi_pojazd_lekki", f"{POZ} samochod_osobowy_motocykl_lub_ciezarowy_do_3_5_t pozostala_droga")
N("art. 20 § 3 pkt 2 lit. a", "na autostradzie, drodze ekspresowej lub drodze dwujezdniowej co najmniej o dwóch pasach przeznaczonych dla każdego kierunku ruchu – 80 km/h", OG, DE,
  "predkosc_dopuszczalna_80_pojazd_ciezki", f"{POZ} zespol_pojazdow_lub_pojazd_inny_niz_lekki autostrada_ekspresowa_lub_dwujezdniowa_min_dwa_pasy_na_kierunek")
N("art. 20 § 3 pkt 2 lit. b", "na pozostałych drogach – 70 km/h", OG, DE, "predkosc_dopuszczalna_70_pozostale_drogi_pojazd_ciezki", f"{POZ} zespol_pojazdow_lub_pojazd_inny_niz_lekki pozostala_droga")
N("art. 20 § 4", "Dopuszczalna prędkość autobusu spełniającego dodatkowe warunki techniczne określone w przepisach, o których mowa w art. 66 ust. 5, na autostradzie i drodze ekspresowej wynosi 100 km/h", OG, DE,
  "predkosc_dopuszczalna_100_autobusu_na_autostradzie_i_ekspresowej", "autobus_spelniajacy_dodatkowe_warunki_techniczne autostrada_lub_droga_ekspresowa")
N("art. 20 § 5a", "może, w drodze rozporządzenia, w przypadkach, o których mowa w art. 32 ust. 1 ustawy z dnia 16 lutego 2007 r. o zapasach ropy naftowej", RM, KO,
  "wprowadzenie_ograniczen_predkosci_pojazdow_samochodowych_rozporzadzeniem", "wniosek_ministra_wlasciwego_do_spraw_surowcow_energetycznych zagrozenie_bezpieczenstwa_paliwowego")
N("art. 20 § 6 pkt 1", "ciągnika rolniczego (również z przyczepą) – 30 km/h", OG, DE, "predkosc_dopuszczalna_30_ciagnika_rolniczego", "ciagnik_rolniczy brak_strefy_zamieszkania")
N("art. 20 § 6 pkt 2", "pojazdu z urządzeniem wystającym do przodu więcej niż 1,5 m od siedzenia dla kierującego – 30 km/h na obszarze zabudowanym i 60 km/h poza obszarem zabudowanym", OG, DE,
  "predkosc_dopuszczalna_pojazdu_z_urzadzeniem_wystajacym_do_przodu", "pojazd_z_urzadzeniem_wystajacym_wiecej_niz_1_5_m brak_strefy_zamieszkania")
N("art. 20 § 6 pkt 3", "motocykla (również z przyczepą), czterokołowca i motoroweru, którymi przewozi się dziecko w wieku do 7 lat – 40 km/h", OG, DE,
  "predkosc_dopuszczalna_40_przy_przewozie_dziecka", "motocykl_czterokolowiec_lub_motorower przewoz_dziecka_do_7_lat brak_strefy_zamieszkania")
N("art. 20 § 6 pkt 4", "hulajnogi elektrycznej i urządzenia transportu osobistego – 20 km/h", OG, DE, "predkosc_dopuszczalna_20_hulajnogi_elektrycznej", "hulajnoga_elektryczna_lub_urzadzenie_transportu_osobistego brak_strefy_zamieszkania")

# --- art. 21: kształtowanie prędkości przez organy ---
N("art. 21 § 1", "Organ zarządzający ruchem na drogach może zmniejszyć lub zwiększyć, za pomocą znaków drogowych, prędkość dopuszczalną pojazdów obowiązującą na obszarze zabudowanym", OZ, KO,
  "zmiana_predkosci_dopuszczalnej_w_obszarze_zabudowanym", f"{OBZ} znaki_drogowe")
N("art. 21 § 2 pkt 1", "zmniejszona – jeżeli warunki bezpieczeństwa ruchu na drodze lub jej odcinku za tym przemawiają", OZ, KO, "zmniejszenie_predkosci_dopuszczalnej_w_obszarze_zabudowanym",
  f"{OBZ} znaki_drogowe warunki_bezpieczenstwa_ruchu_przemawiaja_za_zmniejszeniem")
N("art. 21 § 2 pkt 2", "zwiększona – jeżeli warunki ruchu na drodze lub jej odcinku zapewniają zachowanie bezpieczeństwa ruchu", OZ, KO, "zwiekszenie_predkosci_dopuszczalnej_w_obszarze_zabudowanym",
  f"{OBZ} znaki_drogowe warunki_ruchu_zapewniaja_bezpieczenstwo")
N("art. 21 § 3", "może zmniejszyć, za pomocą znaków drogowych, prędkość dopuszczalną pojazdów obowiązującą poza obszarem zabudowanym", OZ, KO, "zmniejszenie_predkosci_dopuszczalnej_poza_obszarem_zabudowanym",
  f"{POZ} znaki_drogowe warunki_bezpieczenstwa_ruchu_przemawiaja_za_zmniejszeniem")
N("art. 21 § 4", "Organ rejestrujący pojazd może ustalić dla indywidualnego pojazdu dopuszczalną prędkość niższą niż określona w art. 20", OR, KO,
  "ustalenie_nizszej_predkosci_dla_indywidualnego_pojazdu", "uzasadnienie_konstrukcja_lub_stan_techniczny_pojazdu")
N("art. 21 § 4", "Ograniczenie prędkości należy uwidocznić na znaku umieszczonym z tyłu pojazdu", OG, OB, "uwidocznienie_ograniczenia_predkosci_na_znaku_z_tylu_pojazdu", "indywidualne_ograniczenie_predkosci_pojazdu",
  p="srednia", u="Adresat zdania nieokreslony; typowany jako ogol adresatow.")

# --- art. 22: zmiana kierunku i pasa ruchu, zawracanie ---
N("art. 22 § 1", "może zmienić kierunek jazdy lub zajmowany pas ruchu tylko z zachowaniem szczególnej ostrożności", K, UP, "zmiana_kierunku_jazdy_lub_pasa_ruchu", "zachowanie_szczegolnej_ostroznosci",
  p="srednia", u="'Tylko z' = uprawnienie warunkowe; brak osobnego zakazu poza warunkiem.")
N("art. 22 § 2 pkt 1", "do prawej krawędzi jezdni – jeżeli zamierza skręcić w prawo", K, OB, "zblizenie_sie_do_prawej_krawedzi_jezdni", "zamiar_skretu_w_prawo", u="Wstep par. 2: obowiazek zblizenia sie.")
N("art. 22 § 2 pkt 2", "do środka jezdni lub na jezdni o ruchu jednokierunkowym do lewej jej krawędzi – jeżeli zamierza skręcić w lewo", K, OB, "zblizenie_sie_do_srodka_jezdni_lub_lewej_krawedzi", "zamiar_skretu_w_lewo",
  u="Wstep par. 2: obowiazek zblizenia sie.")
N("art. 22 § 3", "Przepisu ust. 2 nie stosuje się, jeżeli wymiary pojazdu uniemożliwiają skręcenie zgodnie z zasadą określoną w tym przepisie lub dopuszczalna jest jazda wyłącznie w jednym kierunku", K, DE,
  "wylaczenie_obowiazku_zblizenia_sie_do_krawedzi_jezdni", "wymiary_pojazdu_uniemozliwiaja_skret_zgodnie_z_zasada_lub_jazda_tylko_w_jednym_kierunku",
  wyj=["art. 22 § 2 pkt 1", "art. 22 § 2 pkt 2"], u="Dwa alternatywne warunki scalone w jeden identyfikator.")
N("art. 22 § 4", "jest obowiązany ustąpić pierwszeństwa pojazdowi jadącemu po pasie ruchu, na który zamierza wjechać", K, OB, "ustapienie_pierwszenstwa_przy_zmianie_pasa_ruchu",
  "zmiana_zajmowanego_pasa_ruchu", u="Pierwszenstwo takze wobec pojazdu wjezdzajacego z prawej (zd. dalsze). Wyjatek zapisany w tekscie: 'z wyjatkiem ust. 4a i 4b'; wiaza go normy 22 § 4a i 4b polem wyj.")
N("art. 22 § 4a", "jest obowiązany bezpośrednio przed miejscem wystąpienia przeszkody lub miejscem zanikania pasa ruchu umożliwić jednemu pojazdowi lub jednemu zespołowi pojazdów", K, OB,
  "umozliwienie_zmiany_pasa_jednemu_pojazdowi_przy_zanikaniu_pasa", "znaczne_zmniejszenie_predkosci jezdnia_z_wiecej_niz_jednym_pasem_w_kierunku brak_mozliwosci_kontynuacji_jazdy_pasem jazda_sasiednim_pasem",
  wyj=["art. 22 § 4"], p="srednia", u="Wyjatek od ustapienia pierwszenstwa z par. 4: kierujacy sasiednim pasem ma umozliwic zmiane pasa.")
N("art. 22 § 4b", "jest obowiązany bezpośrednio przed miejscem wystąpienia przeszkody lub miejscem zanikania pasów ruchu umożliwić zmianę pasa ruchu jednemu pojazdowi lub jednemu zespołowi pojazdów z prawej strony", K, OB,
  "umozliwienie_zmiany_pasa_z_prawej_a_potem_z_lewej_strony", "znaczne_zmniejszenie_predkosci jezdnia_z_wiecej_niz_dwoma_pasami_w_kierunku brak_mozliwosci_kontynuacji_jazdy_dwoma_pasami pas_srodkowy_z_mozliwoscia_jazdy jazda_tym_pasem",
  wyj=["art. 22 § 4"], p="srednia", u="Wyjatek od par. 4 (jak 4a), dla trzech i wiecej pasow.")
N("art. 22 § 5", "jest obowiązany zawczasu i wyraźnie sygnalizować kierunkowskazem zamiar zmiany kierunku jazdy lub pasa ruchu", K, OB, "sygnalizowanie_kierunkowskazem_zamiaru_zmiany_kierunku_lub_pasa", "zamiar_zmiany_kierunku_lub_pasa_ruchu")
N("art. 22 § 5", "zaprzestać sygnalizowania niezwłocznie po wykonaniu manewru", K, OB, "zaprzestanie_sygnalizowania_po_manewrze", "wykonanie_manewru_zmiany_kierunku_lub_pasa")
N("art. 22 § 5a", "jest obowiązany zawczasu i wyraźnie sygnalizować zamiar zmiany kierunku jazdy lub pasa ruchu przez wyciągnięcie ręki", K, OB, "sygnalizowanie_reka_zamiaru_zmiany_kierunku_lub_pasa",
  "zamiar_zmiany_kierunku_lub_pasa_ruchu brak_kierunkowskazow_w_pojezdzie")
N("art. 22 § 6 pkt 1", "w tunelu, na moście, wiadukcie lub drodze jednokierunkowej", K, ZA, "zawracanie_w_tunelu_na_moscie_wiadukcie_lub_drodze_jednokierunkowej", "zawracanie tunel_most_wiadukt_lub_droga_jednokierunkowa", u="Wstep par. 6: zabrania sie zawracania.")
N("art. 22 § 6 pkt 2", "na autostradzie", K, ZA, "zawracanie_na_autostradzie", "zawracanie autostrada", u="Wstep par. 6: zabrania sie zawracania.")
N("art. 22 § 6 pkt 3", "na drodze ekspresowej, z wyjątkiem skrzyżowania lub miejsca do tego przeznaczonego", K, ZA, "zawracanie_na_drodze_ekspresowej", "zawracanie droga_ekspresowa brak_skrzyzowania_lub_miejsca_do_zawracania",
  u="Wyjatek zapisany w tekscie ('z wyjatkiem') ujety jako warunek brak_.")
N("art. 22 § 6 pkt 4", "w warunkach, w których mogłoby to zagrozić bezpieczeństwu ruchu na drodze lub ruch ten utrudnić", K, ZA, "zawracanie_zagrazajace_bezpieczenstwu_lub_utrudniajace_ruch", "zawracanie zawracanie_moglo_by_zagrozic_lub_utrudnic_ruch")

# --- art. 23: wymijanie, omijanie, cofanie ---
N("art. 23 § 1 pkt 1", "przy wymijaniu zachować bezpieczny odstęp od wymijanego pojazdu lub uczestnika ruchu", K, OB, "zachowanie_bezpiecznego_odstepu_przy_wymijaniu", "wymijanie_pojazdu_lub_uczestnika_ruchu")
N("art. 23 § 1 pkt 1", "a w razie potrzeby zjechać na prawo i zmniejszyć prędkość lub zatrzymać się", K, OB, "zjechanie_na_prawo_zmniejszenie_predkosci_lub_zatrzymanie_przy_wymijaniu", "wymijanie_pojazdu_lub_uczestnika_ruchu potrzeba_zjechania_zmniejszenia_predkosci_lub_zatrzymania")
N("art. 23 § 1 pkt 2", "przy omijaniu zachować bezpieczny odstęp od omijanego pojazdu, uczestnika ruchu lub przeszkody", K, OB, "zachowanie_bezpiecznego_odstepu_przy_omijaniu", "omijanie_pojazdu_uczestnika_ruchu_lub_przeszkody")
N("art. 23 § 1 pkt 2", "omijanie pojazdu sygnalizującego zamiar skręcenia w lewo może odbywać się tylko z jego prawej strony", K, ZA, "omijanie_pojazdu_skrecajacego_w_lewo_z_lewej_strony", "omijanie_pojazdu_sygnalizujacego_zamiar_skretu_w_lewo",
  p="srednia", u="'Tylko z prawej' ujete jako zakaz omijania z lewej.")
N("art. 23 § 1 pkt 3", "przy cofaniu ustąpić pierwszeństwa innemu pojazdowi lub uczestnikowi ruchu i zachować szczególną ostrożność", K, OB, "ustapienie_pierwszenstwa_i_ostroznosc_przy_cofaniu", "cofanie")
N("art. 23 § 1 pkt 3 lit. a", "sprawdzić, czy wykonywany manewr nie spowoduje zagrożenia bezpieczeństwa ruchu lub jego utrudnienia", K, OB, "sprawdzenie_czy_cofanie_nie_zagraza_ruchowi", "cofanie")
N("art. 23 § 1 pkt 3 lit. b", "upewnić się, czy za pojazdem nie znajduje się przeszkoda", K, OB, "upewnienie_sie_ze_za_pojazdem_nie_ma_przeszkody", "cofanie")
N("art. 23 § 1 pkt 3 lit. b", "w razie trudności w osobistym upewnieniu się kierujący jest obowiązany zapewnić sobie pomoc innej osoby", K, OB, "zapewnienie_pomocy_innej_osoby_przy_cofaniu", "cofanie trudnosc_w_osobistym_upewnieniu_sie")
N("art. 23 § 2", "Zabrania się cofania pojazdem w tunelu, na moście, wiadukcie, autostradzie lub drodze ekspresowej", K, ZA, "cofanie_w_tunelu_na_moscie_wiadukcie_autostradzie_lub_ekspresowej", "cofanie tunel_most_wiadukt_autostrada_lub_droga_ekspresowa")

# --- art. 24: wyprzedzanie ---
N("art. 24 § 1 pkt 1", "ma odpowiednią widoczność i dostateczne miejsce do wyprzedzania bez utrudnienia komukolwiek ruchu", K, OB, "upewnienie_sie_o_widocznosci_i_miejscu_do_wyprzedzania", "zamiar_wyprzedzania",
  u="Wstep par. 1: obowiazek upewnienia sie przed wyprzedzaniem 'w szczegolnosci'.")
N("art. 24 § 1 pkt 2", "kierujący, jadący za nim, nie rozpoczął wyprzedzania", K, OB, "upewnienie_sie_ze_jadacy_z_tylu_nie_rozpoczal_wyprzedzania", "zamiar_wyprzedzania")
N("art. 24 § 1 pkt 3", "kierujący, jadący przed nim na tym samym pasie ruchu, nie zasygnalizował zamiaru wyprzedzania innego pojazdu, zmiany kierunku jazdy lub zmiany pasa ruchu", K, OB,
  "upewnienie_sie_ze_jadacy_z_przodu_nie_sygnalizowal_manewru", "zamiar_wyprzedzania")
N("art. 24 § 2", "jest obowiązany przy wyprzedzaniu zachować szczególną ostrożność, a zwłaszcza bezpieczny odstęp od wyprzedzanego pojazdu lub uczestnika ruchu", K, OB, "zachowanie_ostroznosci_i_bezpiecznego_odstepu_przy_wyprzedzaniu", "wyprzedzanie")
N("art. 24 § 2", "odstęp ten nie może być mniejszy niż 1 m", K, ZA, "odstep_mniejszy_niz_1_m_przy_wyprzedzaniu_slabszych_uczestnikow",
  "wyprzedzanie_roweru_motoroweru_motocykla_hulajnogi_osoby_z_urzadzeniem_wspomagajacym_lub_kolumny_pieszych")
N("art. 24 § 3", "jest obowiązany przy wyprzedzaniu przejeżdżać z lewej strony wyprzedzanego pojazdu", K, OB, "wyprzedzanie_z_lewej_strony", "wyprzedzanie",
  u="Wyjatki zapisane ('z zastrzezeniem ust. 4, 5, 10 i 12') wiaza polem wyj normy 24 § 4, 5, 10, 12.")
N("art. 24 § 4", "Pojazd szynowy może być wyprzedzany tylko z prawej strony", K, DE, "wyprzedzanie_pojazdu_szynowego_z_prawej_strony", "wyprzedzanie_pojazdu_szynowego brak_przeszkody_torow_i_jezdni_jednokierunkowej",
  wyj=["art. 24 § 3"], p="srednia", u="Wyjatek od par. 3; zdanie zawiera wlasny wyjatek ('chyba ze').")
N("art. 24 § 5", "Wyprzedzanie pojazdu lub uczestnika ruchu, który sygnalizuje zamiar skręcenia w lewo, może odbywać się tylko z jego prawej strony", K, DE, "wyprzedzanie_sygnalizujacego_skret_w_lewo_z_prawej_strony",
  "wyprzedzany_sygnalizuje_zamiar_skretu_w_lewo", wyj=["art. 24 § 3"])
N("art. 24 § 6", "Kierującemu pojazdem wyprzedzanym zabrania się w czasie wyprzedzania i bezpośrednio po nim zwiększania prędkości", KW, ZA, "zwiekszanie_predkosci_przez_wyprzedzanego", "wyprzedzanie_pojazdu_lub_chwila_bezposrednio_po_nim")
N("art. 24 § 6", "Kierujący pojazdem wolnobieżnym, ciągnikiem rolniczym lub pojazdem bez silnika jest obowiązany zjechać jak najbardziej na prawo w celu ułatwienia wyprzedzania", KW, OB,
  "zjechanie_jak_najbardziej_na_prawo_przez_wyprzedzanego", "wyprzedzany_pojazd_wolnobiezny_ciagnik_lub_bez_silnika")
N("art. 24 § 7 pkt 1", "przy dojeżdżaniu do wierzchołka wzniesienia", K, ZA, "wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni dojezdzanie_do_wierzcholka_wzniesienia",
  u="Wstep par. 7: zabrania sie wyprzedzania pojazdu silnikowego jadacego po jezdni.")
N("art. 24 § 7 pkt 2", "na zakręcie oznaczonym znakami ostrzegawczymi", K, ZA, "wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni zakret_oznaczony_znakami_ostrzegawczymi")
N("art. 24 § 7 pkt 3", "na skrzyżowaniu, z wyjątkiem skrzyżowania o ruchu okrężnym lub na którym ruch jest kierowany", K, ZA, "wyprzedzanie_pojazdu_silnikowego_na_skrzyzowaniu",
  "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni skrzyzowanie brak_skrzyzowania_okreznego_lub_z_ruchem_kierowanym")
N("art. 24 § 8 pkt 1", "jednokierunkowej", K, UP, "wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni dojezdzanie_do_wierzcholka_wzniesienia jezdnia_jednokierunkowa",
  wyj=["art. 24 § 7 pkt 1"], u="Wstep par. 8: dopuszcza sie wyprzedzanie w miejscach z ust. 7 pkt 1 i 2.")
N("art. 24 § 8 pkt 1", "jednokierunkowej", K, UP, "wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni zakret_oznaczony_znakami_ostrzegawczymi jezdnia_jednokierunkowa",
  wyj=["art. 24 § 7 pkt 2"])
N("art. 24 § 8 pkt 2", "dwukierunkowej na odcinku z wyznaczonymi pasami ruchu, pod warunkiem że kierujący nie wjeżdża na część jezdni przeznaczoną do ruchu w kierunku przeciwnym", K, UP,
  "wyprzedzanie_pojazdu_silnikowego_przy_wierzcholku_wzniesienia", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni dojezdzanie_do_wierzcholka_wzniesienia jezdnia_dwukierunkowa_z_wyznaczonymi_pasami brak_wjazdu_na_czesc_jezdni_dla_przeciwnego_kierunku",
  wyj=["art. 24 § 7 pkt 1"], u="W tekscie: 'w miejscu, gdzie jest to zabronione znakami na jezdni'; warunek brak_ ujmuje zakaz wjazdu na przeciwny kierunek.")
N("art. 24 § 8 pkt 2", "dwukierunkowej na odcinku z wyznaczonymi pasami ruchu, pod warunkiem że kierujący nie wjeżdża na część jezdni przeznaczoną do ruchu w kierunku przeciwnym", K, UP,
  "wyprzedzanie_pojazdu_silnikowego_na_zakrecie_oznaczonym", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni zakret_oznaczony_znakami_ostrzegawczymi jezdnia_dwukierunkowa_z_wyznaczonymi_pasami brak_wjazdu_na_czesc_jezdni_dla_przeciwnego_kierunku",
  wyj=["art. 24 § 7 pkt 2"])
N("art. 24 § 9", "Dopuszcza się wyprzedzanie w miejscu, o którym mowa w ust. 7 pkt 3, pojazdu sygnalizującego zamiar skręcenia, pod warunkiem że kierujący nie wjeżdża na część jezdni przeznaczoną do ruchu w kierunku przeciwnym", K, UP,
  "wyprzedzanie_pojazdu_silnikowego_na_skrzyzowaniu", "wyprzedzanie_pojazdu_silnikowego_jadacego_po_jezdni skrzyzowanie wyprzedzany_pojazd_sygnalizuje_zamiar_skrecenia brak_wjazdu_na_czesc_jezdni_dla_przeciwnego_kierunku",
  wyj=["art. 24 § 7 pkt 3"])
N("art. 24 § 10", "Dopuszcza się wyprzedzanie z prawej strony na odcinku drogi z wyznaczonymi pasami ruchu, przy zachowaniu warunków określonych w ust. 1 i 7", K, UP, "wyprzedzanie_z_prawej_strony_na_odcinku_z_pasami",
  "odcinek_drogi_z_wyznaczonymi_pasami_ruchu jezdnia_jednokierunkowa_lub_min_dwa_pasy_w_obszarze_zabudowanym_lub_trzy_poza_nim zachowanie_warunkow_art_24_1_i_7", wyj=["art. 24 § 3"], p="srednia",
  u="Pkt 1 i 2 to alternatywne rodzaje jezdni, scalone w jeden warunek.")
N("art. 24 § 11", "Zabrania się wyprzedzania pojazdu uprzywilejowanego na obszarze zabudowanym", K, ZA, "wyprzedzanie_pojazdu_uprzywilejowanego_w_obszarze_zabudowanym", f"wyprzedzanie_pojazdu_uprzywilejowanego {OBZ}")
N("art. 24 § 12", "Kierujący rowerem może wyprzedzać inne niż rower powoli jadące pojazdy z ich prawej strony", K, UP, "wyprzedzanie_powoli_jadacych_pojazdow_z_prawej_strony_przez_rowerzyste",
  "kierujacy_rowerem wyprzedzany_pojazd_inny_niz_rower_jadacy_powoli", wyj=["art. 24 § 3", "art. 24 § 6#1", "art. 24 § 6#2"])
N("art. 24 § 13", "zabrania się wyprzedzania pojazdu samochodowego na autostradzie i drodze ekspresowej o wyłącznie dwóch pasach ruchu przeznaczonych dla danego kierunku ruchu", K, ZA,
  "wyprzedzanie_pojazdu_samochodowego_przez_pojazd_n2_lub_n3_na_autostradzie_i_ekspresowej", "kierujacy_pojazdem_kategorii_n2_lub_n3 autostrada_lub_ekspresowa_z_dwoma_pasami_na_kierunek brak_pojazdu_jadacego_znacznie_ponizej_predkosci_dopuszczalnej_n2_n3",
  u="Wyjatek 'chyba ze' ujety jako warunek brak_.")
N("art. 24 § 14", "Zakazu, o którym mowa w ust. 13, nie stosuje się do wyprzedzania pojazdów wykonujących na drodze prace porządkowe, remontowe lub modernizacyjne wysyłających żółte sygnały błyskowe", K, UP,
  "wyprzedzanie_pojazdu_samochodowego_przez_pojazd_n2_lub_n3_na_autostradzie_i_ekspresowej", "wyprzedzany_pojazd_wykonuje_prace_porzadkowe_remontowe_lub_modernizacyjne_z_zoltymi_sygnalami", wyj=["art. 24 § 13"])

# --- art. 25: skrzyżowania ---
N("art. 25 § 1", "jest obowiązany zachować szczególną ostrożność i ustąpić pierwszeństwa pojazdowi nadjeżdżającemu z prawej strony", K, OB, "ustapienie_pierwszenstwa_pojazdowi_nadjezdzajacemu_z_prawej", "zblizanie_sie_do_skrzyzowania")
N("art. 25 § 1", "a jeżeli skręca w lewo – także jadącemu z kierunku przeciwnego na wprost lub skręcającemu w prawo", K, OB, "ustapienie_pierwszenstwa_jadacemu_z_przeciwka_przy_skrecie_w_lewo",
  "zblizanie_sie_do_skrzyzowania skret_w_lewo")
N("art. 25 § 2", "Przepisu ust. 1 nie stosuje się do pojazdu szynowego, który ma pierwszeństwo w stosunku do innych pojazdów", K, DE, "wylaczenie_obowiazku_ustapienia_pierwszenstwa_przez_pojazd_szynowy", "pojazd_szynowy_ma_pierwszenstwo",
  wyj=["art. 25 § 1#1", "art. 25 § 1#2"])
N("art. 25 § 3", "Przepisy ust. 1 i 2 stosuje się również w razie przecinania się kierunków ruchu poza skrzyżowaniem", K, DE, "stosowanie_art_25_1_i_2_poza_skrzyzowaniem", "przecinanie_sie_kierunkow_ruchu_poza_skrzyzowaniem")
N("art. 25 § 4 pkt 1", "wjeżdżania na skrzyżowanie, jeżeli na skrzyżowaniu lub za nim nie ma miejsca do kontynuowania jazdy", K, ZA, "wjezdzanie_na_skrzyzowanie_bez_miejsca_do_kontynuowania_jazdy", "wjazd_na_skrzyzowanie brak_miejsca_na_skrzyzowaniu_lub_za_nim", u="Wstep par. 4: zabrania sie kierujacemu.")
N("art. 25 § 4 pkt 2", "rozdzielania kolumny pieszych", K, ZA, "rozdzielanie_kolumny_pieszych", "kolumna_pieszych", u="Wstep par. 4: zabrania sie kierujacemu.")

# --- art. 26: przejścia dla pieszych ---
N("art. 26 § 1", "jest obowiązany zachować szczególną ostrożność, zmniejszyć prędkość tak, aby nie narazić na niebezpieczeństwo pieszego", K, OB, "ostroznosc_i_zmniejszenie_predkosci_przed_przejsciem_dla_pieszych",
  "zblizanie_sie_do_przejscia_dla_pieszych brak_tramwaju")
N("art. 26 § 1", "ustąpić pierwszeństwa pieszemu znajdującemu się na tym przejściu albo wchodzącemu na to przejście", K, OB, "ustapienie_pierwszenstwa_pieszemu_na_przejsciu",
  "zblizanie_sie_do_przejscia_dla_pieszych brak_tramwaju", u="Zastrzezenie ust. 1a: tramwaj ma wlasna norme 26 § 1a (odmienny zakres: pieszy juz na przejsciu).")
N("art. 26 § 1a", "Kierujący tramwajem, zbliżając się do przejścia dla pieszych, jest obowiązany zachować szczególną ostrożność, zmniejszyć prędkość", K, OB, "ostroznosc_i_zmniejszenie_predkosci_tramwaju_przed_przejsciem",
  "kierujacy_tramwajem zblizanie_sie_do_przejscia_dla_pieszych")
N("art. 26 § 1a", "ustąpić pierwszeństwa pieszemu znajdującemu się na tym przejściu", K, OB, "ustapienie_pierwszenstwa_pieszemu_na_przejsciu_przez_tramwaj", "kierujacy_tramwajem zblizanie_sie_do_przejscia_dla_pieszych pieszy_na_przejsciu")
N("art. 26 § 2", "jest obowiązany ustąpić pierwszeństwa pieszemu przechodzącemu na skrzyżowaniu przez jezdnię drogi, na którą wjeżdża", K, OB, "ustapienie_pierwszenstwa_pieszemu_przy_skrecie_w_droge_poprzeczna", "skret_w_droge_poprzeczna pieszy_przechodzacy_przez_jezdnie_drogi_poprzecznej")
N("art. 26 § 3 pkt 1", "wyprzedzania pojazdu na przejściu dla pieszych i bezpośrednio przed nim, z wyjątkiem przejścia, na którym ruch jest kierowany", K, ZA, "wyprzedzanie_pojazdu_na_przejsciu_dla_pieszych", "wyprzedzanie_na_przejsciu_dla_pieszych_lub_przed_nim brak_przejscia_z_ruchem_kierowanym",
  u="Wstep par. 3: zabrania sie kierujacemu pojazdem.")
N("art. 26 § 3 pkt 2", "omijania pojazdu, który jechał w tym samym kierunku, lecz zatrzymał się w celu ustąpienia pierwszeństwa pieszemu", K, ZA, "omijanie_pojazdu_zatrzymanego_dla_pieszego", "pojazd_zatrzymal_sie_w_celu_ustapienia_pierwszenstwa_pieszemu")
N("art. 26 § 3 pkt 3", "jazdy wzdłuż po drodze dla pieszych lub przejściu dla pieszych, z zastrzeżeniem art. 33 ust. 6, art. 33a ust. 2 oraz art. 33b ust. 2", K, ZA, "jazda_wzdluz_drogi_dla_pieszych_lub_przejscia_dla_pieszych",
  "jazda_wzdluz_drogi_dla_pieszych_lub_przejscia brak_wyjatkow_z_art_33_6_33a_2_33b_2", p="srednia", u="Wyjatki w innych artykulach (poza zakresem), ujete jednym warunkiem brak_.")
N("art. 26 § 4", "jest obowiązany jechać powoli i ustąpić pierwszeństwa pieszemu", K, OB, "jazda_powoli_i_ustapienie_pierwszenstwa_pieszemu_przy_przejezdzie_przez_droge_dla_pieszych", "przejezdzanie_przez_droge_dla_pieszych_lub_pieszych_i_rowerow")
N("art. 26 § 5", "Przepis ust. 4 stosuje się odpowiednio podczas jazdy po placu", K, DE, "stosowanie_art_26_4_na_placu_bez_wyodrebnienia_jezdni", "plac_bez_wyodrebnienia_jezdni_i_drog_dla_pieszych", p="srednia")
N("art. 26 § 6", "jest obowiązany zachować szczególną ostrożność przy przejeżdżaniu obok oznaczonego przystanku tramwajowego nieznajdującego się przy drodze dla pieszych lub drodze dla pieszych i rowerów", K, OB,
  "ostroznosc_przy_przejezdzaniu_obok_przystanku_tramwajowego", "przystanek_tramwajowy_oznaczony_nieprzy_drodze_dla_pieszych")
N("art. 26 § 6", "kierujący jest obowiązany zatrzymać pojazd w takim miejscu i na taki czas, aby zapewnić pieszemu swobodne dojście do tramwaju", K, OB, "zatrzymanie_pojazdu_dla_swobodnego_dojscia_pieszego_do_tramwaju",
  "przystanek_bez_wysepki_dla_pasazerow tramwaj_wjezdza_lub_stoi_na_przystanku")
N("art. 26 § 7", "kierujący jest obowiązany zatrzymać pojazd w celu umożliwienia jej przejścia", K, OB, "zatrzymanie_pojazdu_dla_osoby_niepelnosprawnej", "przechodzenie_przez_jezdnie_osoby_niepelnosprawnej_ze_znakiem_lub_o_widocznej_ograniczonej_sprawnosci")

# --- art. 27: przejazdy dla rowerów ---
N("art. 27 § 1", "jest obowiązany zachować szczególną ostrożność i ustąpić pierwszeństwa kierującemu rowerem, hulajnogą elektryczną lub urządzeniem transportu osobistego", K, OB,
  "ostroznosc_i_ustapienie_pierwszenstwa_na_przejezdzie_dla_rowerow", "zblizanie_sie_do_przejazdu_dla_rowerow rowerzysta_lub_inny_uczestnik_na_przejezdzie")
N("art. 27 § 1a", "który skręca w drogę poprzeczną, jest obowiązany zachować szczególną ostrożność i ustąpić pierwszeństwa kierującemu rowerem", K, OB,
  "ostroznosc_i_ustapienie_pierwszenstwa_rowerzyscie_przy_skrecie_w_droge_poprzeczna", "skret_w_droge_poprzeczna rowerzysta_lub_inny_uczestnik_jadacy_na_wprost")
N("art. 27 § 3", "jest obowiązany ustąpić pierwszeństwa kierującemu rowerem, hulajnogą elektryczną lub urządzeniem transportu osobistego", K, OB,
  "ustapienie_pierwszenstwa_przy_przejezdzaniu_przez_droge_dla_rowerow", "przejezdzanie_przez_droge_dla_pieszych_i_rowerow_lub_droge_dla_rowerow")
N("art. 27 § 4", "zabrania się wyprzedzania pojazdu na przejeździe dla rowerów i bezpośrednio przed nim, z wyjątkiem przejazdu, na którym ruch jest kierowany", K, ZA, "wyprzedzanie_pojazdu_na_przejezdzie_dla_rowerow",
  "wyprzedzanie_na_przejezdzie_dla_rowerow_lub_przed_nim brak_przejazdu_z_ruchem_kierowanym")

# --- art. 28: przejazdy kolejowe ---
N("art. 28 § 1", "jest obowiązany zachować szczególną ostrożność", K, OB, "ostroznosc_przy_przejezdzie_kolejowym", "zblizanie_sie_do_przejazdu_kolejowego_lub_przejezdzanie_przez_niego")
N("art. 28 § 1", "Przed wjechaniem na tory jest on obowiązany upewnić się, czy nie zbliża się pojazd szynowy", K, OB, "upewnienie_sie_przed_wjechaniem_na_tory", "wjazd_na_tory")
N("art. 28 § 2", "Kierujący jest obowiązany prowadzić pojazd z taką prędkością, aby mógł go zatrzymać w bezpiecznym miejscu", K, OB, "jazda_z_predkoscia_pozwalajaca_zatrzymac_sie_przed_przejazdem",
  "nadjezdza_pojazd_szynowy_lub_zabezpieczenie_albo_sygnal_zabrania_wjazdu")
N("art. 28 § 3 pkt 1", "objeżdżania opuszczonych zapór lub półzapór oraz wjeżdżania na przejazd, jeżeli opuszczanie ich zostało rozpoczęte lub podnoszenie nie zostało zakończone", K, ZA, "objezdzanie_zapor_i_wjezdzanie_na_przejazd_przy_zaporach", "przejazd_kolejowy zapory_opuszczone_lub_w_ruchu",
  u="Wstep par. 3: zabrania sie kierujacemu pojazdem.")
N("art. 28 § 3 pkt 2", "wjeżdżania na przejazd, jeżeli po drugiej stronie przejazdu nie ma miejsca do kontynuowania jazdy", K, ZA, "wjezdzanie_na_przejazd_bez_miejsca_po_drugiej_stronie", "przejazd_kolejowy brak_miejsca_po_drugiej_stronie_przejazdu")
N("art. 28 § 3 pkt 3", "wyprzedzania pojazdu na przejeździe kolejowym i bezpośrednio przed nim", K, ZA, "wyprzedzanie_pojazdu_na_przejezdzie_kolejowym", "przejazd_kolejowy_lub_bezposrednio_przed_nim")
N("art. 28 § 3 pkt 4", "omijania pojazdu oczekującego na otwarcie ruchu przez przejazd, jeżeli wymagałoby to wjechania na część jezdni przeznaczoną dla przeciwnego kierunku ruchu", K, ZA, "omijanie_pojazdu_oczekujacego_na_otwarcie_przejazdu",
  "pojazd_oczekuje_na_otwarcie_przejazdu omijanie_wymaga_wjazdu_na_przeciwny_kierunek")
N("art. 28 § 4", "kierujący jest obowiązany niezwłocznie usunąć go z przejazdu", K, OB, "usuniecie_pojazdu_z_przejazdu_kolejowego", "unieruchomienie_pojazdu_na_przejezdzie_kolejowym brak_niemozliwosci_usuniecia_pojazdu", p="srednia")
N("art. 28 § 4", "a jeżeli nie jest to możliwe, ostrzec kierującego pojazdem szynowym o niebezpieczeństwie", K, OB, "ostrzezenie_kierujacego_pojazdem_szynowym", "unieruchomienie_pojazdu_na_przejezdzie_kolejowym niemozliwosc_usuniecia_pojazdu")
N("art. 28 § 5", "jest obowiązany upewnić się, czy w czasie potrzebnym na przejechanie przez ten przejazd nie nadjedzie pojazd szynowy, lub uzgodnić czas tego przejazdu z dróżnikiem kolejowym", K, OB,
  "upewnienie_sie_lub_uzgodnienie_przejazdu_z_droznikiem_przez_pojazd_dlugi_i_wolny", "pojazd_dluzszy_niz_10_m_nierozwijajacy_wiecej_niz_6_km_h wjazd_na_przejazd_kolejowy", p="srednia",
  u="Alternatywa (upewnienie sie albo uzgodnienie) w jednej czynnosci.")
N("art. 28 § 6", "Przepisy ust. 1–4 stosuje się odpowiednio przy przejeżdżaniu przez tory tramwajowe", K, DE, "stosowanie_art_28_1_4_przy_torach_tramwajowych", "przejezdzanie_przez_tory_tramwajowe")

# --- art. 29: sygnały ---
N("art. 29 § 1", "może używać sygnału dźwiękowego lub świetlnego, w razie gdy zachodzi konieczność ostrzeżenia o niebezpieczeństwie", K, UP, "uzywanie_sygnalu_dzwiekowego_lub_swietlnego", "koniecznosc_ostrzezenia_o_niebezpieczenstwie")
N("art. 29 § 2 pkt 1", "nadużywania sygnału dźwiękowego lub świetlnego", OG, ZA, "naduzywanie_sygnalu_dzwiekowego_lub_swietlnego", "uzywanie_sygnalu_dzwiekowego_lub_swietlnego", u="Wstep par. 2: zabrania sie (adresat ogolny).")
N("art. 29 § 2 pkt 2", "używania sygnału dźwiękowego na obszarze zabudowanym, chyba że jest to konieczne w związku z bezpośrednim niebezpieczeństwem", OG, ZA, "uzywanie_sygnalu_dzwiekowego_w_obszarze_zabudowanym",
  f"uzywanie_sygnalu_dzwiekowego {OBZ} brak_bezposredniego_niebezpieczenstwa")
N("art. 29 § 2 pkt 3", "ostrzegania światłami drogowymi w warunkach, w których może to spowodować oślepienie innych kierujących", OG, ZA, "ostrzeganie_swiatlami_drogowymi_powodujace_oslepienie", "ostrzeganie_swiatlami_drogowymi mozliwosc_oslepienia_innych_kierujacych")

# --- art. 30: zmniejszona przejrzystość powietrza ---
N("art. 30 § 1", "jest obowiązany zachować szczególną ostrożność w czasie jazdy w warunkach zmniejszonej przejrzystości powietrza", K, OB, "ostroznosc_w_warunkach_zmniejszonej_przejrzystosci_powietrza", "zmniejszona_przejrzystosc_powietrza")
N("art. 30 § 1 pkt 1 lit. a", "włączyć światła mijania lub przeciwmgłowe przednie albo oba te światła jednocześnie", K, OB, "wlaczenie_swiatel_mijania_lub_przeciwmglowych_przez_pojazd_silnikowy",
  "zmniejszona_przejrzystosc_powietrza kierujacy_pojazdem_silnikowym", u="Wstep pkt 1: kierujacy pojazdem silnikowym jest obowiazany.")
N("art. 30 § 1 pkt 1 lit. b", "poza obszarem zabudowanym podczas mgły dawać krótkotrwałe sygnały dźwiękowe w czasie wyprzedzania lub omijania", K, OB, "dawanie_sygnalow_dzwiekowych_podczas_mgly_przy_wyprzedzaniu_lub_omijaniu",
  f"zmniejszona_przejrzystosc_powietrza kierujacy_pojazdem_silnikowym {POZ} mgla wyprzedzanie_lub_omijanie")
N("art. 30 § 1 pkt 2 lit. a", "włączyć światła, w które pojazd jest wyposażony", K, OB, "wlaczenie_swiatel_przez_pojazd_inny_niz_silnikowy", "zmniejszona_przejrzystosc_powietrza kierujacy_pojazdem_innym_niz_silnikowy",
  u="Wstep pkt 2: kierujacy innym pojazdem niz silnikowy jest obowiazany.")
N("art. 30 § 1 pkt 2 lit. b", "korzystać z pobocza drogi, a jeżeli nie jest to możliwe, jechać jak najbliżej krawędzi jezdni i nie wyprzedzać innego pojazdu", K, OB,
  "korzystanie_z_pobocza_lub_jazda_przy_krawedzi_bez_wyprzedzania", "zmniejszona_przejrzystosc_powietrza kierujacy_pojazdem_innym_niz_silnikowy", p="srednia",
  u="Zakaz wyprzedzania zawarty w obowiazku, brak osobnej normy zakazu.")
N("art. 30 § 2", "Obowiązek używania świateł, o którym mowa w ust. 1, dotyczy kierującego pojazdem także podczas zatrzymania wynikającego z warunków lub przepisów ruchu drogowego", K, OB,
  "uzywanie_swiatel_rowniez_podczas_zatrzymania", "zmniejszona_przejrzystosc_powietrza zatrzymanie_wynikajace_z_warunkow_lub_przepisow_ruchu")
N("art. 30 § 3", "może używać tylnych świateł przeciwmgłowych, jeżeli zmniejszona przejrzystość powietrza ogranicza widoczność na odległość mniejszą niż 50 m", K, UP, "uzywanie_tylnych_swiatel_przeciwmglowych",
  "widocznosc_ograniczona_do_mniej_niz_50_m")
N("art. 30 § 3", "W razie poprawy widoczności kierujący pojazdem jest obowiązany niezwłocznie wyłączyć te światła", K, OB, "wylaczenie_tylnych_swiatel_przeciwmglowych", "poprawa_widocznosci uzywanie_tylnych_swiatel_przeciwmglowych")
