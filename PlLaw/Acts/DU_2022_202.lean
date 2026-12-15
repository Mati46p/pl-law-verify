import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/202: Ustawa z dnia 26 stycznia 2022 r. o szczególnych rozwiązaniach służących ochronie odbiorców paliw gazowych w związku z sytuacją na rynku gazu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2022_202
open PlLaw

def act : Act where
  eli := "DU/2022/202"
  title := "Ustawa z dnia 26 stycznia 2022 r. o szczególnych rozwiązaniach służących ochronie odbiorców paliw gazowych w związku z sytuacją na rynku gazu"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2 pkt 5", "art. 8 ust. 2 pkt 6", "art. 8 ust. 2 pkt 7", "art. 8 ust. 2 pkt 8", "art. 8 ust. 2 pkt 9", "art. 8 ust. 2 pkt 10", "art. 8 ust. 2 pkt 11", "art. 8 ust. 2 pkt 12", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 7", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 4 pkt 1", "art. 11 ust. 4 pkt 2", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 7 pkt 1", "art. 11 ust. 7 pkt 2", "art. 11 ust. 7 pkt 3", "art. 11 ust. 7 pkt 4", "art. 11 ust. 8", "art. 11 ust. 9", "art. 11 ust. 10", "art. 11 ust. 11", "art. 11 ust. 11 pkt 1", "art. 11 ust. 11 pkt 2", "art. 11 ust. 12", "art. 11 ust. 13", "art. 11 ust. 14", "art. 11 ust. 15", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 2 lit. a", "art. 14 ust. 1 pkt 2 lit. b", "art. 14 ust. 1 pkt 2 lit. c", "art. 14 ust. 1 pkt 2 lit. d", "art. 14 ust. 1 pkt 2 lit. e", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 5 pkt 1", "art. 14 ust. 5 pkt 2", "art. 14 ust. 6", "art. 14 ust. 7", "art. 14 ust. 8", "art. 14 ust. 9", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 4 pkt 1", "art. 15 ust. 4 pkt 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 20 ust. 2 pkt 3", "art. 20 ust. 2 pkt 4", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩]
  refs := [⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨19, 0⟩, ⟨20, 0⟩, ⟨20, 0⟩, ⟨20, 0⟩, ⟨33, 0⟩, ⟨34, 0⟩, ⟨34, 0⟩, ⟨34, 0⟩, ⟨35, 0⟩, ⟨37, 0⟩, ⟨38, 0⟩, ⟨39, 0⟩, ⟨40, 0⟩, ⟨41, 0⟩, ⟨43, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨47, 0⟩, ⟨47, 0⟩, ⟨47, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨48, 0⟩, ⟨49, 0⟩, ⟨49, 0⟩, ⟨58, 0⟩, ⟨58, 0⟩, ⟨59, 0⟩, ⟨59, 0⟩, ⟨60, 0⟩, ⟨60, 0⟩, ⟨67, 0⟩, ⟨78, 0⟩, ⟨78, 0⟩, ⟨78, 0⟩, ⟨79, 0⟩, ⟨80, 0⟩, ⟨80, 0⟩, ⟨80, 0⟩, ⟨81, 0⟩, ⟨83, 0⟩, ⟨83, 0⟩, ⟨86, 0⟩, ⟨87, 0⟩, ⟨104, 0⟩, ⟨105, 0⟩, ⟨115, 0⟩, ⟨130, 4⟩, ⟨134, 4⟩, ⟨116, 17⟩, ⟨116, 17⟩, ⟨52, 45⟩, ⟨54, 45⟩, ⟨55, 45⟩, ⟨56, 45⟩, ⟨59, 45⟩, ⟨78, 45⟩, ⟨111, 45⟩, ⟨52, 46⟩, ⟨112, 46⟩, ⟨81, 51⟩, ⟨118, 108⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135]

/-- dubel: art. 8 ust. 2 pkt 1 -/
theorem dup_0 : own[21]! = own[33]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 2 -/
theorem dup_1 : own[22]! = own[34]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 3 -/
theorem dup_2 : own[23]! = own[35]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 4 -/
theorem dup_3 : own[24]! = own[36]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 5 -/
theorem dup_4 : own[25]! = own[37]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 6 -/
theorem dup_5 : own[26]! = own[38]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 7 -/
theorem dup_6 : own[27]! = own[39]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 8 -/
theorem dup_7 : own[28]! = own[40]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 9 -/
theorem dup_8 : own[29]! = own[41]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 10 -/
theorem dup_9 : own[30]! = own[42]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 11 -/
theorem dup_10 : own[31]! = own[43]! := by decide +kernel
/-- dubel: art. 8 ust. 2 pkt 12 -/
theorem dup_11 : own[32]! = own[44]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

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
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[21]! = own[33]! ∧ own[22]! = own[34]! ∧ own[23]! = own[35]! ∧ own[24]! = own[36]! ∧ own[25]! = own[37]! ∧ own[26]! = own[38]! ∧ own[27]! = own[39]! ∧ own[28]! = own[40]! ∧ own[29]! = own[41]! ∧ own[30]! = own[42]! ∧ own[31]! = own[43]! ∧ own[32]! = own[44]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9, dup_10, dup_11⟩

end PlLaw.Acts.DU_2022_202
