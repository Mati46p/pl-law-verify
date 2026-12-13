import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1991/266: Ustawa z dnia 14 czerwca 1991 r. o Krajowej Szkole Administracji Publicznej im. Prezydenta Rzeczypospolitej Polskiej Lecha Kaczyńskiego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2023/1952 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1991_266
open PlLaw

def act : Act where
  eli := "DU/1991/266"
  title := "Ustawa z dnia 14 czerwca 1991 r. o Krajowej Szkole Administracji Publicznej im. Prezydenta Rzeczypospolitej Polskiej Lecha Kaczyńskiego"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1a", "art. 1 ust. 2", "art. 1 ust. 2a", "art. 1 ust. 3", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 3a ust. 3", "art. 3a ust. 4", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 2", "art. 3b ust. 3", "art. 3b ust. 4", "art. 3b ust. 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1a", "art. 6 ust. 1a pkt 1", "art. 6 ust. 1a pkt 2", "art. 6 ust. 1a pkt 2 lit. a", "art. 6 ust. 1a pkt 2 lit. b", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 1 pkt 1", "art. 6a ust. 1 pkt 2", "art. 6a ust. 1 pkt 3", "art. 6a ust. 2", "art. 6b", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 2 pkt 1", "art. 7a ust. 2 pkt 2", "art. 7a ust. 2 pkt 3", "art. 7a ust. 3", "art. 7a ust. 4", "art. 7a ust. 4 pkt 1", "art. 7a ust. 4 pkt 2", "art. 7a ust. 4 pkt 3", "art. 7a pkt 1", "art. 7a pkt 1 lit. a", "art. 7a pkt 1 lit. b", "art. 7a pkt 1 lit. c", "art. 7a pkt 2", "art. 7a pkt 2 lit. a", "art. 7a pkt 2 lit. b", "art. 7a pkt 2 lit. c", "art. 7a pkt 3", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 7b ust. 3", "art. 7b ust. 4", "art. 7b ust. 5", "art. 8", "art. 8a", "art. 8a pkt 1", "art. 8a pkt 2", "art. 8a pkt 3", "art. 8a pkt 4", "art. 8a pkt 5", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8c", "art. 8d", "art. 8d ust. 1", "art. 8d ust. 2", "art. 8e", "art. 8e ust. 1", "art. 8e ust. 2", "art. 8f", "art. 8f pkt 1", "art. 8f pkt 2", "art. 8f pkt 3", "art. 8f pkt 4", "art. 8f pkt 5", "art. 9", "art. 10"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .art⟩]
  refs := [⟨64, 36⟩, ⟨97, 59⟩, ⟨67, 62⟩, ⟨67, 62⟩]
  repealed := [53, 93, 98]
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 0, 1, 3, 6, 7, 8, 9, 10, 11, 5, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 35, 36, 38, 39, 37, 40, 41, 42, 43, 43, 44, 45, 46, 47, 48, 46, 47, 48, 49, 50, 51, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 55, 56, 57, 58, 59, 60, 61, 62, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 67, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 88, 89, 89, 90, 90, 91, 92, 93, 94, 95, 95, 96, 96, 97, 98, 98, 99, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118]

