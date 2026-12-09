import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1957/173: Ustawa z dnia 13 lipca 1957 r. o uchyleniu dekretu z dnia 9 lutego 1953 r. o całkowitym zagospodarowaniu użytków rolnych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1957_173
open PlLaw

def act : Act where
  eli := "DU/1957/173"
  title := "Ustawa z dnia 13 lipca 1957 r. o uchyleniu dekretu z dnia 9 lutego 1953 r. o całkowitym zagospodarowaniu użytków rolnych."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 3", "art. 4"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .art⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1957_173
