"""Werdykty po odczycie kandydatow Z3 dla pilotow KP, KPA, KK, ORD, PRD, PIT, CIT, KPC -> results/werdykty_z3.json (Refs #41).

Werdykty wydane przez czytanie tekstu obu przepisow (zrodlo = "odczyt"), nie przez narzedzie. Kandydat bez wpisu
w WERDYKTY to blad (kod wyjscia 1): kazdy kandydat z results/z3/<plik>.json musi miec werdykt.
Uzycie: python tools/werdykty_z3.py
"""
import json
import os
import sys

KAT = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, KAT)
import normy_kodeksy  # noqa: E402

KORZEN = os.path.dirname(KAT)
PRAWDZIWA, POZORNA = "sprzecznosc_prawdziwa", "pozorna"

WYJ = "Drugi przepis jest wyjatkiem zapisanym w tekscie ('nie dotyczy', 'nie stosuje sie', 'nie orzeka sie, jezeli'); typowanie nie wiaze go polem wyjatki_od, wiec Z3 widzi konflikt."
WERDYKTY = {
    ("kp-131-1", "kp-131-2"): (POZORNA, "Art. 131 § 2 wprost wylacza § 1 dla pracownikow zarzadzajacych; wyjatek zapisany w tekscie."),
    ("kp-139-1", "kp-139-2"): (POZORNA, "Art. 139 § 2: system przerywanego czasu pracy nie dotyczy pracownika objetego systemami z art. 135-138, 143, 144; "
                               "to zawezenie uprawnienia z § 1, nie sprzecznosc. " + WYJ),
    ("kp-151-1b", "kp-151-2"): (POZORNA, "Art. 151 § 2 wylacza § 1 pkt 2 (szczegolne potrzeby pracodawcy) na stanowiskach z przekroczeniami NDS."),
    ("kp-151-1p2", "kp-151-2"): (POZORNA, "Jak wyzej: art. 151 § 2 odnosi sie wprost do § 1 pkt 2."),
    ("kp-151_1-1", "kp-151_2-3"): (POZORNA, "Art. 151^2 § 3: dodatek nie przysluguje, gdy udzielono czasu wolnego w zamian; to wylaczenie skutku art. 151^1 § 1. " + WYJ),
    ("kp-151_7-3", "kp-151_7-5p1"): (POZORNA, "Art. 151^7 § 5 pkt 1 wylacza § 3 dla pracownikow zarzadzajacych zakladem pracy."),
    ("kp-151_7-3", "kp-151_7-5p2"): (POZORNA, "Art. 151^7 § 5 pkt 2 wylacza § 3 w razie akcji ratowniczej lub usuwania awarii."),
    ("kpa-66-3", "kpa-66-4"): (POZORNA, "Art. 66 § 4 ('jednak') ogranicza obowiazek zwrotu z § 3, gdy sad uznal sie juz za niewlasciwy."),
    ("kk-37a-1", "kk-37a-2"): (POZORNA, "Art. 37a § 2 wylacza § 1 dla sprawcow z art. 64 § 1 i zorganizowanych grup; wyjatek zapisany w tekscie."),
    ("kk-44-1", "kk-44-5"): (POZORNA, "Art. 44 § 5: przepadku nie orzeka sie, gdy przedmioty podlegaja zwrotowi; wylaczenie obowiazku z § 1. " + WYJ),
    ("kk-44a-1", "kk-44a-4"): (POZORNA, "Art. 44a § 4: przepadku nie orzeka sie, gdy byloby niewspolmierne; ograniczenie uprawnienia z § 1. " + WYJ),
    ("kk-44a-1", "kk-44a-5"): (POZORNA, "Art. 44a § 5: przepadku nie orzeka sie, gdy szkoda lub korzysc nie sa znaczne; ograniczenie uprawnienia z § 1. " + WYJ),
    ("kk-44b-1", "kk-44b-5p1"): (POZORNA, "Art. 44b § 5 pkt 1: przepadku nie orzeka sie, gdy pojazd nie byl wylaczna wlasnoscia sprawcy; wylaczenie. " + WYJ),
    ("kk-44b-1", "kk-44b-5p2"): (POZORNA, "Art. 44b § 5 pkt 2: przepadku nie orzeka sie, gdy jest niemozliwy lub niecelowy; wylaczenie. " + WYJ),
    ("kk-44b-1a", "kk-44b-5p1"): (POZORNA, "Art. 44b § 5 pkt 1 wylacza obowiazek z § 1a przy braku wylacznej wlasnosci sprawcy. " + WYJ),
    ("kk-44b-1a", "kk-44b-5p2"): (POZORNA, "Art. 44b § 5 pkt 2 wylacza obowiazek z § 1a, gdy przepadek niemozliwy lub niecelowy. " + WYJ),
    ("prd-24-7p1", "prd-24-8p1"): (POZORNA, "Art. 24 § 8 pkt 1 wprost dopuszcza wyprzedzanie w miejscach z § 7 pkt 1 i 2 na jezdni jednokierunkowej; zakaz § 7 pkt 1 (wierzcholek wzniesienia) nie dotyczy tej jezdni. " + WYJ),
    ("prd-24-7p1", "prd-24-8p2"): (POZORNA, "Art. 24 § 8 pkt 2 dopuszcza wyprzedzanie przy wierzcholku wzniesienia na jezdni dwukierunkowej z wyznaczonymi pasami, o ile kierujacy nie wjezdza na strone przeciwna; wylaczenie zakazu z § 7 pkt 1. " + WYJ),
    ("prd-24-7p2", "prd-24-8p1b"): (POZORNA, "Art. 24 § 8 pkt 1 dopuszcza wyprzedzanie na zakrecie oznaczonym znakami ostrzegawczymi (§ 7 pkt 2) na jezdni jednokierunkowej; wylaczenie zakazu. " + WYJ),
    ("prd-24-7p3", "prd-24-9"): (POZORNA, "Art. 24 § 9 dopuszcza wyprzedzanie na skrzyzowaniu (§ 7 pkt 3) pojazdu sygnalizujacego zamiar skrecenia, pod warunkiem niewjezdzania na przeciwna strone jezdni; wylaczenie zakazu. " + WYJ),
    ("prd-24-13", "prd-24-14"): (POZORNA, "Art. 24 § 14 wprost stanowi, ze zakazu z § 13 (N2 i N3 na autostradzie i drodze ekspresowej) nie stosuje sie do wyprzedzania pojazdow wykonujacych prace na drodze z zoltymi sygnalami blyskowymi; wyjatek zapisany w tekscie."),
    ('cit-16-1p1la', 'cit-16-1p1la~2'): (POZORNA, 'Art. 16 ust. 1 pkt 1 lit. a: nabycie gruntow nie jest kosztem, z wyjatkiem oplat za wieczyste uzytkowanie; wyjatek zapisany w tym samym zdaniu.' + WYJ),
    ('cit-16-1p4', 'cit-16-5b'): (POZORNA, 'Art. 16 ust. 5b wprost wylacza stosowanie ust. 1 pkt 4 do odpisow od samochodu osobowego w opisanym przypadku; wylaczenie zapisane w tekscie.' + WYJ),
    ('cit-16-1p8', 'cit-16-1p8~2'): (POZORNA, 'Art. 16 ust. 1 pkt 8 po srednikiem: wydatki na udzialy i papiery sa jednak kosztem przy odplatnym zbyciu, w czesci dotad niezaliczonej do kosztow; wyjatek w tym samym punkcie.' + WYJ),
    ('cit-16-1p9', 'cit-16-1p9la'): (POZORNA, 'Lit. a pkt 9 wylacza z zakazu podstawowe odpisy na fundusze tworzone z obowiazku ustawowego; wyjatek zapisany w tekscie.' + WYJ),
    ('cit-16-1p9', 'cit-16-1p9lb'): (POZORNA, 'Lit. b pkt 9 wylacza z zakazu odpisy na zakladowy fundusz swiadczen socjalnych; wyjatek zapisany w tekscie.' + WYJ),
    ('cit-16-1p10la', 'cit-16-1p10la~2'): (POZORNA, 'Lit. a pkt 10: zakaz dotyczy splaty pozyczek, z wyjatkiem skapitalizowanych odsetek; wyjatek w tym samym zdaniu.' + WYJ),
    ('cit-16-1p13c', 'cit-16-1p13c~2'): (POZORNA, "Pkt 13c: kosztem jest jednak wynagrodzenie malzonkow i maloletnich dzieci wspolnikow; ('jednak') wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p14', 'cit-16-1p14~2'): (POZORNA, 'Pkt 14: zakaz dotyczy darowizn, z wyjatkiem wplat na rzecz Polskiej Organizacji Turystycznej; wyjatek w tym samym zdaniu.' + WYJ),
    ('cit-16-1p19a', 'cit-16-1p19a~2'): (POZORNA, "Pkt 19a: 'z tym ze kosztem jest poniesiona oplata produktowa z art. 12 ust. 2'; wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p19b', 'cit-16-1p19b~2'): (POZORNA, "Pkt 19b: 'z tym ze kosztem sa oplaty z art. 14 ust. 1 i art. 28a ust. 1'; wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p19c', 'cit-16-1p19c~2'): (POZORNA, "Pkt 19c: 'z tym ze kosztem jest oplata z art. 72 ust. 1'; wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p19d', 'cit-16-1p19d~2'): (POZORNA, "Pkt 19d: 'z tym ze kosztem sa wydatki z art. 37 ust. 1'; wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p19e', 'cit-16-1p19e~2'): (POZORNA, "Pkt 19e: 'z tym ze kosztem jest oplata produktowa z wskazanego przepisu'; wyjatek od zakazu w tym samym punkcie." + WYJ),
    ('cit-16-1p25', 'cit-16-1p25la'): (POZORNA, "Pkt 25 'z wyjatkiem' wierzytelnosci wymienionych w lit. a (uprzednio zarachowane do przychodow naleznych i niezaplacone itd.); lit. a to wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p26a', 'cit-16-1p26a~2'): (POZORNA, "Pkt 26a: odpisy aktualizujace nie sa kosztem, 'z tym ze' kosztem sa odpisy na wartosc naleznosci okreslone w ustawie; wyjatek w tym samym punkcie." + WYJ),
    ('cit-16-1p37', 'cit-16-1p37la'): (POZORNA, "Pkt 37 'z wyjatkiem' skladek wymienionych w lit. a-c; lit. a (skladki organizacji spoldzielczych) to wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p37', 'cit-16-1p37lc'): (POZORNA, "Pkt 37 'z wyjatkiem' skladek wymienionych w lit. a-c; lit. c (organizacje zrzeszajace przedsiebiorcow i pracodawcow) to wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p38a', 'cit-16-1p38a~2'): (POZORNA, 'Pkt 38a: zakaz dotyczy wydatkow na rzecz czlonkow rad nadzorczych, z wyjatkiem wynagrodzen za pelnione funkcje; wyjatek w tym samym punkcie.' + WYJ),
    ('cit-16-1p39', 'cit-16-1p39~2'): (POZORNA, 'Pkt 39: strata ze zbycia wierzytelnosci nie jest kosztem, z wyjatkiem czesci do wysokosci uprzednio zarachowanej jako przychod nalezny; wyjatek zapisany w tekscie.' + WYJ),
    ('cit-16-1p44', 'cit-16-1p44~2'): (POZORNA, 'Pkt 44: zakaz dotyczy umorzonych wierzytelnosci, z wyjatkiem uprzednio zarachowanych jako przychod nalezny; wyjatek w tym samym punkcie.' + WYJ),
    ('cit-16-1p45', 'cit-16-1p45~2'): (POZORNA, "Pkt 45: wydatki na dzialalnosc socjalna nie sa kosztem, 'jednak' kosztem sa swiadczenia urlopowe; wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p46', 'cit-16-1p46la'): (POZORNA, "Pkt 46: podatek VAT nie jest kosztem, 'z tym ze' jest nim podatek naliczony (lit. a) w opisanych przypadkach; wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p46', 'cit-16-1p46lb'): (POZORNA, "Pkt 46: podatek VAT nie jest kosztem, 'z tym ze' jest nim podatek nalezny (lit. b) w opisanych przypadkach; wyjatek zapisany w tekscie." + WYJ),
    ('cit-16-1p49a', 'cit-16-1p49a~2'): (POZORNA, 'Pkt 49a: zakaz dotyczy oplat z umowy leasingu samochodu osobowego, z wyjatkiem skladek na ubezpieczenie samochodu; wyjatek w tym samym punkcie.' + WYJ),
    ('kpc-731-0', 'kpc-731-0~2'): (POZORNA, "Art. 731: zabezpieczenie nie moze zmierzac do zaspokojenia roszczenia, 'chyba ze ustawa stanowi inaczej'; wyjatek w tym samym zdaniu." + WYJ),
    ('kpc-733-1~2', 'kpc-733-2'): (POZORNA, 'Art. 733 § 2 wyznacza dla zabezpieczenia przed wszczeciem postepowania termin szesciu miesiecy, ktory przesuwa ogolna granice dwoch tygodni z § 1; szczegolna regula terminu, nie sprzecznosc.' + WYJ),
    ('kpc-739-1', 'kpc-739-2'): (POZORNA, 'Art. 739 § 2 wylacza uprawnienie sadu do uzaleznienia wykonania od kaucji, gdy uprawnionym jest Skarb Panstwa; wyjatek zapisany w tekscie.' + WYJ),
    ('kpc-739-1', 'kpc-739-2~2'): (POZORNA, 'Art. 739 § 2 wylacza uprawnienie sadu do uzaleznienia wykonania od kaucji przy zabezpieczeniu roszczen alimentacyjnych i rent; wyjatek zapisany w tekscie.' + WYJ),
    ('kpc-739-1', 'kpc-739-2~3'): (POZORNA, 'Art. 739 § 2 wylacza uprawnienie sadu do uzaleznienia wykonania od kaucji przy naleznosciach pracownika w czesci do pelnego wynagrodzenia; wyjatek zapisany w tekscie.' + WYJ),
    ('kpc-741-1~2', 'kpc-741-1~3'): (POZORNA, 'Art. 741 § 1: zazalenie na postanowienie sadu drugiej instancji o zabezpieczeniu przysluguje, z wyjatkiem postanowienia wydanego po rozpoznaniu zazalenia na postanowienie sadu pierwszej instancji; wyjatek w tym samym zdaniu.' + WYJ),
}


def main() -> None:
    wynik, brak = [], []
    for k in normy_kodeksy.KODEKSY:
        plik = normy_kodeksy.modul(k["modul"]).PLIK
        with open(os.path.join(KORZEN, "results", "z3", plik), encoding="utf-8") as f:
            kand = json.load(f)
        for i, c in enumerate(kand, 1):
            w = WERDYKTY.get((c["a"], c["b"]))
            if w is None:
                brak.append((plik, c["a"], c["b"]))
                continue
            wynik.append({"plik": plik, "numer": i, "a": c["a"], "b": c["b"], "klasa_z3": c["klasa"], "czynnosc": c["czynnosc"],
                          "przepisy": c["przepisy"], "werdykt": w[0], "uzasadnienie": w[1], "zrodlo": "odczyt"})
    if brak:
        raise SystemExit(f"kandydaci bez werdyktu: {brak}")
    with open(os.path.join(KORZEN, "results", "werdykty_z3.json"), "w", encoding="utf-8") as f:
        json.dump(wynik, f, ensure_ascii=False, indent=1)
        f.write("\n")
    print(f"werdykty: {len(wynik)}, prawdziwe sprzecznosci: {sum(1 for w in wynik if w['werdykt'] == PRAWDZIWA)}")


if __name__ == "__main__":
    main()
