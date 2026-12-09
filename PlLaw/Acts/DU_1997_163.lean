import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/163: Ustawa z dnia 20 lutego 1997 r. o fundacji - Centrum Badania Opinii Społecznej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_163
open PlLaw

def act : Act where
  eli := "DU/1997/163"
  title := "Ustawa z dnia 20 lutego 1997 r. o fundacji - Centrum Badania Opinii Społecznej."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 22", "art. 10 ust. 1", "art. 4 ust. 2", "art. 15 ust. 2", "art. 12 ust. 1"]
  units := [⟨0, .art⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨1, .art⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩]
  refs := [⟨34, 3⟩, ⟨39, 9⟩, ⟨40, 9⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨14, 43⟩, ⟨15, 44⟩, ⟨17, 45⟩, ⟨29, 46⟩, ⟨29, 44⟩]
-- usterka: art. 7 pkt 1 -> art. 10 ust. 1
-- usterka: art. 7 pkt 2 -> art. 4 ust. 2
-- usterka: art. 7 pkt 4 -> art. 15 ust. 2
-- usterka: art. 11 -> art. 12 ust. 1
-- usterka: art. 11 -> art. 4 ust. 2

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1997_163
