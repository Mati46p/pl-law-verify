import PlLaw.Graph

/-! Wygenerowane przez tools/gen_cycles_lean.py z results/graph.json. Nie edytuj. -/

namespace PlLaw.Cycles

-- 0=DU/1997/554, 1=DU/1997/724, 2=DU/1997/754
def edges_1 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 0), (2, 0)]
theorem cycle_1 : PlLaw.isCycle edges_1 [0, 1, 0] = true := by decide +kernel

-- 0=DU/1997/733#art_1, 1=DU/1997/733#art_5, 2=DU/1997/733#art_9
def edges_2 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 0), (2, 0)]
theorem cycle_2 : PlLaw.isCycle edges_2 [0, 1, 0] = true := by decide +kernel

-- 0=DU/2002/1803#art_1, 1=DU/2002/1803#art_4, 2=DU/2002/1803#art_6
def edges_3 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 0), (2, 0)]
theorem cycle_3 : PlLaw.isCycle edges_3 [0, 1, 0] = true := by decide +kernel

-- 0=DU/2003/1864#art_1, 1=DU/2003/1864#art_5, 2=DU/2003/1864#art_7, 3=DU/2003/1864#art_8
def edges_4 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 3), (2, 1), (3, 0)]
theorem cycle_4 : PlLaw.isCycle edges_4 [0, 1, 3, 0] = true := by decide +kernel

-- 0=DU/2003/845#art_1, 1=DU/2003/845#art_2, 2=DU/2003/845#art_5, 3=DU/2003/845#art_7
def edges_5 : List (Nat × Nat) := [(0, 1), (0, 2), (0, 3), (1, 3), (2, 0), (3, 0), (3, 1)]
theorem cycle_5 : PlLaw.isCycle edges_5 [0, 2, 0] = true := by decide +kernel

-- 0=DU/2004/1695#art_1, 1=DU/2004/1695#art_2
def edges_6 : List (Nat × Nat) := [(0, 1), (1, 0)]
theorem cycle_6 : PlLaw.isCycle edges_6 [0, 1, 0] = true := by decide +kernel

-- 0=DU/2005/1315#art_3, 1=DU/2005/1315#art_4
def edges_7 : List (Nat × Nat) := [(0, 1), (1, 0)]
theorem cycle_7 : PlLaw.isCycle edges_7 [0, 1, 0] = true := by decide +kernel

end PlLaw.Cycles
