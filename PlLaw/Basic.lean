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
  /-- Numery główne artykułów (rzeczywiste numery z tekstu, np. 5 dla „art. 5”), rosnąco, bez
  duplikatów. Artykuły z sufiksem (5a, 152^6) nie wchodzą: nie są ani luką, ani wypełnieniem.
  Generator wypełnia pole tylko dla aktu z jedną ciągłą numeracją (patrz `tools/gen_lean.py`);
  akt z numeracją w częściach albo bez artykułów ma `artNums := []`, więc nie ma w nim luk.
  Artykuł uchylony zostaje w liście (jednostka „(uchylony)”), więc to nie luka. -/
  artNums : List Nat := []
  /-- Luki w numeracji: pary `(n, m)` kolejnych numerów z `artNums`, gdzie `n + 1 < m`
  (brakuje art. n+1 … m-1). Domyślnie pusta. Generator zapisuje dokładnie `gapList artNums`. -/
  gaps : List (Nat × Nat) := []
  /-- Adresy jednostek uznanych wyrokiem Trybunału Konstytucyjnego za niezgodne z Konstytucją
  (utrata mocy najpóźniej dziś; generator: `tools/wyroki_tk.py`). To fakt zewnętrzny wobec
  tekstu aktu, więc NIE wchodzi do `Act.sound`. Przepis uznany za niezgodny nadal stoi w tekście
  (wzór: `heldUnconstitutional` w lean-us-law). Domyślnie pusta. -/
  held : List Nat := []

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

/-- Usterka: jednostka istnieje w akcie, nie jest uchylona, a wyrok TK uznał ją za niezgodną z Konstytucją. -/
abbrev Act.heldFault (a : Act) (n : Nat) : Prop :=
  a.exists n = true ∧ a.held.contains n = true ∧ a.repealed.contains n = false

/-- Usterka: odesłanie do istniejącej jednostki, którą wyrok TK uznał za niezgodną z Konstytucją. -/
abbrev Act.heldRef (a : Act) (r : Ref) : Prop :=
  r.valid a = true ∧ a.held.contains r.dst = true ∧ a.repealed.contains r.dst = false

/-- Lista ściśle rosnąca (liniowo, żeby jądro sprawdzało tysiące jednostek szybko). -/
def strictInc : List Nat → Bool
  | a :: b :: t => a < b && strictInc (b :: t)
  | _ => true

/-- Brak dubli: posortowana lista adresów jest ściśle rosnąca. -/
def noDupSorted (xs : List Nat) : Bool :=
  strictInc (xs.mergeSort (· ≤ ·))

/-! ## Szybkie sprawdzanie przynależności w jądrze

`Act.exists` przechodzi po wszystkich jednostkach przy każdym odesłaniu, więc `decide +kernel`
na wprost kosztuje O(odesłania · jednostki) (w największych aktach ponad 200 s i kilka GB).
Generator zapisuje `units`, `refs`, `faults`, `deadFaults` i `repealed` posortowane rosnąco po numerze
adresu, a poniższe funkcje przechodzą takie listy jednym przebiegiem: O(odesłania + jednostki).
Lematy `*_of_check` są udowodnione ogólnie (dla każdego aktu): z wyniku funkcji `= true` wynika to
samo zdanie o akcie (`refsValid`, `broken`, `refsLive`, `deadRef`), które wcześniej dawało
bezpośrednie `decide`. Jądro nadal sprawdza wszystko (żadnego `sorry`, `native_decide`). -/

def sortedB : List Nat → Bool
  | a :: b :: t => if a ≤ b then sortedB (b :: t) else false
  | _ => true

def dropEq (u : Nat) : List Nat → List Nat
  | q :: qs => if q = u then dropEq u qs else q :: qs
  | [] => []

def memCheck : List Nat → List Nat → Bool
  | _, [] => true
  | [], _ :: _ => false
  | u :: us, qs@(q :: _) =>
      if q = u then memCheck us (dropEq u qs)
      else if u < q then memCheck us qs
      else false

def dropLt (q : Nat) : List Nat → List Nat
  | u :: us => if u < q then dropLt q us else u :: us
  | [] => []

def noneIn : List Nat → List Nat → Bool
  | [], _ => true
  | q :: qs, ys =>
      match dropLt q ys with
      | [] => true
      | u :: us => if u = q then false else noneIn qs (u :: us)

