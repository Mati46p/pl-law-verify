import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/489: Ustawa z dnia 4 marca 2010 r. o infrastrukturze informacji przestrzennej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-02-21), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2010_489
open PlLaw

def act : Act where
  eli := "DU/2010/489"
  title := "Ustawa z dnia 4 marca 2010 r. o infrastrukturze informacji przestrzennej"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 5", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 6 lit. a", "art. 3 pkt 6 lit. b", "art. 3 pkt 7", "art. 3 pkt 7 lit. a", "art. 3 pkt 7 lit. b", "art. 3 pkt 7 lit. c", "art. 3 pkt 7 lit. d", "art. 3 pkt 7 lit. e", "art. 3 pkt 7 lit. f", "art. 3 pkt 7 lit. g", "art. 3 pkt 7 lit. h", "art. 3 pkt 7 lit. i", "art. 3 pkt 7 lit. j", "art. 3 pkt 7 lit. k", "art. 3 pkt 7 lit. l", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 3 lit. a", "art. 4 ust. 1 pkt 3 lit. b", "art. 4 ust. 1 pkt 4", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9 ust. 3 pkt 4", "art. 9 ust. 3 pkt 5", "art. 9 ust. 3 pkt 6", "art. 9 ust. 3 pkt 7", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 2 pkt 3", "art. 11 ust. 2 pkt 4", "art. 11 ust. 2 pkt 5", "art. 11 ust. 2 pkt 6", "art. 11 ust. 2 pkt 7", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 1 pkt 3", "art. 19 ust. 1 pkt 4", "art. 19 ust. 1 pkt 5", "art. 19 ust. 1 pkt 6", "art. 19 ust. 1 pkt 7", "art. 19 ust. 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2 pkt 1", "art. 21 ust. 2 pkt 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 4 pkt 1", "art. 21 ust. 4 pkt 2", "art. 21 ust. 5", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 1 pkt 3", "art. 22 ust. 1 pkt 4", "art. 22 ust. 1 pkt 5", "art. 22 ust. 1 pkt 6", "art. 22 ust. 1 pkt 7", "art. 22 ust. 1 pkt 8", "art. 22 ust. 1 pkt 9", "art. 22 ust. 1 pkt 10", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 22 ust. 6", "art. 22 ust. 6 pkt 1", "art. 22 ust. 6 pkt 2", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 30", "art. 30 pkt 1", "art. 30 pkt 2", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 36 pkt 3", "art. 36 pkt 4", "art. 36 pkt 5", "art. 36 pkt 6", "art. 36 pkt 7", "art. 36 pkt 8", "art. 36 pkt 9", "art. 36 pkt 10", "art. 36 pkt 11", "art. 36 pkt 12", "art. 36 pkt 13", "art. 36 pkt 14", "art. 36 pkt 15", "art. 36 pkt 16", "art. 36 pkt 17", "art. 36 pkt 18", "art. 36 pkt 19", "art. 36 pkt 20", "art. 36 pkt 21"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .art⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .art⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩]
  refs := [⟨82, 59⟩, ⟨97, 59⟩, ⟨165, 59⟩, ⟨92, 60⟩, ⟨83, 61⟩, ⟨93, 61⟩, ⟨79, 62⟩, ⟨94, 62⟩, ⟨95, 62⟩, ⟨170, 98⟩, ⟨94, 105⟩, ⟨109, 105⟩, ⟨121, 117⟩, ⟨124, 119⟩, ⟨161, 135⟩, ⟨168, 165⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 29, 30, 31, 32, 33, 34, 35, 36]
  gaps := [(22, 29)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196]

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
-- luka: art. 22 -> art. 29

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2010_489
