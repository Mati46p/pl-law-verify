# pl-law-verify

Polskie prawo w mocy zapisane w Lean 4, żeby sprawdzarka dowodów wykazała, gdzie tekst przeczy sam sobie.
Wzorzec: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law).

## Źródła i licencje

Repozytorium jest otwarte. Każde użycie, kopia albo praca pochodna musi wskazać autora: **Mati0x, pl-law-verify** (https://github.com/Mati46p/pl-law-verify). Gotowy zapis cytowania: [CITATION.cff](CITATION.cff).

| Część | Licencja | Plik |
|---|---|---|
| Kod (`tools/`, `PlLaw/`, `web/`, skrypty) | MIT | [LICENSE](LICENSE) |
| Dane i wyniki opracowane w repo (`results/`, `samples/`, `schema/`, `dist/`, opisy i oznaczenia) | CC BY 4.0 | [LICENSE-DATA](LICENSE-DATA) |
| Dane źródłowe | licencja źródła (tabela niżej) | [NOTICE](NOTICE) |

Dane źródłowe, z których korzysta projekt:

| Źródło | Co bierzemy | Skrypt | Licencja / podstawa |
|---|---|---|---|
| API Sejmu ELI (`https://api.sejm.gov.pl/eli`), Dziennik Ustaw | listy aktów, status, tekst HTML i PDF | `fetch_lists.py`, `fetch_acts.py`, `fetch_texts.py`, `fetch_pdf.py`, `fetch_tj.py` | akty prawne nie są utworem (art. 4 pkt 1 ustawy o prawie autorskim) |
| API Sejmu ELI, Monitor Polski | akty z Monitora Polskiego | `fetch_mp.py` | jw. |
| Hugging Face [PolskiAgentW/dziennik-ustaw-md](https://huggingface.co/datasets/PolskiAgentW/dziennik-ustaw-md) i zbiory z lat 1918–2011 | drzewa struktury aktów tylko w PDF | `fetch_hf.py` | CC0 1.0 |
| SAOS (`https://www.saos.org.pl`), System Analizy Orzeczeń Sądowych | orzeczenia sądów | `fetch_saos.py` | orzeczenia nie są utworem (art. 4 pkt 2 ustawy o prawie autorskim) |
| Hugging Face [JuDDGES/pl-court-graph](https://huggingface.co/datasets/JuDDGES/pl-court-graph) | graf orzeczeń i przepisów | `fetch_hf_orzeczenia.py` | CC BY 4.0, uznanie autorstwa: JuDDGES |
| Hugging Face [overthelex/pl-court-decisions](https://huggingface.co/datasets/overthelex/pl-court-decisions) | orzeczenia sądów | `fetch_hf_orzeczenia.py` | CC BY 4.0, uznanie autorstwa: overthelex |
| GitHub [MikolajKondej/polish-law](https://github.com/MikolajKondej/polish-law) | teksty ujednolicone podzielone na jednostki (drugi parser) | `fetch_kondej.py` | CC0 1.0 |

Licencje zbiorów Hugging Face sprawdzone w kartach datasetów 2026-12-11. Wzorzec metody: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law).

Wspólny indeks orzeczeń z trzech zbiorów (deduplikacja po sygnaturze, dacie i sądzie, kolumna odesłań do aktów): `python tools/orzeczenia_indeks.py` → `data/orzeczenia/indeks.parquet`. Kompletność pobranych zbiorów HF: `python tools/sprawdz_hf_orzeczenia.py`.

## Plan

| Etap | Wynik | Kryterium gotowe |
|---|---|---|
| 1. Pobranie | ustawy w mocy z Dz.U. (HTML + metadane) w `data/` | lista aktów zgodna z ISAP, skrypt powtarzalny |
| 2. Struktura | parser HTML → art./ust./pkt/lit. → wartości Lean (`PlLaw/Struct`) | `lake build` przechodzi |
| 3. Odesłania | wyciąganie odesłań wg Zasad Techniki Prawodawczej, twierdzenie „każde odesłanie wskazuje przepis istniejący i obowiązujący” | lista usterek w `results/` |
| 4. Raport | raport HTML z liczbą i przykładami usterek | właściciel akceptuje |
| 5. Rozszerzenie | rozporządzenia, typowane normy (obowiązek, zakaz, uprawnienie) | osobny plan |

## Ryzyka

- Tekst jednolity bywa nieaktualny względem nowelizacji; stan „na dziś” może wymagać składania zmian.
- API daje tekst w HTML/PDF, nie w strukturze; parser jest główną pracą.

## Ograniczenia

Co dowodzi Lean (jądro sprawdza twierdzenia, nie zaufanie do skryptu):

- struktura danych po parserze: odesłania wskazują jednostki istniejące i nieuchylone, id jednostek są unikalne, graf odesłań nie ma cykli;
- konflikty i pozorne konflikty dla norm KC typowanych w `data/norms/` (moduły `PlLaw.NormsKC`, `PlLaw.NormsKCUmowy`): `konfliktPelny_N` (sprzeczność) i `pozorny_N` (wyjątek albo lex specialis).

Czego Lean nie dowodzi:

- poprawności parsera HTML/PDF ani OCR: twierdzenia dotyczą danych, które parser wyprodukował, nie zgodności z oryginałem;
- poprawności typowania norm (podmiot, modalność, warunki, wyjątki): typowanie jest ręczne albo modelowe, Lean sprawdza dopiero jego skutki;
- Z3 poza jądrem zaufania: kandydatów na sprzeczność znajduje solver, Lean potwierdza ich świat (`decide`), ale sam wybór kandydatów nie jest dowodem;
- tylko tekst pierwotny aktów, bez zmian i orzecznictwa (#19).

Pole `zrodlo` wniosku i sprzeczności w eksporcie `/prawo`:

| Wartość | Znaczenie |
|---|---|
| `dowod_lean` | jest twierdzenie Lean sprawdzone jądrem (nazwa w `twierdzenieLean`) |
| `mechaniczne` | sprawdzone skryptem (parser, Z3), bez twierdzenia Lean |
| `odczyt` | heurystyka albo model; zarezerwowane |

## Uruchomienie

Wymagane: Python 3.11+ i [elan](https://github.com/leanprover/elan).

```
./run.sh --offline     # Linux/macOS
./run.ps1 --offline    # Windows (PowerShell 7+)
```

Przebieg generuje Lean z tekstu aktu, buduje projekt (`lake build`), liczy graf odesłań i zapisuje `results/meta.json`. Flaga `--fresh` pobiera najpierw akty z API Sejmu. Szczegóły: [REPRODUCE.md](REPRODUCE.md). Licencje: sekcja „Źródła i licencje”.
