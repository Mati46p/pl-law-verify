# Wydajność dowodów Lean (Refs #22)

## Przyczyna

`Act.exists` robił `units.any` przy każdym odesłaniu, więc `decide +kernel` kosztowało
O(odesłania · jednostki), a jądro wykonuje `BEq`/`List.any` powoli. Dla 2009_1240 (ok. 2000 jednostek,
309 odesłań) elaboracja pliku to ok. 5 s, a same dowody ok. 34 s i 2,5 GB pamięci jądra.
Podejrzenie z diagnostyki (kod 1 bez komunikatu przy 4 procesach) to wyczerpanie pamięci: ok. 3 GB na proces.

## Zmiana

- `PlLaw/Basic.lean`: `memCheck` i `noneIn` (jeden przebieg po listach posortowanych, `Nat` przez `=`/`<`,
  które jądro liczy natywnie) oraz lematy ogólne `Act.refsValid_of_check`, `Act.broken_of_check`,
  `Act.refsLive_of_check`, `Act.deadRef_of_check`. `memCheck_sound` nie wymaga żadnych założeń o porządku,
  `noneIn_sound` wymaga list rosnących, a to sprawdza `sortedB` (liniowo, też w jądrze).
- `tools/gen_lean.py`: `units`, `refs`, `faults`, `deadFaults`, `repealed` zapisane rosnąco po numerze adresu
  (kolejność nie zmienia znaczenia aktu); twierdzenia mają te same zdania co przedtem
  (`refs_valid : act.refsValid`, `refs_live_except_faults : act.refsLive`, `faults_broken`, `dead_faults`,
  `own_nodup`), zmienił się tylko dowód. Bez `sorry`, bez `native_decide`.

## Pomiar (`lake env lean` na jednym pliku, 1 proces)

| Akt | przed: czas | przed: pamięć szczytowa | po: czas | po: pamięć szczytowa |
|---|---|---|---|---|
| 2009_1240 | 43,5 s (220 s przy obciążeniu, diagnostyka) | 3015 MB | 5,9 s | 456 MB |
| 2001_627 | 187 s solo (diagnostyka) | brak pomiaru | 7,8 s | 495 MB |
| 2011_112 | 192 s (diagnostyka) | brak pomiaru | 6,5 s | 480 MB |
| 2000_1037 | 186 s (diagnostyka) | brak pomiaru | 6,8 s | 480 MB |
| 2004_1546 | brak (kod 1 przy 4 procesach) | brak | 6,6 s | 474 MB |
| 1964_93 | brak | brak | 5,3 s | 448 MB |

W czasie "po" ok. 5 s to start Lean i wczytanie `Basic`. Cel (każdy akt poniżej 30 s, pamięć bez
wywrotek przy 2 procesach) spełniony z dużym zapasem. `lake build` (30 aktów) przy `LAKE_JOBS=2`: 37 s.
