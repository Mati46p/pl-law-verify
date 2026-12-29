# Kontrakt danych dla z-dykty.pl/prawo (wersja schematu "1")

Generuje `python tools/export_prawo.py --wejscie results --wyjscie dist/prawo` (katalog `dist/` poza gitem).
Schematy JSON Schema (2020-12): `schema/prawo/*.schema.json`. Pliki są płaskie (assety Release nie mają katalogów).

| Plik | Schemat | Zawartość | Trasa |
|---|---|---|---|
| `indeks.json` | `indeks.schema.json` | `wersja`, `wygenerowano`, `zrodlo{repo,commit}`, `statystyki{akty,wnioski,wg_kategorii,wg_rodzaju}`, `akty[{eli,tytul,wnioski}]` | `/prawo` |
| `wnioski.json` | `wnioski.schema.json` | `wersja`, `wnioski[]` – wszystkie wnioski | `/prawo/wnioski` |
| `akt_<eli z / → _>.json` | `akt.schema.json` | `wersja`, `eli`, `tytul`, `wnioski[]` (np. `akt_DU_2001_1382.json`) | `/prawo/akt/[eli]` |
| `wygasle.json` | `wygasle.schema.json` | `wersja`, `wygasle[]` – przepisy, których własny termin minął (nie są wadami) | `/prawo/wygasle` |
| `sprzecznosci.json` | `sprzecznosci.schema.json` | `wersja`, `sprzecznosci[]` – kandydaci na sprzeczność norm (z `norm_candidates.json`) | `/prawo/sprzecznosci` |
| `akty_nazwy.json` | `akty_nazwy.schema.json` | tablica `[{eli,tytul,skroty[]}]` – nazwy i skróty aktów (do przypisów czatu) | – |
| `graf.json` | `graf.schema.json` | `wersja`, `wezly[{id,etykieta,wnioski}]`, `krawedzie[{z,do,rodzaj}]` | `/prawo/graf` |

Wniosek: `id` (sha1[:12] z eli+przepis+rodzaj+cytat, stabilny), `eli`, `przepis`, `kategoria`, `rodzaj`,
`werdykt|null`, `typ|null`, `twierdzenie`, `cytat`, `link`, `uwaga|null`. Werdykt dołączany po (eli, przepis)
z `results/werdykty_usterek.json`; brak werdyktu = `null`.

Ocena pojedyncza (`results/oceny_znalezisk.json`, `tools/oceny.py`) dołączana po `id` ma pierwszeństwo: `werdykt` ∈ {`trafne`, `pozorne`,
`fałszywe`, `nierozstrzygnięte`}, `uwaga` = powód jednym zdaniem. Pozorne i fałszywe nie wchodzą do `wnioski[]`, tylko do `odrzucone[]`
w `wnioski.json` (ten sam kształt). Indeks: `statystyki.odrzucone`, `statystyki.ocenioneTrafne` (opcjonalne).

Znaleziska zdjęte regułą (`kategoria: regula` w `faults.json`, powód w polu `regula`): do `wnioski[]` wchodzą tylko z oceną `trafne`
(wtedy `kategoria` = `prawo`, `zrodlo` = `mechaniczne`), z oceną `pozorne` albo `fałszywe` idą do `odrzucone[]`, a bez oceny zostaje sam
licznik `statystyki.ukryteBezOceny`.

Przepis wygasły (`results/wygasle.json`, `tools/wygasle_lista.py`): `id`, `eli`, `tytul|null`, `przepis`, `przepisCzytelny|null`, `cytat`,
`dataKonca|null` (RRRR-MM-DD), `uwaga|null` (powód jednym zdaniem), `link`. Jeden wpis to jeden ustęp; punkty tego samego wyliczenia są
połączone. Rodzaj `przeterminowany` nie występuje już w `wnioski[]` ani w `odrzucone[]`. Licznik: `statystyki.wygasle`.

