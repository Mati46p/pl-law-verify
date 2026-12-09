# Odesłania do uchylonych jednostek (#13)

Jednostka uchylona: cały jej tekst to numer i "(uchylony/uchylona/uchylone)" (`parse_act.UCHYLONA_RE`).
Uchylone są też jednostki podrzędne wobec uchylonej (prefiks adresu).

## Wynik na danych

| Zbiór | Jednostki uchylone | Odesłania wewn. | Odesłania do uchylonych |
|---|---|---|---|
| KC (samples/2024_1061.html) | 141 (98 artykułów) | 99 | 0 |
| data/html, 50 aktów < 500 KB zawierających "uchylon" | 0 | – | 0 |

Oznaczenia "(uchylony)" występują w danych tylko w KC; w pozostałych aktach "uchylon" to zwykły tekst
("uchylone przepisy", "uchylono lub zmieniono"). Pełny zbiór (1380 aktów) liczył się > 25 min,
więc zakres ograniczono do samples i aktów < 500 KB.

## Próbka 15 nowych usterek

Nie do wykonania: nowych usterek na realnych danych jest 0 (sprawdzone niezależnie: odesłania
z `odeslania` porównane z adresami uchylonych jednostek, także na poziomie samego artykułu).
Precyzji nie da się oszacować na pustym zbiorze. Detektor sprawdzono na przypadku syntetycznym
(`test_gen.test_odeslanie_do_uchylonego`) oraz przez kompilację jądra Lean wygenerowanego aktu
z niepustym `deadFaults` (`dead_faults` i `refs_live_except_faults` przechodzą `decide +kernel`).
