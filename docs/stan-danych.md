# Stan danych – 2026-12-10

| Dane | Stan |
|---|---|
| Listy i metadane (`data/lists`, `data/acts`) | komplet: 2865 obowiązujących ustaw, 3686 kluczy w `aktualnosc.json` |
| HTML ustaw pierwotnych (`data/html`) | komplet (`tools/fetch_texts.py`); 297 aktów tylko w PDF |
| HTML tekstów jednolitych (`data/html_tj`) | 818 plików, w tym 422 puste (tekst tylko w PDF) |
| Drzewa HF (`data/hf/*.parquet`, PolskiAgentW, CC0) | 4 zbiory, `tools/fetch_hf.py`; pokrywają 713 aktów bez HTML |
| PDF aktów bez HTML (`data/pdf`) | 713 plików + `lista.tsv` (`tools/fetch_pdf.py`), pod OCR |
| Analiza (`tools/build_all.py`) | 3677 z 3686 aktów; usterki prawa 128, niepewne 330, źródła 1542 |
| `lake build` | 7432 zadania, bez błędów |
| Migawka | `dist/snapshot-2026-12-10.zip`: tylko `html` i `lists` (3049 aktów), bez TJ, HF i PDF |

Usterki z aktów z drzewa HF mają kategorię `niepewne` i pole `tekst: drzewo_hf`: drzewa gubią jednostki
(DU/2020/1086: 49 z 103 artykułów), więc „nieistniejąca jednostka” bywa brakiem w zbiorze.

## Dalej

1. 9 aktów bez wyniku analizy: ustalić przyczynę.
2. Migawka bez TJ, HF i PDF: rozszerzyć `snapshot.py`, jeśli tryb offline ma dawać pełny przebieg.
3. OCR na `data/pdf` zamiast drzew HF dla aktów z lukami.
