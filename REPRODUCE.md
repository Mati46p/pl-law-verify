# Odtworzenie wyników

## Wymagania

- Python 3.11+ (tylko biblioteka standardowa)
- [elan](https://github.com/leanprover/elan) – menedżer Lean; wersja Lean z pliku `lean-toolchain` zostanie pobrana automatycznie
- git, bash (Linux/macOS) albo PowerShell 7+ (Windows)

## Kroki

1. `git clone https://github.com/Mati46p/pl-law-verify && cd pl-law-verify`
2. Uruchom przebieg: `./run.sh [tryb]` (Linux/macOS) albo `./run.ps1 [tryb]` (Windows).
3. Przebieg wykonuje po kolei: (opcjonalnie pobranie danych), `tools/build_all.py` (teksty aktów → `PlLaw/Acts/*.lean`, `results/faults.json`), `tools/gen_ext_lean.py` (odesłania zewnętrzne → `PlLaw/ExtActs`), `tools/graph_all.py` (graf wszystkich aktów → `results/graph.json`), `tools/gen_cycles_lean.py` (pętle → `PlLaw/Cycles.lean`), `lake build`, `tools/graph.py` (graf Kodeksu cywilnego), `results/meta.json` (data, wersja Lean, commit, data migawki, liczba aktów, czasy kroków) i `tools/report.py` (`results/report.html`).
   Teksty, które API Sejmu ma tylko w PDF (pusty HTML), `build_all.py` składa z drzewa struktury w `data/hf/dziennik-ustaw*-md.parquet` (Hugging Face, `tools/tree_to_html.py`); źródło widać w logu (`[drzewo HF]`, licznik „z drzewa HF”).

Błąd dowolnego kroku kończy przebieg kodem różnym od zera.

## Trzy tryby

| Tryb | Dane | Kiedy |
|---|---|---|
| `--samples` | tylko `samples/` (jeden akt) + metadane z `data/acts` | CI, szybki test; nic nie jest pobierane |
| `--offline` (domyślny) | `data/html` z migawki | pełne odtworzenie wyników bez kontaktu z API Sejmu |
| `--fresh` | pobiera akty i teksty z API Sejmu (`tools/fetch_acts.py`, `tools/fetch_texts.py`) | odświeżenie danych; trwa długo |

Katalog danych to `LEAN_PL_LAW_DATA` (domyślnie `./data`).

## Migawka danych

Migawka to zamrożony stan pobranych tekstów (`data/html`) i list (`data/lists`): plik `snapshot-RRRR-MM-DD.zip` z `manifest.json` (sha256 każdego pliku, liczba aktów, data). Dzięki niej wynik da się odtworzyć bez ponownego pobierania z API, które się zmienia.

- Utworzenie: `python tools/snapshot.py pack` → `dist/snapshot-RRRR-MM-DD.zip` (katalog `dist/` jest poza gitem; zip dołącza się do wydania ręcznie).
- Użycie: `python tools/snapshot.py unpack <zip lub URL>` weryfikuje sumy sha256 przed zapisem i rozpakowuje do `data/`.
- Tryb `--offline`, gdy brak `data/html`, sam pobiera migawkę z adresu w zmiennej `LEAN_PL_LAW_SNAPSHOT_URL` albo z pierwszej linii pliku `SNAPSHOT_URL` w repozytorium. Gdy nie ma żadnego z nich, kończy się czytelnym błędem.
- Data migawki i liczba aktów trafiają do `results/meta.json`.

## Determinizm

`python tools/check_determinism.py` uruchamia `run.sh --samples` dwa razy (z różnym `PYTHONHASHSEED`) i porównuje `results/*.json` bez `meta.json` i `build_times.json` (czasy budowy z natury się różnią).

## Źródła i licencje

- API Sejmu ELI: teksty i metadane aktów (art. 4 ustawy o prawie autorskim: teksty aktów nie są utworem).
- Hugging Face `PolskiAgentW/dziennik-ustaw-md`: drzewa struktury dla aktów tylko w PDF, licencja CC0 1.0.
- Kod: MIT.

## Uwaga prawna

Teksty aktów prawnych nie są utworem w rozumieniu art. 4 ustawy o prawie autorskim i prawach pokrewnych, więc mogą być swobodnie kopiowane i przechowywane w repozytorium. Kod repozytorium objęty jest licencją MIT (`LICENSE`).

## Etap A: ustawy w mocy

1. `pwsh tools/noc_przeliczenie.ps1` – pełny łańcuch na danych z `data/` (teksty, dowody aktualności, nakładka, moduły Lean, graf, cykle, bramka); po przerwaniu `--od KROK`.
2. `python tools/gen_etap_a.py` – `EtapA.lean` importuje wyłącznie moduły ustaw z zakresu bramki.
3. `LEAN_NUM_THREADS=4 lake build EtapA` – ok. 24 500 zadań; `EtapAProba` (`--proba 50`) to szybka próba.
4. `python tools/audit_lean.py` – brak `sorry` i niedozwolonych aksjomatów.
5. `python tools/benchmark_jednostki.py --zapisz` – porównanie z lean-us-law we wspólnej mierze (artykuł ↔ sekcja).

## Bramka scalania a pełny `lake build`

Bramka scalania to testy Pythona (`python -m pytest tests tools/tests -q`, ok. 2 minuty). Pełny `lake build` (29 372 zadania, godziny, ok. 15 GB RAM) nie jest bramką: Lean sprawdza spójność plików wygenerowanych przez Pythona i niczego nie znajduje ponad `build_all`/`diagnose`. Uruchamiaj go po każdym przeliczeniu danych (`build_all`, `gen_ext_lean`, `gen_cycles_lean`), jeden proces naraz, przed publikacją wyników. Zimny cache buduje się wielokrotnie dłużej niż ciepły; przy nowym worktree skopiuj `.lake` z poprzedniego zielonego buildu.
