# pl-law-verify

Polskie prawo w mocy zapisane w Lean 4, żeby sprawdzarka dowodów wykazała, gdzie tekst przeczy sam sobie.
Wzorzec: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law).

## Źródło

API Sejmu ELI (`https://api.sejm.gov.pl/eli`): lista aktów per rok, status (`obowiązujący`), tekst HTML i PDF.

## Źródła i licencje

| Element | Źródło | Licencja / podstawa |
|---|---|---|
| Teksty i metadane aktów | API Sejmu ELI (`https://api.sejm.gov.pl/eli`) | teksty aktów prawnych nie są utworem (art. 4 ustawy o prawie autorskim i prawach pokrewnych) |
| Drzewa struktury aktów tylko w PDF | dataset Hugging Face [PolskiAgentW/dziennik-ustaw-md](https://huggingface.co/datasets/PolskiAgentW/dziennik-ustaw-md) (`data/hf/dziennik-ustaw*-md.parquet`) | CC0 1.0 (pole `license` w karcie datasetu, sprawdzone 2026-12-10) |
| Kod repozytorium | to repozytorium | MIT (`LICENSE`) |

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

Przebieg generuje Lean z tekstu aktu, buduje projekt (`lake build`), liczy graf odesłań i zapisuje `results/meta.json`. Flaga `--fresh` pobiera najpierw akty z API Sejmu. Szczegóły: [REPRODUCE.md](REPRODUCE.md). Licencja: MIT.
