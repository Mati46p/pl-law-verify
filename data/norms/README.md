# Normy typowane (pilot KC art. 535–602)

Plik `kc_535_602.json` to lista norm; źródłem jest `tools/typowanie_kc.py`, składa je `tools/extract_norms.py`.
Pola: `id`, `przepis`, `cytat`, `podmiot`, `modalnosc`, `czynnosc`, `warunki`, `wyjatki_od`, `szczegolna_wobec`, `pewnosc`, `uwagi`.

## `wyjatki_od` a `szczegolna_wobec`

| Pole | Kiedy | Przykład |
|---|---|---|
| `wyjatki_od: [id]` | tekst przepisu sam deklaruje wyjątek („chyba że”, „z wyjątkiem”, „jednakże”, „z zastrzeżeniem”) | art. 558 § 1 zd. 2 wobec zd. 1 |
| `szczegolna_wobec: [id]` | lex specialis: norma węższa wyłącza ogólną w swoim zakresie, ale tekst tego nie sygnalizuje; relacja wynika z zestawienia przepisów | art. 584 § 1 (sprzedaż na raty) wobec art. 558 § 1; art. 560 § 4 wobec art. 560 § 1 i 568 § 3 |

Wyjątek jest zapisany w tekście i da się go wskazać cytatem. Lex specialis to wniosek z wykładni, więc
`uwagi` powinny wyjaśnić, skąd wynika. Obie relacje działają tak samo w `tools/z3_check.py` i w Lean
(`stosuje`): norma wyłączona nie obowiązuje w świecie, w którym spełnione są warunki wyłączającej.

Wspólne dla obu pól: id odnoszą się do norm z tego samego pliku.

## Piloty poza KC: KP, KPA, KK (Refs #41)

| Plik | Fragment | Tekst źródłowy | Typowanie |
|---|---|---|---|
| `kp_czas_pracy.json` | Kodeks pracy, dział „Czas pracy” (art. 128–151^18) | `samples/kp_tj_art128-151.html` (TJ DU/2026/1245) | `tools/typowanie_kp.py` |
| `kpa_doreczenia_terminy.json` | KPA, doręczenia, wezwania, terminy (art. 39–66) | `samples/kpa_tj_art39-66.html` (TJ DU/2025/1691) | `tools/typowanie_kpa.py` |
| `kk_zasady_kary.json` | Kodeks karny, zasady odpowiedzialności i kary (art. 1–44) | `samples/kk_tj_art1-44.html` (TJ DU/2026/1342) | `tools/typowanie_kk.py` |

| `ord_przedawnienie_ulgi.json` | Ordynacja podatkowa, wygaśnięcie zobowiązań, ulgi, przedawnienie, nadpłata (art. 66–72) | `samples/ord_tj_art66-72.html` (TJ DU/2026/622) | `tools/typowanie_ord.py` |
| `prd_zasady_ruchu.json` | Prawo o ruchu drogowym, zasady ruchu (art. 19–30) | `samples/prd_tj_art19-30.html` (TJ DU/2024/1251) | `tools/typowanie_prd.py` |
| `pit_obowiazki_platnikow.json` | PIT, obowiązki płatników (art. 41–42g) | `samples/pit_tj_art41-42.html` (TJ DU/2026/592) | `tools/typowanie_pit.py` |
| `cit_koszty_art16.json` | Ustawa o CIT, koszty uzyskania przychodów (art. 16 ust. 1 i wybrane ust. 3–5, art. 16c) | `samples/cit_tj_art16.html` (TJ DU/2026/554) | `tools/typowanie_cit.py` |
| `kpc_zabezpieczenie.json` | KPC, postępowanie zabezpieczające (art. 730–752^6) | `samples/kpc_tj_art730-752.html` (TJ DU/2026/468) | `tools/typowanie_kpc.py` |

