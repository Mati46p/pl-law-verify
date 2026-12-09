import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2003/1864: Ustawa z dnia 12 września 2003 r. o zmianie ustawy o zasadach uznawania nabytych w państwach członkowskich Unii Europejskiej kwalifikacji do wykonywania zawodów regulowanych oraz o zmianie niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2003_1864
open PlLaw

def act : Act where
  eli := "DU/2003/1864"
  title := "Ustawa z dnia 12 września 2003 r. o zmianie ustawy o zasadach uznawania nabytych w państwach członkowskich Unii Europejskiej kwalifikacji do wykonywania zawodów regulowanych oraz o zmianie niektórych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 1 lit. e", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 6 pkt 4 lit. a", "art. 6 pkt 4 lit. b", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 7 ust. 3", "art. 10 pkt 2", "art. 11", "art. 13", "art. 14 ust. 3", "art. 15", "art. 16", "art. 16a", "art. 16b", "art. 4a ust. 3", "art. 8 pkt 4", "art. 8a", "art. 2 pkt 7", "art. 10", "art. 7 ust. 1", "art. 13 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .art⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩]
  refs := [⟨1, 17⟩, ⟨7, 22⟩, ⟨18, 34⟩, ⟨24, 38⟩, ⟨27, 22⟩, ⟨35, 22⟩, ⟨39, 0⟩, ⟨39, 0⟩, ⟨40, 17⟩, ⟨40, 17⟩, ⟨41, 17⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨8, 42⟩, ⟨9, 43⟩, ⟨10, 44⟩, ⟨13, 45⟩, ⟨14, 46⟩, ⟨15, 47⟩, ⟨16, 48⟩, ⟨16, 49⟩, ⟨16, 50⟩, ⟨17, 51⟩, ⟨23, 52⟩, ⟨24, 53⟩, ⟨26, 54⟩, ⟨28, 55⟩, ⟨36, 56⟩, ⟨37, 44⟩, ⟨39, 57⟩, ⟨39, 57⟩]
-- usterka: art. 1 pkt 3 -> art. 7 ust. 3
-- usterka: art. 1 pkt 4 -> art. 10 pkt 2
-- usterka: art. 1 pkt 5 -> art. 11
-- usterka: art. 1 pkt 6 -> art. 13
-- usterka: art. 1 pkt 7 -> art. 14 ust. 3
-- usterka: art. 1 pkt 8 -> art. 15
-- usterka: art. 1 pkt 9 -> art. 16
-- usterka: art. 1 pkt 9 -> art. 16a
-- usterka: art. 1 pkt 9 -> art. 16b (z: art. 16a i 16b)
-- usterka: art. 2 -> art. 4a ust. 3
-- usterka: art. 5 pkt 1 -> art. 8 pkt 4
-- usterka: art. 5 pkt 2 -> art. 8a
-- usterka: art. 6 pkt 1 -> art. 2 pkt 7
-- usterka: art. 6 pkt 3 -> art. 10
-- usterka: art. 7 pkt 2 -> art. 7 ust. 1
-- usterka: art. 7 pkt 3 -> art. 11
-- usterka: art. 8 pkt 1 -> art. 13 ust. 2
-- usterka: art. 8 pkt 1 -> art. 13 ust. 2

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2003_1864
