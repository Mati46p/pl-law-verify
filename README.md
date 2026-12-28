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
| GitHub [LawCodex/pl](https://github.com/LawCodex/pl) | ustawy, kodeksy, dekrety w mocy jako Markdown, najnowszy t.j. (stan na 2026-10-11) | `fetch_lawcodex.py` | brak pliku LICENSE; README: akty normatywne nie są przedmiotem prawa autorskiego (art. 4 ustawy o prawie autorskim); teksty skanów to OCR autora zbioru |
| GitHub [lexifina/poland-law](https://github.com/lexifina/poland-law) | aktualny tekst obowiązujących ustaw (część, bez PDF i załączników) | `fetch_lawcodex.py` | tekst aktów: art. 4 ustawy o prawie autorskim; reszta repozytorium (historia, tabele, narzędzia): CC0 1.0 |

Licencje zbiorów Hugging Face sprawdzone w kartach datasetów 2026-12-11. Wzorzec metody: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law).

Pokrycie aktualnym tekstem ustaw i nowele po t.j.: `python tools/pokrycie_tekstu.py` → `results/pokrycie_tekstu.json`, tabela w [docs/stan-danych.md](docs/stan-danych.md).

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

- Tekst jednolity bywa nieaktualny względem nowelizacji. Każda ustawa samodzielna ma dlatego dowód aktualności na dzień stanu prawnego ([docs/metodologia.md](docs/metodologia.md), sekcja 3).
- API daje tekst w HTML/PDF, nie w strukturze; parser jest główną pracą.

## Metodologia

Pełny opis metody, rodzajów znalezisk i trafności: [docs/metodologia.md](docs/metodologia.md). Przebieg projektu i napotkane problemy: [docs/raporty/przebieg-projektu.html](docs/raporty/przebieg-projektu.html).

## Ograniczenia

Co dowodzi Lean (jądro sprawdza twierdzenia, nie zaufanie do skryptu):

- struktura danych po parserze: odesłania wskazują jednostki istniejące i nieuchylone, id jednostek są unikalne; wykryte pętle odesłań i zmian są rzeczywiście pętlami (`PlLaw.Cycles`);
- definicję świadka konfliktu (`konflikt`, `konfliktPelny` w `PlLaw.Norms`); moduły `Norms*.lean` to typy danych norm bez twierdzeń per przypadek (Refs #60), więc konflikty norm nie są dowodzone w Lean.

Czego Lean nie dowodzi:

- trafności znaleziska: kategoria `prawo` („pewne”) opisuje źródło tekstu, nie sprawdzenie przez człowieka; w losowej próbce 100 znalezisk trafnych było 25 (#123, docs/raporty/kontrola-100-znalezisk.html);
- poprawności parsera HTML/PDF ani OCR: twierdzenia dotyczą danych, które parser wyprodukował, nie zgodności z oryginałem;
- poprawności typowania norm (podmiot, modalność, warunki, wyjątki): typowanie jest ręczne albo modelowe, Lean sprawdza dopiero jego skutki;
- konflikty i pozorne konflikty norm (wyjątek, lex specialis): znajduje je silnik w czystym Pythonie (`tools/kandydaci.py`; warunki norm to koniunkcje atomów, konflikt to fakt wymagany i zaprzeczony naraz). Wynik jest mechaniczny, nie dowodem Lean, a trafność zależy od typowania norm; Z3 nie jest już używany;
- aktualności tekstu: dla ustaw w mocy pilnuje jej bramka (`tools/dowod_aktualnosci.py`, `tools/bramka_danych.py`), nie twierdzenie Lean; orzecznictwo poza wyrokami TK nie jest uwzględnione (#19).

Pole `zrodlo` wniosku i sprzeczności w eksporcie `/prawo`:

| Wartość | Znaczenie |
|---|---|
| `dowod_lean` | jest twierdzenie Lean sprawdzone jądrem (nazwa w `twierdzenieLean`) |
| `mechaniczne` | sprawdzone skryptem (parser, silnik kandydatów), bez twierdzenia Lean; tak oznaczone są wszystkie konflikty norm |
| `odczyt` | heurystyka albo model; zarezerwowane |

## Uruchomienie

Wymagane: Python 3.11+ i [elan](https://github.com/leanprover/elan).

```
./run.sh --offline     # Linux/macOS
./run.ps1 --offline    # Windows (PowerShell 7+)
```

Przebieg generuje Lean z tekstu aktu, buduje projekt (`lake build`), liczy graf odesłań i zapisuje `results/meta.json`. Flaga `--fresh` pobiera najpierw akty z API Sejmu. Szczegóły: [REPRODUCE.md](REPRODUCE.md). Licencje: sekcja „Źródła i licencje”.
