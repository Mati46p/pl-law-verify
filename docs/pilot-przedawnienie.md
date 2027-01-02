# Pilot: przedawnienie podatku (Ordynacja podatkowa, art. 70)

Decyzja właściciela 2027-01-02: zamiast kolejnych twierdzeń o numerach przepisów jeden wycinek prawa, który liczy.
Powód: z 65 dowiedzionych znalezisk w próbce 11 było prawdziwymi wadami (`docs/raporty/kontrola-100-znalezisk.html`, tabela 2: odesłania 5 + 6, luki 0).
Model: `Pilot/Przedawnienie.lean`.

## Co jest dowiedzione

| Twierdzenie | Znaczenie |
|---|---|
| `egzekucja_przed_startem_nie_wydluza` | Przy literalnym § 4 środek egzekucyjny z roku płatności (przed 31 grudnia) nigdy nie wydłuża terminu, a zastosowany przed 30 grudnia zawsze go skraca (`egzekucja_przed_startem_skraca`). § 3a reguluje taki przypadek dla upadłości, dla egzekucji przepisu nie ma. |
| `upadlosc_w_roku_platnosci_nie_wydluza` | § 3a wprost daje ten sam skutek, gdy upadłość skończy się w roku płatności, przed 31 grudnia: termin nie jest dłuższy niż z § 1. |
| `przerwania_bez_granicy` | Środek egzekucyjny raz w roku przesuwa koniec o rok bez końca: § 4 nie ma górnej granicy łącznego czasu. |
| `spor_tylko_o_zarzadzenie` | Odczyt § 7 „po numerze” i „po treści” różni się tylko dla zarządzenia zabezpieczenia (§ 6 pkt 4). |

Ostatni punkt odtwarza spór z uchwały NSA III FPS 4/24. Uchwała była znana przed zapisaniem modelu, więc to nie jest samodzielne wykrycie. Treść uchwały znamy z omówienia prasowego.

## Zderzenie z orzecznictwem

Trzy twierdzenia trafiają w spory, które sądy naprawdę rozstrzygały. Żaden nie jest nowym odkryciem.

| Twierdzenie | Orzecznictwo |
|---|---|
| `egzekucja_przed_startem_skraca` | WSA w Warszawie, 14.09.2012 (`hf-pl-nsa-29716-data_22`): przerwanie przed startem biegu prowadziłoby do przedawnienia wcześniejszego niż z § 1, więc bieg „nie został przerwany”. Tak samo WSA w Warszawie 2.12.2009. To odczyt `bezSkutku`; luka w § 4 jest więc domykana wykładnią. |
| `przerwania_bez_granicy` | TK, P 26/10 (za cytatem w wyroku z 14.09.2012): brak końcowego terminu jest zgodny z art. 2 Konstytucji. |
| `spor_tylko_o_zarzadzenie` | NSA, III FPS 4/24 (za omówieniem prasowym). |

**Dzień końcowy po przerwaniu.** Art. 12 § 4 nie rozstrzyga, który dzień jest początkowy, i w orzeczeniach widać oba sposoby liczenia.
58 różnych par dat z 64 orzeczeń (`results/pilot_sprawy.json`), policzone w `Pilot/Sprawy.lean`:

| Wynik | Par |
|---|---:|
| 5 lat od dnia po zdarzeniu (`dzienNastepny`) | 40 |
| 5 lat od dnia zdarzenia (`dzienZdarzenia`), o dzień krócej | 14 |
| żaden z odczytów | 4 |

Cztery niewyjaśnione pary sprawdzone w tekstach orzeczeń:

| Koniec | Kto liczył | Wyjaśnienie |
|---|---|---|
| 4.05.2018 | organ, przyjęte przez WSA w Gdańsku | 3 maja to dzień wolny; powód podany wprost |
| 2.11.2010 | strona, przyjęte przez WSA w Warszawie | 1 listopada to dzień wolny; data pasuje, powodu w tekście nie ma |
| 25.09.2015 | organ | brak: 24.09.2015 był czwartkiem; wygląda na błąd rachunku o dzień |
| 13.10.2015 | organ | brak: nawet z przesunięciem z niedzieli wychodzi 12.10.2015; WSA w innym miejscu liczył bieg od innej daty |

**Brak w modelu:** przesunięcie z dnia wolnego (art. 12 § 5). Przepis mówi o terminie „do wykonania czynności”, więc nie jest pewne, czy
obejmuje przedawnienie. W zbiorze pasuje do 2 par, a w 5 innych koniec wypadł w dzień wolny i nikt go nie przesunął. To trzecie miejsce
niejasne; w modelu powinno być osobnym parametrem.

Wyciąg jest automatyczny, z próby 1,01 mln wierszy, a datę liczył sąd, organ albo strona. Liczb nie można czytać jako linii orzeczniczej.

## Czego nie wiadomo

- Który dzień jest „początkowym dniem terminu” po przerwaniu (art. 12 § 4); model trzyma oba odczyty, a orzeczenia są podzielone.
- Model zapisał jeden czytający (model językowy). Prawnik go nie sprawdzał.
- Długości zawieszeń (§ 2, § 6), § 1a, § 1b, § 8 oraz art. 68, 70a i 70e nie są zapisane.

## Kryteria stopu

| Kryterium | Stan 2027-01-02 |
|---|---|
| Co najmniej 10 spraw z kompletem dat, model zgodny z każdą | 54 z 58 zgodne; 2 dalsze po dodaniu art. 12 § 5 (jeszcze nie w Lean); 2 to rachunki organu bez wyjaśnienia. Warunek dosłownie **niespełniony** |
| Drugi, niezależny zapis tych samych przepisów daje te same wyniki | spełnione dla § 1 i § 4: 3360 z 3360 dat (3000 losowych, 360 brzegowych) przy tym samym odczycie; drugi zapis też robił model |
| Prawnik potwierdza zapis | nie zrobione |

Jedna niezgodność, której nie tłumaczy jawny parametr odczytu, oznacza błąd zapisu. Jeśli nie da się jej usunąć bez dopasowania modelu do
pojedynczej sprawy, kończymy wątek Lean.

Źródło spraw: lokalny zbiór overthelex/pl-court-decisions (ok. 1,8 mln orzeczeń sądów administracyjnych), wyciąg `tools/pilot_sprawy.py`.
