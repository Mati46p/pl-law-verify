/-!
# Pilot: przedawnienie zobowiązania podatkowego (Ordynacja podatkowa, art. 70)

Zakres etapu 1: § 1 (5 lat od końca roku), § 3 i § 3a (upadłość), § 4 (środek egzekucyjny) oraz
przypisanie końca zawieszenia (§ 7) do jego przyczyny (§ 6). Długości zawieszeń nie są liczone.
Tekst: `samples/ord_tj_art66-72.html`; art. 12 § 4 z tekstu ujednoliconego na 2026-12-19.

Lean sprawdza skutki tego zapisu. Nie sprawdza, czy zapis wiernie oddaje ustawę: każda definicja ma
obok cytat, a miejsca, w których tekst dopuszcza dwa odczyty, są parametrem, nie cichym wyborem.
-/

namespace Pilot.Przedawnienie

/-- Data kalendarzowa. -/
structure Data where
  r : Nat
  m : Nat
  d : Nat
  deriving Repr, DecidableEq

def przestepny (r : Nat) : Bool := (r % 4 == 0 && r % 100 != 0) || r % 400 == 0

def dniMiesiaca (r m : Nat) : Nat :=
  if m = 2 then (if przestepny r then 29 else 28)
  else if m = 4 ∨ m = 6 ∨ m = 9 ∨ m = 11 then 30 else 31

def Data.ok (x : Data) : Prop := 1 ≤ x.m ∧ x.m ≤ 12 ∧ 1 ≤ x.d ∧ x.d ≤ dniMiesiaca x.r x.m

/-- Numer porządkowy: zachowuje kolejność dat (miesiąc ≤ 12, dzień ≤ 31). Nie mierzy odległości w dniach. -/
def Data.nr (x : Data) : Nat := x.r * 10000 + x.m * 100 + x.d

def nastepny (x : Data) : Data :=
  if x.d < dniMiesiaca x.r x.m then ⟨x.r, x.m, x.d + 1⟩
  else if x.m < 12 then ⟨x.r, x.m + 1, 1⟩
  else ⟨x.r + 1, 1, 1⟩

/-- Art. 12 § 4: termin w latach kończy się z upływem dnia, który „odpowiada początkowemu dniowi
terminu, a gdyby takiego dnia w ostatnim roku nie było – w dniu, który poprzedzałby bezpośrednio ten dzień”. -/
def plusLat (n : Nat) (x : Data) : Data :=
  if x.m = 2 ∧ x.d = 29 ∧ przestepny (x.r + n) = false then ⟨x.r + n, 2, 28⟩ else ⟨x.r + n, x.m, x.d⟩

/-- Dzień początkowy przy „biegnie na nowo od dnia następującego po dniu X”. Tekst nie mówi, który dzień
jest „początkowym dniem terminu” z art. 12 § 4, więc oba odczyty są jawne. -/
inductive Poczatek where
  | dzienNastepny
  | dzienZdarzenia
  deriving Repr, DecidableEq

def dzienPoczatkowy : Poczatek → Data → Data
  | .dzienNastepny, x => nastepny x
  | .dzienZdarzenia, x => x

/-- § 1: „z upływem 5 lat, licząc od końca roku kalendarzowego, w którym upłynął termin płatności podatku”. -/
def koniecPodstawowy (platnosc : Data) : Data := plusLat 5 ⟨platnosc.r, 12, 31⟩

/-- § 3, § 3a, § 4: termin liczony na nowo po zdarzeniu. -/
def koniecOdNowa (p : Poczatek) (zdarzenie : Data) : Data := plusLat 5 (dzienPoczatkowy p zdarzenie)

/-- Co robi środek egzekucyjny zastosowany, zanim bieg się rozpoczął. § 3a rozstrzyga to dla upadłości,
dla § 4 takiego przepisu nie ma. -/
inductive PrzedStartem where
  /-- literalnie: po środku egzekucyjnym termin biegnie na nowo od następnego dnia -/
  | liczyOdNowa
  /-- nie da się przerwać biegu, który się nie rozpoczął; zostaje termin z § 1 -/
  | bezSkutku
  deriving Repr, DecidableEq

/-- Koniec terminu po jednym środku egzekucyjnym (§ 4), o którym podatnika zawiadomiono. Środek po
upływie terminu niczego nie przerywa. -/
def koniecPoEgzekucji (w : PrzedStartem) (p : Poczatek) (platnosc srodek : Data) : Data :=
  if srodek.r ≤ platnosc.r ∧ w = .bezSkutku then koniecPodstawowy platnosc
  else if (koniecPodstawowy platnosc).nr < srodek.nr then koniecPodstawowy platnosc
  else koniecOdNowa p srodek

