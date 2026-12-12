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
  - Para jest kandydatem, gdy podobieństwo czynności >= 0,96 i podmiotu >= 0,85 (identyczne nazwy zawsze pasują). Progi wybrane na całym benchmarku (siatka 5 x 4, krzywa niżej), nie pod pojedyncze przypadki: e5 daje skompresowane podobieństwa (0,80 daje 6182 fałszywych par), plateau recall 100% kończy się między 0,96 a 0,97 dla czynności; podmiot poniżej 0,88 jest potrzebny dla synonimów podmiotu (0,85 = 15/15, 0,88 = 8/15).
  - Cache: `data/cache/emb_<hash modelu>.json` (poza gitem). Testy jednostkowe na sztucznych wektorach, bez pobierania modelu. Zależności: `requirements-emb.txt`.
  - Wynik (75 wstrzyknięć): recall 60,0% / precyzja 75,0% (identyczne nazwy) -> 100% / 58,6% (embeddingi, 0,96/0,85). Trudne: 0/30 -> 30/30. Precyzja jest dolną granicą: nowe pary z innymi, podobnymi normami pliku liczą się jako fałszywe, choć część to realne konflikty.
  - Krzywa (czynność; podmiot 0,85): 0,93 R 100% P 44,1%; 0,95 R 100% P 55,1%; 0,96 R 100% P 58,6%; 0,97 R 93,3% P 65,4%; 0,98 R 88,0% P 66,0%.
  - Błąd generatora „usunięty wyjątek” (1/20): klucz usuwał też normę należącą do samej pary (wyjątek od drugiej normy), więc para znikała, a nie stawała się sprzecznością; 19 z 20 pomiarów było fałszywych. Poprawka: usuwane są tylko wyjątki spoza pary, a norma z pary traci jedynie deklarację `wyjatki_od`; para wchodzi do klucza, gdy po zmianie silnik widzi `sprzecznosc` (5 par to lex specialis, odpadają). Po poprawce wariant: 15/15 także bez embeddingów, a baza porównawcza wzrasta z 38,8% (80 wstrzyknięć, klucz błędny) do 60,0% (75).

## Punkty decyzyjne (STOP, wróć do właściciela)

- Roundtrip daje rozjazd > 25% na całości → decyzja: ponowne typowanie vs oznaczenie norm jako sporne.
- Bielik nie mieści się w GPU/RAM lokalnie → decyzja: model w chmurze (koszt) vs inny lokalny.
- Recall benchmarku < 50% → wróć przed dalszym skalowaniem typowania.
