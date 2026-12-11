"""Werdykty po odczycie kandydatow Z3 dla pilotow KP, KPA, KK, ORD, PRD -> results/werdykty_z3.json (Refs #41).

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
