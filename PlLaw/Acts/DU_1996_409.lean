import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1996/409: Ustawa z dnia 4 lipca 1996 r. o zmianie ustaw o podatku rolnym, o lasach, o podatkach i opłatach lokalnych oraz o ochronie przyrody. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1996_409
open PlLaw

def act : Act where
  eli := "DU/1996/409"
  title := "Ustawa z dnia 4 lipca 1996 r. o zmianie ustaw o podatku rolnym, o lasach, o podatkach i opłatach lokalnych oraz o ochronie przyrody."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 7 lit. d", "art. 1 pkt 7 lit. e", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 3 pkt 4 lit. c", "art. 3 pkt 4 lit. d", "art. 3 pkt 4 lit. e", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 5 lit. d", "art. 3 pkt 5 lit. e", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 8 lit. a", "art. 3 pkt 8 lit. b", "art. 3 pkt 8 lit. c", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 14", "art. 3 pkt 14 lit. a", "art. 3 pkt 14 lit. b", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 6 ust. 1", "art. 6a", "art. 6b", "art. 12", "art. 13", "art. 13a", "art. 13d", "art. 60", "art. 61", "art. 62", "art. 63", "art. 64 ust. 1", "art. 65", "art. 65a", "art. 66", "art. 80", "art. 10", "art. 11", "art. 14", "art. 15 ust. 2", "art. 16", "art. 19 pkt 1", "art. 20"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨19, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨30, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨63, .art⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .art⟩]
  refs := [⟨1, 0⟩, ⟨4, 20⟩, ⟨5, 31⟩, ⟨21, 65⟩, ⟨32, 20⟩, ⟨33, 31⟩, ⟨36, 64⟩, ⟨37, 65⟩, ⟨43, 66⟩, ⟨67, 66⟩]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := by decide +kernel

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨6, 68⟩, ⟨7, 69⟩, ⟨8, 70⟩, ⟨8, 69⟩, ⟨9, 71⟩, ⟨15, 72⟩, ⟨16, 73⟩, ⟨19, 74⟩, ⟨22, 75⟩, ⟨23, 76⟩, ⟨24, 77⟩, ⟨25, 78⟩, ⟨26, 79⟩, ⟨27, 80⟩, ⟨28, 81⟩, ⟨29, 82⟩, ⟨30, 83⟩, ⟨49, 84⟩, ⟨50, 85⟩, ⟨51, 71⟩, ⟨55, 72⟩, ⟨56, 86⟩, ⟨57, 87⟩, ⟨58, 88⟩, ⟨59, 89⟩, ⟨60, 90⟩, ⟨63, 86⟩]
-- usterka: art. 1 pkt 4 -> art. 6 ust. 1
-- usterka: art. 1 pkt 5 -> art. 6a
-- usterka: art. 1 pkt 6 -> art. 6b
-- usterka: art. 1 pkt 6 -> art. 6a
-- usterka: art. 1 pkt 7 -> art. 12
-- usterka: art. 1 pkt 8 -> art. 13
-- usterka: art. 1 pkt 9 -> art. 13a
-- usterka: art. 1 pkt 10 -> art. 13d
-- usterka: art. 2 pkt 2 -> art. 60
-- usterka: art. 2 pkt 3 -> art. 61
-- usterka: art. 2 pkt 4 -> art. 62
-- usterka: art. 2 pkt 5 -> art. 63
-- usterka: art. 2 pkt 6 -> art. 64 ust. 1
-- usterka: art. 2 pkt 7 -> art. 65
-- usterka: art. 2 pkt 8 -> art. 65a
-- usterka: art. 2 pkt 9 -> art. 66
-- usterka: art. 2 pkt 10 -> art. 80
-- usterka: art. 3 pkt 6 -> art. 10
-- usterka: art. 3 pkt 7 -> art. 11
-- usterka: art. 3 pkt 8 -> art. 12
-- usterka: art. 3 pkt 9 -> art. 13
-- usterka: art. 3 pkt 10 -> art. 14
-- usterka: art. 3 pkt 11 -> art. 15 ust. 2
-- usterka: art. 3 pkt 12 -> art. 16
-- usterka: art. 3 pkt 13 -> art. 19 pkt 1
-- usterka: art. 3 pkt 14 -> art. 20
-- usterka: art. 4 -> art. 14

theorem faults_broken : ∀ r ∈ faults, act.broken r := by decide +kernel

end PlLaw.Acts.DU_1996_409
