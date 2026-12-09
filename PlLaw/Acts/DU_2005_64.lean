import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/64: Ustawa z dnia 18 listopada 2004 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2005_64
open PlLaw

def act : Act where
  eli := "DU/2005/64"
  title := "Ustawa z dnia 18 listopada 2004 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 2", "art. 3", "art. 4", "art. 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2005_64
