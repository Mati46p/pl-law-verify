# Tasks 001

## Phase 1: Usunięcie Z3 i odchudzenie Lean

- [x] T001 Kandydaci na konflikt w czystym Pythonie (zastępuje `tools/z3_check.py`), test równości wyniku na `results/z3/lacznie.json`
- [x] T002 Usunąć `requirements-z3.txt`, importy z3, zaktualizować testy `tools/tests/test_z3_katalog.py`
- [x] T003 Generator `Norms*.lean` bez twierdzeń per przypadek; `zrodlo` w eksporcie `/prawo` na `mechaniczne`
- [x] T004 Pomiar czasu `lake build` przed/po, README sekcja Ograniczenia

## Phase 2: Benchmark sprzeczności

- [x] T010 Generator ≥ 50 wstrzykniętych sprzeczności (KC, KP) z kluczem odpowiedzi
- [x] T011 Raport recall silnika `results/benchmark_sprzecznosci.json`

- [x] T012 Parowanie kandydatów przez embeddingi czynności i podmiotu (decyzja właściciela 2026-12-12: recall 39%, synonimy 0/30); recall ponownie na benchmarku

## Phase 3: Odczyt

- [x] T020 Bramka Roundtrip dla wszystkich norm → `results/roundtrip.json`
- [ ] T021 Schemat JSON normy i ekstrakcja z wymuszonym formatem (≥ 100 przepisów, 0 błędów składni) (schemat gotowy: schema/norma.schema.json, 1432 norm przechodzi; brak ekstrakcji modelem z wymuszonym formatem, wymaga GPU)
- [ ] T022 Bielik 11B v3 jako drugi czytelnik, zgodność → `pewnosc: sporna`

## Phase 4: OCR

- [ ] T030 olmOCR 2 i PaddleOCR-VL na 4 skanach z `ocr_uklad`, porównanie z HF, wybór
