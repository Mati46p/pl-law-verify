import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1990/191: Ustawa z dnia 10 maja 1990 r. Przepisy wprowadzające ustawę o samorządzie terytorialnym i ustawę o pracownikach samorządowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1990_191
open PlLaw

def act : Act where
  eli := "DU/1990/191"
  title := "Ustawa z dnia 10 maja 1990 r. Przepisy wprowadzające ustawę o samorządzie terytorialnym i ustawę o pracownikach samorządowych."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 5 ust. 1", "art. 17 ust. 1", "art. 28 ust. 2", "art. 11 ust. 2", "art. 17 ust. 7", "art. 18 ust. 3"]
  units := [⟨0, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨5, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨6, .art⟩, ⟨50, .art⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩]
  refs := [⟨14, 7⟩, ⟨18, 24⟩, ⟨19, 25⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 8, 9, 10, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]

/-- dubel: art. 5 pkt 1 -/
theorem dup_0 : own[8]! = own[11]! := by decide +kernel
/-- dubel: art. 5 pkt 2 -/
theorem dup_1 : own[9]! = own[12]! := by decide +kernel
/-- dubel: art. 5 pkt 3 -/
theorem dup_2 : own[10]! = own[13]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨15, 51⟩, ⟨25, 52⟩, ⟨39, 53⟩, ⟨50, 54⟩, ⟨50, 55⟩, ⟨50, 56⟩]
-- usterka: art. 10 -> art. 5 ust. 1
-- usterka: art. 15 -> art. 17 ust. 1
-- usterka: art. 29 -> art. 28 ust. 2
-- usterka: art. 40 -> art. 11 ust. 2
-- usterka: art. 40 -> art. 17 ust. 7
-- usterka: art. 40 -> art. 18 ust. 3

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1990_191
