# lean-pl-law

Polskie prawo w mocy zapisane w Lean 4, żeby sprawdzarka dowodów wykazała, gdzie tekst przeczy sam sobie.
Wzorzec: [lexifina/lean-us-law](https://github.com/lexifina/lean-us-law).

## Źródło

API Sejmu ELI (`https://api.sejm.gov.pl/eli`): lista aktów per rok, status (`obowiązujący`), tekst HTML i PDF.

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
