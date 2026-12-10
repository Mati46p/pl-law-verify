# Stan danych – 2026-12-10

Praca wstrzymana na prośbę właściciela. Zmiany z #26 (PR #27) są w `main`.

| Dane | Stan |
|---|---|
| Listy i metadane (`data/lists`, `data/acts`) | komplet: 2865 obowiązujących ustaw, 3686 kluczy w `aktualnosc.json` |
| HTML ustaw pierwotnych (`data/html`) | 1486 z 2575, pobieranie przerwane |
| HTML tekstów jednolitych (`data/html_tj`) | 817 z 818 (DU/2026/620: błąd 500 w API, pokryty drzewem HF) |
| 419 TJ i 293 ustawy tylko w PDF | wchodzą przez drzewa HF (`data/hf/*.parquet`, PolskiAgentW, CC0) |
| `data/hf/sarverott` | 3649 plików Markdown (Sarverott, bez licencji), zapas, build ich nie używa |
| `PlLaw/Acts/*.lean` nieśledzone | 2419 plików z częściowego builda (12:37), nie commitowane |

## Dalej

1. `python tools/fetch_texts.py` (pomija pobrane, 1 zapytanie na 3 s, ok. 1 h).
2. `python tools/build_all.py` na całości, potem `lake build`.
3. Migawka (`tools/snapshot.py`).
