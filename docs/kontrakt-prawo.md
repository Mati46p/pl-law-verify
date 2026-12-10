# Kontrakt danych dla z-dykty.pl/prawo (wersja schematu "1")

Generuje `python tools/export_prawo.py --wejscie results --wyjscie dist/prawo` (katalog `dist/` poza gitem).
Schematy JSON Schema (2020-12): `schema/prawo/*.schema.json`. Pliki są płaskie (assety Release nie mają katalogów).

| Plik | Schemat | Zawartość | Trasa |
|---|---|---|---|
| `indeks.json` | `indeks.schema.json` | `wersja`, `wygenerowano`, `zrodlo{repo,commit}`, `statystyki{akty,wnioski,wg_kategorii,wg_rodzaju}`, `akty[{eli,tytul,wnioski}]` | `/prawo` |
| `wnioski.json` | `wnioski.schema.json` | `wersja`, `wnioski[]` – wszystkie wnioski | `/prawo/wnioski` |
| `akt_<eli z / → _>.json` | `akt.schema.json` | `wersja`, `eli`, `tytul`, `wnioski[]` (np. `akt_DU_2001_1382.json`) | `/prawo/akt/[eli]` |
| `graf.json` | `graf.schema.json` | `wersja`, `wezly[{id,etykieta,wnioski}]`, `krawedzie[{z,do,rodzaj}]` | `/prawo/graf` |

Wniosek: `id` (sha1[:12] z eli+przepis+rodzaj+cytat, stabilny), `eli`, `przepis`, `kategoria`, `rodzaj`,
`werdykt|null`, `typ|null`, `twierdzenie`, `cytat`, `link`, `uwaga|null`. Werdykt dołączany po (eli, przepis)
z `results/werdykty_usterek.json`; brak werdyktu = `null`.

## Wersjonowanie
`wersja` podbijamy (np. "2") przy każdej zmianie łamiącej: usunięcie lub zmiana typu/znaczenia pola, zmiana
nazwy pliku. Dodanie pola opcjonalnego nie podbija. Strona obsługuje tylko znaną `wersja` i przy innej pokazuje błąd.
