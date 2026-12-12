# Plan 001

## Kolejność

1. W2 + W1 (usunięcie Z3, odchudzenie Lean) – fundament, mierzy oszczędność budowy.
2. W7 benchmark – przed zmianą odczytu, żeby mierzyć recall przed/po.
3. W3 Roundtrip, W4 schemat JSON, W5 Bielik – równolegle, rozłączne pliki.
4. W6 OCR – osobno, ciężkie GPU; nie w trakcie `lake build` (pamięć: jeden build naraz).

## Decyzje

- Równoważność w Roundtrip liczona w Pythonie (warunki to koniunkcje atomów), bez Z3.
- Moduły `Norms*.lean` zostają jako typy danych bez twierdzeń per przypadek; eksport `/prawo` zmienia `zrodlo` dla konfliktów z `dowod_lean` na `mechaniczne`.
- T012 – parowanie kandydatów przez embeddingi (`tools/kandydaci.py --emb`, Refs #61):
  - Model: `intfloat/multilingual-e5-small` (118M, 384 wymiary, CPU, wielojęzyczny) zamiast `BAAI/bge-m3` (568M, 1024 wymiary): nazwy czynności i podmiotów to krótkie frazy, a pomiar nie wymaga większego modelu; mniejszy model to ułamek RAM i czasu (pułapka: jeden ciężki proces naraz). Prefiks `query: `, wektory znormalizowane, podobieństwo kosinusowe.
  - Tekst: nazwa czynności i podmiotu z podkreśleniami zamienionymi na spacje. Cytat NIE wchodzi do wektora: w benchmarku wstrzyknięta kopia ma ten sam cytat co źródło, więc cytat zawyżałby wynik (przeciek); sam benchmark nie mierzy jego wartości, więc nie dokładamy nieskalibrowanego sygnału.
  - Para jest kandydatem, gdy podobieństwo czynności >= 0,96 i podmiotu >= 0,90 (identyczne nazwy zawsze pasują). Progi wybrane wyłącznie na zbiorze treningowym benchmarku (siatka czynność {0,93; 0,95; 0,96; 0,97; 0,98} x podmiot {0,80; 0,85; 0,88; 0,90}, kryterium: maksimum F1, remis: wyższe progi), nie pod pojedyncze przypadki ani pod test. Uwaga: optimum podmiotu leży na brzegu siatki (0,90), nie sprawdzono wyższych wartości.
  - Cache: `data/cache/emb_<hash modelu>.json` (poza gitem). Testy jednostkowe na sztucznych wektorach, bez pobierania modelu. Zależności: `requirements-emb.txt`.
  - Przeciek w pierwszej wersji benchmarku (poprawione po review): progi i tabele `SYNONIMY_*` strojono na tych samych wstrzyknięciach, które raportowano (stara krzywa 100% / 58,6% była wynikiem na zbiorze strojenia, więc zawyżona i usunięta). Teraz: pary synonimów i źródła norm dzielone 50/50 stałym seedem (2026), bez wspólnych elementów; trening 38 wstrzyknięć, test 39.
  - Wynik NA ZBIORZE ODŁOŻONYM (test, 39 wstrzyknięć, progi 0,96 / 0,90): recall 89,7% / precyzja 71,4%. Łatwe: recall 100,0% / precyzja 71,9%; trudne: recall 75,0% / precyzja 70,6% (synonimy podmiotu: 4/8). Na treningu (tylko do strojenia): recall 100,0% / precyzja 62,3%. Precyzja jest dolną granicą: nowe pary z innymi, podobnymi normami pliku liczą się jako fałszywe, choć część to realne konflikty. Próba mała (39 wstrzyknięć), wynik orientacyjny.
  - Krzywa strojenia (tylko trening; czynność, podmiot 0,90): 0,93 F1 0,685; 0,95 F1 0,738; 0,96 F1 0,768; 0,97 F1 0,745; 0,98 F1 0,703. Pełna siatka w `results/benchmark_sprzecznosci.json`.
  - Reguła „nadzbiór warunków” (lex specialis bez pola `szczegolna_wobec`) działa tylko dla pary o identycznej nazwie czynności i podmiotu; w trybie `--emb` pary podobne, ale nie identyczne, jej nie dostają (pole `szczegolna_wobec` działa jak dotąd).
  - Błąd generatora „usunięty wyjątek” (1/20): klucz usuwał też normę należącą do samej pary (wyjątek od drugiej normy), więc para znikała, a nie stawała się sprzecznością; 19 z 20 pomiarów było fałszywych. Poprawka: usuwane są tylko wyjątki spoza pary, a norma z pary traci jedynie deklarację `wyjatki_od`; para wchodzi do klucza, gdy po zmianie silnik widzi `sprzecznosc` (5 par to lex specialis, odpadają). Po poprawce wariant: 15/15 także bez embeddingów, a baza porównawcza wzrasta z 38,8% (80 wstrzyknięć, klucz błędny) do 60,0% (75).

## Punkty decyzyjne (STOP, wróć do właściciela)

- Roundtrip daje rozjazd > 25% na całości → decyzja: ponowne typowanie vs oznaczenie norm jako sporne.
- Bielik nie mieści się w GPU/RAM lokalnie → decyzja: model w chmurze (koszt) vs inny lokalny.
- Recall benchmarku < 50% → wróć przed dalszym skalowaniem typowania.
