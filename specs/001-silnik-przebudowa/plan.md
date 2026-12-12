# Plan 001

## Kolejność

1. W2 + W1 (usunięcie Z3, odchudzenie Lean) – fundament, mierzy oszczędność budowy.
2. W7 benchmark – przed zmianą odczytu, żeby mierzyć recall przed/po.
3. W3 Roundtrip, W4 schemat JSON, W5 Bielik – równolegle, rozłączne pliki.
4. W6 OCR – osobno, ciężkie GPU; nie w trakcie `lake build` (pamięć: jeden build naraz).

## Decyzje

- Równoważność w Roundtrip liczona w Pythonie (warunki to koniunkcje atomów), bez Z3.
- Moduły `Norms*.lean` zostają jako typy danych bez twierdzeń per przypadek; eksport `/prawo` zmienia `zrodlo` dla konfliktów z `dowod_lean` na `mechaniczne`.

## Punkty decyzyjne (STOP, wróć do właściciela)

- Roundtrip daje rozjazd > 25% na całości → decyzja: ponowne typowanie vs oznaczenie norm jako sporne.
- Bielik nie mieści się w GPU/RAM lokalnie → decyzja: model w chmurze (koszt) vs inny lokalny.
- Recall benchmarku < 50% → wróć przed dalszym skalowaniem typowania.
