# Weryfikacja 13 usterek prawa (#10)

Punkt wyjścia: 13 usterek kategorii „prawo” po #9 (`results/faults.json`). Każda: odesłanie „art. X ust. N”, gdzie parser nie widział ustępu.

## Przyczyna: wszystkie 13 = werdykt (a)

W HTML z ELI ustęp artykułu bywa zapisany jako `unit_pass` z nagłówkiem „1.”, „2.” (id `arti_5-pass_1`), a nie jako `unit_para`. `RODZAJE` mapował `pass` na „fragment” (rodzaj dla obwieszczenia KC), więc `check_refs.adres` nie widział ustępu i odesłanie „art. 5 ust. 1” nie miało celu. Tekst HTML jest wierny źródłu: ustępy istnieją, błąd siedział w parserze. Poprzednia diagnoza z #9 („źródłowy HTML nie ma ustępów jako jednostek”) była błędna.

Poprawka (`tools/parse_act.py`): `unit_pass` pod `arti_X` (też zagnieżdżone `pint`, `lett`) dostaje id `arti_X-para_N` i rodzaj `ust`. `pass_` poza artykułem (obwieszczenie KC) zostaje fragmentem. Test: `TestUstepPass`. Do kategorii „zrodlo” (`ustep_bez_jednostki`) nic nie trafia, bo żaden przypadek nie jest typu (b) ani (c).

Dowód: tekst PDF (`https://api.sejm.gov.pl/eli/acts/DU/RRRR/POZ/text.pdf`, warstwa OCR, bez polskich ogonków; „str.” = numer strony pliku PDF).

| # | Akt | Przepis | Cel odesłania | Werdykt | Dowód (PDF) |
|---|---|---|---|---|---|
| 1 | 1990/191 | art. 10 | art. 5 ust. 1 i 2 | a | str. 1 „Art. 5. 1. Jeżeli dalsze przepisy nie stanowią inaczej, mienie ogólnonarodowe (państwowe) należące do:”; str. 2 „2. Jeżeli dalsze przepisy nie stanowią inaczej, mienie ogólnonarodowe (państwowe) służące użyteczności publicznej, należące do:” |
| 2 | 1990/191 | art. 15 | art. 17 ust. 1, 2, 4, 6 i 7 | a | str. 3 „Art. 17. 1. Gminy sporządzają spisy inwentaryzacyjne mienia…”, „2. Spisy, o których mowa w ust. 1…”, „4. Spisy inwentaryzacyjne mienia oraz odpisy protokołów wykłada się…”, „6. Komisja inwentaryzacyjna rozpatruje niezwłocznie…”, „7. Rada Ministrów określi sposób dokonywania inwen[taryzacji]” |
| 3 | 1990/191 | art. 29 | art. 28 ust. 2 | a | str. 4 „Art. 28. 1. Utrzymuje się dotychczasową organizację samorządu mieszkańców wsi…”, „2. W okresie, o którym mowa w ust. 1, do zakresu działania samorządu mieszkańców wsi należy zarząd mieniem…” |
| 4 | 1990/191 | art. 40 | art. 11 ust. 2 | a | str. 2 „Art. 11. 1. Składniki mienia…”, „2. Rada Ministrów, w drodze rozporządzenia, określi wykaz przedsiębiorstw i jednostek, o których mowa w ust. 1 pkt 2.” |
| 5 | 1990/191 | art. 40 | art. 17 ust. 7 | a | str. 3 „7. Rada Ministrów określi sposób dokonywania inwen[taryzacji]” (art. 17); str. 5 „Art. 40. … z wyjątkiem art. 11 ust. 2, art. 17 ust. 7 i art. 18 ust. 3” |
| 6 | 1990/191 | art. 40 | art. 18 ust. 3 | a | str. 3 „Art. 18. 1. Wojewoda wydaje decyzje…”, „2. Tworzy się Krajową Komisję Uwłaszczeniową…”, „3. Prezes Rady Ministrów powołuje przewodniczącego i członków Krajowej Komisji Uwłaszczeniowej…” |
| 7 | 1990/540 | art. 4 pkt 2 | art. 3 ust. 2 | a | str. 2 (Dz. U. Nr 92, s. 1318) „Art. 3. 1. Emerytura wynosi: … 2) po 1,5% podstawy jej wymiaru za każdy pełny rok okresów, o których mowa w ust. 2.”, „2. Do obliczenia wysokości świadczenia przyjmuje się okresy zatrudnienia (ubezpieczenia, wysługi emerytalnej) oraz okresy równorzędne i zaliczalne…” (OCR czyta numer artykułu jako „Art . l .”, treść i układ ustępów zgodne z HTML) |
| 8 | 1990/540 | art. 4 pkt 3 | art. 3 ust. 2 | a | jw.; str. 2 „3) po 0,9% podstawy jej wymiaru za każdy rozpoczęty rok okresu brakującego do pełnych 25 lat okresów, o których mowa w art. 3 ust. 2” |
| 9 | 1997/163 | art. 11 | art. 4 ust. 2 | a | str. 1 „Art. 4. 1. Celem CBOS jest prowadzenie badań opinii społecznej…”, „2. Zadaniami CBOS w szczególności są:” |
| 10 | 1997/163 | art. 11 | art. 12 ust. 1 | a | str. 2 „Art. 12. 1. Szczegółowy zakres działania i kompetencje organów CBOS określa statut…”, „2. Statut CBOS nadaje Prezes Rady Ministrów.” |
| 11 | 1997/163 | art. 7 pkt 1 | art. 10 ust. 1 | a | str. 2 „Art. 10. 1. CBOS otrzymuje z budżetu państwa dotacje na utrzymanie oraz realizację zadań w zakresie określonym w art. 4 ust. 2 pkt 1-4…”, „2. Źródłami finansowania CBOS są także:” |
| 12 | 1997/163 | art. 7 pkt 2 | art. 4 ust. 2 | a | jw. (poz. 9) |
| 13 | 1997/163 | art. 7 pkt 4 | art. 15 ust. 2 | a | str. 2 „Art. 15. 1. Jeżeli działanie Dyrektora w istotny sposób narusza przepisy prawa…”, „2. Po bezskutecznym upływie terminu, o którym mowa w ust. 1, Prezes Rady Ministrów może zawiesić Dyrektora…” |

