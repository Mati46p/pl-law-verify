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

end PlLaw