/-- Koniec terminu po kolejnych środkach egzekucyjnych, podanych w kolejności dat (model kolejności nie
sprawdza, ani tego, że środek jest po terminie płatności). Środek po upływie terminu niczego nie zmienia. -/
def koniecPoWielu (w : PrzedStartem) (p : Poczatek) (platnosc : Data) (srodki : List Data) : Data :=
  srodki.foldl (fun koniec s =>
    if s.r ≤ platnosc.r ∧ w = .bezSkutku then koniec
    else if koniec.nr < s.nr then koniec
    else koniecOdNowa p s) (koniecPodstawowy platnosc)

/-! ## Twierdzenia ogólne (dla każdej daty, nie dla przykładów) -/

theorem dniMiesiaca_le (r m : Nat) : dniMiesiaca r m ≤ 31 := by
  unfold dniMiesiaca; repeat' split
  all_goals omega

theorem koniecPodstawowy_eq (x : Data) : koniecPodstawowy x = ⟨x.r + 5, 12, 31⟩ := by
  simp [koniecPodstawowy, plusLat]

theorem plusLat_nr_le (n : Nat) (x : Data) : (plusLat n x).nr ≤ x.nr + n * 10000 := by
  unfold plusLat Data.nr; split
  · rename_i h; obtain ⟨h1, h2, _⟩ := h; simp only [h1, h2]; omega
  · simp only; omega

theorem nastepny_nr_w_roku (x : Data) (h : x.ok) (g : x.nr < x.r * 10000 + 1231) :
    (nastepny x).nr ≤ x.r * 10000 + 1231 := by
  have hd := dniMiesiaca_le x.r x.m
  obtain ⟨_, h2, _, h4⟩ := h
  have h12 : x.m = 12 → dniMiesiaca x.r x.m = 31 := by intro e; simp [dniMiesiaca, e]
  unfold nastepny Data.nr at *
  split
  · simp only; omega
  · split
    · simp only; omega
    · have e : x.m = 12 := by omega
      have := h12 e
      omega

/-- **Skrócenie.** Przy odczycie literalnym środek egzekucyjny zastosowany w roku płatności, przed
31 grudnia, nigdy nie wydłuża terminu względem § 1, niezależnie od sposobu liczenia dnia początkowego. -/
theorem egzekucja_przed_startem_nie_wydluza (p : Poczatek) (platnosc srodek : Data)
    (hs : srodek.ok) (hr : srodek.r = platnosc.r) (hg : srodek.nr < srodek.r * 10000 + 1231) :
    (koniecPoEgzekucji .liczyOdNowa p platnosc srodek).nr ≤ (koniecPodstawowy platnosc).nr := by
  have hb : (koniecPodstawowy platnosc).nr = platnosc.r * 10000 + 51231 := by
    rw [koniecPodstawowy_eq]; simp only [Data.nr]; omega
  have hn := nastepny_nr_w_roku srodek hs hg
  have a1 := plusLat_nr_le 5 srodek
  have a2 := plusLat_nr_le 5 (nastepny srodek)
  unfold koniecPoEgzekucji
  simp only [reduceCtorEq, and_false, ite_false]
  split
  · exact Nat.le_refl _
  · cases p <;> simp only [koniecOdNowa, dzienPoczatkowy] <;> omega

/-- Ten sam skutek wprost w § 3a: upadłość zakończona w roku płatności, przed 31 grudnia, daje koniec
terminu nie późniejszy niż § 1 (bieg „rozpoczyna się od dnia następującego po dniu uprawomocnienia”). -/
theorem upadlosc_w_roku_platnosci_nie_wydluza (p : Poczatek) (platnosc zakonczenie : Data)
    (hs : zakonczenie.ok) (hr : zakonczenie.r = platnosc.r)
    (hg : zakonczenie.nr < zakonczenie.r * 10000 + 1231) :
    (koniecOdNowa p zakonczenie).nr ≤ (koniecPodstawowy platnosc).nr := by
  have hb : (koniecPodstawowy platnosc).nr = platnosc.r * 10000 + 51231 := by
    rw [koniecPodstawowy_eq]; simp only [Data.nr]; omega
  have hn := nastepny_nr_w_roku zakonczenie hs hg
  have a1 := plusLat_nr_le 5 zakonczenie
  have a2 := plusLat_nr_le 5 (nastepny zakonczenie)
  cases p <;> simp only [koniecOdNowa, dzienPoczatkowy] <;> omega

theorem nastepny_nr_przed_30 (x : Data) (h : x.ok) (g : x.nr < x.r * 10000 + 1230) :
    (nastepny x).nr ≤ x.r * 10000 + 1230 := by
  have hd := dniMiesiaca_le x.r x.m
  obtain ⟨_, h2, _, h4⟩ := h
  have h12 : x.m = 12 → dniMiesiaca x.r x.m = 31 := by intro e; simp [dniMiesiaca, e]
  unfold nastepny Data.nr at *
  split
  · simp only; omega
  · split
    · simp only; omega
    · have e : x.m = 12 := by omega
      have := h12 e
      omega

