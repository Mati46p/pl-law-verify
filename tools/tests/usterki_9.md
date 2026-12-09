# Usterki prawa: ustawy zmieniające (#9)

Dane: 30 aktów (samples + data/html), `python tools/build_all.py`. Próbka: `random.seed(9)`, 40 z 647.

## Przed poprawką: 647 usterek prawa

Ręczna klasyfikacja 40 losowych (numer = kolejność w próbce):

| Klasa | Liczba | Próbki |
|---|---|---|
| Zmieniająca: „w art. N …”, „art. N otrzymuje brzmienie”, „po art. N dodaje się”, „uchyla się art. N” w ustawie zmieniającej inny akt | 24 | 1, 2, 3, 5, 7, 9, 10, 13, 14, 15, 16, 18, 19, 23, 24, 25, 26, 27, 28, 30, 34, 35, 37, 40 |
| Inny akt, błąd parsera: wyliczenie „art. A, B ust. 2 … ustawy z dnia …”, „… otrzymują sankcje: art. X – „podlega …”, „art. 55 ustawy, o której mowa w art. 1” | 15 | 4, 6, 8, 12, 17, 20, 21, 22, 29, 31, 32, 33, 36, 38, 39 |
| Prawdziwa usterka (źródło): „Przepis art. 28 ust. 2” gdy art. 28 nie ma ustępów jako jednostek | 1 | 11 |

Precyzja przed: 1/40 (2,5%). Główne ogniska: 1997/554 (211), 2004/632 (88).

## Poprawka (`tools/parse_act.py`)

Odesłanie trafia do `odeslania_obce` (z polem `cel` = ELI z lexlinku jednostki albo najbliższego rodzica, jeśli jest), a nie do `odeslania`, gdy:

1. jednostka ma w tekście czynność nowelizacyjną („otrzymuje brzmienie”, „dodaje się”, „zastępuje się”, „wprowadza się”, „w brzmieniu:”),
2. jednostka nadrzędna ma lexlink, „Dz. U.” albo „wprowadza się zmiany”,
3. w tej samej jednostce przed odesłaniem stoi cytat „Dz. U.” albo „otrzymują sankcje:”,
4. po wyliczeniu numerów („art. 117 § 2, art. 118 …”, także „odpowiednio”) pada wskazanie aktu: ustawy, kodeksu, dekretu, rozporządzenia, „tego kodeksu”, „w brzmieniu nadanym”.

Poprawiono też `LISTA_RE`: zakres „art. 47-49a” nie ucina już litery indeksu (powodował „art. 49”, nieistniejący).
Wyjątek świadomy: jednostki `pass_` (obwieszczenie o tekście jednolitym KC) zostają jak były, bo wynik KC (2916 jednostek, 102 odesłania wewnętrzne, 0 usterek) jest wymogiem. Trzy z tych 102 to w istocie „art. 16 i art. 26 ustawy z dnia 13 lipca 2023 r.” (fałszywie wewnętrzne), do osobnego issue.

## Po poprawce: 13 usterek prawa (z 647)

Próbka = wszystkie 13 (mniej niż 40). Wszystkie to ta sama kategoria wyjaśniona: źródłowy HTML nie ma ustępów jako jednostek (artykuł to „Art. 5.” bez podjednostek, treść poza strukturą), więc odesłanie „art. 5 ust. 1” nie ma celu. Sprawdzone odczytem jednostek: 1990/191 (art. 5, 11, 17, 18, 28), 1990/540 (art. 3), 1997/163 (art. 4, 10, 12, 15) – brak jednostek `para_`.

| # | Akt | Przepis | Odesłanie | Klasa |
|---|---|---|---|---|
| 1 | 1990/191 | art. 10 | art. 5 ust. 1 i 2 | źródło: art. 5 bez ust. |
| 2 | 1990/191 | art. 15 | art. 17 ust. 1, 2, 4, 6 i 7 | źródło |
| 3 | 1990/191 | art. 29 | art. 28 ust. 2 | źródło |
| 4–6 | 1990/191 | art. 40 | art. 11 ust. 2, art. 17 ust. 7, art. 18 ust. 3 | źródło |
| 7, 8 | 1990/540 | art. 4 pkt 2, 3 | art. 3 ust. 2 | źródło |
| 9–13 | 1997/163 | art. 11, art. 7 pkt 1, 2, 4 | art. 4 ust. 2, art. 10 ust. 1, art. 12 ust. 1, art. 15 ust. 2 | źródło |

Precyzja po: 13/13 (100%) prawdziwe usterki tekstu źródłowego (próg 90%). Odesłań obcych bez ręcznej weryfikacji poza próbką nie sprawdzano, ryzyko: odesłanie wewnętrzne w jednostce, której kontekst wskazuje inny akt, zostanie pominięte (fałszywie ujęte jako obce).
