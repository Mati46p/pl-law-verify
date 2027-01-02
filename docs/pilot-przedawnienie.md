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

## Czego nie wiadomo

- Czy luka w § 4 jest wadą prawa: nie znaleźliśmy orzeczenia, które ją rozstrzyga. Rozsądny odczyt („nie można przerwać biegu, który się nie zaczął”) ją usuwa.
- Który dzień jest „początkowym dniem terminu” po przerwaniu (art. 12 § 4); model trzyma oba odczyty.
- Model zapisał jeden czytający (model językowy). Prawnik go nie sprawdzał.
- Długości zawieszeń (§ 2, § 6), § 1a, § 1b, § 8 oraz art. 68, 70a i 70e nie są zapisane.

## Kryteria stopu

| Kryterium | Stan 2027-01-02 |
|---|---|
| Co najmniej 10 spraw z kompletem dat, model zgodny z każdą | 1 z 10 (SAOS 517012), zgodna z rozstrzygnięciem; sąd nie podał dokładnej daty |
| Drugi, niezależny zapis tych samych przepisów daje te same wyniki | spełnione dla § 1 i § 4: 3360 z 3360 dat (3000 losowych, 360 brzegowych) przy tym samym odczycie; drugi zapis też robił model |
| Prawnik potwierdza zapis i ocenia lukę w § 4 | nie zrobione |

Jedna niezgodność, której nie tłumaczy jawny parametr odczytu, oznacza błąd zapisu. Jeśli nie da się jej usunąć bez dopasowania modelu do
pojedynczej sprawy, kończymy wątek Lean.

Źródło spraw: lokalny zbiór orzeczeń to w przeszukanej części (370 tys.) wyłącznie sądy powszechne, a baza NSA odrzucała połączenia 2027-01-02.