/-- Środek z roku płatności zastosowany przed 30 grudnia przy odczycie literalnym termin **skraca**. -/
theorem egzekucja_przed_startem_skraca (p : Poczatek) (platnosc srodek : Data)
    (hs : srodek.ok) (hr : srodek.r = platnosc.r) (hg : srodek.nr < srodek.r * 10000 + 1230) :
    (koniecPoEgzekucji .liczyOdNowa p platnosc srodek).nr < (koniecPodstawowy platnosc).nr := by
  have hb : (koniecPodstawowy platnosc).nr = platnosc.r * 10000 + 51231 := by
    rw [koniecPodstawowy_eq]; simp only [Data.nr]; omega
  have hn := nastepny_nr_przed_30 srodek hs hg
  have a1 := plusLat_nr_le 5 srodek
  have a2 := plusLat_nr_le 5 (nastepny srodek)
  unfold koniecPoEgzekucji
  simp only [reduceCtorEq, and_false, ite_false]
  split
  · omega
  · cases p <;> simp only [koniecOdNowa, dzienPoczatkowy] <;> omega

/-- Środek egzekucyjny 1 stycznia każdego z `n` lat po roku płatności. -/
def coRok (platnosc : Data) (n : Nat) : List Data :=
  (List.range n).map (fun k => ⟨platnosc.r + 1 + k, 1, 1⟩)

/-- **Brak górnej granicy.** Dla każdego podatku i każdego `n` ciąg `n` środków, po jednym w roku, przesuwa
koniec terminu o `n` lat. Każdy kolejny środek dokłada rok, więc każdy trafia w biegnący jeszcze termin. -/
theorem przerwania_bez_granicy (w : PrzedStartem) (p : Poczatek) (platnosc : Data) (n : Nat) :
    (koniecPoWielu w p platnosc (coRok platnosc n)).r = platnosc.r + 5 + n := by
  induction n with
  | zero => simp [koniecPoWielu, coRok, koniecPodstawowy_eq]
  | succ n ih =>
    unfold koniecPoWielu coRok at *
    rw [List.range_succ, List.map_append, List.foldl_append]
    simp only [List.map_cons, List.map_nil, List.foldl_cons, List.foldl_nil]
    generalize List.foldl _ _ _ = k at ih ⊢
    have h1 : ¬ (platnosc.r + 1 + n ≤ platnosc.r ∧ w = .bezSkutku) := by omega
    have h2 : ¬ (k.nr < (Data.mk (platnosc.r + 1 + n) 1 1).nr) := by simp only [Data.nr]; omega
    rw [ite_eq_right h1, ite_eq_right h2]
    cases p <;> simp [koniecOdNowa, dzienPoczatkowy, nastepny, plusLat, dniMiesiaca] <;> omega

/-! ## § 6 i § 7: kiedy kończy się zawieszenie -/

/-- Przyczyny zawieszenia z § 6. Punkt 4 ma dwie różne czynności, więc jest rozbity. -/
inductive Przyczyna where
  | p1 | p2 | p3 | p3a | p3b
  /-- pkt 4: „doręczenia postanowienia o przyjęciu zabezpieczenia, o którym mowa w art. 33d § 2” -/
  | p4postanowienie
  /-- pkt 4: „doręczenia zarządzenia zabezpieczenia w trybie przepisów o postępowaniu egzekucyjnym” -/
  | p4zarzadzenie
  | p5 | p6
  deriving Repr, DecidableEq

/-- Punkty § 7. -/
inductive Koniec where
  | k1 | k2 | k3 | k3a | k3b
  /-- pkt 4: „wygaśnięcia decyzji o zabezpieczeniu” -/
  | k4
  /-- pkt 5: „zakończenia postępowania zabezpieczającego w trybie przepisów o postępowaniu egzekucyjnym” -/
  | k5
  | k6
  deriving Repr, DecidableEq

/-- Odczyt po numerach: punkt § 7 o tym samym numerze co punkt § 6. -/
def poNumerze : Przyczyna → Koniec
  | .p1 => .k1 | .p2 => .k2 | .p3 => .k3 | .p3a => .k3a | .p3b => .k3b
  | .p4postanowienie => .k4 | .p4zarzadzenie => .k4 | .p5 => .k5 | .p6 => .k6

/-- Odczyt po treści: zdarzenie kończące dotyczy tego samego postępowania co przyczyna. Tak NSA w uchwale
III FPS 4/24 (za omówieniem prasowym, tekst uchwały niesprawdzony). -/
def poTresci : Przyczyna → Koniec
  | .p4zarzadzenie => .k5
  | x => poNumerze x

