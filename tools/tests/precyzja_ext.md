# Precyzja odesłań zewnętrznych (tools/ext_refs.py), Refs #17

Pomiar: `python tools/tests/pomiar_ext.py` na tekstach z `data/html`. Z 1462 tekstów sparsowano 1035
(parsowanie największych kodeksów i ustaw trwa dziesiątki minut; pozostałe 427 – głównie lata 1920–2005 w nazwie pliku
– do dociągnięcia w cache `tools/tests/.cache_parse`). Wnioski dotyczą tych 1035 tekstów.

## Pomiar przed i po

| Miara | Przed | Po |
|---|---|---|
| odesłania tekstowe razem | 2866 | 3574 |
| dopasowane do celu | 2551 | 3259 |
| bez celu (nie ma w metadanych / niejednoznaczne) | 315 | 315 |
| w tym po dacie + tytule | 2551 | 800 |
| w tym przez nawias (Dz. U. ... poz.) – dzu / tj | – | 10 / 1809 |
| w tym po nazwie kodeksu (bez daty) | – | 640 |
| status celu: obowiązujący / uchylony | 2507 / 44 | 3215 / 44 |

Ustalenia:
- `announcementDate` w metadanych to data UCHWALENIA (równa dacie w tytule we wszystkich 3679 ustaw w mocy), a nie
  ogłoszenia (to `promulgation`). Dopasowanie po dacie było więc poprawne; zmiana kodu tego nie dotyka.
- 1809 odesłań ma w nawiasie pozycję tekstu jednolitego; reverse mapa z `references["Inf. o tekście jednolitym"]`
  przekłada ją na akt pierwotny (nowa rozstrzygalność, ale ten sam cel co po dacie – zmienia się pewność, nie wynik).
