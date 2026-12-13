import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/1130: Ustawa z dnia 9 maja 2023 r. o Funduszu Ochrony Rolnictwa (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-03-06), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2023_1130
open PlLaw

def act : Act where
  eli := "DU/2023/1130"
  title := "Ustawa z dnia 9 maja 2023 r. o Funduszu Ochrony Rolnictwa"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 4", "art. 4 ust. 5", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 6", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1 pkt 5", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 ust. 3", "art. 10 ust. 3 pkt 1", "art. 10 ust. 3 pkt 1 lit. a", "art. 10 ust. 3 pkt 1 lit. b", "art. 10 ust. 3 pkt 1 lit. c", "art. 10 ust. 3 pkt 1 lit. d", "art. 10 ust. 3 pkt 1 lit. e", "art. 10 ust. 3 pkt 2", "art. 10 ust. 3 pkt 3", "art. 10 ust. 3 pkt 4", "art. 10 ust. 3 pkt 5", "art. 10 ust. 3 pkt 6", "art. 10 ust. 3 pkt 6 lit. a", "art. 10 ust. 3 pkt 6 lit. c", "art. 10 ust. 4", "art. 10 ust. 4 pkt 2", "art. 10 ust. 4 pkt 5", "art. 10 ust. 4 pkt 6", "art. 10 ust. 4 pkt 7", "art. 10 ust. 4 pkt 8", "art. 10 ust. 4 pkt 9", "art. 10 ust. 5", "art. 11", "art. 11 ust. 2", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 5 pkt 1", "art. 12", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 3 pkt 2 lit. a", "art. 12 ust. 3 pkt 2 lit. b", "art. 12 ust. 3 pkt 2 lit. c", "art. 12 ust. 3 pkt 3", "art. 12 ust. 3 pkt 3 lit. a", "art. 12 ust. 3 pkt 3 lit. b", "art. 12 ust. 3 pkt 3 lit. c", "art. 12 ust. 3 pkt 3 lit. d", "art. 12 ust. 3 pkt 3 lit. e", "art. 13", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 ust. 2", "art. 17 ust. 3", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 4", "art. 22 ust. 5", "art. 22 ust. 6", "art. 23", "art. 23 ust. 1", "art. 23 ust. 4", "art. 23 ust. 4 pkt 1", "art. 23 ust. 4 pkt 2", "art. 24", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 4", "art. 26 pkt 5", "art. 26 pkt 6", "art. 26 pkt 7", "art. 26 pkt 8", "art. 26 pkt 9", "art. 26 pkt 10", "art. 26 pkt 11", "art. 26 pkt 12", "art. 26 pkt 13", "art. 26 pkt 14", "art. 26 pkt 15", "art. 26 pkt 16", "art. 26 pkt 17", "art. 26 pkt 18", "art. 26 pkt 19", "art. 26 pkt 20", "art. 26 pkt 21", "art. 26 pkt 22", "art. 26 pkt 23", "art. 26 pkt 24", "art. 26 pkt 25", "art. 26 pkt 26", "art. 26 pkt 27", "art. 26 pkt 28", "art. 26 pkt 29", "art. 26 pkt 30", "art. 26 pkt 31", "art. 26 pkt 32", "art. 26 pkt 33", "art. 26 pkt 34", "art. 26 pkt 35", "art. 10 ust. 1", "art. 5 ust. 1", "art. 11 ust. 1", "art. 11 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .art⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩]
  refs := [⟨34, 4⟩, ⟨10, 15⟩, ⟨31, 25⟩, ⟨41, 25⟩, ⟨106, 29⟩, ⟨117, 74⟩, ⟨126, 106⟩, ⟨126, 106⟩, ⟨30, 109⟩, ⟨127, 120⟩, ⟨127, 125⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 21, 22, 23, 24, 25, 26]
  gaps := [(17, 21)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨34, 164⟩, ⟨40, 164⟩, ⟨110, 165⟩, ⟨111, 166⟩, ⟨112, 166⟩, ⟨119, 166⟩, ⟨112, 167⟩]
-- usterka: art. 8 pkt 2 -> art. 10 ust. 1
-- usterka: art. 9 ust. 2 pkt 3 -> art. 10 ust. 1
-- usterka: art. 17 pkt 1 -> art. 5 ust. 1
-- usterka: art. 17 pkt 2 -> art. 11 ust. 1
-- usterka: art. 17 pkt 3 -> art. 11 ust. 1
-- usterka: art. 22 ust. 5 -> art. 11 ust. 1
-- usterka: art. 17 pkt 3 -> art. 11 ust. 3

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
-- luka: art. 17 -> art. 21

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2023_1130
