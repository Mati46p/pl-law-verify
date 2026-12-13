import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/226: Ustawa z dnia 12 lutego 2010 r. o rekapitalizacji niektórych instytucji oraz o rządowych instrumentach stabilizacji finansowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-03-21), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2010_226
open PlLaw

def act : Act where
  eli := "DU/2010/226"
  title := "Ustawa z dnia 12 lutego 2010 r. o rekapitalizacji niektórych instytucji oraz o rządowych instrumentach stabilizacji finansowej"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 3", "art. 1 ust. 3 pkt 1", "art. 1 ust. 3 pkt 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 13a", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 16", "art. 2 pkt 17", "art. 2 pkt 18", "art. 2 pkt 19", "art. 2 pkt 19a", "art. 2 pkt 20", "art. 2 pkt 21", "art. 2 pkt 22", "art. 2a", "art. 2a ust. 2", "art. 2a ust. 2 pkt 1", "art. 2a ust. 2 pkt 2", "art. 2a ust. 2 pkt 3", "art. 2a ust. 2 pkt 4", "art. 2a ust. 3", "art. 3", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 4 pkt 1", "art. 3 ust. 4 pkt 2", "art. 4", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2 pkt 5", "art. 6 ust. 2 pkt 5 lit. a", "art. 6 ust. 2 pkt 5 lit. b", "art. 6 ust. 2 pkt 5 lit. c", "art. 6 ust. 2 pkt 5 lit. d", "art. 6 ust. 2 pkt 5 lit. e", "art. 6 ust. 2 pkt 5 lit. f", "art. 6 ust. 2 pkt 6", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 5 pkt 1", "art. 6 ust. 5 pkt 2", "art. 6 ust. 5 pkt 3", "art. 6 ust. 5 pkt 4", "art. 6 ust. 5 pkt 5", "art. 6 ust. 5 pkt 6", "art. 6 ust. 5 pkt 7", "art. 6 ust. 5 pkt 8", "art. 6 ust. 5 pkt 9", "art. 6 ust. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 10", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 1", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 13", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 1 pkt 1", "art. 19a ust. 1 pkt 2", "art. 19a ust. 1 pkt 3", "art. 19a ust. 2", "art. 19a ust. 2 pkt 1", "art. 19a ust. 2 pkt 2", "art. 19a ust. 3", "art. 19a ust. 4", "art. 19a ust. 5", "art. 19a ust. 5 pkt 1", "art. 19a ust. 5 pkt 2", "art. 19a ust. 6", "art. 19a ust. 7", "art. 19a ust. 8", "art. 19a ust. 9", "art. 19b", "art. 19b ust. 1", "art. 19b ust. 2", "art. 19b ust. 3", "art. 19b ust. 3a", "art. 19b ust. 3b", "art. 19b ust. 4", "art. 19b ust. 5", "art. 19c", "art. 19c ust. 1", "art. 19c ust. 1 pkt 1", "art. 19c ust. 1 pkt 2", "art. 19c ust. 1 pkt 3", "art. 19c ust. 2", "art. 19c ust. 2 pkt 1", "art. 19c ust. 2 pkt 2", "art. 19c ust. 2 pkt 3", "art. 19c ust. 2 pkt 4", "art. 19c ust. 2 pkt 5", "art. 19c ust. 2 pkt 6", "art. 19c ust. 3", "art. 19c ust. 4", "art. 19d", "art. 19d ust. 1", "art. 19d ust. 1a", "art. 19d ust. 1a pkt 1", "art. 19d ust. 1a pkt 2", "art. 19d ust. 1a pkt 3", "art. 19d ust. 1a pkt 4", "art. 19d ust. 1a pkt 5", "art. 19d ust. 1a pkt 6", "art. 19d ust. 1a pkt 7", "art. 19d ust. 1a pkt 8", "art. 19d ust. 1b", "art. 19d ust. 1c", "art. 19d ust. 1d", "art. 19d ust. 1e", "art. 19d ust. 2", "art. 19d ust. 3", "art. 19d ust. 4", "art. 19d ust. 4a", "art. 19d ust. 4b", "art. 19d ust. 5", "art. 19d ust. 6", "art. 19d ust. 6 pkt 1", "art. 19d ust. 6 pkt 2", "art. 19e", "art. 19e ust. 1", "art. 19e ust. 1 pkt 1", "art. 19e ust. 1 pkt 2", "art. 19e ust. 1 pkt 3", "art. 19e ust. 2", "art. 19f", "art. 19f ust. 1", "art. 19f ust. 2", "art. 19f ust. 3", "art. 19f ust. 4", "art. 19f ust. 5", "art. 19f ust. 6", "art. 19f ust. 6a", "art. 19f ust. 6b", "art. 19f ust. 6c", "art. 19f ust. 7", "art. 19f ust. 8", "art. 19f ust. 9", "art. 19g", "art. 19g ust. 1", "art. 19g ust. 2", "art. 19g ust. 3", "art. 19h", "art. 19h ust. 1", "art. 19h ust. 2", "art. 19h ust. 3", "art. 19i", "art. 19i ust. 1", "art. 19i ust. 2", "art. 19i ust. 3", "art. 19i ust. 4", "art. 19i ust. 5", "art. 19i ust. 6", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2a", "art. 21 ust. 3", "art. 21 ust. 4", "art. 22", "art. 23", "art. 24", "art. 25"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .art⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .art⟩]
  refs := [⟨35, 9⟩, ⟨105, 33⟩, ⟨106, 33⟩, ⟨108, 33⟩, ⟨109, 33⟩, ⟨128, 33⟩, ⟨142, 33⟩, ⟨143, 33⟩, ⟨153, 33⟩, ⟨154, 33⟩, ⟨155, 33⟩, ⟨156, 33⟩, ⟨52, 69⟩, ⟨84, 86⟩, ⟨125, 103⟩, ⟨186, 103⟩, ⟨189, 103⟩, ⟨190, 103⟩, ⟨123, 111⟩, ⟨124, 111⟩, ⟨190, 111⟩, ⟨125, 128⟩, ⟨198, 128⟩, ⟨207, 128⟩, ⟨166, 142⟩, ⟨173, 142⟩, ⟨178, 142⟩, ⟨196, 142⟩, ⟨197, 142⟩]
  repealed := [83, 115, 121, 177, 200, 201, 202, 212]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 20, 21, 22, 23, 24, 25]
  gaps := [(13, 20)]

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
-- luka: art. 13 -> art. 20

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2010_226
