import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/2244: Ustawa z dnia 15 grudnia 2016 r. o zasadach unikania podwójnego opodatkowania oraz zapobiegania uchylaniu się od opodatkowania w zakresie podatków od dochodu stosowanych przez Rzeczpospolitą Polską i terytorium, do którego stosuje się prawo podatkowe należące do właściwości Ministra Finansów Tajwanu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_2244
open PlLaw

def act : Act where
  eli := "DU/2016/2244"
  title := "Ustawa z dnia 15 grudnia 2016 r. o zasadach unikania podwójnego opodatkowania oraz zapobiegania uchylaniu się od opodatkowania w zakresie podatków od dochodu stosowanych przez Rzeczpospolitą Polską i terytorium, do którego stosuje się prawo podatkowe należące do właściwości Ministra Finansów Tajwanu"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 5", "art. 2 ust. 3", "art. 2 ust. 3 lit. a", "art. 2 ust. 3 lit. b", "art. 2 ust. 4", "art. 3 ust. 1 lit. a", "art. 3 ust. 1 lit. b", "art. 3 ust. 1 lit. c", "art. 3 ust. 1 lit. d", "art. 3 ust. 1 lit. e", "art. 3 ust. 1 lit. f", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 lit. a", "art. 4 ust. 3 lit. b", "art. 4 ust. 3 lit. c", "art. 4 ust. 4", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 lit. a", "art. 5 ust. 2 lit. b", "art. 5 ust. 2 lit. c", "art. 5 ust. 2 lit. d", "art. 5 ust. 2 lit. e", "art. 5 ust. 2 lit. f", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 4 lit. a", "art. 5 ust. 4 lit. b", "art. 5 ust. 4 lit. c", "art. 5 ust. 4 lit. d", "art. 5 ust. 4 lit. e", "art. 5 ust. 4 lit. f", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7 ust. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2 lit. a", "art. 8 ust. 2 lit. b", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 lit. a", "art. 9 ust. 1 lit. b", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 3 lit. a", "art. 11 ust. 3 lit. b", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 7", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 2 lit. a", "art. 12 ust. 2 lit. b", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 lit. a", "art. 14 ust. 1 lit. b", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 lit. a", "art. 15 ust. 2 lit. b", "art. 15 ust. 2 lit. c", "art. 15 ust. 3", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 lit. a", "art. 19 ust. 1 lit. b", "art. 19 ust. 2", "art. 19 ust. 2 lit. a", "art. 19 ust. 2 lit. b", "art. 19 ust. 3", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 lit. a", "art. 22 ust. 1 lit. b", "art. 22 ust. 2", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 6", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 26 ust. 3 lit. a", "art. 26 ust. 3 lit. b", "art. 26 ust. 3 lit. c", "art. 26 ust. 4", "art. 26 ust. 5", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 2 lit. a", "art. 27 ust. 2 lit. b", "art. 28", "art. 28 lit. a", "art. 28 lit. b"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .ust⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .ust⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .art⟩, ⟨168, .lit⟩, ⟨169, .lit⟩]
  refs := []
  repealed := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 0, 1, 2, 3, 9, 10, 11, 12, 4, 5, 13, 13, 14, 15, 16, 17, 18, 6, 7, 19, 20, 21, 22, 23, 24, 25, 8, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169]

/-- dubel: art. 1 -/
theorem dup_0 : own[0]! = own[9]! := by decide +kernel
/-- dubel: art. 2 -/
theorem dup_1 : own[1]! = own[10]! := by decide +kernel
/-- dubel: art. 2 ust. 1 -/
theorem dup_2 : own[2]! = own[11]! := by decide +kernel
/-- dubel: art. 2 ust. 2 -/
theorem dup_3 : own[3]! = own[12]! := by decide +kernel
/-- dubel: art. 3 -/
theorem dup_4 : own[4]! = own[17]! := by decide +kernel
/-- dubel: art. 3 ust. 1 -/
theorem dup_5 : own[5]! = own[18]! := by decide +kernel
/-- dubel: art. 3 ust. 2 -/
theorem dup_6 : own[6]! = own[26]! := by decide +kernel
/-- dubel: art. 4 -/
theorem dup_7 : own[7]! = own[27]! := by decide +kernel
/-- dubel: art. 5 -/
theorem dup_8 : own[8]! = own[35]! := by decide +kernel
/-- dubel: art. 3 ust. 1 lit. a -/
theorem dup_9 : own[19]! = own[20]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[0]! = own[9]! ∧ own[1]! = own[10]! ∧ own[2]! = own[11]! ∧ own[3]! = own[12]! ∧ own[4]! = own[17]! ∧ own[5]! = own[18]! ∧ own[6]! = own[26]! ∧ own[7]! = own[27]! ∧ own[8]! = own[35]! ∧ own[19]! = own[20]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9⟩

end PlLaw.Acts.DU_2016_2244
