import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1964/60: Ustawa z dnia 25 lutego 1964 r. - Przepisy wprowadzające kodeks rodzinny i opiekuńczy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1964_60
open PlLaw

def act : Act where
  eli := "DU/1964/60"
  title := "Ustawa z dnia 25 lutego 1964 r. - Przepisy wprowadzające kodeks rodzinny i opiekuńczy."
  addrs := #["art. i", "art. ii", "art. ii ust. 1", "art. ii ust. 2", "art. ii ust. 2 pkt 1", "art. ii ust. 2 pkt 2", "art. ii ust. 3", "art. iii", "art. iv", "art. iv pkt 1", "art. iv pkt 2", "art. iv pkt 3", "art. iv pkt 4", "art. iv pkt 5", "art. iv pkt 6", "art. iv pkt 7", "art. iv pkt 8", "art. iv pkt 9", "art. iv pkt 10", "art. v", "art. vi", "art. vi ust. 1", "art. vi ust. 2", "art. vii", "art. viii", "art. ix", "art. ix ust. 1", "art. ix ust. 2", "art. x", "art. xi", "art. xii", "art. xiii", "art. xiii ust. 1", "art. xiii ust. 2", "art. xiii ust. 3", "art. 34 ust. 1", "art. 38", "art. 39 ust. 1", "art. 40", "art. 42", "art. 41^1", "art. 45", "art. 48^1", "art. 50 ust. 1 pkt 6", "art. 50 ust. 2", "art. 79 ust. 1 pkt 3", "art. 36", "art. 88", "art. 124", "art. 121", "art. 123"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨18, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩]
  refs := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨9, 35⟩, ⟨10, 36⟩, ⟨11, 37⟩, ⟨12, 38⟩, ⟨13, 39⟩, ⟨13, 40⟩, ⟨14, 41⟩, ⟨15, 42⟩, ⟨16, 43⟩, ⟨17, 44⟩, ⟨18, 45⟩, ⟨29, 46⟩, ⟨29, 47⟩, ⟨32, 48⟩, ⟨33, 49⟩, ⟨33, 50⟩]
-- usterka: art. iv pkt 1 -> art. 34 ust. 1
-- usterka: art. iv pkt 2 -> art. 38
-- usterka: art. iv pkt 3 -> art. 39 ust. 1
-- usterka: art. iv pkt 4 -> art. 40
-- usterka: art. iv pkt 5 -> art. 42
-- usterka: art. iv pkt 5 -> art. 41^1
-- usterka: art. iv pkt 6 -> art. 45
-- usterka: art. iv pkt 7 -> art. 48^1
-- usterka: art. iv pkt 8 -> art. 50 ust. 1 pkt 6
-- usterka: art. iv pkt 9 -> art. 50 ust. 2
-- usterka: art. iv pkt 10 -> art. 79 ust. 1 pkt 3
-- usterka: art. xi -> art. 36
-- usterka: art. xi -> art. 88
-- usterka: art. xiii ust. 1 -> art. 124
-- usterka: art. xiii ust. 2 -> art. 121
-- usterka: art. xiii ust. 2 -> art. 123 (z: art. 121-123)

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1964_60
