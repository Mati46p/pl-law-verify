# Spec 001 – przebudowa silnika (Refs #59)

## Dlaczego

Audyt 2026-12-12: 820 norm typowanych, 35 kandydatów Z3, 0 prawdziwych sprzeczności. Z3 rozwiązuje
problem zdaniowy wykonalny prostym kodem. Dowody Lean per przypadek (`decide`) powtarzają wynik
Pythona. Spike na 20 normach KC: typowanie gubi treść w 6/20 (30%). Wąskie gardło to odczyt,
nie dowodzenie. Wzorzec: lexifina/lean-us-law (Lean na strukturę i odesłania, treść przez odczyt).

## Co

| # | Wymaganie | Kryterium akceptacji |
|---|---|---|
| W1 | Lean dowodzi tylko struktury i odesłań; dowody ogólne z `Basic.lean` zostają | `lake build` bez modułów `Norms*` z dowodami per przypadek; czas budowy zmierzony przed/po |
| W2 | Z3 usunięty z silnika i zależności | brak `import z3` w `tools/`, brak `requirements-z3.txt`; kandydaci na konflikt liczeni czystym Pythonem z tym samym wynikiem na 820 normach |
| W3 | Bramka Roundtrip: norma JSON → zdanie PL → porównanie z cytatem | raport `results/roundtrip.json` dla wszystkich norm; odsetek rozjazdów zmierzony |
| W4 | Ekstrakcja norm z wymuszonym schematem JSON | 0 błędów składni na próbie ≥ 100 przepisów |
| W5 | Drugi niezależny czytelnik (Bielik 11B v3, lokalnie) | zgodność dwóch odczytów raportowana; rozjazd → `pewnosc: sporna` |
| W6 | Drugi OCR skanów (olmOCR 2 albo PaddleOCR-VL) | zgodność z HF zmierzona na tych samych 4 skanach co `ocr_uklad`; wybór lepszego |
| W7 | Polski benchmark sprzeczności (wzorem CLAUSE/CLASH) | ≥ 50 wstrzykniętych sprzeczności w normach KC/KP; recall silnika raportowany |

## Poza zakresem

Catala, Legalean, metoda arXiv 2511.11954 (odrzucone w spike), prover Goedel.
