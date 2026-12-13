import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1984/24: Ustawa z dnia 26 stycznia 1984 r. Prawo prasowe. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2018-09-14), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1984_24
open PlLaw

def act : Act where
  eli := "DU/1984/24"
  title := "Ustawa z dnia 26 stycznia 1984 r. Prawo prasowe."
  addrs := #["art. 3", "art. 4", "art. 4 ust. 2", "art. 4 ust. 5", "art. 4 ust. 6", "art. 5", "art. 5 ust. 2", "art. 6", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 7 ust. 2 pkt 5", "art. 7 ust. 2 pkt 6", "art. 7 ust. 2 pkt 7", "art. 7 ust. 2 pkt 8", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 pkt 4", "art. 10", "art. 10 ust. 1", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 4 pkt 1", "art. 14 ust. 4 pkt 2", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 2", "art. 16 ust. 3", "art. 19", "art. 19 ust. 2", "art. 19 ust. 2 pkt 1", "art. 19 ust. 2 pkt 2", "art. 19 ust. 2 pkt 3", "art. 19 ust. 2 pkt 4", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 19 ust. 1", "art. 19 ust. 6", "art. 19 ust. 7", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 1 pkt 1", "art. 27 ust. 1 pkt 2", "art. 27 ust. 1 pkt 3", "art. 27 ust. 1 pkt 4", "art. 27 ust. 1 pkt 5", "art. 27 ust. 1 pkt 6", "art. 27 ust. 1 pkt 7", "art. 27 ust. 2", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 3", "art. 31 ust. 4", "art. 31 ust. 5", "art. 31 ust. 6", "art. 31 ust. 7", "art. 31 ust. 7 pkt 1", "art. 31 ust. 7 pkt 2", "art. 31 ust. 7 pkt 3", "art. 31 ust. 7 pkt 4", "art. 31 ust. 7 pkt 5", "art. 34", "art. 34 ust. 1", "art. 34 ust. 1 pkt 1", "art. 34 ust. 1 pkt 2", "art. 34 ust. 3", "art. 35", "art. 35 ust. 1", "art. 35 ust. 1 pkt 1", "art. 35 ust. 1 pkt 2", "art. 35 ust. 2", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 37", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 40", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 43", "art. 44", "art. 44 ust. 2", "art. 46", "art. 46 ust. 1", "art. 46 ust. 2", "art. 50", "art. 51", "art. 51 ust. 1", "art. 51 ust. 2", "art. 51 ust. 3", "art. 51 ust. 4", "art. 51 ust. 5", "art. 51 ust. 6", "art. 51 ust. 7", "art. 53", "art. 54", "art. 55", "art. 56", "art. 57", "art. 58", "art. 58 ust. 1", "art. 58 ust. 2", "art. 58 ust. 3", "art. 59", "art. 60", "art. 61", "art. 14a", "art. 31a ust. 3", "art. 31a ust. 4", "art. 31a ust. 2", "art. 32", "art. 32 ust. 4", "art. 31a", "art. 37a", "art. 47"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩]
  refs := [⟨122, 0⟩, ⟨30, 1⟩, ⟨28, 34⟩, ⟨122, 39⟩, ⟨108, 50⟩, ⟨55, 51⟩, ⟨122, 71⟩, ⟨115, 94⟩, ⟨122, 94⟩, ⟨115, 99⟩, ⟨122, 99⟩, ⟨116, 104⟩, ⟨132, 117⟩, ⟨132, 118⟩]
  repealed := []
  artNums := [3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 19, 26, 27, 31, 34, 35, 36, 37, 38, 40, 42, 43, 44, 46, 50, 51, 53, 54, 55, 56, 57, 58, 59, 60, 61]
  gaps := [(16, 19), (19, 26), (27, 31), (31, 34), (38, 40), (40, 42), (44, 46), (46, 50), (51, 53)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨42, 144⟩, ⟨122, 144⟩, ⟨92, 145⟩, ⟨93, 145⟩, ⟨92, 146⟩, ⟨93, 147⟩, ⟨112, 148⟩, ⟨112, 149⟩, ⟨112, 150⟩, ⟨122, 151⟩, ⟨132, 152⟩, ⟨132, 152⟩]
-- usterka: art. 14 ust. 3 -> art. 14a
-- usterka: art. 46 ust. 2 -> art. 14a
-- usterka: art. 31 ust. 7 pkt 4 -> art. 31a ust. 3
-- usterka: art. 31 ust. 7 pkt 5 -> art. 31a ust. 3
-- usterka: art. 31 ust. 7 pkt 4 -> art. 31a ust. 4
-- usterka: art. 31 ust. 7 pkt 5 -> art. 31a ust. 2
-- usterka: art. 38 ust. 2 -> art. 32 ust. 1
-- usterka: art. 38 ust. 2 -> art. 32 ust. 4
-- usterka: art. 38 ust. 2 -> art. 31a ust. 1
-- usterka: art. 46 ust. 2 -> art. 37a
-- usterka: art. 53 -> art. 47
-- usterka: art. 53 -> art. 47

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
-- luka: art. 16 -> art. 19
-- luka: art. 19 -> art. 26
-- luka: art. 27 -> art. 31
-- luka: art. 31 -> art. 34
-- luka: art. 38 -> art. 40
-- luka: art. 40 -> art. 42
-- luka: art. 44 -> art. 46
-- luka: art. 46 -> art. 50
-- luka: art. 51 -> art. 53

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1984_24