Wynik: (a) 13, (b) 0, (c) 0.

## Skutki poprawki

- Usterki prawa: 13 → 0 (`results/faults.json`: zostaje 1 usterka źródła, `brak_tekstu` dla 1956/57).
- Dodatkowo ustępy w `unit_pass` odnaleziono w aktach 1957/173, 1990/256, 1996/409, 2004/632, 2005/1315 (w KC zmieniły się tylko 3 odesłania opisane niżej); żadne nowe odesłanie nie wskazuje nieistniejącej jednostki.
- Zerowa liczba usterek prawa to wynik na 30 aktach, nie dowód, że takich błędów w prawie polskim nie ma: próba (30 aktów) jest mała i ogranicza się do odesłań wewnątrz aktu.

## KC (obwieszczenie): 102 → 99 odesłań wewnętrznych

Trzy odesłania w jednostkach `pass_2-pint_1..3` („art. 16 i art. 26 ustawy z dnia 13 lipca 2023 r.…”, „art. 10 i art. 15 ustawy z dnia 13 lipca 2023 r.…”, „art. 11 i art. 14 ustawy z dnia 28 lipca 2023 r.…”) dotyczą obcych ustaw zmieniających, nie KC, więc trafiają do `odeslania_obce`. Wyjątek dla `pass_` zostaje ograniczony do jednego sprawdzenia: wskazanie aktu po odesłaniu (`OGON_AKTU_RE`). Pozostałe kryteria „obcości” (np. „Dz. U.” przed odesłaniem) w obwieszczeniu nie działają, bo „Dz. U.” stoi tam w każdym wierszu wykazu.

## Czego nie odtworzono

`results/graph.json` i `PlLaw/Cycles.lean` nie zostały przebudowane: wersja w repo pochodzi z innego zestawu danych (14379 węzłów) niż ten, który da się odtworzyć lokalnie (10514 węzłów przy tym samym kodzie sprzed zmiany), więc przebudowa dałaby ogromny szum niezwiązany ze zmianą. Zmiana parsera dodaje do grafu wyłącznie krawędzie wewnątrzaktowe (np. `DU/1990/191#art_11 → #art_5`); liczba cykli przy tym samym zestawie danych jest ta sama przed i po (1). `PlLaw/ExtActs` po `gen_ext_lean.py` bez różnic.