/-- Oba odczyty różnią się dokładnie w jednym miejscu: przy zarządzeniu zabezpieczenia. -/
theorem spor_tylko_o_zarzadzenie (x : Przyczyna) : poNumerze x ≠ poTresci x ↔ x = .p4zarzadzenie := by
  cases x <;> decide

/-- Żaden punkt § 7 nie jest martwy, także przy odczycie po treści. -/
theorem kazdy_koniec_uzyty (k : Koniec) : ∃ x, poTresci x = k := by
  cases k
  · exact ⟨.p1, rfl⟩
  · exact ⟨.p2, rfl⟩
  · exact ⟨.p3, rfl⟩
  · exact ⟨.p3a, rfl⟩
  · exact ⟨.p3b, rfl⟩
  · exact ⟨.p4postanowienie, rfl⟩
  · exact ⟨.p5, rfl⟩
  · exact ⟨.p6, rfl⟩

/-! ## Przykłady

Policzone z definicji, nie z orzeczeń: pilnują, żeby zmiana modelu była widoczna. -/

-- podatek płatny 30.04.2020: koniec 31.12.2025
example : koniecPodstawowy ⟨2020, 4, 30⟩ = ⟨2025, 12, 31⟩ := by decide
-- ten sam podatek, egzekucja 10.06.2020: literalnie 11.06.2025, czyli pół roku wcześniej niż bez egzekucji
example : koniecPoEgzekucji .liczyOdNowa .dzienNastepny ⟨2020, 4, 30⟩ ⟨2020, 6, 10⟩ = ⟨2025, 6, 11⟩ := by decide
example : koniecPoEgzekucji .bezSkutku .dzienNastepny ⟨2020, 4, 30⟩ ⟨2020, 6, 10⟩ = ⟨2025, 12, 31⟩ := by decide
-- egzekucja w trakcie biegu wydłuża termin przy obu odczytach
example : koniecPoEgzekucji .bezSkutku .dzienZdarzenia ⟨2020, 4, 30⟩ ⟨2023, 3, 1⟩ = ⟨2028, 3, 1⟩ := by decide
-- 29 lutego: art. 12 § 4, ostatni człon
example : koniecOdNowa .dzienZdarzenia ⟨2024, 2, 29⟩ = ⟨2029, 2, 28⟩ := by decide

/-! ## Sprawa rzeczywista (SAOS 517012, orzeczenie z 2024-11-04)

Podatki płatne w latach 2005–2013, skuteczne środki egzekucyjne 16.12.2013 i 6.04.2016; sąd uznał
zobowiązania za przedawnione. Dokładnej daty upływu sąd nie podał, więc test sprawdza tylko zgodność
z rozstrzygnięciem. Dzień płatności w roku nie ma znaczenia (§ 1), wpisany jest 31 grudnia. -/

-- lata 2008–2013: każdy odczyt daje przedawnienie przed orzeczeniem; dla 2013 środek z 16.12.2013 wyprzedza start
-- biegu. Lata 2005–2007 pominięte: termin skończyłby się przed 2013 r., a wcześniejszych środków orzeczenie nie podaje.
example : ∀ rok ∈ [2008, 2009, 2010, 2011, 2012, 2013], ∀ w ∈ [PrzedStartem.liczyOdNowa, .bezSkutku],
    ∀ p ∈ [Poczatek.dzienNastepny, .dzienZdarzenia],
    (koniecPoWielu w p ⟨rok, 12, 31⟩ [⟨2013, 12, 16⟩, ⟨2016, 4, 6⟩]).nr < (Data.mk 2024 11 4).nr := by decide
-- dwa tytuły z 2012 r. bez egzekucji: koniec 31.12.2017, także przed orzeczeniem
example : koniecPoWielu .bezSkutku .dzienNastepny ⟨2012, 12, 31⟩ [] = ⟨2017, 12, 31⟩ := by decide
-- bez środka z 2016 r. odczyty dałyby różne daty: 17.12.2018 albo 31.12.2018
example : koniecPoWielu .liczyOdNowa .dzienNastepny ⟨2013, 12, 31⟩ [⟨2013, 12, 16⟩] = ⟨2018, 12, 17⟩ := by decide
example : koniecPoWielu .bezSkutku .dzienNastepny ⟨2013, 12, 31⟩ [⟨2013, 12, 16⟩] = ⟨2018, 12, 31⟩ := by decide

#print axioms egzekucja_przed_startem_nie_wydluza
#print axioms egzekucja_przed_startem_skraca
#print axioms upadlosc_w_roku_platnosci_nie_wydluza
#print axioms przerwania_bez_granicy
#print axioms spor_tylko_o_zarzadzenie

end Pilot.Przedawnienie
