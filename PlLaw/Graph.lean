/-!
# Pętle w grafie odesłań

Węzły to numery (Nat), krawędzie to pary `(src, dst)`. Pętla to zamknięta ścieżka:
pierwszy węzeł równa się ostatniemu, długość co najmniej 2, a każda kolejna para węzłów
jest krawędzią grafu. Pętle z danych generuje `tools/gen_cycles_lean.py` do `PlLaw/Cycles.lean`.
-/

namespace PlLaw

/-- `c` jest zamkniętą ścieżką po krawędziach `edges`. -/
def isCycle (edges : List (Nat × Nat)) (c : List Nat) : Bool :=
  decide (2 ≤ c.length) && c.head? == c.getLast? &&
    (List.zip c c.tail).all (fun p => edges.contains p)

/-! ## Refleksja: wyszukiwarka pętli z dowodem poprawności

Zamiast jednego twierdzenia `isCycle ... = true` na każdą pętlę (setki tysięcy znaków do
sprawdzenia przez jądro) jest jedna funkcja `findCycle` i jeden ogólny dowód: jeśli zwróci
pętlę, to jest to pętla w danym grafie (`findCycle_sound`). Dla danych wystarcza wtedy jedno
`decide +kernel` na cały graf (`allHaveCycle`). Przeszukiwanie idzie wstecz od `s` (poprzednicy),
żeby ścieżkę dopisywać z przodu listy: lista jest wtedy ścieżką w kolejności krawędzi. -/

/-- `c` jest ścieżką w grafie: każde dwa kolejne węzły to krawędź. -/
inductive Fwd (e : List (Nat × Nat)) : List Nat → Prop where
  | single (v : Nat) : Fwd e [v]
  | cons (u v : Nat) (t : List Nat) : (u, v) ∈ e → Fwd e (v :: t) → Fwd e (u :: v :: t)

theorem Fwd.zip_all {e : List (Nat × Nat)} : ∀ {c : List Nat}, Fwd e c →
    (List.zip c c.tail).all (fun p => e.contains p) = true
  | _, .single _ => by simp
  | _, .cons u v t h hf => by
      have ih := Fwd.zip_all hf
      simp only [List.tail_cons, List.zip_cons_cons, List.all_cons, Bool.and_eq_true] at ih ⊢
      exact ⟨List.contains_iff_mem.mpr h, ih⟩

/-- Ścieżka z listy jest dobra: prowadzi w grafie i kończy się w `s`. -/
def Good (e : List (Nat × Nat)) (s : Nat) (p : List Nat) : Prop :=
  Fwd e p ∧ p.getLast? = some s

/-- Kandydaci: każdą ścieżkę z frontu przedłużamy o poprzednika jej początku. -/
def preds (e : List (Nat × Nat)) (front : List (List Nat)) : List (List Nat) :=
  front.flatMap fun p => match p with
    | [] => []
    | v :: _ => ((e.filter (·.2 == v)).map fun ed => ed.1 :: p)

/-- Zostawia pierwszego kandydata dla każdego nowego początku (węzeł odwiedzony tylko raz). -/
def pick : List (List Nat) → List Nat → List (List Nat) × List Nat
  | [], vis => ([], vis)
  | [] :: qs, vis => pick qs vis
  | (v :: t) :: qs, vis =>
    if vis.contains v then pick qs vis
    else
      let r := pick qs (v :: vis)
      ((v :: t) :: r.1, r.2)

/-- Przeszukiwanie wszerz wstecz od `s`; zwraca zamkniętą ścieżkę `s … s`. -/
def bfs (e : List (Nat × Nat)) (s : Nat) : Nat → List Nat → List (List Nat) → Option (List Nat)
  | 0, _, _ => none
  | n + 1, vis, front =>
    let cands := preds e front
    match cands.find? (fun q => q.head? == some s) with
    | some q => some q
    | none => let r := pick cands vis; bfs e s n r.2 r.1

/-- Pętla przez `s`, jeśli istnieje (paliwo: liczba krawędzi + 1 starcza na każdy graf). -/
def findCycle (e : List (Nat × Nat)) (s : Nat) : Option (List Nat) :=
  bfs e s (e.length + 1) [s] [[s]]

