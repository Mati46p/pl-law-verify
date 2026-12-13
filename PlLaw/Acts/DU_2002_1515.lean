import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1515: Ustawa z dnia 11 października 2002 r. o zmianie ustawy o zaopatrzeniu inwalidów wojennych i wojskowych oraz ich rodzin, ustawy o kombatantach oraz niektórych osobach będących ofiarami represji wojennych i okresu powojennego, ustawy o podatku dochodowym od osób fizycznych oraz ustawy o zasiłkach rodzinnych, pielęgnacyjnych i wychowawczych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2002_1515
open PlLaw

def act : Act where
  eli := "DU/2002/1515"
  title := "Ustawa z dnia 11 października 2002 r. o zmianie ustawy o zaopatrzeniu inwalidów wojennych i wojskowych oraz ich rodzin, ustawy o kombatantach oraz niektórych osobach będących ofiarami represji wojennych i okresu powojennego, ustawy o podatku dochodowym od osób fizycznych oraz ustawy o zasiłkach rodzinnych, pielęgnacyjnych i wychowawczych."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 4 pkt 1", "art. 1 ust. 4 pkt 2", "art. 1 ust. 4 pkt 3", "art. 1 ust. 4 pkt 4", "art. 1 ust. 4 pkt 5", "art. 1 ust. 5", "art. 1 ust. 5 pkt 3", "art. 1 ust. 5 pkt 4", "art. 23b", "art. 23b ust. 1", "art. 23b ust. 2", "art. 23b ust. 3", "art. 23b ust. 4", "art. 23b ust. 5", "art. 23b ust. 6", "art. 23c", "art. 23c ust. 1", "art. 23c ust. 2", "art. 23c ust. 3", "art. 23c ust. 3 pkt 5", "art. 23c ust. 3 pkt 6", "art. 23c ust. 3 pkt 7", "art. 23c ust. 3 pkt 8", "art. 23c ust. 3 pkt 9", "art. 23c ust. 3 pkt 10", "art. 23c ust. 3 pkt 11", "art. 23c ust. 3 pkt 12", "art. 23c ust. 3 pkt 13", "art. 23c ust. 3 pkt 14", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 1 lit. d", "art. 2 ust. 6", "art. 2 ust. 7", "art. 2 ust. 7 pkt 2", "art. 2 ust. 7 pkt 2 lit. a", "art. 2 ust. 7 pkt 2 lit. b", "art. 2 ust. 7 pkt 2 lit. c", "art. 2 ust. 7 pkt 2 lit. d", "art. 2 ust. 3b", "art. 2 ust. 3b pkt 3", "art. 2 ust. 3b pkt 3 lit. a", "art. 2 ust. 3b pkt 3 lit. b", "art. 2 ust. 3b pkt 4", "art. 2 ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1a", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 4", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 2 lit. a", "art. 10 pkt 2 lit. b", "art. 10 pkt 2 lit. c", "art. 10 pkt 2 lit. d", "art. 10 pkt 3", "art. 10 pkt 4", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 4 ust. 2", "art. 27", "art. 44", "art. 58", "art. 28", "art. 42 ust. 2", "art. 56 ust. 4", "art. 63"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩]
  refs := [⟨72, 0⟩, ⟨58, 34⟩, ⟨60, 34⟩, ⟨72, 34⟩, ⟨81, 34⟩, ⟨82, 53⟩, ⟨82, 57⟩, ⟨82, 58⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨28, 86⟩, ⟨29, 87⟩, ⟨29, 88⟩, ⟨29, 89⟩, ⟨29, 90⟩, ⟨30, 91⟩, ⟨32, 91⟩, ⟨30, 92⟩, ⟨33, 93⟩]
-- usterka: art. 23c ust. 3 pkt 9 -> art. 4 ust. 2
-- usterka: art. 23c ust. 3 pkt 10 -> art. 27
-- usterka: art. 23c ust. 3 pkt 10 -> art. 44
-- usterka: art. 23c ust. 3 pkt 10 -> art. 58
-- usterka: art. 23c ust. 3 pkt 10 -> art. 28 (z: art. 27, 28)
-- usterka: art. 23c ust. 3 pkt 11 -> art. 42 ust. 2
-- usterka: art. 23c ust. 3 pkt 13 -> art. 42 ust. 2
-- usterka: art. 23c ust. 3 pkt 11 -> art. 56 ust. 4
-- usterka: art. 23c ust. 3 pkt 14 -> art. 63

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2002_1515
