# Metodologia

Źródło prawdy dla strony `/prawo/metodologia` w z-dykty (Refs #124). Zmieniasz metodę albo wydajesz dane → najpierw ten plik,
potem strona. Liczby: przeliczenie 2026-12-29, stan prawny 2026-12-19, wydanie `prawo-2026-12-29b`.
Przebieg projektu i problemy: [raporty/przebieg-projektu.html](raporty/przebieg-projektu.html).

## 1. Zakres

- 6142 ustawy: wszystkie z ELI z flagą `inForce=1`, ogłoszone do 2026-12-19 (`results/eli_w_mocy.json`).
- 3703 z nich to ustawy samodzielne (obowiązujące albo z tekstem jednolitym); reszta to akty zmieniające i jednorazowe,
  dla których wystarcza sparsowany tekst ogłoszony.
- Rozporządzenia (21 331) mają teksty i zieloną bramkę danych, ale nie przeszły jeszcze pełnego przeliczenia (#107). Wydanie
  zawiera 7 znalezisk w 7 aktach spoza zakresu ustaw.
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

Ocenę pojedynczą (sekcja 7) ma 521 miejsc wskazanych przez program, także tych zdjętych regułami. Wydanie pokazuje tylko trafne:
134 w 90 aktach. Bez oceny zostają 103 wskazania zdjęte regułą, prawie wszystkie z przepisów końcowych (wejście w życie, utrata mocy);
na liście ich nie ma. Przepisy, których termin minął, nie są wadami i mają osobną listę (sekcja 6).

| Rodzaj | Trafne | Pozorne | Fałszywe | Czym sprawdzone |
|---|---:|---:|---:|---|
| odesłanie do przepisu uchylonego | 49 | 145 | 6 | twierdzenie Lean; po zdjęciu reguły skrypt |
| przepis niezgodny w zakresie (wyrok TK) | 48 | 37 | 97 | skrypt |
| odesłanie do nieistniejącej jednostki | 33 | 36 | 15 | twierdzenie Lean |
| przepis uznany za niezgodny (wyrok TK) | 4 | 16 | 25 | skrypt |
| odesłanie do przepisu niezgodnego | 0 | 1 | 9 | skrypt |

Pętle odesłań (1192) i zmian (3) są dowiedzione w Lean, ale nie są znaleziskami: dwa artykuły odsyłające do siebie nawzajem to
zwykły zapis. 678 z 1195 pętli ma dwa elementy.

Luka w numeracji artykułów nie jest już znaleziskiem o prawie, tylko usterką odczytu (`zrodlo`): w pierwszej kontroli 0 z 16
okazało się wadą.

## 6. Kategorie i reguły odrzucania

- `kategoria` opisuje **źródło tekstu**, nie trafność: `prawo` (tekst urzędowy albo ujednolicony), `niepewne` (słabsze źródło),
  `zrodlo` (usterka odczytu, 2778, liczona osobno i niewidoczna jako znalezisko).
- Twierdzenie Lean przy odesłaniu mówi: „w danych nie ma takiej jednostki”. Jeśli parser przypisał odesłanie do złego aktu albo
  zgubił jednostkę, twierdzenie jest prawdziwe, a znalezisko fałszywe.

Reguły oznaczają wskazanie (`kategoria: regula` z powodem) zamiast je kasować (#126). Na listę wraca tylko takie, które ma ocenę
„trafne”; pozostałe liczy pole `ukryteBezOceny`. Reguły dotyczą:

- odesłania do innej ustawy, rozporządzenia albo aktu UE (wcześniej czytanego jako wewnętrzne), także przez „tej ustawy” po nazwie aktu,
- wyroku TK, gdy przepis po wyroku zmieniono, uchylono albo wyrok dotyczył aktu jednorazowego lub nowelizacji już wchłoniętej,
- odesłania do przepisu **uchylonego** z rozdziału przejściowego, epizodycznego albo końcowego; odesłania do nieistniejących zostają,
- terminu, który dotyczy cudzego przepisu, budżetu, umowy albo zdarzenia.

Koszt tych reguł zmierzony w #126: wśród 467 ocenionych ukrytych wskazań było 11 prawdziwych wad spoza listy i wróciły one na listę.
Dziewięć kolejnych powtarzało wadę już pokazaną (ten sam wyrok, sąsiedni adres). Wcześniejsza informacja o jednej zgubionej wadzie była błędna.

**Przepisy wygasłe to osobna lista, nie wady** (decyzja właściciela, #127). Przepis trafia na nią, gdy jego własny okres stosowania
minął, a on nadal stoi w tekście ustawy (np. „w 2017 r. rezydentura jest finansowana z…”).

1. `tools/wygasle.py` szuka w obowiązujących ustawach dat, lat i okresów, które minęły: 6508 kandydatów w 777 ustawach. Pomija ustawy
   zmieniające i budżetowe, bo wygasają z natury.
2. Model czyta każdego kandydata i ocenia: tak albo nie; wątpliwość to „nie” (`results/wygasle_oceny.json`).
3. `tools/wygasle_lista.py` łączy punkty jednego ustępu i dokłada przepisy ocenione wcześniej z innych aktów: 2988 wpisów w 611 aktach.

Druga, niezależna ocena 240 kandydatów zgodziła się z pierwszą w 225 (94%); ze 127 ocenionych „tak” potwierdziła 119. Na liście może więc
być kilka procent wpisów wątpliwych. Ustawy zmieniające są pokryte wyrywkowo.

## 7. Trafność

**Ocena pojedyncza (od 2026-12-29).** Każde znalezisko, które ma wejść na listę, ocenia model na tekście ustawy, tekście ujednoliconym Sejmu,
aktach zmieniających i wyrokach. Prawnik ocen nie sprawdzał.

| Ocena | Znaczenie | Liczba |
|---|---|---:|
| trafne | wada jest w prawie, przepis nadal działa w tym brzmieniu | 134 |
| pozorne | fakt się zgadza, ale to nie wada (przepis przejściowy, wyczerpany, wyrok wykonany) | 235 |
| fałszywe | ustawa mówi co innego niż znalezisko | 152 |

- Rejestr: `results/oceny_znalezisk.json`, składany przez `tools/oceny.py` z plików `results/kontrola_*.json`. Ocena trzyma się
  wyłącznie `id` znaleziska (akt, przepis, rodzaj, cytat); zmiana cytatu wymaga nowej oceny. Nowsza kontrola wygrywa.
- Eksport: trafne na liście z `werdykt` i `uwaga` (powód), pozorne i fałszywe w `odrzucone[]`.
- Na liście zostaje tylko wada potwierdzona przez **dwie niezależne oceny**; sporne są pozorne. W drugiej ocenie całej listy (125 wpisów,
  które miały jedną) potwierdziło się 105, a 18 z 18 pozornych dorzuconych dla kontroli znów wyszło jako pozorne. Dwadzieścia odrzuconych
  to nie pomyłki odczytu, tylko przepisy wyczerpane, martwe albo po wykonanym wyroku.
- Jeden wyrok i jeden przepis to jeden wpis, także gdy program wskazał go pod dwoma adresami. Dwa różne wyroki o jednym przepisie to dwa
  wpisy (do 2026-12-29 program gubił drugi; naprawione, wróciły dwa: DU/1964/296 art. 1 i art. 49 § 1).
- Wcześniejsza próba powtarzalności: 30 losowych znalezisk ocenionych drugi raz bez wglądu w pierwszą ocenę, zgodnych 29. Osobno 16 najstarszych ocen
  „trafne” zapisanych bez cytatu: zgodnych 12, cztery zmienione na pozorne. To miara spójności, nie poprawności. Każda trafna ma dziś cytat.

**Kontrole losowe programu**, po 100 znalezisk, przed oceną pojedynczą:

| Kontrola | Z ilu | Trafne | Pozorne | Fałszywe |
|---|---:|---:|---:|---:|
| wydanie `prawo-2026-12-28b` ([raport](raporty/kontrola-100-znalezisk.html)) | 1368 | 25 (95%: 18–34) | 27 | 48 |
| po pierwszej turze poprawek | 406 | 51 | 29 | 20 |
| po drugiej turze poprawek | 306 | 42 (95%: 33–52) | 28 | 30 |

Różnica między drugą a trzecią mieści się w błędzie próby: reguły usuwały już tylko pojedyncze przypadki. Stąd ocena każdego
znaleziska zamiast kolejnych poprawek.

- **Lean działa poprawnie** (próbka z 2026-12-28): 84 moduły skompilowane od nowa, 65 z 65 znalezisk z dowodem jest na liście objętej
  twierdzeniem, tylko standardowe aksjomaty, 9 z 9 celowo zepsutych modułów odrzuconych. 32 z tych 65 były mimo to fałszywe.
- Bramka danych pomyłek odczytu nie wykrywa: kryterium „odesłania” pomija znaleziska z kategorii `prawo`.

**Ile wad program przeoczył (#126).** Dwa osobne pomiary:

- *Wskazane, ale ukryte przez reguły.* Z 1368 dawnych wskazań reguły ukryły 1085, w tym 920 bez oceny. Oceniliśmy 467: próbę warstwową 149
  i wszystkie z grup, w których trafiały się wady (przepis uchylony, wyrok TK, termin). W pozostałych dwóch grupach próba nie znalazła
  ani jednej wady (0 z 45 odesłań do nieistniejącej jednostki, 0 z 14 luk w numeracji).
- *Niewskazane wcale.* Model przeczytał 120 losowych fragmentów po 8000 znaków z 1263 ustaw. Znalazł 2 błędne odesłania spoza listy
  (DU/2010/857 art. 45a ust. 6, DU/2000/948 art. 81 ust. 6), co daje szacunek ok. 210 w całym zbiorze, z przedziałem 95% od 0 do 520.
  Lista wad **nie jest więc kompletna** i może obejmować mniejszość urwanych odesłań. Tych dwóch jeszcze na niej nie ma.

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

- Bramka danych (`tools/bramka_danych.py`): 9 kryteriów, zielona dla 6142 z 6142 ustaw. Bez niej nie budujemy Lean. Tekst ze źródłem „brak”
  nie zalicza kryterium (wcześniej zaliczał i bramka przepuściła przeliczenie na pustych danych).
- Testy Pythona w CI, zdjęcie liczby usterek (`tests/test_niezmiennik_usterek.py`), dwa przebiegi generatorów dają identyczny wynik.
- Każda poprawka silnika: pomiar przed i po na tych samych parach; par, które spadły ze 100%, ma być zero.
- Odtworzenie: [REPRODUCE.md](../REPRODUCE.md).

## 11. Czego metoda nie obejmuje

- Zgodności odczytu z oryginałem: Lean ufa danym z parsera i OCR.
- Oceny prawnika: znaleziska ocenia model. Liczba wad przeoczonych jest tylko oszacowana z małej próby (sekcja 7).
- Przepisów, które wejdą w życie później, i 217 nowel bez tekstu HTML: odesłanie do nich może wyglądać na urwane.
- Sprzeczności poza opisanymi fragmentami.
- Orzecznictwa poza wyrokami TK, prawa UE, historii prawa (dat uchylenia w źródłach praktycznie nie ma, #65).
