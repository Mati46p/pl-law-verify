import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/254: Ustawa z dnia 20 lutego 1997 r. o stosunku Państwa do Kościoła Zielonoświątkowego w Rzeczypospolitej Polskiej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2014-12-10), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1997_254
open PlLaw

def act : Act where
  eli := "DU/1997/254"
  title := "Ustawa z dnia 20 lutego 1997 r. o stosunku Państwa do Kościoła Zielonoświątkowego w Rzeczypospolitej Polskiej."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 2 pkt 4", "art. 4 ust. 2 pkt 5", "art. 4 ust. 2 pkt 6", "art. 4 ust. 2 pkt 7", "art. 4 ust. 2 pkt 8", "art. 4 ust. 2 pkt 9", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 1 lit. a", "art. 4 ust. 3 pkt 1 lit. b", "art. 4 ust. 3 pkt 1 lit. c", "art. 4 ust. 3 pkt 1 lit. d", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 3", "art. 4 ust. 3 pkt 4", "art. 4 ust. 3 pkt 5", "art. 4 ust. 4", "art. 4 ust. 5", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 4 pkt 1", "art. 6 ust. 4 pkt 2", "art. 6 ust. 5", "art. 6 ust. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 3", "art. 16 ust. 3 pkt 2", "art. 16 ust. 3 pkt 3", "art. 16 ust. 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 3 pkt 1", "art. 20 ust. 3 pkt 2", "art. 20 ust. 3 pkt 3", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 27", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 3 pkt 1", "art. 29 ust. 3 pkt 2", "art. 29 ust. 3 pkt 3", "art. 29 ust. 4", "art. 29 ust. 4 pkt 1", "art. 29 ust. 4 pkt 2", "art. 29 ust. 5", "art. 29 ust. 6", "art. 31", "art. 31 ust. 1", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 5", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 2", "art. 36 ust. 3", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 38 pkt 4", "art. 38 pkt 5", "art. 38 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩]
  refs := [⟨36, 14⟩, ⟨38, 14⟩, ⟨71, 69⟩, ⟨72, 69⟩, ⟨140, 135⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 31, 32, 33, 34, 35, 36, 37, 38]
  gaps := [(29, 31)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151]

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
-- luka: art. 29 -> art. 31

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1997_254
