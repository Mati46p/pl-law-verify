# Stan danych

Liczby w tym pliku generują skrypty, nie ręka: bramka danych (sekcja niżej) i `tools/pokrycie_tekstu.py` (sekcja
„Pokrycie aktualnym tekstem ustaw”). Dopóki bramka jest czerwona, nikt nie uruchamia `lake build` (Refs #76).

## Bramka danych

Generuje `python tools/bramka_danych.py --docs` (Refs #76); szczegóły z listami aktów w `results/bramka_danych.json`,
kod wyjścia 1 przy czerwonej. Opisy norm (#71) nie są kryterium.

<!-- bramka_danych:start -->
Stan na 2026-12-16: bramka **czerwona**, gotowych 0/6129 ustaw (zakres: wszystkie z ELI inForce=1).

| Kryterium | Stan | Liczba | Uwaga |
|---|---|---:|---|
| liczba ustaw z ELI (inForce=1), zakres bramki | zielone | 6129 |  |
| kazda ustawa ma jakikolwiek tekst | czerwone | 6129 | brak results/pokrycie_6129.json |
| objete TJ / jednorazowe / inne: tekst pierwotny sparsowany | czerwone | 2438 | brak results/pokrycie_6129.json |
| samodzielne (obowiazujace + posiada TJ): pelny tekst aktualny | czerwone | 434 |  |
| brak aktow w kolejce OCR / brak_tekstu | czerwone | 114 |  |
| id_zdublowany = 0 w tresci ustaw | czerwone | 144 |  |
| odeslania do nieistniejacej jednostki (poza usterkami ustawodawcy) <= 0 | czerwone | 56 | 130 odeslan |
| kazda ustawa ma modul Lean (PlLaw/Acts lub PlLaw/ExtActs) | czerwone | 2443 |  |
| poprawnosc silnika: zgodnosc z oficjalnym TJ >= 100% | czerwone | 6129 | brak results/weryfikacja_nakladki.json |
<!-- bramka_danych:end -->

## Źródła danych

| Dane | Skąd |
|---|---|
| Listy i metadane (`data/lists`, `data/acts`) | ELI API Sejmu (`tools/fetch_lists.py`) |
| HTML ustaw pierwotnych (`data/html`) | `tools/fetch_texts.py`; część aktów ma w ELI tylko PDF albo zaślepkę |
| HTML tekstów jednolitych (`data/html_tj`) | `tools/fetch_tj.py`; część plików pusta (tekst tylko w PDF) |
| Drzewa HF (`data/hf/*.parquet`, PolskiAgentW, CC0) | `tools/fetch_hf.py`; zapas dla aktów bez HTML |
| PDF aktów bez HTML (`data/pdf`) | `tools/fetch_pdf.py`, pod OCR (`data/ocr_uklad`) |
| Analiza i moduły Lean | `tools/build_all.py` (Acts), `tools/gen_ext_lean.py` (ExtActs) |
| Migawka | `tools/snapshot.py`: tylko `html` i `lists`, bez TJ, HF i PDF |

Usterki z aktów z drzewa HF mają kategorię `niepewne` i pole `tekst: drzewo_hf`: drzewa gubią jednostki, więc
„nieistniejąca jednostka” bywa brakiem w zbiorze, nie w prawie. Usterki z aktów z OCR (`tekst: ocr_uklad`) też są `niepewne`.

## Dalej

1. Kryteria czerwone w bramce wyżej: każdy brak ma listę aktów w `results/bramka_danych.json`.
2. Migawka bez TJ, HF i PDF: rozszerzyć `snapshot.py`, jeśli tryb offline ma dawać pełny przebieg.

## Pokrycie aktualnym tekstem ustaw

Generuje `python tools/pokrycie_tekstu.py` (Refs #69). Szczegoly per ustawa: `results/pokrycie_tekstu.json`.

<!-- pokrycie_tekstu:start -->
| Zrodlo tekstu | Ustaw | Udzial |
|---|---:|---:|
| html_tj (jako zrodlo, moze sie nakladac) | 398 | 10.8% |
| lawcodex (jako zrodlo, moze sie nakladac) | 3642 | 98.8% |
| lexifina (jako zrodlo, moze sie nakladac) | 543 | 14.7% |
| kondej (jako zrodlo, moze sie nakladac) | 816 | 22.1% |
| zrodlo glowne: brak | 44 | 1.2% |
| zrodlo glowne: html_tj | 398 | 10.8% |
| zrodlo glowne: lawcodex | 3244 | 88.0% |

| Miara | Ustaw | Udzial |
|---|---:|---:|
| ustawy w mocy (obowiazujace + z t.j. w statusie) | 3686 | 100% |
| z jakimkolwiek tekstem | 3642 | 98.8% |
| z tekstem jednolitym (t.j.) w ELI | 818 | 22.2% |
| bez zadnego t.j. | 2868 | 77.8% |
| z nowela po najnowszym t.j. | 316 | 8.6% |
| nowele po t.j. razem | 673 | |
| LawCodex oparty na najnowszym t.j. | 2837 | 77.0% |
| lexifina oparta na najnowszym t.j. | 532 | 14.4% |

Mapowanie LawCodex na ELI: 4863 z 4863 plikow, bez mapowania 0 (0.00%); 1221 aktow LawCodex poza naszymi ustawami w mocy, 44 naszych ustaw nieobecnych w LawCodex.
<!-- pokrycie_tekstu:end -->
