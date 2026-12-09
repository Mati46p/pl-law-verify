import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/1439: Ustawa z dnia 28 lipca 2005 r. o zmianie ustawy o godle, barwach i hymnie Rzeczypospolitej Polskiej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2005_1439
open PlLaw

def act : Act where
  eli := "DU/2005/1439"
  title := "Ustawa z dnia 28 lipca 2005 r. o zmianie ustawy o godle, barwach i hymnie Rzeczypospolitej Polskiej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 3", "art. 4", "art. 11", "art. 16a", "art. 16d"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .art⟩]
  refs := [⟨2, 8⟩, ⟨7, 8⟩, ⟨7, 0⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨5, 10⟩, ⟨6, 11⟩, ⟨6, 12⟩]
-- usterka: art. 1 pkt 3 -> art. 11
-- usterka: art. 1 pkt 4 -> art. 16a
-- usterka: art. 1 pkt 4 -> art. 16d (z: art. 16a-16d)

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2005_1439