Pole opcjonalne wniosku: `plik_lean` – URL `https://github.com/Mati46p/pl-law-verify/blob/<commit>/PlLaw/Acts/DU_<rok>_<poz>.lean`
(`<commit>` = `zrodlo.commit` z indeksu) albo `null`, gdy pliku `.lean` aktu nie ma w repo.

Pole opcjonalne wniosku i sprzeczności: `zrodlo` ∈ {`dowod_lean`, `mechaniczne`, `odczyt`} plus `twierdzenieLean`
(nazwa twierdzenia albo `null`). `dowod_lean` = jest twierdzenie sprawdzone jądrem Lean (wnioski: `faults_broken`,
`dead_faults`; sprzeczności: `konfliktPelny_N`, `pozorny_N` z `PlLaw/NormsKC.lean`). `dowod_lean` tylko wtedy, gdy twierdzenie o tej nazwie
faktycznie jest w pliku Lean (eksport sprawdza `theorem <nazwa>` w `PlLaw/Acts/*` i `PlLaw/ExtActs/*`; brak = `mechaniczne`, `twierdzenieLean = null`; test krzyżowy: `tests/test_kontrakt_dowodow.py`); `mechaniczne` = sprawdzone skryptem
bez twierdzenia (usterki źródła parsera, kandydat Z3 bez twierdzenia); `odczyt` = heurystyka albo model (zarezerwowane).

Rejestr drugiego czytania (`data/weryfikacja/*.jsonl`, `tools/weryfikacja.py`): wniosek `zrodlo=odczyt` zostaje w `wnioski[]`
tylko z wpisem `potwierdzona`; `watpliwa` trafia do `watpliweOdczyty[]` w `wnioski.json` z polem `uwaga_przesiewu`; reszta odpada.
Wnioski `dowod_lean` i `mechaniczne` bez zmian. Typ `niezgodny_w_zakresie` (wyrok TK w zakresie) = `mechaniczne`, rodzina `nieaktualne`.

Sprzeczność: `id` (sha1[:12] z a+b+klasa+czynnosc, stabilny), `a`, `b` (id norm), `klasa`, `czynnosc`, `podmiot`,
`modalnosci[]`, `przepisy[]`, `cytaty[]`, `model_z3` (obiekt `{warunek: bool}` – model znaleziony przez Z3),
`eli` (akt; dziś zawsze Kodeks cywilny `DU/1964/93`, bo kandydaci pochodzą z `data/norms/kc_535_602.json`; `null`
dozwolone, gdy aktu nie da się ustalić). Indeks ma opcjonalne `statystyki.sprzecznosci` (liczba).

`akty_nazwy.json`: `eli`, `tytul` (z `data/acts`, w drugiej kolejności etykieta węzła grafu, ostatecznie samo `eli`),
`skroty[]` – z małego słownika w kodzie (KC, KPC, KK, KPK, KP, KRO, KSH, KPA, Ordynacja podatkowa) po tytule
„… r. - Kodeks …” (nowelizacje i kodeksy pokrewne, np. karny skarbowy, nie dostają skrótu); reszta `[]`.
Zakres: akty z wnioskami, akty ze sprzecznościami i akty tytułowane w grafie.

Skala (opcjonalne, gdy jest `results/eli_w_mocy.json`): `statystyki.zbadaneUstawy` = ustawy w mocy z modułem w `PlLaw/Acts`,
także bez znalezisk; `akty[].ustawa` = `true` dla ustawy w mocy, `false` dla innego aktu (np. rozporządzenia).

Zmiana jest addytywna: `wersja` zostaje `"1"` (nowe pola opcjonalne, nowe pliki).

## Wersjonowanie
`wersja` podbijamy (np. "2") przy każdej zmianie łamiącej: usunięcie lub zmiana typu/znaczenia pola, zmiana
nazwy pliku. Dodanie pola opcjonalnego nie podbija. Strona obsługuje tylko znaną `wersja` i przy innej pokazuje błąd.