- 640 nowych odesłań to „Kodeksu cywilnego” itp. bez daty; przyjmowane tylko, gdy rok kodeksu <= rok aktu źródłowego
  (starsze akty odsyłają do poprzednich kodeksów: np. 1984 r. i Kodeks karny z 1969 r. – próbka #35 sprzed poprawki).
- Bez celu zostają: akty uchylone spoza `data/acts` (listy roczników 1918–2009 dopiero się dociągają), daty bez
  pasującego tytułu (np. „Prawo geologiczne” i data „Prawa autorskiego” – poprawnie odrzucone) oraz niejednoznaczne
  daty z kilkoma ustawami „o zmianie…”.

## Próbka PRZED (40 losowych dopasowań, seed 17, stary kod) – ręczna ocena

Trafne: 40/40 (100%).

| # | tekst | metoda | cel | ocena |
|---|---|---|---|---|
| 1 | 1994_406 | data+tytuł | DU/1992/86 – Ustawa z dnia 15 lutego 1992 r. o podatku dochodowym od osób | ok |
| 2 | 2009_1241 | data+tytuł | DU/2003/789 – Ustawa z dnia 28 marca 2003 r. o transporcie kolejowym | ok |
| 3 | 2010_675 | data+tytuł | DU/1990/95 – Ustawa z dnia 8 marca 1990 r. o samorządzie gminnym | ok |
| 4 | 2006_708 | data+tytuł | DU/2002/676 – Ustawa z dnia 24 maja 2002 r. o Agencji Bezpieczeństwa Wewnę | ok |
| 5 | 2010_230 | data+tytuł | DU/1960/168 – Ustawa z dnia 14 czerwca 1960 r. Kodeks postępowania adminis | ok |
| 6 | 2009_1279 | data+tytuł | DU/1994/414 – Ustawa z dnia 7 lipca 1994 r. - Prawo budowlane. | ok |
| 7 | 2007_559 | data+tytuł | DU/1994/36 – Ustawa z dnia 10 grudnia 1993 r. o zaopatrzeniu emerytalnym | ok |
| 8 | 2010_1466 | data+tytuł | DU/2001/1371 – Ustawa z dnia 6 września 2001 r. o transporcie drogowym. | ok |
| 9 | 2009_1317 | data+tytuł | DU/1995/702 – Ustawa z dnia 13 października 1995 r. o zasadach ewidencji i | ok |
| 10 | 2009_1241 | data+tytuł | DU/1995/78 – Ustawa z dnia 3 lutego 1995 r. o ochronie gruntów rolnych i | ok |
| 11 | 2005_1198 | data+tytuł | DU/1999/549 – Ustawa z dnia 21 maja 1999 r. o broni i amunicji. | ok |
| 12 | 2010_675 | data+tytuł | DU/1985/60 – Ustawa z dnia 21 marca 1985 r. o drogach publicznych. | ok |
| 13 | 2010_530 | data+tytuł | DU/2002/1679 – Ustawa z dnia 10 października 2002 r. o minimalnym wynagrodz | ok |
| 14 | 2008_888 | data+tytuł | DU/1997/769 – Ustawa z dnia 20 sierpnia 1997 r. o Krajowym Rejestrze Sądow | ok |
| 15 | 2005_1111 | data+tytuł | DU/1991/493 – Ustawa z dnia 25 października 1991 r. o organizowaniu i prow | ok |
| 16 | 2010_963 | data+tytuł | DU/2003/717 – Ustawa z dnia 27 marca 2003 r. o planowaniu i zagospodarowan | ok |
| 17 | 2009_1708 | data+tytuł | DU/1997/555 – Ustawa z dnia 6 czerwca 1997 r. - Kodeks postępowania karneg | ok |
| 18 | 2009_3 | data+tytuł | DU/2003/789 – Ustawa z dnia 28 marca 2003 r. o transporcie kolejowym | ok |
| 19 | 2008_1227 | data+tytuł | DU/1997/724 – Ustawa z dnia 21 sierpnia 1997 r. o ochronie zwierząt. | ok |
| 20 | 2006_1199 | data+tytuł | DU/1992/86 – Ustawa z dnia 15 lutego 1992 r. o podatku dochodowym od osób | ok |
| 21 | 2006_1847 | data+tytuł | DU/1992/86 – Ustawa z dnia 15 lutego 1992 r. o podatku dochodowym od osób | ok |
| 22 | 2008_1464 | data+tytuł | DU/1996/622 – Ustawa z dnia 13 września 1996 r. o utrzymaniu czystości i p | ok |
| 23 | 2010_675 | data+tytuł | DU/1964/93 – Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny. | ok |
| 24 | 2005_141 | data+tytuł | DU/1997/943 – Ustawa z dnia 4 września 1997 r. o działach administracji rz | ok |
| 25 | 2009_97 | data+tytuł | DU/1990/95 – Ustawa z dnia 8 marca 1990 r. o samorządzie gminnym | ok |
| 26 | 2007_331 | data+tytuł | DU/1997/769 – Ustawa z dnia 20 sierpnia 1997 r. o Krajowym Rejestrze Sądow | ok |
| 27 | 2010_352 | data+tytuł | DU/1991/350 – Ustawa z dnia 26 lipca 1991 r. o podatku dochodowym od osób | ok |
| 28 | 1997_183 | data+tytuł | DU/1982/210 – Ustawa z dnia 16 września 1982 r. Prawo spółdzielcze. | ok |
| 29 | 2010_1131 | data+tytuł | DU/2005/565 – Ustawa z dnia 17 lutego 2005 r. o informatyzacji działalnośc | ok |
| 30 | 2010_620 | data+tytuł | DU/2010/618 – Ustawa z dnia 30 kwietnia 2010 r. o instytutach badawczych | ok |
| 31 | 2009_1540 | data+tytuł | DU/1990/179 – Ustawa z dnia 6 kwietnia 1990 r. o Policji. | ok |
| 32 | 2005_1440 | data+tytuł | DU/1994/627 – Ustawa z dnia 27 października 1994 r. o autostradach płatnyc | ok |
| 33 | 2007_1238 | data+tytuł | DU/1982/230 – Ustawa z dnia 26 października 1982 r. o wychowaniu w trzeźwo | ok |
| 34 | 2004_879 | data+tytuł | DU/1974/141 – Ustawa z dnia 26 czerwca 1974 r. Kodeks pracy. | ok |
| 35 | 2011_1038 | data+tytuł | DU/1997/555 – Ustawa z dnia 6 czerwca 1997 r. - Kodeks postępowania karneg | ok |
| 36 | 2010_857 | data+tytuł | DU/1991/400 – Ustawa z dnia 24 sierpnia 1991 r. o Państwowej Straży Pożarn | ok |
| 37 | 2010_1725 | data+tytuł | DU/1991/350 – Ustawa z dnia 26 lipca 1991 r. o podatku dochodowym od osób | ok |
| 38 | 2007_493 | data+tytuł | DU/2001/18 – Ustawa z dnia 29 listopada 2000 r. Prawo atomowe. | ok |
| 39 | 2009_33 | data+tytuł | DU/1998/887 – Ustawa z dnia 13 października 1998 r. o systemie ubezpieczeń | ok |
| 40 | 2007_410 | data+tytuł | DU/1997/938 – Ustawa z dnia 29 sierpnia 1997 r. o Narodowym Banku Polskim. | ok |

## Próbka PO (40 losowych dopasowań, seed 18, nowy kod, nowa próbka) – ręczna ocena

Trafne: 40/40 (100%; cel >= 95% osiągnięty). Wymóg poprawki: pierwsza próbka PO (seed 17, 943 teksty) wykryła
błąd kodeksu z 1969 r. w tekście z 1984 r. – dodano filtr roku, ponowny pomiar jak wyżej.

| # | tekst | metoda | cel | ocena |
|---|---|---|---|---|
| 1 | 2011_1016 | tj | DU/1991/400 – Ustawa z dnia 24 sierpnia 1991 r. o Państwowej Straży Pożarn | ok |
| 2 | 1964_297 | kodeks | DU/1964/296 – Ustawa z dnia 17 listopada 1964 r. - Kodeks postępowania cyw | ok |
| 3 | 2005_1462 | tj | DU/1997/602 – Ustawa z dnia 20 czerwca 1997 r. - Prawo o ruchu drogowym. | ok |
| 4 | 1997_554 | kodeks | DU/1997/553 – Ustawa z dnia 6 czerwca 1997 r. - Kodeks karny. | ok |
| 5 | 2006_1119 | tj | DU/1994/591 – Ustawa z dnia 29 września 1994 r. o rachunkowości. | ok |
| 6 | 2009_417 | kodeks | DU/1964/93 – Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny. | ok |
| 7 | 2005_1459 | data | DU/1997/741 – Ustawa z dnia 21 sierpnia 1997 r. o gospodarce nieruchomości | ok |
| 8 | 2009_1240 | data | DU/2003/873 – Ustawa z dnia 24 kwietnia 2003 r. o działalności pożytku pub | ok |
| 9 | 1993_602 | tj | DU/1974/117 – Ustawa z dnia 29 maja 1974 r. o zaopatrzeniu inwalidów wojen | ok |
| 10 | 2009_753 | tj | DU/1985/91 – Ustawa z dnia 18 kwietnia 1985 r. o rybactwie śródlądowym. | ok |
| 11 | 2010_619 | data | DU/2010/615 – Ustawa z dnia 30 kwietnia 2010 r. o zasadach finansowania na | ok |
| 12 | 2005_1364 | tj | DU/1994/414 – Ustawa z dnia 7 lipca 1994 r. - Prawo budowlane. | ok |
| 13 | 2011_1038 | data | DU/2011/654 – Ustawa z dnia 15 kwietnia 2011 r. o działalności leczniczej | ok |
| 14 | 2008_1109 | data | DU/1997/939 – Ustawa z dnia 29 sierpnia 1997 r. - Prawo bankowe. | ok |
| 15 | 1991_92 | kodeks | DU/1964/296 – Ustawa z dnia 17 listopada 1964 r. - Kodeks postępowania cyw | ok |
| 16 | 1983_207 | kodeks | DU/1964/93 – Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny. | ok |
| 17 | 2011_1038 | data | DU/1997/555 – Ustawa z dnia 6 czerwca 1997 r. - Kodeks postępowania karneg | ok |
| 18 | 2009_157 | data | DU/1997/753 – Ustawa z dnia 21 sierpnia 1997 r. - Prawo o ustroju sądów wo | ok |
| 19 | 1964_94 | kodeks | DU/1964/93 – Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny. | ok |
| 20 | 2010_230 | tj | DU/1990/95 – Ustawa z dnia 8 marca 1990 r. o samorządzie gminnym | ok |
| 21 | 1991_24 | kodeks | DU/1974/141 – Ustawa z dnia 26 czerwca 1974 r. Kodeks pracy. | ok |
| 22 | 1964_94 | kodeks | DU/1964/93 – Ustawa z dnia 23 kwietnia 1964 r. - Kodeks cywilny. | ok |
| 23 | 2009_1075 | tj | DU/1966/151 – Ustawa z dnia 17 czerwca 1966 r. o postępowaniu egzekucyjnym | ok |
| 24 | 2009_157 | data | DU/1998/1125 – Ustawa z dnia 18 grudnia 1998 r. o pracownikach sądów i prok | ok |
| 25 | 2010_963 | tj | DU/1991/444 – Ustawa z dnia 28 września 1991 r. o lasach. | ok |
| 26 | 1992_84 | tj | DU/1974/117 – Ustawa z dnia 29 maja 1974 r. o zaopatrzeniu inwalidów wojen | ok |
| 27 | 2007_1365 | tj | DU/2001/733 – Ustawa z dnia 21 czerwca 2001 r. o ochronie praw lokatorów, | ok |
| 28 | 2009_741 | tj | DU/1960/168 – Ustawa z dnia 14 czerwca 1960 r. Kodeks postępowania adminis | ok |
| 29 | 2005_202 | data | DU/1997/602 – Ustawa z dnia 20 czerwca 1997 r. - Prawo o ruchu drogowym. | ok |
| 30 | 2007_427 | kodeks | DU/1960/168 – Ustawa z dnia 14 czerwca 1960 r. Kodeks postępowania adminis | ok |
| 31 | 2006_1658 | tj | DU/1982/80 – Ustawa z dnia 26 marca 1982 r. o scalaniu i wymianie gruntów | ok |
| 32 | 2008_1651 | tj | DU/2001/1148 – Ustawa z dnia 24 sierpnia 2001 r - Kodeks postępowania w spr | ok |
| 33 | 2010_226 | tj | DU/1997/484 – Ustawa z dnia 8 maja 1997 r. o poręczeniach i gwarancjach ud | ok |
| 34 | 2010_963 | data | DU/1997/741 – Ustawa z dnia 21 sierpnia 1997 r. o gospodarce nieruchomości | ok |
| 35 | 2011_1094 | tj | DU/1995/243 – Ustawa z dnia 16 marca 1995 r. o zapobieganiu zanieczyszczan | ok |
| 36 | 1996_110 | kodeks | DU/1974/141 – Ustawa z dnia 26 czerwca 1974 r. Kodeks pracy. | ok |
| 37 | 2009_1540 | tj | DU/2000/1099 – Ustawa z dnia 26 października 2000 r. o giełdach towarowych. | ok |
| 38 | 2006_711 | data | DU/1993/34 – Ustawa z dnia 29 grudnia 1992 r. o radiofonii i telewizji. | ok |
| 39 | 2007_427 | tj | DU/1982/80 – Ustawa z dnia 26 marca 1982 r. o scalaniu i wymianie gruntów | ok |
| 40 | 1991_91 | kodeks | DU/1964/296 – Ustawa z dnia 17 listopada 1964 r. - Kodeks postępowania cyw | ok |

Uwaga: sposób oceny – czytanie cytatu i tytułu celu; próbka obejmuje tylko dopasowania (bez celu nie ocenia się
precyzji, tylko pokrycie). Dwa wiersze „kodeks” dla aktów wprowadzających kodeks (1964_94, 1964_297) to odesłania
do kodeksu, który wprowadzają – poprawne.
