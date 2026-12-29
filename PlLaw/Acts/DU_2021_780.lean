import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2021/780: Ustawa z dnia 30 marca 2021 r. o zmianie ustawy o transporcie kolejowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2021_780
open PlLaw

def act : Act where
  eli := "DU/2021/780"
  title := "Ustawa z dnia 30 marca 2021 r. o zmianie ustawy o transporcie kolejowym"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 3 lit. d", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 5 lit. d", "art. 1 pkt 5 lit. e", "art. 1 pkt 5 lit. f", "art. 1 pkt 5 lit. g", "art. 1 pkt 5 lit. h", "art. 1 pkt 5 lit. i", "art. 1 pkt 5 lit. j", "art. 1 pkt 5 lit. k", "art. 1 pkt 5 lit. l", "art. 1 pkt 5 lit. m", "art. 1 pkt 5 lit. n", "art. 1 pkt 5 lit. o", "art. 1 pkt 5 lit. p", "art. 1 pkt 5 lit. q", "art. 1 pkt 5 lit. r", "art. 1 pkt 5 lit. s", "art. 1 pkt 5 lit. t", "art. 1 pkt 5 lit. u", "art. 1 pkt 5 lit. w", "art. 1 pkt 5 lit. x", "art. 1 pkt 5 lit. y", "art. 1 pkt 5 lit. z", "art. 1 pkt 5 lit. za", "art. 1 pkt 5 lit. zb", "art. 1 pkt 5 lit. zc", "art. 1 pkt 5 lit. zd", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 14 lit. c", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 20 lit. c", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 21 lit. c", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 45 lit. a", "art. 1 pkt 45 lit. b", "art. 1 pkt 46", "art. 1 pkt 46 lit. a", "art. 1 pkt 46 lit. b", "art. 1 pkt 46 lit. c", "art. 1 pkt 46 lit. d", "art. 1 pkt 46 lit. e", "art. 1 pkt 47", "art. 1 pkt 47 lit. a", "art. 1 pkt 47 lit. b", "art. 1 pkt 47 lit. c", "art. 1 pkt 48", "art. 1 pkt 48 lit. a", "art. 1 pkt 48 lit. b", "art. 1 pkt 49", "art. 1 pkt 49 lit. a", "art. 1 pkt 49 lit. b", "art. 1 pkt 49 lit. c", "art. 1 pkt 49 lit. d", "art. 1 pkt 49 lit. e", "art. 1 pkt 49 lit. f", "art. 1 pkt 49 lit. g", "art. 1 pkt 49 lit. h", "art. 1 pkt 49 lit. i", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 51 lit. a", "art. 1 pkt 51 lit. b", "art. 1 pkt 51 lit. c", "art. 1 pkt 51 lit. d", "art. 1 pkt 51 lit. e", "art. 1 pkt 51 lit. f", "art. 1 pkt 51 lit. g", "art. 1 pkt 52", "art. 1 pkt 52 lit. a", "art. 1 pkt 52 lit. b", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 56", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 59", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 61 lit. a", "art. 1 pkt 61 lit. b", "art. 1 pkt 61 lit. c", "art. 1 pkt 62", "art. 1 pkt 63", "art. 1 pkt 63 lit. a", "art. 1 pkt 63 lit. b", "art. 1 pkt 64", "art. 1 pkt 65", "art. 1 pkt 65 lit. a", "art. 1 pkt 65 lit. b", "art. 1 pkt 66", "art. 1 pkt 67", "art. 1 pkt 68", "art. 1 pkt 68 lit. a", "art. 1 pkt 68 lit. b", "art. 1 pkt 68 lit. c", "art. 1 pkt 68 lit. d", "art. 1 pkt 69", "art. 1 pkt 70", "art. 1 pkt 71", "art. 1 pkt 71 lit. a", "art. 1 pkt 71 lit. b", "art. 1 pkt 71 lit. c", "art. 1 pkt 71 lit. d", "art. 1 pkt 72", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 9", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .pkt⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩]
  refs := [⟨183, 0⟩, ⟨184, 0⟩, ⟨186, 0⟩, ⟨205, 0⟩, ⟨206, 0⟩, ⟨213, 0⟩, ⟨215, 0⟩, ⟨216, 0⟩, ⟨218, 12⟩, ⟨219, 40⟩, ⟨219, 183⟩, ⟨218, 185⟩, ⟨219, 202⟩, ⟨218, 203⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2021_780
