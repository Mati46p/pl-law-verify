import PlLaw.Graph

/-! Wygenerowane przez tools/gen_cycles_lean.py z results/graph.json. Nie edytuj. -/

set_option maxRecDepth 1000000

namespace PlLaw.Cycles

-- 0=DU/1997/554, 1=DU/1997/724, 2=DU/1997/754
noncomputable def petle_1 : List (Nat × Nat) := [(0, 1), (0, 2), (1, 0), (2, 0)]

/-- Skladowe petli (petle): lista krawedzi na skladowa, wezly od 0 (wezel 0 lezy na najkrotszej petli skladowej). -/
noncomputable def petle : List (List (Nat × Nat)) := [petle_1]

/-- Kazda skladowa (petle) ma petle przez wezel 0: jedno sprawdzenie jadra dla calego grafu. -/
theorem cykle_petle : PlLaw.allHaveCycle petle = true := by decide +kernel

theorem cykle_petle_sa_petlami : ∀ e ∈ petle, ∃ c, PlLaw.isCycle e c = true :=
  PlLaw.allHaveCycle_sound _ cykle_petle

end PlLaw.Cycles
