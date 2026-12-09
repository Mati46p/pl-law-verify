import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/758: Ustawa z dnia 24 lipca 1998 r. o zmianie ustawy - Kodeks cywilny oraz ustawy - Prawo przewozowe. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1998_758
open PlLaw

def act : Act where
  eli := "DU/1998/758"
  title := "Ustawa z dnia 24 lipca 1998 r. o zmianie ustawy - Kodeks cywilny oraz ustawy - Prawo przewozowe."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 3", "art. 846", "art. 849", "art. 852", "art. 63 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 6⟩, ⟨2, 7⟩, ⟨3, 8⟩, ⟨4, 9⟩]
-- usterka: art. 1 pkt 1 -> art. 846
-- usterka: art. 1 pkt 2 -> art. 849
-- usterka: art. 1 pkt 3 -> art. 852
-- usterka: art. 2 -> art. 63 ust. 2

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1998_758
