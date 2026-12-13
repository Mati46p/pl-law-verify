# Diagnostyka skali (#16)

Dane: `results/diagnostics.json` (generuje `tools/diagnose.py`, seed 16), werdykty: `results/werdykty_usterek.json`.
Zbiór: 1547 tekstów w `data/html` w chwili pomiaru (docelowo 3688 aktów).

## Faza Lean: wstrzymana
Pomiar Lean wykonano przed poleceniem pauzy (próbka 200 aktów). Po odwołaniu pauzy nie trzeba go powtarzać,
chyba że zmieni się generator albo `Basic.lean`. Dalszych uruchomień `lake`/`lean` nie było.

## Parser i generator (1547 tekstów, limit 60 s na akt)
- Suma: 197 632 jednostek, 22 334 odesłań wewnętrznych, czas parsowania p50 0,02 s, p95 0,22 s.
- **Wywrotki z wyjątkiem: 0.** Generator także bez wyjątków.
- **Timeouty (17, ponad 60 s w parserze):** 1997_555, 1997_602, 1997_738, 1997_926, 1998_668, 1999_930,
  2001_1148, 2001_459, 2001_877, 2002_220, 2005_1485, 2005_1539, 2006_1592, 2008_1505, 2008_1570, 2009_666,
  2010_523 (to duże akty; naprawia je zadanie #20). Nie wchodzą do statystyk usterek ani Lean.
- **Akty bez jednostek (11):** 1947_78, 1950_139, 1950_325, 1952_309, 1956_188, 1956_245, 1956_57, 1969_151,
  2005_1538, 2007_49, 2009_145.

## Usterki
Usterki źródła (parser): `id_zdublowany` 180, `pkt_bez_numeru` 72, `brak_tekstu` 11.

Usterki prawa: 1464 (jedyny rodzaj: odesłanie do nieistniejącej jednostki). 20 aktów z największą liczbą
(usterki / odesłania): 1997_553 (240/240), 1997_557 (127/127), 2001_1085 (49/68), 2004_622 (43/78),
2005_551 (31/95), 2002_1661 (29/56), 2001_1438 (27/38), 2010_1395 (26/43), 1964_94 (24/24),
2004_1291 (23/56), 2001_1382 (20/38), 2004_963 (20/49), 1971_114 (19/19), 2005_1361 (19/34),
2008_730 (19/55), 1993_127 (17/52), 1986_126 (16/29), 1998_756 (16/17), 2000_443 (16/30), 2001_961 (16/28).
Akty z usterkami = odesłań w proporcji 100% (1997_553, 1997_557, 1964_94, 1971_114) to sygnał systemowy, nie prawa. Takie odesłania (>= 90% aktu w nieistniejące, min. 5; zdublowane id; akt bez jednostek) dostają status AMBIGUOUS: wada parsera, nie błąd prawa, bez twierdzeń Lean (#66).

## Werdykt na 20 losowych usterek prawa (seed 16)
**Prawdziwych: 0/20. Błędów parsera: 20/20.** Typy (do naprawy, od najczęstszego):

| Typ błędu parsera | Liczba | Przykład |
|---|---|---|
| Akt obcy wskazany nazwą po odesłaniu ("art. 509 Kodeksu postępowania...", "art. 118 ust. 2 Konstytucji", "art. 76a Ordynacji podatkowej") | 9 | 1998_717, 2003_507, 2008_894 |
| Akt zmieniany/wprowadzany wskazany pośrednio ("ustawy, o której mowa w art. 1", przepisy wprowadzające, tekst nowelizacji) | 5 | 2008_1546, 2009_286, 1964_94, 2001_1085, 2001_1382 |
| Cel istnieje w HTML, a mimo to usterka (zakres "art. 180-195", "art. 96" w KKW) | 2 | 1997_557 |
| Paragrafy `§` (KK, KKW, KPA) nieobsługiwane jako jednostki | 2 | 1997_557 art. 24 § 2; 1998_887 |
| Traktat/akt UE ("art. 87 i 88 Traktatu WE") | 1 | 2004_1291 |
| Lista kontynuowana po nazwie aktu ("art. 35 § 1 Kodeksu karnego oraz art. 53..., art. 60, 62 i 63") | 1 | 1997_557 |

Wniosek: reguła "odeslanie_do_nieistniejacej_jednostki" produkuje szum; prawie wszystkie usterki to odesłania
do innych aktów. Priorytety: (1) rozpoznawanie aktu obcego po nazwie po odesłaniu i w wyliczeniach,
(2) akty zmieniające i wprowadzające, (3) `§`, (4) diagnoza 1997_557 (cel istnieje w HTML).

## Lean (próbka 100 największych + 100 losowych, `lake env lean`, 4 procesy równolegle)
Czas jednego pliku (z startem i importem `Basic`):

| Grupa | p50 | p95 | max | średnia |
|---|---|---|---|---|
| 100 największych (po rozmiarze Lean) | 10,1 s | 33,9 s | 219,7 s | 19,3 s |
| 100 losowych | 2,9 s | 6,1 s | 8,0 s | 3,2 s |
| razem 200 | 6,1 s | 22,8 s | 219,7 s | 11,2 s |

- Ściana próbki: 562 s przy 4 procesach. Pamięć: niezmierzona (brak `psutil`).
- Najcięższe: 2009_1240 (220 s), 2001_627 (216 s, solo 187 s), 2011_112 (192 s), 2000_1037 (186 s); czas rośnie
  szybciej niż liniowo z liczbą jednostek (`decide +kernel`).
- 5 plików zakończyło się kodem 1 bez komunikatu przy 4 równoległych (2001_627, 2011_112, 2000_1037,
  2009_1240, 2004_1546); 2001_627 i 2004_1546 solo przechodzą (rc 0). Podejrzenie: zasoby przy równoległości,
  przyczyny nie ustalono.
- **Ekstrapolacja pełnego zbioru (3688 aktów):** tylko losowe (3,2 s): ok. 3,3 h CPU. Z poprawką na ogon
  (6,6% aktów po 19 s, reszta 3,2 s, średnia 4,3 s): ok. 4,4 h CPU, czyli ok. 65 min zegarowo przy 4 równoległych
  modułach (`lake build -j4`). Bez ponad 17 aktów z timeoutem parsera i bez dużych aktów, które dopiero się dołożą.
