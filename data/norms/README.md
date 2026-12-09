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

## Klasy kandydatów (`results/norm_candidates.json`)

- `sprzecznosc`: obie normy stosują się naraz, nic ich nie rozdziela.
- `pozorna_lex_specialis`: konflikt znika po uwzględnieniu relacji szczegółowa/ogólna. Relację daje pole
  `szczegolna_wobec`, a gdy go brak, reguła automatyczna: warunki normy A to ścisły nadzbiór warunków normy B
  (ta sama czynność i podmiot) – A jest szczególna wobec B. Pole wzajemne (A↔B) wyłącza regułę.
- `pozorna_wyjatek`: konflikt znosi wyjątek z `wyjatki_od`.

W Lean (`PlLaw/NormsKC.lean`) klasa `sprzecznosc` ma twierdzenia `konflikt_N`/`konfliktPelny_N`, klasy pozorne
`konfliktSurowy_N` (konflikt bez wyłączeń ma świadka) i `pozorny_N` (z wyłączeniem konfliktu nie ma, `decide`).
