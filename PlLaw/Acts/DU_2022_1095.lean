import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/1095: Ustawa z dnia 12 maja 2022 r. o Zespole Pomocy Humanitarno-Medycznej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-03-11), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2022_1095
open PlLaw

def act : Act where
  eli := "DU/2022/1095"
  title := "Ustawa z dnia 12 maja 2022 r. o Zespole Pomocy Humanitarno-Medycznej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 1 lit. a", "art. 3 ust. 1 pkt 1 lit. b", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 2 lit. a", "art. 3 ust. 1 pkt 2 lit. b", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 2 pkt 4", "art. 4 ust. 2 pkt 5", "art. 4 ust. 2 pkt 6", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 2", "art. 7 ust. 3 pkt 3", "art. 7 ust. 3 pkt 4", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 5 pkt 3", "art. 8 ust. 5 pkt 4", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 7 pkt 1", "art. 8 ust. 7 pkt 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 11", "art. 11 ust. 1", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 4", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 2", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 13 ust. 5 pkt 1", "art. 13 ust. 5 pkt 1 lit. a", "art. 13 ust. 5 pkt 1 lit. b", "art. 13 ust. 5 pkt 1 lit. c", "art. 13 ust. 5 pkt 2", "art. 13 ust. 5 pkt 3", "art. 13 ust. 5 pkt 4", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 3", "art. 14 ust. 1 pkt 4", "art. 14 ust. 1 pkt 5", "art. 14 ust. 1 pkt 5 lit. a", "art. 14 ust. 1 pkt 5 lit. b", "art. 14 ust. 1 pkt 5 lit. c", "art. 14 ust. 1 pkt 5 lit. d", "art. 14 ust. 1 pkt 7", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 2 pkt 3", "art. 14 ust. 2 pkt 3 lit. a", "art. 14 ust. 2 pkt 3 lit. b", "art. 14 ust. 2 pkt 4", "art. 14 ust. 2 pkt 5", "art. 14 ust. 2 pkt 6", "art. 14 ust. 2 pkt 7", "art. 14 ust. 4", "art. 14 ust. 5", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 3 pkt 1", "art. 15 ust. 3 pkt 1 lit. a", "art. 15 ust. 3 pkt 1 lit. b", "art. 15 ust. 3 pkt 1 lit. c", "art. 15 ust. 3 pkt 2", "art. 15 ust. 3 pkt 3", "art. 15 ust. 3 pkt 4", "art. 15 ust. 3 pkt 5", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15 ust. 8", "art. 15 ust. 9", "art. 15 ust. 10", "art. 15 ust. 11", "art. 15 ust. 11 pkt 1", "art. 15 ust. 11 pkt 2", "art. 15 ust. 11 pkt 3", "art. 15 ust. 11 pkt 4", "art. 15 ust. 12", "art. 15 ust. 13", "art. 15 ust. 14", "art. 15 ust. 14 pkt 1", "art. 15 ust. 14 pkt 2", "art. 15 ust. 15", "art. 15 ust. 15 pkt 1", "art. 15 ust. 15 pkt 2", "art. 15 ust. 15 pkt 3", "art. 15 ust. 15 pkt 4", "art. 15 ust. 15 pkt 5", "art. 15 ust. 16", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 1 pkt 5", "art. 20 ust. 1 pkt 6", "art. 20 ust. 1 pkt 7", "art. 20 ust. 1 pkt 8", "art. 20 ust. 1 pkt 9", "art. 20 ust. 1 pkt 10", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 22", "art. 12a", "art. 6 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .ust⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .art⟩]
  refs := [⟨38, 8⟩, ⟨77, 8⟩, ⟨79, 8⟩, ⟨91, 8⟩, ⟨132, 8⟩, ⟨133, 8⟩, ⟨143, 8⟩, ⟨144, 8⟩, ⟨145, 8⟩, ⟨146, 8⟩, ⟨147, 8⟩, ⟨148, 8⟩, ⟨148, 8⟩, ⟨149, 8⟩, ⟨150, 8⟩, ⟨160, 8⟩, ⟨164, 8⟩, ⟨165, 8⟩, ⟨16, 18⟩, ⟨37, 27⟩, ⟨38, 27⟩, ⟨21, 51⟩, ⟨70, 51⟩, ⟨63, 59⟩, ⟨93, 68⟩, ⟨21, 69⟩, ⟨3, 79⟩, ⟨96, 79⟩, ⟨97, 79⟩, ⟨98, 79⟩, ⟨106, 79⟩, ⟨106, 79⟩, ⟨22, 84⟩, ⟨169, 157⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨63, 191⟩, ⟨101, 192⟩]
-- usterka: art. 8 ust. 7 pkt 2 -> art. 12a ust. 1
-- usterka: art. 13 ust. 5 pkt 1 lit. a -> art. 6 ust. 3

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

end PlLaw.Acts.DU_2022_1095
