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
