import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1990/540: Ustawa z dnia 14 grudnia 1990 r. o rewaloryzacji emerytur i rent dla osób, które ukończyły 80 lat, oraz o zmianie niektórych przepisów o zaopatrzeniu emerytalnym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1990_540
open PlLaw

def act : Act where
  eli := "DU/1990/540"
  title := "Ustawa z dnia 14 grudnia 1990 r. o rewaloryzacji emerytur i rent dla osób, które ukończyły 80 lat, oraz o zmianie niektórych przepisów o zaopatrzeniu emerytalnym."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 7", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 9 pkt 5", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 2 lit. a", "art. 11 pkt 2 lit. b", "art. 11 pkt 2 lit. c", "art. 11 pkt 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 2 lit. a", "art. 12 pkt 2 lit. b", "art. 12 pkt 2 lit. c", "art. 12 pkt 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 15", "art. 28", "art. 16", "art. 3 ust. 2", "art. 6^1", "art. 6^2", "art. 6^4", "art. 29", "art. 29a"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .art⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩]
  refs := [⟨14, 16⟩, ⟨15, 1⟩, ⟨20, 2⟩, ⟨21, 11⟩, ⟨22, 9⟩, ⟨38, 27⟩, ⟨45, 27⟩, ⟨54, 0⟩, ⟨55, 28⟩, ⟨55, 37⟩, ⟨55, 44⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55]

/-- dubel: art. 4 pkt 1 -/
theorem dup_0 : own[20]! = own[23]! := by decide +kernel
/-- dubel: art. 4 pkt 2 -/
theorem dup_1 : own[21]! = own[24]! := by decide +kernel
/-- dubel: art. 4 pkt 3 -/
theorem dup_2 : own[22]! = own[25]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨14, 56⟩, ⟨15, 57⟩, ⟨15, 57⟩, ⟨21, 58⟩, ⟨22, 58⟩, ⟨39, 59⟩, ⟨43, 60⟩, ⟨43, 61⟩, ⟨46, 59⟩, ⟨50, 60⟩, ⟨50, 61⟩, ⟨52, 62⟩, ⟨53, 63⟩]
-- usterka: art. 2 pkt 1 -> art. 28
-- usterka: art. 2 pkt 2 -> art. 16
-- usterka: art. 2 pkt 2 -> art. 16 (z: art. 16 i 16)
-- usterka: art. 4 pkt 2 -> art. 3 ust. 2
-- usterka: art. 4 pkt 3 -> art. 3 ust. 2
-- usterka: art. 11 pkt 2 -> art. 6^1
-- usterka: art. 11 pkt 3 -> art. 6^2
-- usterka: art. 11 pkt 3 -> art. 6^4 (z: art. 6^2-6^4)
-- usterka: art. 12 pkt 2 -> art. 6^1
-- usterka: art. 12 pkt 3 -> art. 6^2
-- usterka: art. 12 pkt 3 -> art. 6^4 (z: art. 6^2-6^4)
-- usterka: art. 13 pkt 1 -> art. 29
-- usterka: art. 13 pkt 2 -> art. 29a

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1990_540
