# Metodologia

Źródło prawdy dla strony `/prawo/metodologia` w z-dykty (Refs #124). Zmieniasz metodę albo wydajesz dane → najpierw ten plik,
potem strona. Liczby: przeliczenie 2026-12-25, stan prawny 2026-12-19, wydanie `prawo-2026-12-28b` (commit 179090ad).
Przebieg projektu i problemy: [raporty/przebieg-projektu.html](raporty/przebieg-projektu.html).

## 1. Zakres

- 6142 ustawy: wszystkie z ELI z flagą `inForce=1`, ogłoszone do 2026-12-19 (`results/eli_w_mocy.json`).
- 3703 z nich to ustawy samodzielne (obowiązujące albo z tekstem jednolitym); reszta to akty zmieniające i jednorazowe,
  dla których wystarcza sparsowany tekst ogłoszony.
- Rozporządzenia (21 331) mają teksty i zieloną bramkę danych, ale nie przeszły jeszcze pełnego przeliczenia (#107). Wydanie
  zawiera 244 znaleziska w 89 aktach spoza zakresu ustaw.
- Orzecznictwo: tylko wyroki TK o niezgodności przepisu. Prawo UE i Monitor Polski nie są sprawdzane.

## 2. Tekst

Kolejność źródeł dla ustaw samodzielnych (`tools/tekst_aktualny.py`, `results/tekst_aktualny.json`):

| Źródło | Ustaw |
|---|---:|
| HTML z API Sejmu | 1999 |
| tekst ujednolicony Kancelarii Sejmu (PDF) | 1317 |
| LawCodex | 305 |
| OCR układu ze skanu | 67 |
| HTML tekstu jednolitego | 16 |

Suma to 3704: plik obejmuje o jedną ustawę więcej niż dowód aktualności z sekcji 3.

## 3. Dowód aktualności

Reguła (`tools/dowod_aktualnosci.py`): każda nowela, która weszła w życie do dnia stanu prawnego i jest ogłoszona po bazie
tekstu, musi mieć dowód. Nowela bez dowodu kieruje ustawę do nałożenia zmian; ustawa nigdy nie jest „aktualna na słowo”.

| Dowód | Ustaw |
|---|---:|
| brak nowel po tekście bazowym | 2144 |
| nowela wymieniona w nagłówku tekstu ujednoliconego Sejmu | 1251 |
| powiązanie w ELI nie zmienia treści tej ustawy | 174 |
| zmiany nałożone ręcznie, po dwóch niezależnych odczytach | 102 |
| zmiany nałożone silnikiem | 32 |
| **razem** | **3703** |

Pułapki, których pilnuje kod: ELI podaje jedną datę wejścia w życie na nowelę, choć przepisy wchodzą częściami; tekst jednolity
zostawia uchylenia i nowe brzmienia z późniejszą datą w przypisie (#120); zbiór źródłowy bywa podpisany cudzą ustawą.

## 4. Od tekstu do Lean

1. Parser dzieli tekst na jednostki (art., ust., §, pkt, lit., tiret) i wyciąga odesłania wewnętrzne oraz do innych aktów.
2. Generator zapisuje każdy akt jako moduł Lean 4.
3. Jądro Lean sprawdza twierdzenia. Poprawność sprawdzarek jest dowiedziona raz, ogólnie (`PlLaw/Basic.lean`, `Graph.lean`,
   `Ext.lean`), a moduł aktu tylko je stosuje.
4. `EtapA` importuje wyłącznie ustawy z zakresu bramki: 24 516 zadań, bez błędów. Audyt 24 190 plików: bez `sorry` i bez
   niedozwolonych aksjomatów.

## 5. Rodzaje znalezisk

Wydanie ma 1368 znalezisk w 539 aktach.

| Rodzaj | Liczba | Czym sprawdzone |
|---|---:|---|
| odesłanie do nieistniejącej jednostki | 469 | twierdzenie Lean |
| odesłanie do przepisu uchylonego | 216 | twierdzenie Lean |
| luka w numeracji artykułów | 203 | twierdzenie Lean |
| przepis niezgodny w zakresie (wyrok TK) | 195 | skrypt |
| przepis z terminem, który minął | 174 | skrypt |
| przepis uznany za niezgodny (wyrok TK) | 93 | skrypt |
| odesłanie do przepisu niezgodnego | 18 | skrypt |

Pętle odesłań (1192) i zmian (3) są dowiedzione w Lean, ale nie są znaleziskami: dwa artykuły odsyłające do siebie nawzajem to
zwykły zapis. 678 z 1195 pętli ma dwa elementy.

## 6. Co znaczy „pewne”

- `kategoria: prawo` (na stronie „pewne”, 1128) opisuje **źródło tekstu**: akt nie pochodzi z drzewa HF ani z samego OCR i nie
  jest przestarzałym tekstem pierwotnym (`kategoria_prawa` w `tools/build_all.py`). Nie znaczy, że człowiek sprawdził znalezisko.
- `niepewne` („do sprawdzenia”, 240): słabsze źródło, brak jednostki bywa brakiem w zbiorze.
- `zrodlo`: usterka zapisu (np. zdublowany numer w pliku), liczona osobno.
- Twierdzenie Lean przy odesłaniu mówi: „w danych nie ma takiej jednostki”. Jeśli parser przypisał odesłanie do złego aktu albo
  zgubił jednostkę, twierdzenie jest prawdziwe, a znalezisko fałszywe.

## 7. Trafność

- **Pomiar wydania `prawo-2026-12-28b`:** losowe 100 z 1368 znalezisk, 84 akty, porównane z tekstem źródłowym (2026-12-28,
  `results/kontrola_100_2026-12-28.json`, [raport](raporty/kontrola-100-znalezisk.html)). Jeden odczyt modelu, bez drugiego czytającego.

| Ocena | Znaczenie | Wszystkie (100) | „Pewne” (82) |
|---|---|---:|---:|
| trafne | wada jest w prawie | 25 (95%: 18–34) | 24 |
| pozorne | fakt się zgadza, ale to nie wada (rozdział uchylony, przepis przejściowy, „utracił moc”) | 27 | 27 |
| fałszywe | ustawa mówi co innego | 48 (95%: 38–58) | 31 |

- Najgorsze rodzaje: odesłanie do nieistniejącej jednostki (5 trafnych z 32), niezgodny w zakresie (3 z 14: narzędzie nie sprawdza,
  czy przepis zmieniono po wyroku), luka w numeracji (0 z 16). Najlepszy: termin, który minął (8 z 9).
- **Lean w tej próbce działa poprawnie:** 84 moduły skompilowane od nowa, 65 z 65 znalezisk z dowodem jest na liście objętej
  twierdzeniem, tylko standardowe aksjomaty, 9 z 9 celowo zepsutych modułów odrzuconych. 32 z tych 65 znalezisk są mimo to fałszywe.
- Wcześniej: 2026-12-11, na starych tekstach, trafność ścisła 40% i 33% (po 30 przypadków). Werdykt z tamtych przeglądów ma 75
  znalezisk; to nie próbka losowa, a co najmniej jeden werdykt „usterka” jest błędny (DU/2005/1539 art. 96c ust. 1).
- Główne źródło fałszywych alarmów: odesłanie do innej ustawy albo aktu UE odczytane jako wewnętrzne (#123).
- Bramka danych tego nie wykrywa: kryterium „odesłania” pomija znaleziska z kategorii `prawo`.

## 8. Sprzeczności

- Opisane są 1432 normy z fragmentów dziewięciu aktów (KC: umowy; KP, KPA, KPC, KK, Ordynacja podatkowa, PIT, CIT, Prawo o ruchu
  drogowym: wycinki, lista w `data/norms/README.md`). Reszta prawa nie jest objęta.
- Opisuje model, 40 przepisów z każdego wycinka poza KC czyta drugi raz od zera. Zgodność dwóch odczytów: od 51,5% (PIT) do 95,2%
  (PRD). Normy niezgodne są oznaczane jako sporne i wypadają z porównania.
- Kontrola powrotna (norma → zdanie → porównanie z cytatem): 331 z 1432 norm się rozjeżdża (23%).
- Kandydatów wyznacza deterministyczny silnik w Pythonie. Na 39 wstrzykniętych sprzecznościach (zbiór odłożony) wykrył 35 (90%),
  a z 49 zgłoszeń trafnych było 35 (71%).
- Wynik na prawdziwym prawie: 0 sprzeczności, 65 par pozornych (wyjątek albo przepis szczególny). Brak wyniku dotyczy tylko
  opisanych fragmentów.
- Lean konfliktów nie dowodzi.

## 9. Silnik nakładania nowel

Mierzony na historii: nakłada nowele na starszy tekst jednolity i porównuje wynik z następnym urzędowym (740 ustaw, 3761 par,
2,88 mln jednostek). Zgodnych jednostek 97,3%, par zgodnych w całości 994. Nie jest warunkiem bramki (decyzja z 2026-12-22): aktualność
wynika z dowodu z sekcji 3, a silnik dostarczył tekst 32 ustaw, także objętych tą regułą.

## 10. Kontrola i powtarzalność

- Bramka danych (`tools/bramka_danych.py`): 9 kryteriów, zielona dla 6142 z 6142 ustaw. Bez niej nie budujemy Lean.
- Testy Pythona w CI, zdjęcie liczby usterek (`tests/test_niezmiennik_usterek.py`), dwa przebiegi generatorów dają identyczny wynik.
- Każda poprawka silnika: pomiar przed i po na tych samych parach; par, które spadły ze 100%, ma być zero.
- Odtworzenie: [REPRODUCE.md](../REPRODUCE.md).

## 11. Czego metoda nie obejmuje

- Zgodności odczytu z oryginałem: Lean ufa danym z parsera i OCR.
- Trafności pojedynczego znaleziska bez werdyktu człowieka.
- Sprzeczności poza opisanymi fragmentami.
- Orzecznictwa poza wyrokami TK, prawa UE, historii prawa (dat uchylenia w źródłach praktycznie nie ma, #65).
