import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/733: Ustawa z dnia 20 sierpnia 1997 r. o zmianie ustawy o ewidencji ludności i dowodach osobistych oraz ustawy o działalności gospodarczej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_733
open PlLaw

def act : Act where
  eli := "DU/1997/733"
  title := "Ustawa z dnia 20 sierpnia 1997 r. o zmianie ustawy o ewidencji ludności i dowodach osobistych oraz ustawy o działalności gospodarczej."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 32 lit. a", "art. 1 pkt 32 lit. b", "art. 1 pkt 33", "art. 1 pkt 34", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 23", "art. 24", "art. 25", "art. 27", "art. 11", "art. 14", "art. 15", "art. 20", "art. 21", "art. 29", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36a", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 55"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨2, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩]
  refs := [⟨1, 45⟩, ⟨1, 48⟩, ⟨2, 46⟩, ⟨3, 51⟩, ⟨6, 52⟩, ⟨48, 46⟩, ⟨48, 47⟩, ⟨48, 0⟩, ⟨49, 0⟩, ⟨50, 51⟩, ⟨52, 1⟩, ⟨52, 50⟩, ⟨52, 51⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 53⟩, ⟨1, 54⟩, ⟨1, 55⟩, ⟨1, 56⟩, ⟨7, 57⟩, ⟨8, 58⟩, ⟨9, 59⟩, ⟨12, 60⟩, ⟨13, 61⟩, ⟨14, 62⟩, ⟨16, 63⟩, ⟨17, 64⟩, ⟨18, 65⟩, ⟨19, 66⟩, ⟨20, 67⟩, ⟨21, 67⟩, ⟨21, 68⟩, ⟨22, 69⟩, ⟨23, 70⟩, ⟨24, 71⟩, ⟨25, 72⟩, ⟨26, 73⟩, ⟨27, 74⟩, ⟨28, 75⟩, ⟨29, 76⟩, ⟨30, 77⟩, ⟨31, 78⟩, ⟨34, 79⟩, ⟨37, 80⟩, ⟨38, 81⟩, ⟨39, 82⟩, ⟨40, 83⟩, ⟨43, 84⟩, ⟨44, 85⟩, ⟨48, 64⟩, ⟨48, 74⟩]
-- usterka: art. 1 pkt 1 -> art. 23
-- usterka: art. 1 pkt 1 -> art. 24
-- usterka: art. 1 pkt 1 -> art. 25
-- usterka: art. 1 pkt 1 -> art. 27
-- usterka: art. 1 pkt 5 -> art. 11
-- usterka: art. 1 pkt 6 -> art. 14
-- usterka: art. 1 pkt 7 -> art. 15
-- usterka: art. 1 pkt 8 -> art. 20
-- usterka: art. 1 pkt 9 -> art. 21
-- usterka: art. 1 pkt 10 -> art. 29
-- usterka: art. 1 pkt 12 -> art. 32
-- usterka: art. 1 pkt 13 -> art. 33
-- usterka: art. 1 pkt 14 -> art. 34
-- usterka: art. 1 pkt 15 -> art. 35
-- usterka: art. 1 pkt 16 -> art. 36
-- usterka: art. 1 pkt 17 -> art. 36
-- usterka: art. 1 pkt 17 -> art. 36a
-- usterka: art. 1 pkt 18 -> art. 37
-- usterka: art. 1 pkt 19 -> art. 38
-- usterka: art. 1 pkt 20 -> art. 39
-- usterka: art. 1 pkt 21 -> art. 40
-- usterka: art. 1 pkt 22 -> art. 41
-- usterka: art. 1 pkt 23 -> art. 42
-- usterka: art. 1 pkt 24 -> art. 43
-- usterka: art. 1 pkt 25 -> art. 44
-- usterka: art. 1 pkt 26 -> art. 45
-- usterka: art. 1 pkt 27 -> art. 46
-- usterka: art. 1 pkt 28 -> art. 47
-- usterka: art. 1 pkt 29 -> art. 48
-- usterka: art. 1 pkt 30 -> art. 49
-- usterka: art. 1 pkt 31 -> art. 50
-- usterka: art. 1 pkt 32 -> art. 51
-- usterka: art. 1 pkt 33 -> art. 52
-- usterka: art. 1 pkt 34 -> art. 55
-- usterka: art. 5 -> art. 33
-- usterka: art. 5 -> art. 42 (z: art. 33, 42)

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1997_733
