# Plan 003 – rozporządzenia (Refs #107)

## Fazy

1. Dane: `tools/kolejka_ocr_rozp.py` (tylko odczyt) wylicza skany i brakujący akt, zapis `results/kolejka_ocr_rozp.json`. `fetch_rozp_eli.py tekst --limit 1` dociąga brakujący akt (pisze do `PLV_DATA` albo `data` głównego repo).
2. OCR: `tools/ocr_noc_rozp.py` z kolejki; priorytet Idle; blokada startu przy procesach `lake build`, `lean`, `noc_przeliczenie`, `build_all`, `pokrycie_6129`, `bramka_danych`, `tekst_aktualny`, `gen_ext_lean` (symetrycznie do blokady w `noc_przeliczenie.ps1`, która wykrywa `ocr_uklad`). Tryb `--sucho` nic nie uruchamia.
3. Bramka rozporządzeń (kolejna faza): `tools/bramka_rozp.py` na wzór `bramka_danych.py` (`--out`) i pokrycie z `fetch_rozp_eli.py raport`; wyjścia wyłącznie `results/bramka_rozp.json` i `results/pokrycie_rozp.json`.
4. Silnik i przeliczenie: wariant `noc_przeliczenie.ps1` dla rozporządzeń po zielonej bramce.

## Decyzje

- Kolejka OCR z triażu pypdf (tekst < 400 znaków na stronę na pierwszych 3 stronach = skan) plus cache `results/ocr_noc_triaz.json`; akt z kompletem stron w `ocr_uklad` pomijany.
- Blokada przez listę procesów (Win32_Process), jak w `noc_przeliczenie.ps1`; dlaczego: OCR i lake konkurują o RAM.
