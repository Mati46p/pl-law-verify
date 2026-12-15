import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1204: Ustawa z dnia 18 lipca 2002 r. o świadczeniu usług drogą elektroniczną. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1513 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2002_1204
open PlLaw

def act : Act where
  eli := "DU/2002/1204"
  title := "Ustawa z dnia 18 lipca 2002 r. o świadczeniu usług drogą elektroniczną."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 3a ust. 2 pkt 1", "art. 3a ust. 2 pkt 2", "art. 3a ust. 2 pkt 3", "art. 3a ust. 2 pkt 4", "art. 3a ust. 2 pkt 5", "art. 3a ust. 2 pkt 6", "art. 3a ust. 3", "art. 3a ust. 3 pkt 1", "art. 3a ust. 3 pkt 2", "art. 3a^1", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 2", "art. 3b ust. 2 pkt 1", "art. 3b ust. 2 pkt 2", "art. 3b ust. 3", "art. 3b ust. 4", "art. 3c", "art. 3c ust. 1", "art. 3c ust. 2", "art. 3c ust. 2 pkt 1", "art. 3c ust. 2 pkt 2", "art. 3d", "art. 3d ust. 1", "art. 3d ust. 2", "art. 3d ust. 2 pkt 1", "art. 3d ust. 2 pkt 2", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5 pkt 1", "art. 5 ust. 5 pkt 2", "art. 5 ust. 5 pkt 3", "art. 5 ust. 5 pkt 4", "art. 5 ust. 5 pkt 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 3 pkt 2 lit. a", "art. 8 ust. 3 pkt 2 lit. b", "art. 8 ust. 3 pkt 3", "art. 8 ust. 3 pkt 4", "art. 8 ust. 4", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 3", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 16", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 1 pkt 4", "art. 18 ust. 1 pkt 5", "art. 18 ust. 1 pkt 6", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 5 pkt 1", "art. 18 ust. 5 pkt 2", "art. 18 ust. 5 pkt 3", "art. 18 ust. 5 pkt 4", "art. 18 ust. 6", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 20", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 26", "art. 30", "art. 15"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .art⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩]
  refs := [⟨36, 21⟩, ⟨37, 21⟩, ⟨38, 21⟩, ⟨46, 41⟩, ⟨142, 51⟩, ⟨142, 53⟩, ⟨97, 92⟩, ⟨16, 99⟩, ⟨115, 99⟩, ⟨115, 99⟩, ⟨16, 105⟩, ⟨115, 105⟩, ⟨115, 105⟩, ⟨16, 111⟩, ⟨115, 111⟩, ⟨115, 111⟩, ⟨146, 142⟩, ⟨146, 142⟩]
  repealed := [17, 18, 24, 94, 95, 96, 97, 116, 117, 136, 137, 139, 140, 141, 143, 144, 145]
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 7, 8, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 94, 98, 99, 100, 101, 102, 103, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 143, 146, 146, 147, 148]

/-- dubel: art. 2 pkt 3 -/
theorem dup_0 : own[7]! = own[8]! := by decide +kernel
/-- dubel: art. 2 pkt 4 -/
theorem dup_1 : own[9]! = own[10]! := by decide +kernel
/-- dubel: art. 3b -/
theorem dup_2 : own[35]! = own[36]! := by decide +kernel
/-- dubel: art. 10 -/
theorem dup_3 : own[97]! = own[101]! := by decide +kernel
/-- dubel: art. 12 ust. 1 -/
theorem dup_4 : own[104]! = own[108]! := by decide +kernel
/-- dubel: art. 12 ust. 1 pkt 1 -/
theorem dup_5 : own[105]! = own[109]! := by decide +kernel
/-- dubel: art. 12 ust. 1 pkt 2 -/
theorem dup_6 : own[106]! = own[110]! := by decide +kernel
/-- dubel: art. 12 ust. 1 pkt 3 -/
theorem dup_7 : own[107]! = own[111]! := by decide +kernel
/-- dubel: art. 24 -/
theorem dup_8 : own[151]! = own[154]! := by decide +kernel
/-- dubel: art. 25 -/
theorem dup_9 : own[155]! = own[156]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨16, 149⟩]
-- usterka: art. 3 pkt 3 -> art. 15 (z: art. 12-15)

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
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[7]! = own[8]! ∧ own[9]! = own[10]! ∧ own[35]! = own[36]! ∧ own[97]! = own[101]! ∧ own[104]! = own[108]! ∧ own[105]! = own[109]! ∧ own[106]! = own[110]! ∧ own[107]! = own[111]! ∧ own[151]! = own[154]! ∧ own[155]! = own[156]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9⟩

end PlLaw.Acts.DU_2002_1204