/-- Luki w posortowanej liście numerów: pary kolejnych elementów różniących się o więcej niż 1. -/
def gapList : List Nat → List (Nat × Nat)
  | a :: b :: t => if a + 1 < b then (a, b) :: gapList (b :: t) else gapList (b :: t)
  | _ => []

theorem dropEq_sub (u : Nat) : ∀ qs x, x ∈ qs → x = u ∨ x ∈ dropEq u qs
  | [], x, h => by simp at h
  | q :: qs, x, h => by
      unfold dropEq
      by_cases hq : q = u
      · simp only [hq, ite_true]
        rcases List.mem_cons.mp h with h | h
        · exact Or.inl (h.trans hq)
        · exact dropEq_sub u qs x h
      · simp only [hq, ite_false]
        exact Or.inr h

theorem memCheck_sound : ∀ (ys qs : List Nat), memCheck ys qs = true → ∀ q ∈ qs, q ∈ ys
  | _, [], _, q, hq => by simp at hq
  | [], _ :: _, h, _, _ => by simp [memCheck] at h
  | u :: us, q0 :: qt, h, q, hq => by
      simp only [memCheck] at h
      by_cases h1 : q0 = u
      · subst h1
        simp only [ite_true] at h
        have ih := memCheck_sound us _ h
        rcases dropEq_sub q0 (q0 :: qt) q hq with e | e
        · simp [e]
        · exact List.mem_cons_of_mem _ (ih q e)
      · simp only [h1, ite_false] at h
        by_cases h2 : u < q0
        · simp only [h2, ite_true] at h
          exact List.mem_cons_of_mem _ (memCheck_sound us _ h q hq)
        · simp [h2] at h

theorem sortedB_pairwise : ∀ l : List Nat, sortedB l = true → l.Pairwise (· ≤ ·)
  | [], _ => List.Pairwise.nil
  | [_], _ => by simp
  | a :: b :: t, h => by
      simp only [sortedB] at h
      by_cases hab : a ≤ b
      · simp only [hab, ite_true] at h
        have ih := sortedB_pairwise (b :: t) h
        refine List.Pairwise.cons ?_ ih
        intro x hx
        rcases List.mem_cons.mp hx with e | e
        · exact e ▸ hab
        · exact Nat.le_trans hab ((List.pairwise_cons.mp ih).1 x e)
      · simp [hab] at h

theorem dropLt_spec (q : Nat) : ∀ ys,
    (∀ x ∈ ys, x ∈ dropLt q ys ∨ x < q) ∧ (∀ x ∈ dropLt q ys, x ∈ ys) ∧
    (ys.Pairwise (· ≤ ·) → (dropLt q ys).Pairwise (· ≤ ·)) ∧
    (∀ u us, dropLt q ys = u :: us → ¬ u < q)
  | [] => by simp [dropLt]
  | u :: us => by
      have ih := dropLt_spec q us
      unfold dropLt
      by_cases hu : u < q
      · simp only [hu, ite_true]
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro x hx
          rcases List.mem_cons.mp hx with e | e
          · exact Or.inr (e ▸ hu)
          · exact ih.1 x e
        · intro x hx; exact List.mem_cons_of_mem _ (ih.2.1 x hx)
        · intro h; exact ih.2.2.1 (List.pairwise_cons.mp h).2
        · exact ih.2.2.2
      · simp only [hu, ite_false]
        refine ⟨?_, ?_, ?_, ?_⟩
        · intro x hx; exact Or.inl hx
        · intro x hx; exact hx
        · intro h; exact h
        · intro u' us' e
          have : u = u' := (List.cons.inj e).1
          subst this
          exact hu

theorem noneIn_sound : ∀ (qs ys : List Nat), qs.Pairwise (· ≤ ·) → ys.Pairwise (· ≤ ·) →
    noneIn qs ys = true → ∀ q ∈ qs, q ∉ ys
  | [], _, _, _, _, q, hq => by simp at hq
  | q0 :: qt, ys, hq, hy, h, q, hmem => by
      have hqt := List.pairwise_cons.mp hq
      have hsp := dropLt_spec q0 ys
      have hd := hsp.2.2.1 hy
      simp only [noneIn] at h
      have hqge : ∀ x ∈ q0 :: qt, q0 ≤ x := by
        intro x hx
        rcases List.mem_cons.mp hx with e | e
        · omega
        · exact hqt.1 x e
      cases hz : dropLt q0 ys with
      | nil =>
          intro hin
          rcases hsp.1 q hin with e | e
          · rw [hz] at e; simp at e
          · have := hqge q hmem; omega
      | cons u us =>
          rw [hz] at h
          by_cases hu : u = q0
          · simp [hu] at h
          · simp only [hu, ite_false] at h
            have hge : ¬ u < q0 := hsp.2.2.2 u us hz
            have hlt : q0 < u := by omega
            rw [hz] at hd
            have hdp := List.pairwise_cons.mp hd
            have ih := noneIn_sound qt (u :: us) hqt.2 hd h
            intro hin
            rcases hsp.1 q hin with e | e
            · rw [hz] at e
              rcases List.mem_cons.mp hmem with e2 | e2
              · rcases List.mem_cons.mp e with e1 | e1
                · omega
                · have := hdp.1 q e1; omega
              · exact ih q e2 e
            · have := hqge q hmem; omega


