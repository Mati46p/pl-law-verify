import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2000/306: Ustawa z dnia 3 marca 2000 r. o wynagradzaniu osób kierujących niektórymi podmiotami prawnymi. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2019-10-14), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2000_306
open PlLaw

def act : Act where
  eli := "DU/2000/306"
  title := "Ustawa z dnia 3 marca 2000 r. o wynagradzaniu osób kierujących niektórymi podmiotami prawnymi."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 2", "art. 2 pkt 3", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 5 lit. a", "art. 8 pkt 5 lit. b", "art. 8 pkt 6", "art. 8 pkt 6 lit. a", "art. 8 pkt 6 lit. b", "art. 8 pkt 7", "art. 8 pkt 8", "art. 8 pkt 9", "art. 8 pkt 10", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1a", "art. 10 ust. 1a pkt 1", "art. 10 ust. 1a pkt 2", "art. 10 ust. 1b", "art. 10 ust. 1c", "art. 10 ust. 2", "art. 10 ust. 2a", "art. 10 ust. 2b", "art. 10 ust. 3", "art. 10 ust. 3 pkt 1", "art. 10 ust. 3 pkt 1 lit. a", "art. 10 ust. 3 pkt 1 lit. b", "art. 10 ust. 3 pkt 1 lit. c", "art. 10 ust. 3 pkt 2", "art. 10 ust. 3 pkt 2 lit. a", "art. 10 ust. 3 pkt 2 lit. b", "art. 10 ust. 3 pkt 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 6 pkt 1", "art. 10 ust. 6 pkt 2", "art. 10 ust. 8", "art. 10 ust. 9", "art. 10 ust. 9 pkt 1", "art. 10 ust. 9 pkt 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15a", "art. 15b", "art. 29b", "art. 29b ust. 1", "art. 29b ust. 2", "art. 29c", "art. 29d", "art. 29d ust. 1", "art. 29d ust. 2", "art. 29e", "art. 29e ust. 1", "art. 29e ust. 2", "art. 29f", "art. 29f ust. 1", "art. 29f ust. 2", "art. 29g", "art. 30", "art. 2 pkt 1", "art. 1 pkt 17", "art. 2 pkt 2", "art. 2 pkt 4", "art. 1 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .art⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .art⟩]
  refs := [⟨18, 0⟩, ⟨49, 0⟩, ⟨53, 0⟩, ⟨16, 1⟩, ⟨16, 1⟩, ⟨17, 1⟩, ⟨17, 1⟩, ⟨32, 1⟩, ⟨32, 1⟩, ⟨39, 1⟩, ⟨65, 1⟩, ⟨68, 1⟩, ⟨79, 1⟩, ⟨40, 2⟩, ⟨43, 7⟩, ⟨104, 7⟩, ⟨107, 7⟩, ⟨110, 7⟩, ⟨46, 11⟩, ⟨27, 16⟩, ⟨30, 16⟩, ⟨32, 16⟩, ⟨37, 16⟩, ⟨46, 16⟩, ⟨79, 16⟩, ⟨90, 16⟩, ⟨100, 16⟩, ⟨50, 20⟩, ⟨94, 20⟩, ⟨104, 20⟩, ⟨107, 20⟩, ⟨110, 20⟩, ⟨32, 23⟩, ⟨32, 23⟩, ⟨52, 23⟩, ⟨97, 27⟩, ⟨87, 28⟩, ⟨97, 38⟩, ⟨99, 38⟩, ⟨101, 38⟩, ⟨103, 38⟩, ⟨106, 38⟩, ⟨109, 38⟩, ⟨111, 38⟩, ⟨97, 58⟩, ⟨97, 90⟩]
  repealed := [3, 4, 5, 6, 10, 12, 13, 14, 19, 21, 22, 24, 35, 41, 42, 51, 67]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 30]
  gaps := [(15, 30)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨28, 113⟩, ⟨29, 113⟩, ⟨32, 113⟩, ⟨59, 113⟩, ⟨63, 113⟩, ⟨65, 113⟩, ⟨66, 113⟩, ⟨69, 113⟩, ⟨73, 113⟩, ⟨79, 113⟩, ⟨81, 113⟩, ⟨88, 113⟩, ⟨32, 114⟩, ⟨46, 114⟩, ⟨63, 114⟩, ⟨79, 114⟩, ⟨81, 114⟩, ⟨68, 115⟩, ⟨76, 116⟩, ⟨93, 117⟩]
-- usterka: art. 5 ust. 2 -> art. 2 pkt 1
-- usterka: art. 5 ust. 3 -> art. 2 pkt 1
-- usterka: art. 6 ust. 1 -> art. 2 pkt 1
-- usterka: art. 10 ust. 1 -> art. 2 pkt 1
-- usterka: art. 10 ust. 1b -> art. 2 pkt 1
-- usterka: art. 10 ust. 2 -> art. 2 pkt 1
-- usterka: art. 10 ust. 2a -> art. 2 pkt 1
-- usterka: art. 10 ust. 3 pkt 1 -> art. 2 pkt 1
-- usterka: art. 10 ust. 3 pkt 2 -> art. 2 pkt 1
-- usterka: art. 10 ust. 6 -> art. 2 pkt 1
-- usterka: art. 10 ust. 6 pkt 2 -> art. 2 pkt 1
-- usterka: art. 11 ust. 2 -> art. 2 pkt 1
-- usterka: art. 6 ust. 1 -> art. 1 pkt 17
-- usterka: art. 8 pkt 6 -> art. 1 pkt 17
-- usterka: art. 10 ust. 1b -> art. 1 pkt 17
-- usterka: art. 10 ust. 6 -> art. 1 pkt 17
-- usterka: art. 10 ust. 6 pkt 2 -> art. 1 pkt 17
-- usterka: art. 10 ust. 3 -> art. 2 pkt 2
-- usterka: art. 10 ust. 3 pkt 3 -> art. 2 pkt 4
-- usterka: art. 14 ust. 1 -> art. 1 pkt 2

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
-- luka: art. 15 -> art. 30

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2000_306
