# Precyzja usterek prawa (#21)

Zbiór: 1603 tekstów `data/html` w chwili pomiaru (diagnose.py --bez-lean: 3 usterki; wcześniejszy pomiar 1555 tekstów: 1774 przed, 3 po). Przed: 1774 usterek prawa (kod z `main`, 6ba84c2; w docs/diagnostyka.md
1464 na 1547 tekstach bez 17 timeoutów). Po: 3.

## Co naprawiono (przyczyny)
- Id z segmentem `none_` (KK, KKW, KPC: "none_-chpt_I-arti_1") gen_lean uznawał za jednostki bez numeru, więc
  cały akt był usterką (1997_553: 240/240). Segment usuwany w parserze. To był typ 3 (cel istnieje, a jest usterka).
- Akt obcy po nazwie (Kodeks…, Konstytucja, Ordynacja, Traktat, Konwencja, rozporządzenie, dyrektywa…), także po
  całej liście numerów, po indeksie górnym bez spacji ("art. 77^4Kodeksu"), z "§", "lit. c)", "tiret", "zdanie".
  Nazwa przed odesłaniem ("przepisy Kodeksu X, z wyjątkiem art. 737") i "w zakresie dotyczącym art.".
  `cel` z nazwy: ELI ze słownika tytułów `data/acts` (np. DU/1997/555) albo etykieta Konstytucja/Traktat/Konwencja.
- Akt pośredni: "ustawy, o której mowa / wymienionej / uchylanej w art. 1" w jednostce lub nadrzędnej.
- Indeks "art. 241^25a", zakres procentowy "art. 60 - 0,3%" (nie artykuł), ustęp "(1)" zapisany jako pint_(1,
  "art. X ust. 1" w artykule bez numerowanych ustępów (= cały artykuł).
- Brak celu + (przepisy końcowe | w jednostce pada inny akt | pierwszy artykuł aktu to nowelizacja albo numer artykułu
  pada w jego zmianach cudzego aktu) => `odeslania_obce` z `powod: brak_celu:...`. Świadomy kompromis: w takich
  jednostkach prawdziwa literówka we własnym odesłaniu zostanie ukryta.

## Pozostałe 3 usterki: werdykt
| Akt | Odesłanie | Werdykt |
|---|---|---|
| 2006_1700 art. 11 ust. 3 | "art. 10 pkt 1" | prawdziwa (pominięty ustęp; art. 10 ust. 1 pkt 1 istnieje) |
| 2009_1240 art. 178 ust. 1 | "art. 377 ust. 1" | prawdziwa (akt ma 297 artykułów) |
| 2010_1228 art. 68 ust. 2 | "art. 67 ust. 1" | usterka źródła (w HTML brak art. 67: 66, 68) |

3/3 prawdziwe lub wyjaśnione.

## Próbka 40 (seed 21) z 157 odesłań przeniesionych heurystykami "brak celu"
(próbka z pozostałych 3 usterek jest mniejsza niż 40, więc oceniono ten zbiór: ryzyko to fałszywe ukrycie usterki)

Werdykt: 39/40 faktycznie dotyczy innego aktu (obce poprawnie), 1 niepewne. Przeniesienia: inny_akt 130,
nowela 22, koncowe 5. Zestawienie: akt zmieniający i wprowadzający z numerami artykułów zmienianej ustawy
(2001_961, 1998_756, 1993_127, 1993_648, 2006_1589, 1964_94, 2001_1194), przepisy wykonawcze "wydane na podstawie
art." (2006_551), traktat (2010_1395), KK/KPA po nazwie w dalszej części zdania (2006_708, 2006_1592, 1984_192),
"ustawy wymienionej w art. 1" (1993_646, 2001_635, 2001_1509), "powołana ustawa" (2000_136), kodeks pracy
(1991_6, 2000_70, 2003_1143, 2009_666, 2008_1058). Niepewne: 1936_282 art. 90 -> "art. 88 ust. 2" (Prawo wekslowe,
art. 88 istnieje bez ustępów). W trakcie iteracji dwa trafienia ukrywane regułą "samo otrzymuje brzmienie w akcie"
(2008_1570 art. 17 ust. 9 pkt 2 – prawdziwa; 2010_1228) – regułę zawężono do aktów nowelizujących.

## Prawdziwe usterki (cytaty)
- 2009_1240 art. 178 ust. 1: "okoliczności, o których mowa w art. 377 ust. 1, dotyczących wydatkowania środków…"
- 2006_1700 art. 11 ust. 3: "określonych w przepisach wydanych na podstawie art. 10 pkt 1" (art. 10 ma tylko ust. 1 pkt 1-2)
- (ukryta heurystyką, znana z ręcznego przeglądu) 2008_1570 art. 46 ust. 3: "inne osoby niż określone na podstawie art. 17 ust. 9 pkt 2" (pkt 1-8 są w ust. 10)
