import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/64: Ustawa z dnia 18 listopada 2004 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2005_64
open PlLaw

def act : Act where
  eli := "DU/2005/64"
  title := "Ustawa z dnia 18 listopada 2004 r. o zmianie ustawy o utworzeniu Agencji Restrukturyzacji i Modernizacji Rolnictwa oraz o zmianie innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 2", "art. 3", "art. 4", "art. 5", "art. 3e", "art. 3f", "art. 11a", "art. 11b", "art. 11c", "art. 5 ust. 2", "art. 9"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩]
  refs := [⟨5, 3⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 7⟩, ⟨1, 8⟩, ⟨2, 9⟩, ⟨2, 10⟩, ⟨2, 11⟩, ⟨3, 12⟩, ⟨4, 13⟩]
-- usterka: art. 1 pkt 1 -> art. 3e
-- usterka: art. 1 pkt 1 -> art. 3f
-- usterka: art. 1 pkt 2 -> art. 11a
-- usterka: art. 1 pkt 2 -> art. 11b
-- usterka: art. 1 pkt 2 -> art. 11c (z: art. 11b i 11c)
-- usterka: art. 2 -> art. 5 ust. 2
-- usterka: art. 3 -> art. 9

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2005_64
