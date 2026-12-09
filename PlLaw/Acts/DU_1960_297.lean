import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1960/297: Ustawa z dnia 16 listopada 1960 r. o zmianie ustawy o dniach wolnych od pracy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1960_297
open PlLaw

def act : Act where
  eli := "DU/1960/297"
  title := "Ustawa z dnia 16 listopada 1960 r. o zmianie ustawy o dniach wolnych od pracy."
  addrs := #["art. 1", "art. 2", "art. 1 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .art⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 2⟩]
-- usterka: art. 1 -> art. 1 pkt 1

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1960_297
