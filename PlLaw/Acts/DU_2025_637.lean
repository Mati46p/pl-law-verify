import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/637: Ustawa z dnia 24 kwietnia 2025 r. o zmianie ustawy o Państwowym Ratownictwie Medycznym oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_637
open PlLaw

def act : Act where
  eli := "DU/2025/637"
  title := "Ustawa z dnia 24 kwietnia 2025 r. o zmianie ustawy o Państwowym Ratownictwie Medycznym oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 1 lit. e", "art. 1 pkt 1 lit. f", "art. 1 pkt 1 lit. g", "art. 1 pkt 1 lit. h", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 7 lit. d", "art. 1 pkt 7 lit. e", "art. 1 pkt 7 lit. f", "art. 1 pkt 7 lit. g", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 10 lit. c", "art. 1 pkt 10 lit. d", "art. 1 pkt 10 lit. e", "art. 1 pkt 10 lit. f", "art. 1 pkt 10 lit. g", "art. 1 pkt 10 lit. h", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 14 lit. c", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 16 lit. c", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 17 lit. c", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 19 lit. c", "art. 1 pkt 19 lit. d", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 23 lit. c", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 27 lit. c", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 1 pkt 32", "art. 1 pkt 32 lit. a", "art. 1 pkt 32 lit. b", "art. 1 pkt 33", "art. 1 pkt 33 lit. a", "art. 1 pkt 33 lit. b", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 3 lit. c", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .art⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩]
  refs := [⟨138, 0⟩, ⟨138, 0⟩, ⟨139, 0⟩, ⟨139, 0⟩, ⟨140, 0⟩, ⟨141, 0⟩, ⟨142, 0⟩, ⟨142, 0⟩, ⟨143, 0⟩, ⟨145, 0⟩, ⟨146, 0⟩, ⟨148, 0⟩, ⟨149, 0⟩, ⟨150, 0⟩, ⟨151, 0⟩, ⟨153, 0⟩, ⟨153, 0⟩, ⟨155, 0⟩, ⟨156, 0⟩, ⟨157, 0⟩, ⟨157, 0⟩, ⟨161, 0⟩, ⟨165, 11⟩, ⟨166, 77⟩, ⟨158, 109⟩, ⟨160, 112⟩, ⟨161, 112⟩, ⟨161, 112⟩, ⟨164, 123⟩, ⟨163, 131⟩, ⟨165, 140⟩, ⟨165, 141⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166]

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

end PlLaw.Acts.DU_2025_637
