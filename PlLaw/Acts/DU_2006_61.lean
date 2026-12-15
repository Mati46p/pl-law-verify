import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/61: Ustawa z dnia 16 grudnia 2005 r. o Funduszu Kolejowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1133 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2006_61
open PlLaw

def act : Act where
  eli := "DU/2006/61"
  title := "Ustawa z dnia 16 grudnia 2005 r. o Funduszu Kolejowym"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 3a", "art. 3 ust. 3b", "art. 3 ust. 3c", "art. 3 ust. 3d", "art. 3 ust. 3e", "art. 3 ust. 3f", "art. 3 ust. 3g", "art. 3 ust. 3h", "art. 3 ust. 3i", "art. 3 ust. 3j", "art. 3 ust. 3k", "art. 3 ust. 4", "art. 3 ust. 4a", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 8a", "art. 3 ust. 8b", "art. 3 ust. 9", "art. 3 ust. 10", "art. 3 ust. 11", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 3a ust. 3", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 2", "art. 3c", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 4", "art. 5 ust. 1 pkt 5", "art. 5 ust. 1 pkt 6", "art. 5 ust. 1 pkt 7", "art. 5 ust. 1 pkt 8", "art. 5 ust. 1 pkt 9", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 6 pkt 1", "art. 5 ust. 6 pkt 2", "art. 5 ust. 6 pkt 3", "art. 5 ust. 7", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5b", "art. 5b ust. 1", "art. 5b ust. 2", "art. 5b ust. 3", "art. 5b ust. 4", "art. 5b ust. 4 pkt 1", "art. 5b ust. 4 pkt 2", "art. 5b ust. 4 pkt 3", "art. 5b ust. 4 pkt 4", "art. 5b ust. 4 pkt 5", "art. 5b ust. 4 pkt 6", "art. 5b ust. 4 pkt 7", "art. 5b ust. 4 pkt 8", "art. 5b ust. 5", "art. 5b ust. 6", "art. 5b ust. 7", "art. 5b ust. 8", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7 ust. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 5", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 2", "art. 9a ust. 2 pkt 1", "art. 9a ust. 2 pkt 1 lit. a", "art. 9a ust. 2 pkt 1 lit. b", "art. 9a ust. 2 pkt 1 lit. c", "art. 9a ust. 2 pkt 1 lit. d", "art. 9a ust. 2 pkt 2", "art. 9a ust. 2 pkt 3", "art. 9a ust. 2 pkt 4", "art. 9a ust. 3", "art. 9a ust. 3 pkt 1", "art. 9a ust. 3 pkt 2", "art. 9a ust. 3 pkt 3", "art. 9a ust. 4", "art. 9a ust. 5", "art. 9a ust. 6", "art. 9a ust. 6 pkt 1", "art. 9a ust. 6 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 1 pkt 6", "art. 10 ust. 2", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 11a ust. 3", "art. 11a ust. 4", "art. 11a ust. 5", "art. 11a ust. 6", "art. 11a ust. 6a", "art. 11a ust. 7", "art. 11a ust. 8", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 16", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩]
  refs := [⟨38, 4⟩, ⟨57, 8⟩, ⟨63, 8⟩, ⟨132, 19⟩, ⟨134, 19⟩, ⟨136, 19⟩, ⟨138, 27⟩, ⟨31, 41⟩, ⟨60, 50⟩, ⟨60, 51⟩, ⟨61, 52⟩, ⟨61, 53⟩, ⟨58, 62⟩, ⟨7, 81⟩, ⟨114, 81⟩, ⟨7, 82⟩, ⟨108, 82⟩, ⟨143, 89⟩, ⟨82, 98⟩, ⟨84, 98⟩, ⟨119, 98⟩, ⟨126, 98⟩, ⟨129, 98⟩, ⟨130, 98⟩, ⟨139, 98⟩, ⟨128, 119⟩, ⟨60, 141⟩, ⟨61, 141⟩]
  repealed := [6, 10, 37, 44, 79, 86, 87, 97, 107, 144, 146, 147]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := [⟨145, 86⟩]
-- uchylone: art. 12 pkt 4 -> art. 7 ust. 6

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2006_61