PIT, CIT i KPC (Refs #57) to kolejne piloty (pierwsze typowanie bez drugiej lektury; druga lektura w osobnej paczce). ORD i PRD (Refs #55) to piloty rozszerzenia na ustawy inne niż kodeksy objęte wcześniej; ten sam proces co KP.

Rejestr: `tools/normy_kodeksy.py`. Migawki TJ odtwarza `tools/migawka_tj.py` (drzewo HF, wymaga `data/hf`); tekst jednolity
tych kodeksów API Sejmu ma tylko w PDF. KK: TJ DU/2026/1342 nie uwzględnia późniejszej zmiany DU/2026/1466 (Prawo o ruchu drogowym i inne ustawy).

**Druga, niezależna lektura.** Z każdego fragmentu losujemy 40 przepisów (`waliduj_normy.py --losuj-druga`, seed 20261211+i,
`data/norms_druga/<kod>_probka.json`), które typuje się od zera bez wglądu w pierwsze typowanie (`tools/typowanie_<kod>_druga.py`
→ `data/norms_druga/`). `waliduj_normy.py --zgodnosc [--oznacz]` porównuje rodzaj normy (modalność) i podmiot, pisze
`results/normy_zgodnosc.json`, a z `--oznacz` nadaje normom niezgodnym `pewnosc: "sporna"`. Sporne normy są poza Z3
(`z3_check.py`) i poza Lean (`gen_norms_lean.py`).

Kolejność: `extract_norms.py --modul typowanie_<kod>` (pierwsze i drugie typowanie) → `waliduj_normy.py` (cytaty) →
`waliduj_normy.py --zgodnosc --oznacz` → `z3_check.py` → `gen_norms_lean.py` → `export_prawo.py`.
Werdykty po odczycie kandydatów Z3: `results/werdykty_z3.json` (`zrodlo: "odczyt"`).

## Klasy kandydatów (`results/norm_candidates.json`)

- `sprzecznosc`: obie normy stosują się naraz, nic ich nie rozdziela.
- `pozorna_lex_specialis`: konflikt znika po uwzględnieniu relacji szczegółowa/ogólna. Relację daje pole
  `szczegolna_wobec`, a gdy go brak, reguła automatyczna: warunki normy A to ścisły nadzbiór warunków normy B
  (ta sama czynność i podmiot) – A jest szczególna wobec B. Pole wzajemne (A↔B) wyłącza regułę.
- `pozorna_wyjatek`: konflikt znosi wyjątek z `wyjatki_od`.

W Lean (`PlLaw/NormsKC.lean`) klasa `sprzecznosc` ma twierdzenia `konflikt_N`/`konfliktPelny_N`, klasy pozorne
`konfliktSurowy_N` (konflikt bez wyłączeń ma świadka) i `pozorny_N` (z wyłączeniem konfliktu nie ma, `decide`).

## Rozszerzenie na kolejne ustawy (Refs #55)

**Kto typuje.** Typowanie norm to praca modelu (reczne `N(...)` w `tools/typowanie_<kod>.py`), nie skryptu: skrypty tylko skladaja
(`extract_norms.py`), sprawdzaja cytaty (`waliduj_normy.py`), licza kandydatow (`z3_check.py`) i generuja Lean (`gen_norms_lean.py`).
Werdykty po kandydatach Z3 tez wydaje odczyt (`tools/werdykty_z3.py`, rejestr `data/weryfikacja/werdykty_z3.jsonl`).
Koszt jednej ustawy = jeden wycinek 12–20 artykulow (ok. 100–130 norm): pierwsze typowanie ok. 40 min, druga lektura 40 przepisow
ok. 12 min, walidacja, Z3, werdykty i `lake build` modulu ok. 8 min, razem ok. 1 h pracy modelu (szacunek z pilotow ORD i PRD).

**Ranking ustaw** (poza KC, KP, KPA, KK; wedlug liczby krawedzi przychodzacych w `results/graph.json`, pole `hubs[].in_degree`;
liczone sa wszystkie krawedzie: `zmienia` 30209, `odeslanie_zewn` 562, `odeslanie` 136). Same krawedzie odeslan (bez `zmienia`) daja
ranking aktow zmieniajacych i przepisow wprowadzajacych (np. DU/2024/1061 – 89, DU/1990/191 – 9), niebedacych materia normatywna.

| # | Ustawa | ELI aktu | TJ | Krawedzie przychodzace | Stan |
|---|---|---|---|---|---|
| 1 | Ustawa o podatku dochodowym od osob fizycznych | DU/1991/350 | DU/2026/592 | 458 | pilot (art. 41–42g) |
| 2 | Kodeks postepowania cywilnego | DU/1964/296 | DU/2026/468 | 357 | pilot (art. 730–752^6) |
| 3 | Ustawa o podatku dochodowym od osob prawnych | DU/1992/86 | DU/2026/554 | 314 | pilot (art. 16) |
| 4 | Ustawa o swiadczeniach opieki zdrowotnej finansowanych ze srodkow publicznych | DU/2004/2135 | DU/2025/1461 | 244 | plan |
| 5 | Ordynacja podatkowa | DU/1997/926 | DU/2026/622 | 237 | pilot (art. 66–72) |
| 6 | Ustawa o systemie ubezpieczen spolecznych | DU/1998/887 | DU/2026/1474 | 237 | plan |
| 7 | Prawo o ruchu drogowym | DU/1997/602 | DU/2024/1251 | 215 | pilot (art. 19–30) |
| 8 | Prawo ochrony srodowiska | DU/2001/627 | DU/2026/1453 | 206 | plan |
| 9 | Ustawa o Policji | DU/1990/179 | DU/2025/636 | 204 | plan |
| 10 | Prawo bankowe | DU/1997/939 | DU/2026/38 | 197 | plan |

TJ tych ustaw API Sejmu ma w wiekszosci tylko jako PDF (pusty HTML w `data/html_tj`); migawke wycinka tworzy `tools/migawka_tj.py`
z drzewa HF (`data/hf`, wpis w `MIGAWKI`). Wycinek wybiera sie po gestosci obowiazkow i zakazow (`extract_norms.jednostki_zakresu`).
Plan dla 8 pozostalych: po jednej paczce na ustawe (wlasne pliki `typowanie_<kod>.py`, `typowanie_<kod>_druga.py`), paczki rownolegle;
wspolne pliki (`normy_kodeksy.py`, `migawka_tj.py`, `werdykty_z3.py`, ten README) scala jedna osoba na koncu. Szacunek ok. 1 h modelu na ustawe,
razem ok. 8 h pracy modelu (ok. 1,5 h zegarowo przy 8 paczkach rownolegle plus scalenie).

**Uwaga o druga lekture.** Drugie typowanie ORD i PRD robila ta sama sesja, ktora zrobila pierwsze (z zachowaniem kolejnosci: losowanie
probki, typowanie z tekstu jednostek, wspolny jest tylko slownik podmiotow). Niezaleznosc jest wiec slabsza niz przy czytelniku z czystym
kontekstem; przy rozszerzeniu druga lekture warto zlecic osobnemu agentowi.

**Wynik pilotow.** ORD: 100 norm, druga lektura 43 normy na 40 przepisach, zgodnosc 86,7 % (4 normy sporne, poza Z3 i Lean), 0 kandydatow Z3.
PRD: 121 norm, druga lektura 43 normy, zgodnosc 95,2 % (2 sporne), 5 kandydatow Z3, wszystkie `pozorna_wyjatek` z dowodem `pozorny_N` w `PlLaw/NormsPRD.lean`.
Pierwotny kandydat `sprzecznosc` w ORD (art. 70 § 8) byl bledem typowania (dwie rozne nazwy faktu dla jednej przeslanki); po poprawce znikl.

**Wynik pilotów PIT, CIT, KPC (Refs #57).** PIT: 114 norm, 0 kandydatów Z3. CIT: 143 normy, 24 kandydatów, wszystkie `pozorna_wyjatek`
(wyjątek zapisany w tym samym punkcie lub w ust. 5b). KPC: 134 normy, 6 kandydatów, wszystkie pozorne. Werdykty: `tools/werdykty_z3.py`.
Id kolejnej normy tego samego przepisu: nowe kody dostają sufiks „~N” (`cit-16-1p8~2`), bo literowy (`…p8b`) kolidował z punktem 8b;
kody starsze (KC, KP, KPA, KK, ORD, PRD) zachowują sufiks literowy (id są w Lean i wynikach), patrz `extract_norms.PREFIKSY_SUFIKS_LITEROWY`.
