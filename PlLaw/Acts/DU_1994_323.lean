import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1994/323: Ustawa z dnia 13 maja 1994 r. o stosunku Państwa do Kościoła Ewangelicko-Augsburskiego w Rzeczypospolitej Polskiej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2023-02-09), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1994_323
open PlLaw

def act : Act where
  eli := "DU/1994/323"
  title := "Ustawa z dnia 13 maja 1994 r. o stosunku Państwa do Kościoła Ewangelicko-Augsburskiego w Rzeczypospolitej Polskiej."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 4", "art. 8 ust. 4 pkt 1", "art. 8 ust. 4 pkt 2", "art. 8 ust. 4 pkt 3", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 6", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 10", "art. 11", "art. 12", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 2 pkt 2", "art. 24 ust. 2 pkt 3", "art. 25", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 3", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 34 ust. 4 pkt 1", "art. 34 ust. 4 pkt 2", "art. 34 ust. 5", "art. 34 ust. 5 pkt 1", "art. 34 ust. 5 pkt 2", "art. 34 ust. 6", "art. 35", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 38", "art. 39", "art. 39 ust. 1", "art. 39 ust. 1 pkt 1", "art. 39 ust. 1 pkt 2", "art. 39 ust. 1 pkt 3", "art. 39 ust. 1 pkt 4", "art. 39 ust. 2", "art. 39 ust. 3", "art. 39 ust. 4", "art. 40", "art. 40 ust. 1", "art. 40 ust. 1 pkt 1", "art. 40 ust. 1 pkt 2", "art. 40 ust. 1 pkt 3", "art. 40 ust. 1 pkt 4", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 41", "art. 41 ust. 1", "art. 41 ust. 1 pkt 1", "art. 41 ust. 1 pkt 2", "art. 41 ust. 2", "art. 42", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 43 ust. 3", "art. 43 ust. 4", "art. 43 ust. 5", "art. 43 ust. 6", "art. 43 ust. 7", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44 ust. 3", "art. 44 ust. 3 pkt 1", "art. 44 ust. 3 pkt 2", "art. 44 ust. 3 pkt 3", "art. 44 ust. 4", "art. 44 ust. 5", "art. 44 ust. 6", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 45a", "art. 45a ust. 1", "art. 45a ust. 1 pkt 1", "art. 45a ust. 1 pkt 2", "art. 45a ust. 2", "art. 46", "art. 46a", "art. 47", "art. 47 pkt 1", "art. 47 pkt 2", "art. 48"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .art⟩]
  refs := [⟨30, 13⟩, ⟨17, 14⟩, ⟨18, 14⟩, ⟨126, 118⟩, ⟨136, 118⟩, ⟨155, 123⟩, ⟨165, 123⟩, ⟨141, 125⟩, ⟨144, 125⟩, ⟨160, 125⟩, ⟨138, 133⟩, ⟨141, 134⟩, ⟨144, 134⟩, ⟨160, 134⟩, ⟨167, 162⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
  gaps := [(22, 24)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171]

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
-- luka: art. 22 -> art. 24

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1994_323
