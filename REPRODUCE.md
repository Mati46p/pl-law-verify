# Odtworzenie wyników

## Wymagania

- Python 3.11+ (tylko biblioteka standardowa)
- [elan](https://github.com/leanprover/elan) – menedżer Lean; wersja Lean z pliku `lean-toolchain` zostanie pobrana automatycznie
- git, bash (Linux/macOS) albo PowerShell 7+ (Windows)

## Kroki

1. `git clone https://github.com/Mati46p/lean-pl-law && cd lean-pl-law`
2. Uruchom przebieg:
   - Linux/macOS: `./run.sh --offline`
   - Windows: `./run.ps1 --offline`
3. Przebieg wykonuje po kolei: `tools/gen_lean.py` (tekst aktu → `PlLaw/Acts/*.lean`), `lake build`, `tools/graph.py` (graf odesłań → `results/graph/*.json`) i zapisuje `results/meta.json` (data, wersja Lean, commit, czasy kroków).
4. Tryb `--offline` (domyślny) korzysta z tekstów w `samples/` albo `data/html/`. Tryb `--fresh` najpierw pobiera akty i teksty z API Sejmu (`tools/fetch_acts.py`, `tools/fetch_texts.py`).

Błąd dowolnego kroku kończy przebieg kodem różnym od zera.

## Uwaga prawna

Teksty aktów prawnych nie są utworem w rozumieniu art. 4 ustawy o prawie autorskim i prawach pokrewnych, więc mogą być swobodnie kopiowane i przechowywane w repozytorium. Kod repozytorium objęty jest licencją MIT (`LICENSE`).
