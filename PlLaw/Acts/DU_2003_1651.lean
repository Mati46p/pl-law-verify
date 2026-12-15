import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2003/1651: Ustawa z dnia 27 sierpnia 2003 r. o zmianie ustawy o organizacji i funkcjonowaniu funduszy emerytalnych oraz innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2003_1651
open PlLaw

def act : Act where
  eli := "DU/2003/1651"
  title := "Ustawa z dnia 27 sierpnia 2003 r. o zmianie ustawy o organizacji i funkcjonowaniu funduszy emerytalnych oraz innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 2 lit. d", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 20 lit. c", "art. 1 pkt 20 lit. d", "art. 1 pkt 20 lit. e", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 36", "art. 1 pkt 36 lit. a", "art. 1 pkt 36 lit. b", "art. 1 pkt 36 lit. c", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 37 lit. c", "art. 1 pkt 37 lit. d", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 43 lit. c", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 46 lit. a", "art. 1 pkt 46 lit. b", "art. 1 pkt 46 lit. c", "art. 1 pkt 46 lit. d", "art. 1 pkt 46 lit. e", "art. 1 pkt 46 lit. f", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 49", "art. 1 pkt 50", "art. 1 pkt 50 lit. a", "art. 1 pkt 50 lit. b", "art. 1 pkt 50 lit. c", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 53 lit. a", "art. 1 pkt 53 lit. b", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 55 lit. a", "art. 1 pkt 55 lit. b", "art. 1 pkt 55 lit. c", "art. 1 pkt 56", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 58 lit. a", "art. 1 pkt 58 lit. b", "art. 1 pkt 59", "art. 1 pkt 59 lit. a", "art. 1 pkt 59 lit. b", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 62", "art. 1 pkt 62 lit. a", "art. 1 pkt 62 lit. b", "art. 1 pkt 63", "art. 1 pkt 64", "art. 1 pkt 65", "art. 1 pkt 65 lit. a", "art. 1 pkt 65 lit. b", "art. 1 pkt 66", "art. 1 pkt 67", "art. 1 pkt 68", "art. 1 pkt 69", "art. 1 pkt 70", "art. 1 pkt 71", "art. 1 pkt 72", "art. 1 pkt 73", "art. 1 pkt 73 lit. a", "art. 1 pkt 73 lit. b", "art. 1 pkt 74", "art. 1 pkt 75", "art. 1 pkt 75 lit. a", "art. 1 pkt 75 lit. b", "art. 1 pkt 76", "art. 1 pkt 76 lit. a", "art. 1 pkt 76 lit. b", "art. 1 pkt 77", "art. 1 pkt 78", "art. 1 pkt 79", "art. 1 pkt 80", "art. 1 pkt 81", "art. 1 pkt 82", "art. 1 pkt 83", "art. 1 pkt 84", "art. 1 pkt 85", "art. 1 pkt 86", "art. 1 pkt 87", "art. 1 pkt 88", "art. 1 pkt 89", "art. 1 pkt 90", "art. 1 pkt 91", "art. 1 pkt 92", "art. 1 pkt 93", "art. 1 pkt 94", "art. 1 pkt 94 lit. a", "art. 1 pkt 94 lit. b", "art. 1 pkt 95", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 3 lit. a", "art. 2 pkt 3 lit. b", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 2 lit. c", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 4", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16 pkt 5", "art. 16 pkt 6", "art. 16 pkt 7", "art. 16 pkt 8"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .art⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩]
  refs := [⟨191, 0⟩, ⟨197, 0⟩, ⟨200, 0⟩, ⟨208, 9⟩, ⟨210, 23⟩, ⟨207, 82⟩, ⟨213, 99⟩, ⟨209, 134⟩, ⟨206, 140⟩, ⟨212, 142⟩, ⟨211, 153⟩, ⟨207, 169⟩, ⟨208, 170⟩, ⟨202, 176⟩, ⟨208, 176⟩, ⟨208, 181⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213]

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

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2003_1651
