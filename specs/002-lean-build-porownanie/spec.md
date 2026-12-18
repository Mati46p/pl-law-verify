# Spec 002 – pełny build Lean i porównanie z lean-us-law (Refs #106)

## Dlaczego

Ostatni pełny `lake build` padł na `INTERNAL PANIC: out of memory` (kod wyjścia 3221225477, czyli 0xC0000005)
przy `[9968/13470] PlLaw.ExtActs.DU_1997_753` (`results/lake.log`, 33 s). Bez zielonego buildu nie ma
uczciwego licznika, a strona „prawo” porównuje nas z lean-us-law jedną mieszaną miarą „jednostki”
(u nas wszystkie jednostki: art., ust., pkt, lit., tiret; u nich sekcje USC i CFR), co zawyża naszą stronę.

## Miara porównania z lean-us-law

Cztery osobne pary, bez sumy i bez jednego wyniku zbiorczego. Każda para ma własną jednostkę i własny wiersz.

| # | Para | Strona PL | Strona lean-us-law | Skąd |
|---|---|---|---|---|
| P1 | najniższa jednostka redakcyjna | artykuły (`.art` w `units` pliku `PlLaw/Acts/DU_*.lean`) | sekcje USC (70418) + CFR (231951) = 302369 | liczone z plików Lean, bez buildu / `data/benchmark_lean_us_law.json` |
| P2 | twierdzenia | linie `theorem ` w plikach aktów | 127630 | jw. |
| P3 | `sorry` | wystąpienia `\bsorry\b` w kodzie (bez komentarzy `--`) w aktach | 1 (górna granica, wlicza komentarze) | jw. |
| P4 | pliki `.lean` | wszystkie `*.lean` w `PlLaw/` | 84152 | jw. |

Zasady:
- Artykuł jest po naszej stronie najbliższym odpowiednikiem sekcji kodeksowej. Ust., pkt, lit. i tiret nie wchodzą do P1.
- Zbiorczy wskaźnik („razem punktów”, średnia, procent) jest zabroniony.
- Brak benchmarku albo katalogu = `brak danych` w komórce, nie zero.
- Liczby PL pochodzą z istniejących plików; żaden z nich nie wymaga `lake build`.

## Wymagania

| # | Wymaganie | Kryterium akceptacji |
|---|---|---|
| W1 | `licznik.json` zawiera `pl.artykuly`, `pl.sorry`, `pl.pliki_lean` i listę `porownanie` (4 pary) | testy `tools/tests/test_prawo_dane.py` |
| W2 | `licznik.html` pokazuje 4 wiersze „miara, PL, lean-us-law” | `tools/tests/test_prawo_html_porownanie.py` |
| W3 | `data/benchmark_lean_us_law.json` opisuje mapowanie par (`pary_porownania`, `pary_opis`) | odczyt pliku |
| W4 | Pełny build przechodzi bez OOM, partiami (plan.md) | `results/lake.log` bez `INTERNAL PANIC`, `build_all.py --times` bez błędów modułów |

## Poza zakresem

Uruchamianie `lake build` w ramach tego issue (robi je osobny przebieg wg plan.md), zmiana generatora Lean,
zmiana liczby twierdzeń.
