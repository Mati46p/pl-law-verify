import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/2783: Ustawa z dnia 17 grudnia 2004 r. o zmianie ustawy o ochronie praw lokatorów, mieszkaniowym zasobie gminy i o zmianie Kodeksu cywilnego oraz o zmianie niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_2783
open PlLaw

def act : Act where
  eli := "DU/2004/2783"
  title := "Ustawa z dnia 17 grudnia 2004 r. o zmianie ustawy o ochronie praw lokatorów, mieszkaniowym zasobie gminy i o zmianie Kodeksu cywilnego oraz o zmianie niektórych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 11 lit. c", "art. 1 pkt 11 lit. d", "art. 1 pkt 11 lit. e", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 13 lit. c", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 16 lit. c", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 6a", "art. 6g", "art. 7", "art. 8", "art. 8a", "art. 9", "art. 9a", "art. 11", "art. 12", "art. 14", "art. 18 ust. 3", "art. 20", "art. 21", "art. 23 ust. 2", "art. 29", "art. 32", "art. 36 ust. 2", "art. 685^1", "art. 30 ust. 5", "art. 3 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨4, .pkt⟩, ⟨37, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩]
  refs := [⟨1, 38⟩, ⟨4, 39⟩, ⟨6, 42⟩, ⟨7, 42⟩, ⟨40, 0⟩, ⟨41, 38⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨7, 43⟩, ⟨7, 44⟩, ⟨8, 45⟩, ⟨9, 46⟩, ⟨10, 46⟩, ⟨10, 47⟩, ⟨11, 48⟩, ⟨14, 48⟩, ⟨14, 49⟩, ⟨15, 50⟩, ⟨21, 51⟩, ⟨22, 52⟩, ⟨26, 53⟩, ⟨27, 54⟩, ⟨30, 55⟩, ⟨34, 56⟩, ⟨35, 57⟩, ⟨36, 58⟩, ⟨37, 59⟩, ⟨38, 60⟩, ⟨39, 61⟩, ⟨40, 62⟩]
-- usterka: art. 1 pkt 5 -> art. 6a
-- usterka: art. 1 pkt 5 -> art. 6g (z: art. 6a-6g)
-- usterka: art. 1 pkt 6 -> art. 7
-- usterka: art. 1 pkt 7 -> art. 8
-- usterka: art. 1 pkt 8 -> art. 8
-- usterka: art. 1 pkt 8 -> art. 8a
-- usterka: art. 1 pkt 9 -> art. 9
-- usterka: art. 1 pkt 10 -> art. 9
-- usterka: art. 1 pkt 10 -> art. 9a
-- usterka: art. 1 pkt 11 -> art. 11
-- usterka: art. 1 pkt 12 -> art. 12
-- usterka: art. 1 pkt 13 -> art. 14
-- usterka: art. 1 pkt 14 -> art. 18 ust. 3
-- usterka: art. 1 pkt 15 -> art. 20
-- usterka: art. 1 pkt 16 -> art. 21
-- usterka: art. 1 pkt 17 -> art. 23 ust. 2
-- usterka: art. 1 pkt 18 -> art. 29
-- usterka: art. 1 pkt 19 -> art. 32
-- usterka: art. 1 pkt 20 -> art. 36 ust. 2
-- usterka: art. 2 -> art. 685^1
-- usterka: art. 3 -> art. 30 ust. 5
-- usterka: art. 4 -> art. 3 ust. 1

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_2004_2783
