import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2019/823: Ustawa z dnia 4 kwietnia 2019 r. o wspieraniu działalności naukowej z Funduszu Polskiej Nauki (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1554 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2019_823
open PlLaw

def act : Act where
  eli := "DU/2019/823"
  title := "Ustawa z dnia 4 kwietnia 2019 r. o wspieraniu działalności naukowej z Funduszu Polskiej Nauki"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5 pkt 1", "art. 5 ust. 5 pkt 2", "art. 5 ust. 5 pkt 3", "art. 5 ust. 5 pkt 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 7 ust. 2 pkt 5", "art. 7 ust. 2 pkt 6", "art. 7 ust. 2 pkt 7", "art. 7 ust. 2 pkt 8", "art. 7 ust. 2 pkt 9", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 4 pkt 1", "art. 7 ust. 4 pkt 2", "art. 7 ust. 4 pkt 3", "art. 7 ust. 4 pkt 4", "art. 7 ust. 4 pkt 5", "art. 7 ust. 5", "art. 7 ust. 5 pkt 1", "art. 7 ust. 5 pkt 2", "art. 7 ust. 5 pkt 3", "art. 7 ust. 6", "art. 7 ust. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 5", "art. 8 ust. 1 pkt 6", "art. 8 ust. 1 pkt 7", "art. 8 ust. 1 pkt 8", "art. 8 ust. 1 pkt 9", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2 pkt 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 2 pkt 7", "art. 9 ust. 2 pkt 8", "art. 9 ust. 2 pkt 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 11 pkt 8", "art. 11 pkt 9", "art. 11 pkt 10", "art. 11 pkt 11", "art. 11 pkt 12", "art. 11 pkt 13", "art. 11 pkt 14", "art. 11 pkt 15", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 2 lit. a", "art. 13 ust. 1 pkt 2 lit. b", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 3a", "art. 15 ust. 2 pkt 4", "art. 15 ust. 2 pkt 4 lit. a", "art. 15 ust. 2 pkt 4 lit. b", "art. 15 ust. 2 pkt 5", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 1 lit. a", "art. 16 ust. 1 pkt 1 lit. b", "art. 16 ust. 1 pkt 1 lit. c", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 17", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 21", "art. 22"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .art⟩]
  refs := [⟨148, 6⟩, ⟨116, 10⟩, ⟨120, 13⟩, ⟨122, 13⟩, ⟨3, 20⟩, ⟨14, 22⟩, ⟨128, 22⟩, ⟨144, 22⟩, ⟨10, 23⟩, ⟨23, 34⟩, ⟨38, 34⟩, ⟨26, 37⟩, ⟨105, 76⟩, ⟨76, 99⟩, ⟨80, 99⟩, ⟨129, 115⟩, ⟨155, 115⟩, ⟨155, 133⟩, ⟨153, 149⟩]
  repealed := [140]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 20, 21, 22]
  gaps := [(17, 20)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156]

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
-- luka: art. 17 -> art. 20

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2019_823
