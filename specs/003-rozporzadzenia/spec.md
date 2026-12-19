# Spec 003 – rozporządzenia w mocy (Refs #107)

## Dlaczego

Ustawy (6129) mają tekst, bramkę danych i pokrycie. Rozporządzenia w mocy (21 331 aktów w ELI) są
pobrane prawie w całości, ale nie mają własnej bramki ani raportu pokrycia, a 52 skany czekają na OCR.

## Stan (odczyt 2026-12-18)

| Pozycja | Wartość |
|---|---|
| Akty typu Rozporządzenie w `eli_wszystko_inforce.json` | 21 331 |
| Teksty: `data/pdf_rozp` + `data/html_rozp` | 21 330 (9104 PDF, 12 226 HTML) |
| Brak tekstu | 1 akt, DU/2004/317 (ELI bez textHTML i textPDF, `fetch_rozp_eli.py tekst --limit 1` nic nie pobrał) |
| Skany do OCR | 22 do zrobienia, 94 już z OCR (zlecenie mówiło o 52; kolejka: `results/kolejka_ocr_rozp.json`) |

## Wymagania

| # | Wymaganie | Kryterium |
|---|---|---|
| R1 | Komplet tekstów | 21 331/21 331 aktów ma HTML albo PDF (lub status `bez_tekstu` z ELI) |
| R2 | OCR skanów nocą | proces z priorytetem Idle; nie startuje, gdy działa lake/lean lub przeliczenie; `data/ocr_uklad/<akt>/p-N.json` dla każdej strony |
| R3 | Bramka rozporządzeń | zapisuje WYŁĄCZNIE `results/bramka_rozp.json` i `results/pokrycie_rozp.json`; nigdy `bramka_danych.json` ani `pokrycie_6129.json` |
| R4 | Silnik i przeliczenie jak dla ustaw | po zielonej bramce: parse, build, nakładka wg `noc_przeliczenie.ps1`, osobne wyjścia |

## Poza zakresem

Zmiana bramki i pokrycia ustaw, `lake build`, uruchamianie OCR w ramach tej specyfikacji (robi je noc).
