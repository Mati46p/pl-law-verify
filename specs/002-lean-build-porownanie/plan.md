# Plan 002 – build partiami bez OOM i porównanie 4 par (Refs #106)

## Stan wyjściowy (z odczytu)

- `lakefile.toml`: jedna biblioteka `PlLaw`, `globs = ["PlLaw.+"]`, czyli każdy plik `PlLaw/**/*.lean` to osobny moduł-cel.
- `PlLaw/Acts.lean` importuje wszystkie 16335 aktów (`PlLaw.Acts.DU_*`). `PlLaw/ExtActs/*` (7535 plików) nie ma modułu
  zbiorczego (`PlLaw/Ext.lean` nie ma importów), więc buduje się je tylko przez globs albo po nazwie modułu.
- `tools/build_all.py` nie uruchamia `lake`: generuje `PlLaw/Acts/*.lean`. `--times LOG` czyta log `lake build`
  i uaktualnia `results/build_times.json` oraz pole `lean` w `results/diagnostics.json`.
- Awaria: `PlLaw.ExtActs.DU_1997_753` (plik 2096 B, mały) padł po 33 s przy wielu równoległych procesach
  – to wygląda na wyczerpanie pamięci całej maszyny, nie na wielkość tego pliku. Hipoteza do sprawdzenia krokiem 1.

## Kod (zrobione w tym issue, bez buildu)

1. `tools/prawo_dane.py`: `licz_artykuly_i_sorry`, `zlicz_katalog`, `porownanie`; `licznik(..., dodatkowe)` dopisuje
   `pl.artykuly`, `pl.sorry`, `pl.pliki_lean` i `porownanie` (4 pary).
2. `tools/prawo_html.py`: sekcja „PL vs lean-us-law” z listy `porownanie`; stary `licznik.json` bez tej listy renderuje się jak dotąd.
3. `data/benchmark_lean_us_law.json`: pola `pary_porownania`, `pary_opis`.
4. Testy: `python -m pytest tools/tests/test_prawo_dane.py tools/tests/test_prawo_html_porownanie.py` (bez Lean).

## Build bez OOM (wykonuje osobny przebieg, nie to issue)

Warunki: jeden build naraz, bez OCR i innych ciężkich procesów, repo = katalog integracyjny
(`C:\Users\mati0\pl-law-verify`, tam jest `.lake`), dane `PlLaw/*` wygenerowane (`tools/build_all.py`, `tools/gen_ext_lean.py`).
Równoległość daje `-j N` albo zmienna `LAKE_JOBS`. Log do `results/lake.log`, nazwy cele jak niżej.

1. **Izolacja awarii** (jeden proces):
   `lake build -j 1 PlLaw.ExtActs.DU_1997_753 2>&1 | tee results/lake_1997_753.log`
   Zielony = awaria wynikała z obciążenia, nie z pliku. Czerwony przy `-j 1` = blokada: zmierzyć pamięć Lean na tym pliku, nie obchodzić.
2. **Fundament**: `lake build -j 6 PlLaw.Basic`
3. **Acts osobno** (jeden moduł zbiorczy, `-j 6`):
   `lake build -j 6 PlLaw.Acts 2>&1 | tee results/lake_acts.log`
4. **ExtActs osobno, mniejsza równoległość**, partiami po 1000 modułów:
   ```
   ls PlLaw/ExtActs/DU_*.lean | sed 's|/|.|g; s|\.lean$||' | split -l 1000 - results/ext_partia_
   for f in results/ext_partia_*; do lake build -j 4 $(cat $f) 2>&1 | tee -a results/lake_ext.log || break; done
   ```
   Gdy któraś partia znów daje OOM: powtórzyć ją z `-j 2`, potem `-j 1`. Jeśli wciąż pada, zapisać moduł jako blokadę (`zablokowane`).
5. **Reszta** (`Norms*`, `Cycles`, `Graph`, `Ext`): `lake build -j 6 PlLaw`
   (zbierze to, co zostało; zbudowane moduły są z cache).
6. **Czasy i diagnostyka** po zielonym przebiegu, bez ponownego buildu:
   `cat results/lake_acts.log results/lake_ext.log > results/lake.log`
   `python tools/build_all.py --times results/lake.log`
7. **Dane strony**: `python tools/prawo_dane.py` potem `python tools/prawo_html.py`
   (rodzaj danych w `results/prawo/licznik.json`, `licznik.html` z 4 parami).

## Kryterium gotowe

- `lake.log` bez `INTERNAL PANIC` i bez `error:`; `build_all.py --times` nie zgłasza `BLAD`.
- `licznik.json`: 4 pary z wypełnioną stroną PL (w P3 liczba, nie `null`).
