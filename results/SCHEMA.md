# Schemat eksportu wad (faults)

Źródło: `results/faults.json`, eksport w `tools/export_dowody.py` (`zapisz_faults`). Ten sam zestaw kolumn trafia do czterech formatów.

## Kolumny faults

| kolumna | typ | opis |
|---|---|---|
| `eli` | tekst | Identyfikator aktu w ELI, np. `DU/1932/236`. |
| `przepis` | tekst | Jednostka redakcyjna, której dotyczy wada, np. `art. 3 lit. d`. |
| `cytat` | tekst | Fragment tekstu źródłowego, w którym wykryto wadę. |
| `link` | tekst | Adres aktu w ISAP. |
| `twierdzenie` | tekst | Nazwa twierdzenia Lean opisującego wadę, np. `PlLaw.Acts.DU_1932_236.faults_broken`. |
| `kategoria` | tekst | Klasa wady. Wartości: `zrodlo`, `niepewne`, `prawo`. Wartość `zrodlo` to kategoria, nie osobna kolumna. |
| `rodzaj` | tekst | Typ usterki, np. `id_zdublowany`, `odeslanie_do_nieistniejacej_jednostki`, `odeslanie_do_uchylonego`, `art_bez_numeru`, `brak_tekstu`. Każdy typ ma przypisaną rodzinę w `tools/rodziny.py`. |
| `rodzina` | tekst | Rodzina wady, wyliczana z `rodzaj` (`rodziny.rodzina`). Wartości: `odeslanie`, `numeracja`, `brzmienie`, `logika`, `nieaktualne`. Nieznany `rodzaj` przerywa eksport. |
| `aktualnosc` | tekst | Status aktu: `pierwotny_bez_zmian`, `pierwotny_zmieniony`, `aktualny_tj` (jest tekst jednolity), `tj_nieaktualny`. |
| `do_weryfikacji` | logiczna | `true`, gdy wada wymaga ręcznego sprawdzenia. Pusta (null), gdy flaga nie dotyczy wiersza. |
| `tekst` | tekst | Źródło tekstu: `drzewo_hf` (drzewo HTML). Pusta (null), gdy nie dotyczy. |

Typ `niezgodny_w_zakresie` (rodzina `nieaktualne`): wyrok TK uznaje przepis za niezgodny tylko w zakresie; nie jest dowodem Lean, `zrodlo` = `mechaniczne` (dopasowanie sentencji do adresu).

W eksporcie nie ma kolumny `zrodlo`. Wartość `zrodlo` występuje w `kategoria`.

## Formaty

| plik | format | uwagi |
|---|---|---|
| `results/faults.csv` | CSV, UTF-8 z BOM | Dla Excela. Pusta komórka = brak wartości. |
| `results/faults.sqlite` | SQLite, tabela `faults` | Kolumny jak wyżej, bez deklaracji typu. |
| `results/faults.jsonl` | JSON Lines, UTF-8 | Jeden obiekt JSON na wiersz, `ensure_ascii=False`, brakujące wartości jako `null`. |
| `results/faults.parquet` | Parquet (pyarrow) | Typy natywne: tekst, logiczna, null. Powstaje tylko, gdy zainstalowany jest pyarrow; bez niego eksport pomija plik i pisze komunikat w logu. |

Liczba wierszy jest taka sama we wszystkich formatach (= liczba wpisów w `faults.json`).

## Rejestr drugiego czytania (data/weryfikacja)

Pliki `data/weryfikacja/*.jsonl` (tools/weryfikacja.py): jeden wpis na wiersz `{id_usterki, werdykt, uzasadnienie, cytat, kto, data}`,
`werdykt` ∈ `potwierdzona`, `odrzucona`, `watpliwa`; `id_usterki` = `id` wniosku (eksport prawo) albo sprzeczności. Wada o `zrodlo = odczyt`
trafia na listę główną eksportu (`wnioski.json`: `wnioski`) tylko z wpisem `potwierdzona`; `watpliwa` ląduje w `watpliweOdczyty` z polem
`uwaga_przesiewu`; `odrzucona` i brak wpisu odpadają. Wady `dowod_lean` i `mechaniczne` nie podlegają filtrowi. Statystyki w `indeks.json`:
`odczytPrzedFiltrem`, `odczytPoFiltrze`, `odczytWatpliwe`. Kolumn `faults` rejestr nie zmienia.
