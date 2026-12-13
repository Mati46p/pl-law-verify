import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/651: Ustawa z dnia 27 kwietnia 2006 r. o spółdzielniach socjalnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-01-09), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2006_651
open PlLaw

def act : Act where
  eli := "DU/2006/651"
  title := "Ustawa z dnia 27 kwietnia 2006 r. o spółdzielniach socjalnych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 1 lit. a", "art. 4 ust. 2 pkt 1 lit. b", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 6a", "art. 5 ust. 7", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5a ust. 3", "art. 5a ust. 4", "art. 5a ust. 5", "art. 5a ust. 6", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1 pkt 5", "art. 6 ust. 1 pkt 6", "art. 6 ust. 1 pkt 7", "art. 6 ust. 1 pkt 8", "art. 6 ust. 1 pkt 9", "art. 6 ust. 1 pkt 10", "art. 6 ust. 1 pkt 11", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 7a ust. 4", "art. 7a ust. 5", "art. 7a ust. 6", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1a", "art. 12 ust. 1b", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 3a", "art. 12 ust. 3b", "art. 12 ust. 3c", "art. 12 ust. 3d", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 2", "art. 15 ust. 1 pkt 3", "art. 15 ust. 1 pkt 4", "art. 15 ust. 1 pkt 5", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 5 pkt 1", "art. 15 ust. 5 pkt 2", "art. 15 ust. 5 pkt 3", "art. 15 ust. 5 pkt 4", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 2", "art. 15b", "art. 15b ust. 1", "art. 15b ust. 1 pkt 1", "art. 15b ust. 1 pkt 2", "art. 15b ust. 1 pkt 3", "art. 15b ust. 1 pkt 4", "art. 15b ust. 2", "art. 15b ust. 3", "art. 15b ust. 3 pkt 1", "art. 15b ust. 3 pkt 2", "art. 15b ust. 3 pkt 3", "art. 15b ust. 3 pkt 4", "art. 15b ust. 3 pkt 5", "art. 15b ust. 3 pkt 6", "art. 15b ust. 4", "art. 15b ust. 5", "art. 15c", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17a", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 4", "art. 18 pkt 5", "art. 18 pkt 6", "art. 18 pkt 7", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19a", "art. 20", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 1 pkt 1", "art. 29 ust. 1 pkt 2", "art. 29 ust. 2", "art. 29 ust. 2 pkt 1", "art. 29 ust. 2 pkt 2", "art. 29 ust. 3", "art. 29 ust. 4", "art. 29a", "art. 30", "art. 30 pkt 1", "art. 30 pkt 2", "art. 30 pkt 3", "art. 30 pkt 4", "art. 6 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩]
  refs := [⟨68, 5⟩, ⟨62, 8⟩, ⟨6, 13⟩, ⟨7, 13⟩, ⟨22, 13⟩, ⟨25, 13⟩, ⟨26, 13⟩, ⟨31, 13⟩, ⟨34, 13⟩, ⟨75, 13⟩, ⟨79, 13⟩, ⟨27, 17⟩, ⟨75, 17⟩, ⟨135, 22⟩, ⟨157, 22⟩, ⟨131, 24⟩, ⟨132, 27⟩, ⟨75, 28⟩, ⟨134, 31⟩, ⟨157, 34⟩, ⟨95, 35⟩, ⟨100, 35⟩, ⟨91, 36⟩, ⟨147, 50⟩, ⟨102, 61⟩, ⟨133, 65⟩, ⟨95, 79⟩, ⟨99, 79⟩, ⟨71, 107⟩, ⟨71, 108⟩, ⟨136, 123⟩, ⟨157, 123⟩, ⟨157, 131⟩]
  repealed := [33, 78]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 27, 28, 29, 30]
  gaps := [(20, 27)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨95, 163⟩, ⟨98, 163⟩]
-- usterka: art. 15 ust. 3 -> art. 6 ust. 3
-- usterka: art. 15 ust. 5 pkt 1 -> art. 6 ust. 3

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
-- luka: art. 20 -> art. 27

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2006_651
