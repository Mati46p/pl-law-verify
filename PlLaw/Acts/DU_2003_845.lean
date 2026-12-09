import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2003/845: Ustawa z dnia 10 kwietnia 2003 r. o zmianie ustawy o zawodzie lekarza oraz ustawy o zmianie ustawy o zawodzie lekarza oraz o zmianie innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2003_845
open PlLaw

def act : Act where
  eli := "DU/2003/845"
  title := "Ustawa z dnia 10 kwietnia 2003 r. o zmianie ustawy o zawodzie lekarza oraz ustawy o zmianie ustawy o zawodzie lekarza oraz o zmianie innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 3 lit. d", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 10 lit. c", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 11 lit. c", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 2 ust. 2", "art. 5 ust. 1", "art. 6 ust. 1", "art. 7 ust. 1", "art. 8 ust. 2", "art. 9 ust. 2", "art. 10 ust. 1", "art. 15 ust. 2", "art. 16 ust. 1", "art. 19 ust. 1", "art. 50 ust. 5a", "art. 5a", "art. 5b", "art. 5e", "art. 6b", "art. 10 ust. 4", "art. 15", "art. 16", "art. 16a", "art. 19", "art. 20a", "art. 20b", "art. 43 ust. 2", "art. 57", "art. 9 pkt 1", "art. 9 ust. 1 pkt 1", "art. 63", "art. 6 ust. 3", "art. 6 ust. 7", "art. 63a", "art. 8", "art. 7 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩]
  refs := [⟨1, 0⟩, ⟨1, 38⟩, ⟨2, 37⟩, ⟨5, 40⟩, ⟨14, 41⟩, ⟨20, 42⟩, ⟨40, 0⟩, ⟨42, 1⟩, ⟨42, 37⟩, ⟨42, 41⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 43⟩, ⟨1, 44⟩, ⟨1, 45⟩, ⟨1, 46⟩, ⟨1, 47⟩, ⟨1, 48⟩, ⟨1, 49⟩, ⟨1, 50⟩, ⟨1, 51⟩, ⟨1, 52⟩, ⟨1, 53⟩, ⟨6, 54⟩, ⟨6, 54⟩, ⟨6, 55⟩, ⟨10, 54⟩, ⟨13, 54⟩, ⟨13, 55⟩, ⟨13, 56⟩, ⟨19, 57⟩, ⟨21, 58⟩, ⟨22, 59⟩, ⟨26, 60⟩, ⟨30, 61⟩, ⟨31, 62⟩, ⟨32, 63⟩, ⟨32, 64⟩, ⟨33, 65⟩, ⟨34, 66⟩, ⟨34, 67⟩, ⟨34, 68⟩, ⟨35, 69⟩, ⟨35, 70⟩, ⟨35, 71⟩, ⟨36, 72⟩, ⟨37, 73⟩, ⟨37, 74⟩]
-- usterka: art. 1 pkt 1 -> art. 2 ust. 2
-- usterka: art. 1 pkt 1 -> art. 5 ust. 1
-- usterka: art. 1 pkt 1 -> art. 6 ust. 1
-- usterka: art. 1 pkt 1 -> art. 7 ust. 1
-- usterka: art. 1 pkt 1 -> art. 8 ust. 2
-- usterka: art. 1 pkt 1 -> art. 9 ust. 2
-- usterka: art. 1 pkt 1 -> art. 10 ust. 1
-- usterka: art. 1 pkt 1 -> art. 15 ust. 2
-- usterka: art. 1 pkt 1 -> art. 16 ust. 1
-- usterka: art. 1 pkt 1 -> art. 19 ust. 1
-- usterka: art. 1 pkt 1 -> art. 50 ust. 5a
-- usterka: art. 1 pkt 3 lit. a -> art. 5a
-- usterka: art. 1 pkt 3 lit. a -> art. 5a
-- usterka: art. 1 pkt 3 lit. a -> art. 5b (z: art. 5a i 5b)
-- usterka: art. 1 pkt 4 -> art. 5a
-- usterka: art. 1 pkt 5 -> art. 5a
-- usterka: art. 1 pkt 5 -> art. 5b
-- usterka: art. 1 pkt 5 -> art. 5e (z: art. 5b-5e)
-- usterka: art. 1 pkt 7 -> art. 6b
-- usterka: art. 1 pkt 9 -> art. 10 ust. 4
-- usterka: art. 1 pkt 10 -> art. 15
-- usterka: art. 1 pkt 11 -> art. 16
-- usterka: art. 1 pkt 12 -> art. 16a
-- usterka: art. 1 pkt 13 -> art. 19
-- usterka: art. 1 pkt 14 -> art. 20a
-- usterka: art. 1 pkt 14 -> art. 20b (z: art. 20a i 20b)
-- usterka: art. 1 pkt 15 -> art. 43 ust. 2
-- usterka: art. 1 pkt 16 -> art. 57
-- usterka: art. 1 pkt 16 -> art. 9 pkt 1
-- usterka: art. 1 pkt 16 -> art. 9 ust. 1 pkt 1
-- usterka: art. 1 pkt 17 -> art. 63
-- usterka: art. 1 pkt 17 -> art. 6 ust. 3
-- usterka: art. 1 pkt 17 -> art. 6 ust. 7
-- usterka: art. 1 pkt 18 -> art. 63a
-- usterka: art. 2 -> art. 8
-- usterka: art. 2 -> art. 7 ust. 2

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2003_845
