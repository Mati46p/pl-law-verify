# Wydajnosc parsera (#20)

Przyczyna: `OGON_AKTU_RE` (prefiks `(...)*` z nakladajacymi sie alternatywami: cyfry dzielone na wiele iteracji) – katastrofalny backtracking na dlugich wyliczeniach numerow. Poprawka: `(?!\d)` po tokenie liczby (ten sam jezyk, jedna sciezka dopasowania).

Pomiar: 1555 plikow po poprawce, wszystkie < 20 s (po poprawce najwolniejsze ok. 0,6 s, KC 0,66 s). Przed: tylko 10 najwiekszych/podejrzanych plikow (timeout 120 s; pelny pomiar przed zmiana pominiety ze wzgledu na obciazenie sprzetu). 2 procesy rownolegle.

| plik | przed [s] | po [s] |
|---|---|---|
| 1997_555.html | >120 (timeout) | 0.41 |
| 1998_668.html | >120 (timeout) | 0.5 |
| 2008_1505.html | >120 (timeout) | 0.41 |
| 2001_627.html | 4.95 | 0.57 |
| 2000_1037.html | 0.6 | 0.58 |
| 1964_296.html | 0.58 | 0.53 |
| 2011_112.html | 0.56 | 0.56 |
| 1995_433.html | 0.25 | 0.19 |
| 1995_426.html | 0.16 | 0.14 |
| 1995_473.html | 0.16 | 0.14 |