/-- dubel: art. 1 -/
theorem dup_0 : own[0]! = own[6]! := by decide +kernel
/-- dubel: art. 1 ust. 1 -/
theorem dup_1 : own[1]! = own[7]! := by decide +kernel
/-- dubel: art. 1 ust. 2 -/
theorem dup_2 : own[3]! = own[8]! := by decide +kernel
/-- dubel: art. 1 ust. 3 -/
theorem dup_3 : own[5]! = own[15]! := by decide +kernel
/-- dubel: art. 4 -/
theorem dup_4 : own[32]! = own[35]! := by decide +kernel
/-- dubel: art. 4 ust. 1 -/
theorem dup_5 : own[33]! = own[36]! := by decide +kernel
/-- dubel: art. 4 ust. 2 -/
theorem dup_6 : own[34]! = own[37]! := by decide +kernel
/-- dubel: art. 5 -/
theorem dup_7 : own[42]! = own[45]! := by decide +kernel
/-- dubel: art. 5 ust. 1 -/
theorem dup_8 : own[43]! = own[46]! := by decide +kernel
/-- dubel: art. 5 ust. 2 -/
theorem dup_9 : own[44]! = own[49]! := by decide +kernel
/-- dubel: art. 6 ust. 1 -/
theorem dup_10 : own[53]! = own[54]! := by decide +kernel
/-- dubel: art. 6 ust. 1a -/
theorem dup_11 : own[57]! = own[60]! := by decide +kernel
/-- dubel: art. 6 ust. 1a pkt 1 -/
theorem dup_12 : own[58]! = own[61]! := by decide +kernel
/-- dubel: art. 6 ust. 1a pkt 2 -/
theorem dup_13 : own[59]! = own[62]! := by decide +kernel
/-- dubel: art. 6 ust. 2 -/
theorem dup_14 : own[65]! = own[66]! := by decide +kernel
/-- dubel: art. 6a -/
theorem dup_15 : own[70]! = own[76]! := by decide +kernel
/-- dubel: art. 6a ust. 1 -/
theorem dup_16 : own[71]! = own[77]! := by decide +kernel
/-- dubel: art. 6a ust. 1 pkt 1 -/
theorem dup_17 : own[72]! = own[78]! := by decide +kernel
/-- dubel: art. 6a ust. 1 pkt 2 -/
theorem dup_18 : own[73]! = own[79]! := by decide +kernel
/-- dubel: art. 6a ust. 1 pkt 3 -/
theorem dup_19 : own[74]! = own[80]! := by decide +kernel
/-- dubel: art. 6a ust. 2 -/
theorem dup_20 : own[75]! = own[81]! := by decide +kernel
/-- dubel: art. 7 -/
theorem dup_21 : own[83]! = own[84]! := by decide +kernel
/-- dubel: art. 7a -/
theorem dup_22 : own[89]! = own[100]! := by decide +kernel
/-- dubel: art. 7b ust. 1 -/
theorem dup_23 : own[111]! = own[112]! := by decide +kernel
/-- dubel: art. 7b ust. 2 -/
theorem dup_24 : own[113]! = own[114]! := by decide +kernel
/-- dubel: art. 7b ust. 3 -/
theorem dup_25 : own[115]! = own[116]! := by decide +kernel
/-- dubel: art. 8a pkt 1 -/
theorem dup_26 : own[121]! = own[122]! := by decide +kernel
/-- dubel: art. 8a pkt 2 -/
theorem dup_27 : own[123]! = own[124]! := by decide +kernel
/-- dubel: art. 8a pkt 4 -/
theorem dup_28 : own[126]! = own[127]! := by decide +kernel
/-- dubel: art. 8a pkt 5 -/
theorem dup_29 : own[128]! = own[129]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[0]! = own[6]! ∧ own[1]! = own[7]! ∧ own[3]! = own[8]! ∧ own[5]! = own[15]! ∧ own[32]! = own[35]! ∧ own[33]! = own[36]! ∧ own[34]! = own[37]! ∧ own[42]! = own[45]! ∧ own[43]! = own[46]! ∧ own[44]! = own[49]! ∧ own[53]! = own[54]! ∧ own[57]! = own[60]! ∧ own[58]! = own[61]! ∧ own[59]! = own[62]! ∧ own[65]! = own[66]! ∧ own[70]! = own[76]! ∧ own[71]! = own[77]! ∧ own[72]! = own[78]! ∧ own[73]! = own[79]! ∧ own[74]! = own[80]! ∧ own[75]! = own[81]! ∧ own[83]! = own[84]! ∧ own[89]! = own[100]! ∧ own[111]! = own[112]! ∧ own[113]! = own[114]! ∧ own[115]! = own[116]! ∧ own[121]! = own[122]! ∧ own[123]! = own[124]! ∧ own[126]! = own[127]! ∧ own[128]! = own[129]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9, dup_10, dup_11, dup_12, dup_13, dup_14, dup_15, dup_16, dup_17, dup_18, dup_19, dup_20, dup_21, dup_22, dup_23, dup_24, dup_25, dup_26, dup_27, dup_28, dup_29⟩

end PlLaw.Acts.DU_1991_266
