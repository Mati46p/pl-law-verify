/-!
# Podstawowe typy

Adres jednostki redakcyjnej (art., ust./§, pkt, lit.) zapisujemy jako numer w tablicy adresów
aktu (`Act.addrs`), żeby jądro Lean porównywało liczby, a nie napisy. Tablica trzyma tekst adresu,
więc każdy numer da się odczytać z powrotem (`Act.addrs[i]`).
-/

namespace PlLaw

/-- Rodzaj jednostki redakcyjnej. -/
inductive Kind where
  | art | ust | pkt | lit | tiret
  deriving Repr, DecidableEq

/-- Jednostka redakcyjna: numer adresu w tablicy aktu i rodzaj. -/
structure Unit where
  addr : Nat
  kind : Kind
  deriving Repr

/-- Odesłanie wewnętrzne: z jednostki `src` do adresu `dst` (numery w tablicy adresów). -/
structure Ref where
  src : Nat
  dst : Nat
  deriving Repr

/-- Akt w Dzienniku Ustaw. `addrs` to tekst adresów, np. "art. 70^2 § 3". -/
structure Act where
  eli   : String
  title : String
  addrs : Array String
  units : List Unit
  refs  : List Ref
  /-- Adresy jednostek uchylonych (tekst jednostki to "(uchylony)") wraz z ich podrzędnymi.
  Osobna, krótka lista (w KC ok. 140 pozycji na ok. 2900 jednostek) zamiast flagi w każdej
  `Unit`: nie zmienia postaci `units`, a sprawdzenie `∈` przechodzi tylko po tej liście,
  więc jądro nie płaci za jednostki żywe. Domyślnie pusta (akty bez uchyleń). -/
  repealed : List Nat := []

/-- Adresy, które istnieją w akcie: każda jednostka i każdy jej nadrzędny adres. -/
def Act.exists (a : Act) (n : Nat) : Bool :=
  a.units.any (·.addr == n)

/-- Odesłanie jest poprawne, gdy wskazany adres istnieje w akcie. -/
def Ref.valid (a : Act) (r : Ref) : Bool :=
  a.exists r.dst

/-- Wszystkie odesłania wewnętrzne aktu wskazują istniejące jednostki. -/
abbrev Act.refsValid (a : Act) : Prop :=
  ∀ r ∈ a.refs, r.valid a = true

instance (a : Act) : Decidable a.refsValid :=
  inferInstanceAs (Decidable (∀ r ∈ a.refs, r.valid a = true))

/-- Usterka: odesłanie do adresu, którego w akcie nie ma. -/
abbrev Act.broken (a : Act) (r : Ref) : Prop :=
  r.valid a = false

/-- Odesłanie jest żywe, gdy wskazany adres nie jest uchylony. -/
def Ref.live (a : Act) (r : Ref) : Bool :=
  !a.repealed.contains r.dst

/-- Wszystkie odesłania wewnętrzne aktu wskazują jednostki istniejące i nieuchylone
(poza wyliczonymi osobno usterkami). -/
abbrev Act.refsLive (a : Act) : Prop :=
  ∀ r ∈ a.refs, r.live a = true

instance (a : Act) : Decidable a.refsLive :=
  inferInstanceAs (Decidable (∀ r ∈ a.refs, r.live a = true))

/-- Usterka: odesłanie do jednostki, która istnieje, ale jest uchylona (albo ma uchylonego rodzica). -/
abbrev Act.deadRef (a : Act) (r : Ref) : Prop :=
  r.valid a = true ∧ r.live a = false

/-- Lista ściśle rosnąca (liniowo, żeby jądro sprawdzało tysiące jednostek szybko). -/
def strictInc : List Nat → Bool
  | a :: b :: t => a < b && strictInc (b :: t)
  | _ => true

/-- Brak dubli: posortowana lista adresów jest ściśle rosnąca. -/
def noDupSorted (xs : List Nat) : Bool :=
  strictInc (xs.mergeSort (· ≤ ·))

end PlLaw
