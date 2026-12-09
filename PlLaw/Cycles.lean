import PlLaw.Graph

/-! Wygenerowane przez tools/gen_cycles_lean.py z results/graph.json. Nie edytuj. -/

namespace PlLaw.Cycles

-- 0=DU/1997/554, 1=DU/1997/724, 2=DU/1997/754
def edges_1 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 0), (2, 0)]
theorem cycle_1 : PlLaw.isCycle edges_1 [0, 1, 0] = true := by decide +kernel

end PlLaw.Cycles
