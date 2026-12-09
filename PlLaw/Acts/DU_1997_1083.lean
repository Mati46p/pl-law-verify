import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/1083: Ustawa z dnia 12 grudnia 1997 r. o zmianie ustawy - Przepisy wprowadzające Kodeks karny, ustawy - Przepisy wprowadzające Kodeks postępowania karnego, ustawy - Kodeks karny wykonawczy oraz o zmianie niektórych innych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_1083
open PlLaw

def act : Act where
  eli := "DU/1997/1083"
  title := "Ustawa z dnia 12 grudnia 1997 r. o zmianie ustawy - Przepisy wprowadzające Kodeks karny, ustawy - Przepisy wprowadzające Kodeks postępowania karnego, ustawy - Kodeks karny wykonawczy oraz o zmianie niektórych innych ustaw."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 18", "art. 14", "art. 259", "art. 27", "art. 64", "art. 131"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩]
  refs := [⟨0, 0⟩, ⟨1, 0⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 7⟩, ⟨1, 8⟩, ⟨2, 9⟩, ⟨3, 10⟩, ⟨4, 11⟩, ⟨5, 12⟩]
-- usterka: art. 1 -> art. 18
-- usterka: art. 2 -> art. 14
-- usterka: art. 3 -> art. 259
-- usterka: art. 4 -> art. 27
-- usterka: art. 5 -> art. 64
-- usterka: art. 6 -> art. 131

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1997_1083
