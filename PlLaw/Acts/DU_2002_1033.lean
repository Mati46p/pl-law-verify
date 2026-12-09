import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1033: Ustawa z dnia 5 lipca 2002 r. zmieniająca ustawę o zmianie ustawy - Kodeks karny wykonawczy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2002_1033
open PlLaw

def act : Act where
  eli := "DU/2002/1033"
  title := "Ustawa z dnia 5 lipca 2002 r. zmieniająca ustawę o zmianie ustawy - Kodeks karny wykonawczy."
  addrs := #["art. 1", "art. 2", "art. 1 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .art⟩]
  refs := [⟨0, 1⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 2⟩, ⟨0, 2⟩]
-- usterka: art. 1 -> art. 1 pkt 1
-- usterka: art. 1 -> art. 1 pkt 1

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2002_1033