theorem pick_sub : ∀ (l : List (List Nat)) (vis : List Nat), ∀ p ∈ (pick l vis).1, p ∈ l
  | [], _, p, hp => by simp [pick] at hp
  | [] :: qs, vis, p, hp => by
      simp only [pick] at hp
      exact List.mem_cons_of_mem _ (pick_sub qs vis p hp)
  | (v :: t) :: qs, vis, p, hp => by
      simp only [pick] at hp
      split at hp
      · exact List.mem_cons_of_mem _ (pick_sub qs vis p hp)
      · simp only [List.mem_cons] at hp
        rcases hp with rfl | hp
        · exact List.mem_cons_self ..
        · exact List.mem_cons_of_mem _ (pick_sub qs _ p hp)

theorem preds_good (e : List (Nat × Nat)) (s : Nat) (front : List (List Nat))
    (h : ∀ p ∈ front, Good e s p) : ∀ q ∈ preds e front, Good e s q := by
  intro q hq
  simp only [preds, List.mem_flatMap] at hq
  obtain ⟨p, hp, hq⟩ := hq
  have hg := h p hp
  match p, hg, hq with
  | [], _, hq => simp at hq
  | v :: t, ⟨hf, hl⟩, hq =>
    simp only [List.mem_map, List.mem_filter] at hq
    obtain ⟨ed, ⟨hed, hv⟩, rfl⟩ := hq
    have hv' : ed.2 = v := by simpa using hv
    refine ⟨.cons ed.1 v t ?_ hf, ?_⟩
    · have : (ed.1, v) = ed := by rw [← hv']
      rw [this]; exact hed
    · cases t with
      | nil => simpa using hl
      | cons w t' => simpa [List.getLast?_cons_cons] using hl

theorem preds_len (e : List (Nat × Nat)) (front : List (List Nat)) :
    ∀ q ∈ preds e front, 2 ≤ q.length := by
  intro q hq
  simp only [preds, List.mem_flatMap] at hq
  obtain ⟨p, _, hq⟩ := hq
  match p, hq with
  | [], hq => simp at hq
  | v :: t, hq =>
    simp only [List.mem_map] at hq
    obtain ⟨ed, _, rfl⟩ := hq
    simp

theorem bfs_sound (e : List (Nat × Nat)) (s : Nat) : ∀ (n : Nat) (vis : List Nat) (front : List (List Nat)),
    (∀ p ∈ front, Good e s p) → ∀ c, bfs e s n vis front = some c →
      Good e s c ∧ c.head? = some s ∧ 2 ≤ c.length
  | 0, _, _, _, c, h => by simp [bfs] at h
  | n + 1, vis, front, hf, c, h => by
      simp only [bfs] at h
      have hc := preds_good e s front hf
      have hl := preds_len e front
      split at h
      · rename_i q hq
        cases h
        have hm := List.mem_of_find?_eq_some hq
        have hp := List.find?_some hq
        exact ⟨hc _ hm, by simpa using hp, hl _ hm⟩
      · exact bfs_sound e s n _ _ (fun p hp => hc p (pick_sub _ _ p hp)) c h

theorem findCycle_sound (e : List (Nat × Nat)) (s : Nat) (c : List Nat) (h : findCycle e s = some c) :
    isCycle e c = true := by
  have := bfs_sound e s _ _ _ (by intro p hp; simp at hp; subst hp; exact ⟨.single s, by simp⟩) c h
  obtain ⟨⟨hf, hlast⟩, hhead, hlen⟩ := this
  simp only [isCycle, Bool.and_eq_true, decide_eq_true_eq]
  refine ⟨⟨hlen, ?_⟩, hf.zip_all⟩
  rw [hhead, hlast]; simp

/-- Każdy graf z listy ma pętlę przez węzeł 0. -/
def allHaveCycle (gs : List (List (Nat × Nat))) : Bool :=
  gs.all fun e => (findCycle e 0).isSome

/-- Z jednego `decide +kernel` na `allHaveCycle` wynika pętla w każdym grafie z listy. -/
theorem allHaveCycle_sound (gs : List (List (Nat × Nat))) (h : allHaveCycle gs = true) :
    ∀ e ∈ gs, ∃ c, isCycle e c = true := by
  intro e he
  simp only [allHaveCycle, List.all_eq_true, Option.isSome_iff_exists] at h
  obtain ⟨c, hc⟩ := h e he
  exact ⟨c, findCycle_sound e 0 c hc⟩

/-- Kontrola działania na małym grafie (w jądrze). -/
example : findCycle [(0, 1), (1, 0)] 0 = some [0, 1, 0] := by decide +kernel
example : findCycle [(0, 1), (1, 2)] 0 = none := by decide +kernel

end PlLaw
