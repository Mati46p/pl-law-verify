import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1992/254: Ustawa z dnia 20 czerwca 1992 r. o uprawnieniach do ulgowych przejazdów środkami publicznego transportu zbiorowego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/380 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1992_254
open PlLaw

def act : Act where
  eli := "DU/1992/254"
  title := "Ustawa z dnia 20 czerwca 1992 r. o uprawnieniach do ulgowych przejazdów środkami publicznego transportu zbiorowego"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 1a ust. 4", "art. 1a ust. 4 pkt 1", "art. 1a ust. 4 pkt 2", "art. 1a ust. 4 pkt 3", "art. 1a ust. 4 pkt 3a", "art. 1a ust. 4 pkt 4", "art. 1a ust. 5", "art. 1b", "art. 1b ust. 1", "art. 1b ust. 1 pkt 1", "art. 1b ust. 1 pkt 2", "art. 1b ust. 1 pkt 3", "art. 1b ust. 1 pkt 4", "art. 1b ust. 1 pkt 5", "art. 1b ust. 1 pkt 6", "art. 1b ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 2a", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 2", "art. 2 ust. 2a", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 5 pkt 1", "art. 2 ust. 5 pkt 2", "art. 2 ust. 6", "art. 2 ust. 7", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1a", "art. 4 ust. 2", "art. 4 ust. 2a", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 4 pkt 1", "art. 4 ust. 4 pkt 2", "art. 4 ust. 4 pkt 2a", "art. 4 ust. 4 pkt 2a lit. a", "art. 4 ust. 4 pkt 2a lit. b", "art. 4 ust. 4 pkt 2a lit. c", "art. 4 ust. 4 pkt 2a lit. d", "art. 4 ust. 4 pkt 3", "art. 4 ust. 4 pkt 4", "art. 4 ust. 4 pkt 5", "art. 4 ust. 4a", "art. 4 ust. 4b", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 6a", "art. 4 ust. 6b", "art. 4 ust. 7", "art. 4 ust. 7 pkt 1", "art. 4 ust. 7 pkt 2", "art. 4 ust. 7 pkt 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1a", "art. 5 ust. 1b", "art. 5 ust. 1c", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 3", "art. 8", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 1a", "art. 8a ust. 2", "art. 8a ust. 2a", "art. 8a ust. 2a pkt 1", "art. 8a ust. 2a pkt 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 8a ust. 4 pkt 1", "art. 8a ust. 4 pkt 2", "art. 8a ust. 4 pkt 3", "art. 8a ust. 5", "art. 8a ust. 6", "art. 8b", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 2 pkt 7", "art. 9 ust. 2 pkt 8", "art. 9 ust. 2 pkt 9", "art. 9 ust. 2 pkt 10", "art. 9 ust. 2 pkt 11", "art. 9 ust. 2 pkt 12", "art. 9 ust. 2 pkt 13", "art. 9 ust. 2 pkt 14", "art. 9 ust. 2 pkt 15", "art. 9 ust. 2 pkt 16", "art. 9 ust. 2 pkt 17", "art. 10", "art. 11", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩]
  refs := [⟨79, 25⟩, ⟨80, 26⟩, ⟨80, 26⟩, ⟨21, 32⟩, ⟨79, 37⟩, ⟨79, 40⟩, ⟨79, 40⟩, ⟨79, 41⟩, ⟨72, 50⟩, ⟨76, 50⟩, ⟨81, 50⟩, ⟨81, 50⟩, ⟨79, 68⟩, ⟨81, 76⟩, ⟨81, 76⟩, ⟨16, 77⟩, ⟨127, 126⟩]
  repealed := [55, 90, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 93, 94, 94, 95, 96, 97, 95, 98, 98, 99, 100, 101, 102, 99, 103, 103, 104, 104, 105, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127]

/-- dubel: art. 1a ust. 4 pkt 3a -/
theorem dup_0 : own[11]! = own[12]! := by decide +kernel
/-- dubel: art. 8a ust. 1a -/
theorem dup_1 : own[94]! = own[95]! := by decide +kernel
/-- dubel: art. 8a ust. 2 -/
theorem dup_2 : own[96]! = own[97]! := by decide +kernel
/-- dubel: art. 8a ust. 2a -/
theorem dup_3 : own[98]! = own[101]! := by decide +kernel
/-- dubel: art. 8a ust. 3 -/
theorem dup_4 : own[102]! = own[103]! := by decide +kernel
/-- dubel: art. 8a ust. 4 -/
theorem dup_5 : own[104]! = own[108]! := by decide +kernel
/-- dubel: art. 8a ust. 5 -/
theorem dup_6 : own[109]! = own[110]! := by decide +kernel
/-- dubel: art. 8a ust. 6 -/
theorem dup_7 : own[111]! = own[112]! := by decide +kernel
/-- dubel: art. 8b -/
theorem dup_8 : own[113]! = own[114]! := by decide +kernel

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
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[11]! = own[12]! ∧ own[94]! = own[95]! ∧ own[96]! = own[97]! ∧ own[98]! = own[101]! ∧ own[102]! = own[103]! ∧ own[104]! = own[108]! ∧ own[109]! = own[110]! ∧ own[111]! = own[112]! ∧ own[113]! = own[114]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8⟩

end PlLaw.Acts.DU_1992_254
