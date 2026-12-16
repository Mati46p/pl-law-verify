import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1984/268: Ustawa z dnia 15 listopada 1984 r. o podatku rolnym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-09-26), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1984_268
open PlLaw

def act : Act where
  eli := "DU/1984/268"
  title := "Ustawa z dnia 15 listopada 1984 r. o podatku rolnym."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 2 ust. 3 pkt 3", "art. 2 ust. 4", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 4 lit. a", "art. 3 ust. 1 pkt 4 lit. b", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 7", "art. 3a", "art. 3a pkt 1", "art. 3a pkt 2", "art. 3b", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 7 pkt 1", "art. 4 ust. 7 pkt 2", "art. 4 ust. 8", "art. 4 ust. 9", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 6a ust. 4", "art. 6a ust. 4a", "art. 6a ust. 5", "art. 6a ust. 6", "art. 6a ust. 6a", "art. 6a ust. 7", "art. 6a ust. 8", "art. 6a ust. 8 pkt 1", "art. 6a ust. 8 pkt 2", "art. 6a ust. 8 pkt 3", "art. 6a ust. 8a", "art. 6a ust. 9", "art. 6a ust. 10", "art. 6a ust. 10a", "art. 6a ust. 11", "art. 6a ust. 12", "art. 6a ust. 12 pkt 1", "art. 6a ust. 12 pkt 2", "art. 6a ust. 13", "art. 6a ust. 14", "art. 6b", "art. 6c", "art. 6c ust. 1", "art. 6c ust. 2", "art. 6d", "art. 6d ust. 1", "art. 6d ust. 1 pkt 1", "art. 6d ust. 1 pkt 2", "art. 6d ust. 1 pkt 3", "art. 6d ust. 2", "art. 6d ust. 3", "art. 6d ust. 4", "art. 6d ust. 5", "art. 6d ust. 5 pkt 1", "art. 6d ust. 5 pkt 2", "art. 6d ust. 6", "art. 6d ust. 7", "art. 6d ust. 8", "art. 6d ust. 8 pkt 1", "art. 6d ust. 8 pkt 2", "art. 6e", "art. 6e ust. 1", "art. 6e ust. 2", "art. 6f", "art. 6f ust. 1", "art. 6f ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 4", "art. 12 ust. 1 pkt 4 lit. a", "art. 12 ust. 1 pkt 4 lit. b", "art. 12 ust. 1 pkt 4 lit. c", "art. 12 ust. 1 pkt 5", "art. 12 ust. 1 pkt 6", "art. 12 ust. 1 pkt 7", "art. 12 ust. 1 pkt 8", "art. 12 ust. 1 pkt 9", "art. 12 ust. 1 pkt 10", "art. 12 ust. 1 pkt 11", "art. 12 ust. 1 pkt 12", "art. 12 ust. 1 pkt 12 lit. a", "art. 12 ust. 1 pkt 12 lit. b", "art. 12 ust. 1 pkt 12 lit. c", "art. 12 ust. 1 pkt 12 lit. d", "art. 12 ust. 1 pkt 13", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 1a", "art. 12 ust. 2 pkt 2", "art. 12 ust. 2 pkt 3", "art. 12 ust. 2 pkt 4", "art. 12 ust. 2 pkt 5", "art. 12 ust. 2 pkt 5a", "art. 12 ust. 2 pkt 6", "art. 12 ust. 2 pkt 7", "art. 12 ust. 2 pkt 8", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 12 ust. 8", "art. 12 ust. 9", "art. 12 ust. 10", "art. 12 ust. 11", "art. 12 ust. 11 pkt 1", "art. 12 ust. 11 pkt 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 2 lit. a", "art. 13 ust. 1 pkt 2 lit. b", "art. 13 ust. 1 pkt 2 lit. c", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 3a", "art. 13 ust. 4", "art. 13 ust. 5", "art. 13a", "art. 13b", "art. 13b ust. 1", "art. 13b ust. 2", "art. 13c", "art. 13c ust. 1", "art. 13c ust. 2", "art. 13c ust. 3", "art. 13d", "art. 13d ust. 1", "art. 13d ust. 2", "art. 13d ust. 3", "art. 13d ust. 4", "art. 13d ust. 5", "art. 13e", "art. 13f", "art. 13f ust. 1", "art. 13f ust. 1 pkt 2", "art. 17", "art. 17a", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 20 pkt 3", "art. 20 pkt 4", "art. 20 pkt 5", "art. 20 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .art⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .art⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩]
  refs := [⟨2, 0⟩, ⟨20, 0⟩, ⟨23, 9⟩, ⟨47, 29⟩, ⟨48, 30⟩, ⟨42, 33⟩, ⟨26, 43⟩, ⟨77, 59⟩, ⟨96, 80⟩, ⟨97, 80⟩, ⟨99, 80⟩, ⟨169, 101⟩, ⟨166, 105⟩, ⟨166, 145⟩, ⟨167, 145⟩, ⟨169, 145⟩, ⟨173, 145⟩, ⟨169, 158⟩, ⟨26, 160⟩, ⟨166, 161⟩, ⟨174, 161⟩, ⟨174, 171⟩]
  repealed := [31, 32, 39, 73, 131, 156, 157]
  artNums := [1, 2, 3, 4, 5, 6, 12, 13, 17, 18, 19, 20]
  gaps := [(6, 12), (13, 17)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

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
-- luka: art. 6 -> art. 12
-- luka: art. 13 -> art. 17

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1984_268
