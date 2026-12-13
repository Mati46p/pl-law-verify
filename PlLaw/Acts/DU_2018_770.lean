import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/770: Ustawa z dnia 28 lutego 2018 r. o kosztach komorniczych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-03-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2018_770
open PlLaw

def act : Act where
  eli := "DU/2018/770"
  title := "Ustawa z dnia 28 lutego 2018 r. o kosztach komorniczych"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 4", "art. 6 pkt 5", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 8", "art. 6 pkt 9", "art. 6 pkt 10", "art. 6 pkt 11", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2a", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 2", "art. 19", "art. 20", "art. 21", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 22 ust. 6", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 5", "art. 23 ust. 6", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 4", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 4", "art. 29 ust. 5", "art. 29 ust. 5 pkt 1", "art. 29 ust. 5 pkt 2", "art. 29 ust. 5 pkt 3", "art. 29 ust. 5 pkt 3 lit. a", "art. 29 ust. 5 pkt 3 lit. b", "art. 29 ust. 6", "art. 29 ust. 7", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 3", "art. 32", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 35", "art. 35 pkt 1", "art. 35 pkt 2", "art. 35 pkt 3", "art. 35 pkt 4", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 38", "art. 39", "art. 40", "art. 40 pkt 1", "art. 40 pkt 2", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 41 ust. 3", "art. 42", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 44", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 45 ust. 3", "art. 45 ust. 4", "art. 45 ust. 5", "art. 45 ust. 6", "art. 46", "art. 46 ust. 1", "art. 46 ust. 2", "art. 46 ust. 3", "art. 46 ust. 4", "art. 46 ust. 5", "art. 47", "art. 48", "art. 48 ust. 1", "art. 48 ust. 2", "art. 48 ust. 3", "art. 48 ust. 4", "art. 48 ust. 5", "art. 52", "art. 52 ust. 1", "art. 52 ust. 3", "art. 52 ust. 4", "art. 52 ust. 5", "art. 53", "art. 54", "art. 21 ust. 1", "art. 31 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .art⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .art⟩]
  refs := [⟨31, 8⟩, ⟨35, 9⟩, ⟨37, 13⟩, ⟨55, 24⟩, ⟨16, 26⟩, ⟨8, 34⟩, ⟨170, 61⟩, ⟨139, 72⟩, ⟨87, 85⟩, ⟨115, 90⟩, ⟨116, 90⟩, ⟨95, 92⟩, ⟨96, 92⟩, ⟨115, 94⟩, ⟨115, 99⟩, ⟨116, 99⟩, ⟨160, 99⟩, ⟨166, 99⟩, ⟨98, 100⟩, ⟨112, 100⟩, ⟨103, 112⟩, ⟨115, 112⟩, ⟨160, 112⟩, ⟨166, 112⟩, ⟨131, 113⟩, ⟨72, 133⟩, ⟨72, 136⟩, ⟨157, 136⟩, ⟨72, 140⟩, ⟨72, 142⟩, ⟨72, 144⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 52, 53, 54]
  gaps := [(48, 52)]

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
def faults : List Ref := [⟨88, 172⟩, ⟨153, 173⟩]
-- usterka: art. 25 ust. 2 -> art. 21 ust. 1
-- usterka: art. 46 ust. 1 -> art. 31 ust. 2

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
-- luka: art. 48 -> art. 52

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2018_770
