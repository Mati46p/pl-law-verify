import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/969: Ustawa z dnia 21 czerwca 2001 r. o zmianie ustawy o zawodach pielęgniarki i położnej oraz ustawy o zawodzie lekarza. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2001_969
open PlLaw

def act : Act where
  eli := "DU/2001/969"
  title := "Ustawa z dnia 21 czerwca 2001 r. o zmianie ustawy o zawodach pielęgniarki i położnej oraz ustawy o zawodzie lekarza."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 25b", "art. 25c", "art. 50b", "art. 50c", "art. 63"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩]
  refs := [⟨4, 3⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 5⟩, ⟨0, 6⟩, ⟨2, 7⟩, ⟨2, 8⟩, ⟨3, 9⟩]
-- usterka: art. 1 -> art. 25b
-- usterka: art. 1 -> art. 25c
-- usterka: art. 2 pkt 1 -> art. 50b
-- usterka: art. 2 pkt 1 -> art. 50c
-- usterka: art. 2 pkt 2 -> art. 63

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2001_969