/-- Odesłania wskazują istniejące jednostki (zbiory posortowane; sprawdzenie liniowe). -/
theorem Act.refsValid_of_check (a : Act)
    (h : memCheck (a.units.map (·.addr)) (a.refs.map (·.dst)) = true) : a.refsValid := by
  intro r hr
  have hm := memCheck_sound _ _ h r.dst (List.mem_map_of_mem hr)
  obtain ⟨u, hu, hue⟩ := List.mem_map.mp hm
  simp only [Ref.valid, Act.exists, List.any_eq_true]
  exact ⟨u, hu, by simp [hue]⟩

/-- Wszystkie odesłania z `rs` wskazują jednostki, których w akcie nie ma. -/
theorem Act.broken_of_check (a : Act) (rs : List Ref)
    (hu : sortedB (a.units.map (·.addr)) = true) (hq : sortedB (rs.map (·.dst)) = true)
    (h : noneIn (rs.map (·.dst)) (a.units.map (·.addr)) = true) : ∀ r ∈ rs, a.broken r := by
  intro r hr
  have hn := noneIn_sound _ _ (sortedB_pairwise _ hq) (sortedB_pairwise _ hu) h r.dst
    (List.mem_map_of_mem hr)
  simp only [Act.broken, Ref.valid, Act.exists]
  rw [Bool.eq_false_iff]
  intro hany
  rw [List.any_eq_true] at hany
  obtain ⟨u, hu', hue⟩ := hany
  exact hn (List.mem_map.mpr ⟨u, hu', by simpa using hue⟩)

/-- Żadne odesłanie z `a.refs` nie wskazuje adresu uchylonego. -/
theorem Act.refsLive_of_check (a : Act)
    (hu : sortedB a.repealed = true) (hq : sortedB (a.refs.map (·.dst)) = true)
    (h : noneIn (a.refs.map (·.dst)) a.repealed = true) : a.refsLive := by
  intro r hr
  have hn := noneIn_sound _ _ (sortedB_pairwise _ hq) (sortedB_pairwise _ hu) h r.dst
    (List.mem_map_of_mem hr)
  simp only [Ref.live, Bool.not_eq_true']
  rw [Bool.eq_false_iff]
  intro hc
  exact hn (by simpa using hc)

/-- Odesłania z `rs` wskazują jednostki istniejące, ale uchylone. -/
theorem Act.deadRef_of_check (a : Act) (rs : List Ref)
    (h1 : memCheck (a.units.map (·.addr)) (rs.map (·.dst)) = true)
    (h2 : memCheck a.repealed (rs.map (·.dst)) = true) : ∀ r ∈ rs, a.deadRef r := by
  intro r hr
  have hm1 := memCheck_sound _ _ h1 r.dst (List.mem_map_of_mem hr)
  have hm2 := memCheck_sound _ _ h2 r.dst (List.mem_map_of_mem hr)
  obtain ⟨u, hu, hue⟩ := List.mem_map.mp hm1
  refine ⟨?_, ?_⟩
  · simp only [Ref.valid, Act.exists, List.any_eq_true]
    exact ⟨u, hu, by simp [hue]⟩
  · simp [Ref.live, hm2]

/-- Luka w numeracji artykułów: `g.1` i `g.2` są w akcie, a żaden numer nie leży między nimi. -/
abbrev Act.gapAt (a : Act) (g : Nat × Nat) : Prop :=
  g.1 ∈ a.artNums ∧ g.2 ∈ a.artNums ∧ g.1 + 1 < g.2 ∧ ∀ x ∈ a.artNums, ¬ (g.1 < x ∧ x < g.2)

theorem gapList_sound : ∀ l : List Nat, l.Pairwise (· ≤ ·) → ∀ g ∈ gapList l,
    g.1 ∈ l ∧ g.2 ∈ l ∧ g.1 + 1 < g.2 ∧ ∀ x ∈ l, ¬ (g.1 < x ∧ x < g.2)
  | [], _, g, hg => by simp [gapList] at hg
  | [_], _, g, hg => by simp [gapList] at hg
  | a :: b :: t, hp, g, hg => by
      have hp1 := List.pairwise_cons.mp hp
      have hp2 := List.pairwise_cons.mp hp1.2
      have hab : a ≤ b := hp1.1 b (List.mem_cons_self ..)
      have hat : ∀ x ∈ t, a ≤ x := fun x hx => hp1.1 x (List.mem_cons_of_mem _ hx)
      unfold gapList at hg
      by_cases h : a + 1 < b
      · simp only [h, ite_true] at hg
        rcases List.mem_cons.mp hg with e | e
        · subst e
          refine ⟨List.mem_cons_self .., List.mem_cons_of_mem _ (List.mem_cons_self ..), h, ?_⟩
          intro x hx
          rcases List.mem_cons.mp hx with e1 | e1
          · omega
          · rcases List.mem_cons.mp e1 with e2 | e2
            · omega
            · have := hp2.1 x e2
              omega
        · have ih := gapList_sound (b :: t) hp1.2 g e
          refine ⟨List.mem_cons_of_mem _ ih.1, List.mem_cons_of_mem _ ih.2.1, ih.2.2.1, ?_⟩
          intro x hx
          rcases List.mem_cons.mp hx with e1 | e1
          · have := hab; have h1 := ih.1
            rcases List.mem_cons.mp h1 with e3 | e3
            · omega
            · have := hat g.1 e3
              omega
          · exact ih.2.2.2 x e1
      · simp only [h, ite_false] at hg
        have ih := gapList_sound (b :: t) hp1.2 g hg
        refine ⟨List.mem_cons_of_mem _ ih.1, List.mem_cons_of_mem _ ih.2.1, ih.2.2.1, ?_⟩
        intro x hx
        rcases List.mem_cons.mp hx with e1 | e1
        · have h1 := ih.1
          rcases List.mem_cons.mp h1 with e3 | e3
          · omega
          · have := hat g.1 e3
            omega
        · exact ih.2.2.2 x e1

/-- Luki zapisane w `gs` (równe `gapList a.artNums`) są prawdziwymi lukami w numeracji aktu. -/
theorem Act.gaps_of_check (a : Act) (hs : sortedB a.artNums = true) (gs : List (Nat × Nat))
    (h : gapList a.artNums = gs) : ∀ g ∈ gs, a.gapAt g := by
  intro g hg
  exact gapList_sound _ (sortedB_pairwise _ hs) g (h ▸ hg)

/-! ## Zupełność sprawdzeń i definicja poprawnego aktu

`memCheck`/`noneIn` są nie tylko poprawne (`memCheck_sound`, `noneIn_sound`), lecz i zupełne na
listach posortowanych: jeśli zdanie o akcie zachodzi, sprawdzenie zwraca `true`. Dzięki temu
`Act.sound ↔ Act.ok = true` jest równoważnością, a nie tylko implikacją. -/

theorem dropEq_mem (u : Nat) : ∀ qs x, x ∈ dropEq u qs → x ∈ qs
  | [], x, h => by simp [dropEq] at h
  | q :: qs, x, h => by
      unfold dropEq at h
      by_cases hq : q = u
      · simp only [hq, ite_true] at h
        exact List.mem_cons_of_mem _ (dropEq_mem u qs x h)
      · simp only [hq, ite_false] at h
        exact h

theorem dropEq_pairwise (u : Nat) : ∀ qs : List Nat, qs.Pairwise (· ≤ ·) →
    (dropEq u qs).Pairwise (· ≤ ·)
  | [], _ => by simp [dropEq]
  | q :: qs, h => by
      unfold dropEq
      by_cases hq : q = u
      · simp only [hq, ite_true]
        exact dropEq_pairwise u qs (List.pairwise_cons.mp h).2
      · simp only [hq, ite_false]
        exact h

theorem dropEq_gt (u : Nat) : ∀ qs : List Nat, qs.Pairwise (· ≤ ·) → (∀ x ∈ qs, u ≤ x) →
    ∀ x ∈ dropEq u qs, u < x
  | [], _, _, x, hx => by simp [dropEq] at hx
  | q :: qs, hp, hge, x, hx => by
      unfold dropEq at hx
      by_cases hq : q = u
      · simp only [hq, ite_true] at hx
        exact dropEq_gt u qs (List.pairwise_cons.mp hp).2
          (fun y hy => hge y (List.mem_cons_of_mem _ hy)) x hx
      · simp only [hq, ite_false] at hx
        have hqu : u ≤ q := hge q (List.mem_cons_self ..)
        rcases List.mem_cons.mp hx with e | e
        · omega
        · have := (List.pairwise_cons.mp hp).1 x e
          omega

theorem memCheck_complete : ∀ (ys qs : List Nat), ys.Pairwise (· ≤ ·) → qs.Pairwise (· ≤ ·) →
    (∀ q ∈ qs, q ∈ ys) → memCheck ys qs = true
  | _, [], _, _, _ => by simp [memCheck]
  | [], q0 :: _, _, _, h => by
      have := h q0 (List.mem_cons_self ..)
      simp at this
  | u :: us, q0 :: qt, hy, hq, h => by
      have hyp := List.pairwise_cons.mp hy
      have hqp := List.pairwise_cons.mp hq
      simp only [memCheck]
      by_cases h1 : q0 = u
      · subst h1
        simp only [ite_true]
        refine memCheck_complete us (dropEq q0 (q0 :: qt)) hyp.2 (dropEq_pairwise q0 _ hq) ?_
        intro x hx
        have hgt := dropEq_gt q0 (q0 :: qt) hq (by
          intro y hy'
          rcases List.mem_cons.mp hy' with e | e
          · omega
          · have := hqp.1 y e
            omega) x hx
        rcases List.mem_cons.mp (h x (dropEq_mem q0 _ x hx)) with e | e
        · omega
        · exact e
      · simp only [h1, ite_false]
        have hlt : u < q0 := by
          rcases List.mem_cons.mp (h q0 (List.mem_cons_self ..)) with e | e
          · exact absurd e h1
          · have := hyp.1 q0 e
            omega
        simp only [hlt, ite_true]
        refine memCheck_complete us (q0 :: qt) hyp.2 hq ?_
        intro x hx
        have hx0 : q0 ≤ x := by
          rcases List.mem_cons.mp hx with e | e
          · omega
          · exact hqp.1 x e
        rcases List.mem_cons.mp (h x hx) with e | e
        · omega
        · exact e

theorem noneIn_complete : ∀ (qs ys : List Nat), ys.Pairwise (· ≤ ·) →
    (∀ q ∈ qs, q ∉ ys) → noneIn qs ys = true
  | [], _, _, _ => by simp [noneIn]
  | q0 :: qt, ys, hy, h => by
      have hsp := dropLt_spec q0 ys
      simp only [noneIn]
      cases hz : dropLt q0 ys with
      | nil => rfl
      | cons u us =>
          by_cases hu : u = q0
          · exfalso
            have : u ∈ ys := hsp.2.1 u (by rw [hz]; exact List.mem_cons_self ..)
            exact h q0 (List.mem_cons_self ..) (hu ▸ this)
          · simp only [hu, ite_false]
            refine noneIn_complete qt (u :: us) (hz ▸ hsp.2.2.1 hy) ?_
            intro q hq hin
            exact h q (List.mem_cons_of_mem _ hq) (hsp.2.1 q (by rw [hz]; exact hin))

/-- Listy aktu w postaci, której wymagają szybkie sprawdzenia: adresy jednostek, adresy docelowe
odesłań i adresy uchylone są posortowane rosnąco (generator tak je zapisuje). -/
def Act.canon (a : Act) : Prop :=
  sortedB (a.units.map (·.addr)) = true ∧ sortedB (a.refs.map (·.dst)) = true ∧
    sortedB a.repealed = true

/-- Akt poprawny: listy w postaci kanonicznej, każde odesłanie wskazuje jednostkę istniejącą
i nieuchyloną, żaden adres własny się nie powtarza (`own` ściśle rosnące), a listy usterek
`fs` (odesłania do nieistniejących) i `ds` (odesłania do uchylonych) są puste. Numeracja
artykułów nie ma luk: `gaps` puste i zgodne z `gapList artNums`. -/
def Act.sound (a : Act) (own : List Nat) (fs ds : List Ref) : Prop :=
  a.canon ∧ a.refsValid ∧ a.refsLive ∧ strictInc own = true ∧ fs = [] ∧ ds = [] ∧
    a.gaps = [] ∧ gapList a.artNums = []

/-- Obliczalne sprawdzenie poprawności aktu (liniowe; tanie warunki najpierw). -/
def Act.ok (a : Act) (own : List Nat) (fs ds : List Ref) : Bool :=
  strictInc own && fs.isEmpty && ds.isEmpty &&
    sortedB (a.units.map (·.addr)) && sortedB (a.refs.map (·.dst)) && sortedB a.repealed &&
    memCheck (a.units.map (·.addr)) (a.refs.map (·.dst)) &&
    noneIn (a.refs.map (·.dst)) a.repealed && a.gaps.isEmpty && (gapList a.artNums).isEmpty

/-- Poprawność aktu jest równoważna wynikowi obliczalnego sprawdzenia (dla każdego aktu). -/
theorem Act.sound_iff_ok (a : Act) (own : List Nat) (fs ds : List Ref) :
    a.sound own fs ds ↔ a.ok own fs ds = true := by
  constructor
  · rintro ⟨⟨c1, c2, c3⟩, hv, hl, hs, hf, hd, hg, hgl⟩
    have m : memCheck (a.units.map (·.addr)) (a.refs.map (·.dst)) = true := by
      refine memCheck_complete _ _ (sortedB_pairwise _ c1) (sortedB_pairwise _ c2) ?_
      intro q hq
      obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hq
      have := hv r hr
      simp only [Ref.valid, Act.exists, List.any_eq_true] at this
      obtain ⟨u, hu, hue⟩ := this
      exact List.mem_map.mpr ⟨u, hu, by simpa using hue⟩
    have n : noneIn (a.refs.map (·.dst)) a.repealed = true := by
      refine noneIn_complete _ _ (sortedB_pairwise _ c3) ?_
      intro q hq
      obtain ⟨r, hr, rfl⟩ := List.mem_map.mp hq
      have := hl r hr
      simp only [Ref.live, Bool.not_eq_true'] at this
      simpa using this
    simp [Act.ok, hs, hf, hd, c1, c2, c3, m, n, hg, hgl]
  · intro h
    simp only [Act.ok, Bool.and_eq_true, List.isEmpty_iff] at h
    obtain ⟨⟨⟨⟨⟨⟨⟨⟨⟨hs, hf⟩, hd⟩, c1⟩, c2⟩, c3⟩, m⟩, n⟩, hg⟩, hgl⟩ := h
    exact ⟨⟨c1, c2, c3⟩, a.refsValid_of_check m, a.refsLive_of_check c3 c2 n, hs, hf, hd, hg, hgl⟩

/-! ## Unikalność oznaczeń (numeracja)

Adres jednostki to pełna ścieżka oznaczeń (`art. 5 ust. 2 pkt 3`), więc dwie jednostki o tym samym
oznaczeniu (art./ust./pkt/lit.) pod tym samym rodzicem mają ten sam adres. Lista `own` (adresy własne
jednostek aktu, kolejność tekstu) jest ściśle rosnąca wtedy i tylko wtedy, gdy żaden adres się nie
powtarza; poniższe lematy wyciągają z tego ogólny wniosek `own.Nodup` dla każdego aktu poprawnego
(`Act.sound`), bez sprawdzania aktu po akcie. Usterka `id_zdublowany` to dokładnie negacja
(`dup_k`: dwie jednostki o tym samym adresie). -/

theorem strictInc_pairwise : ∀ l : List Nat, strictInc l = true → l.Pairwise (· < ·)
  | [], _ => List.Pairwise.nil
  | [_], _ => List.pairwise_singleton _ _
  | a :: b :: t, h => by
      simp only [strictInc, Bool.and_eq_true, decide_eq_true_eq] at h
      have ih := strictInc_pairwise (b :: t) h.2
      refine List.Pairwise.cons ?_ ih
      intro x hx
      rcases List.mem_cons.mp hx with rfl | hx
      · exact h.1
      · exact Nat.lt_trans h.1 ((List.pairwise_cons.mp ih).1 x hx)

/-- Ściśle rosnąca lista nie ma powtórzeń. -/
theorem strictInc_nodup (l : List Nat) (h : strictInc l = true) : l.Nodup :=
  (strictInc_pairwise l h).imp Nat.ne_of_lt

/-- Akt poprawny ma niepowtarzające się adresy własne, czyli niepowtarzające się oznaczenia
art./ust./pkt/lit. pod każdym rodzicem. -/
theorem Act.own_nodup_of_sound (a : Act) (own : List Nat) (fs ds : List Ref)
    (h : a.sound own fs ds) : own.Nodup :=
  strictInc_nodup own h.2.2.2.1

end PlLaw
