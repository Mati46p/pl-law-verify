import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1381: Ustawa z dnia 22 września 2006 r. o uruchamianiu środków pochodzących z budżetu Unii Europejskiej przeznaczonych na finansowanie wspólnej polityki rolnej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2018/221 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2006_1381
open PlLaw

def act : Act where
  eli := "DU/2006/1381"
  title := "Ustawa z dnia 22 września 2006 r. o uruchamianiu środków pochodzących z budżetu Unii Europejskiej przeznaczonych na finansowanie wspólnej polityki rolnej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 1a", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 2", "art. 9a ust. 3", "art. 9a ust. 4", "art. 9a ust. 5", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 3 pkt 1", "art. 10a ust. 3 pkt 2", "art. 10a ust. 4", "art. 10a ust. 5", "art. 10a ust. 5a", "art. 10a ust. 5a pkt 1", "art. 10a ust. 5a pkt 2", "art. 10a ust. 6", "art. 10a ust. 7", "art. 10a ust. 8", "art. 10a ust. 8 pkt 1", "art. 10a ust. 8 pkt 2", "art. 10a ust. 8 pkt 3", "art. 10a ust. 8 pkt 4", "art. 10a ust. 8 pkt 5", "art. 10a ust. 8 pkt 6", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 10c", "art. 10c ust. 1", "art. 10c ust. 1 pkt 1", "art. 10c ust. 1 pkt 2", "art. 10c ust. 1 pkt 3", "art. 10c ust. 2", "art. 10c ust. 2 pkt 1", "art. 10c ust. 2 pkt 2", "art. 10c ust. 2 pkt 3", "art. 10c ust. 2 pkt 3 lit. a", "art. 10c ust. 2 pkt 3 lit. b", "art. 10c ust. 3", "art. 10c ust. 4", "art. 10c ust. 4 pkt 1", "art. 10c ust. 4 pkt 2", "art. 10c ust. 5", "art. 10c ust. 6", "art. 10c ust. 7", "art. 10d", "art. 10d ust. 1", "art. 10d ust. 2", "art. 10d ust. 3", "art. 10d ust. 4", "art. 10e", "art. 10e ust. 1", "art. 10e ust. 2", "art. 10e ust. 3", "art. 10f", "art. 10f ust. 1", "art. 10f ust. 2", "art. 10g", "art. 10h", "art. 10h ust. 1", "art. 10h ust. 2", "art. 10h ust. 2 pkt 1", "art. 10h ust. 2 pkt 2", "art. 10h ust. 3", "art. 10h ust. 4", "art. 10h ust. 4 pkt 1", "art. 10h ust. 4 pkt 2", "art. 10h ust. 4 pkt 3", "art. 10h ust. 4 pkt 4", "art. 10h ust. 4 pkt 5", "art. 10h ust. 5", "art. 10h ust. 6", "art. 10h ust. 7", "art. 10h ust. 8", "art. 10h ust. 9", "art. 10h ust. 9 pkt 1", "art. 10h ust. 9 pkt 2", "art. 10h ust. 9 pkt 3", "art. 10h ust. 9 pkt 4", "art. 10h ust. 9 pkt 5", "art. 10h ust. 10", "art. 10i", "art. 10i ust. 1", "art. 10i ust. 1 pkt 1", "art. 10i ust. 1 pkt 2", "art. 10i ust. 1 pkt 2a", "art. 10i ust. 1 pkt 3", "art. 10i ust. 1 pkt 4", "art. 10i ust. 1 pkt 5", "art. 10i ust. 1 pkt 5 lit. a", "art. 10i ust. 1 pkt 5 lit. b", "art. 10i ust. 1 pkt 6", "art. 10i ust. 1 pkt 7", "art. 10i ust. 2", "art. 10i ust. 2 pkt 1", "art. 10i ust. 2 pkt 1a", "art. 10i ust. 2 pkt 2", "art. 10j", "art. 10j ust. 1", "art. 10j ust. 2", "art. 10j ust. 2 pkt 1", "art. 10j ust. 2 pkt 2", "art. 10j ust. 3", "art. 10j ust. 4", "art. 11", "art. 16", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .ust⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩]
  refs := [⟨6, 0⟩, ⟨15, 14⟩, ⟨17, 14⟩, ⟨21, 14⟩, ⟨28, 14⟩, ⟨72, 51⟩, ⟨72, 52⟩, ⟨72, 59⟩, ⟨104, 72⟩, ⟨142, 75⟩, ⟨98, 93⟩, ⟨99, 93⟩, ⟨102, 93⟩, ⟨98, 95⟩, ⟨100, 95⟩, ⟨102, 95⟩, ⟨103, 95⟩, ⟨104, 102⟩]
  repealed := [9, 10, 38, 73]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 16]
  gaps := [(11, 16)]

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
-- luka: art. 11 -> art. 16

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2006_1381
