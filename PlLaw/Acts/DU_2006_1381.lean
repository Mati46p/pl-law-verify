import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1381: Ustawa z dnia 22 września 2006 r. o uruchamianiu środków pochodzących z budżetu Unii Europejskiej przeznaczonych na finansowanie wspólnej polityki rolnej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2018-01-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2006_1381
open PlLaw

def act : Act where
  eli := "DU/2006/1381"
  title := "Ustawa z dnia 22 września 2006 r. o uruchamianiu środków pochodzących z budżetu Unii Europejskiej przeznaczonych na finansowanie wspólnej polityki rolnej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 1a", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 6", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 9", "art. 9a", "art. 9a ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 3 pkt 1", "art. 10a ust. 3 pkt 2", "art. 10a ust. 4", "art. 10a ust. 5", "art. 10a ust. 5a", "art. 10a ust. 5a pkt 1", "art. 10a ust. 5a pkt 2", "art. 10a ust. 6", "art. 10a ust. 7", "art. 10a ust. 8", "art. 10a ust. 8 pkt 1", "art. 10a ust. 8 pkt 2", "art. 10a ust. 8 pkt 3", "art. 10a ust. 8 pkt 4", "art. 10a ust. 8 pkt 5", "art. 10a ust. 8 pkt 6", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 10c", "art. 10c ust. 1", "art. 10c ust. 1 pkt 1", "art. 10c ust. 1 pkt 2", "art. 10c ust. 1 pkt 3", "art. 10c ust. 2", "art. 10c ust. 2 pkt 1", "art. 10c ust. 2 pkt 2", "art. 10c ust. 2 pkt 3", "art. 10c ust. 2 pkt 3 lit. a", "art. 10c ust. 2 pkt 3 lit. b", "art. 10c ust. 3", "art. 10c ust. 4", "art. 10c ust. 4 pkt 1", "art. 10c ust. 4 pkt 2", "art. 10c ust. 5", "art. 10c ust. 6", "art. 10c ust. 7", "art. 10d", "art. 10d ust. 1", "art. 10d ust. 2", "art. 10d ust. 3", "art. 10d ust. 4", "art. 10e", "art. 10e ust. 1", "art. 10e ust. 2", "art. 10e ust. 3", "art. 10f", "art. 10f ust. 1", "art. 10f ust. 2", "art. 10g", "art. 10h", "art. 10h ust. 1", "art. 10h ust. 2", "art. 10h ust. 2 pkt 1", "art. 10h ust. 2 pkt 2", "art. 10h ust. 3", "art. 10h ust. 4", "art. 10h ust. 4 pkt 1", "art. 10h ust. 4 pkt 2", "art. 10h ust. 4 pkt 3", "art. 10h ust. 4 pkt 4", "art. 10h ust. 4 pkt 5", "art. 10h ust. 5", "art. 10h ust. 6", "art. 10h ust. 7", "art. 10h ust. 8", "art. 10h ust. 9", "art. 10h ust. 9 pkt 1", "art. 10h ust. 9 pkt 2", "art. 10h ust. 9 pkt 3", "art. 10h ust. 9 pkt 4", "art. 10h ust. 9 pkt 5", "art. 10h ust. 10", "art. 10i", "art. 10i ust. 1", "art. 10i ust. 1 pkt 1", "art. 10i ust. 1 pkt 2", "art. 10i ust. 1 pkt 2a", "art. 10i ust. 1 pkt 3", "art. 10i ust. 1 pkt 4", "art. 10i ust. 1 pkt 5", "art. 10i ust. 1 pkt 5 lit. a", "art. 10i ust. 1 pkt 5 lit. b", "art. 10i ust. 1 pkt 6", "art. 10i ust. 1 pkt 7", "art. 10i ust. 2", "art. 10i ust. 2 pkt 1", "art. 10i ust. 2 pkt 1a", "art. 10i ust. 2 pkt 2", "art. 10j", "art. 10j ust. 1", "art. 10j ust. 2", "art. 10j ust. 2 pkt 1", "art. 10j ust. 2 pkt 2", "art. 10j ust. 3", "art. 10j ust. 4", "art. 16"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩]
  refs := [⟨6, 0⟩, ⟨13, 12⟩, ⟨18, 12⟩, ⟨23, 12⟩, ⟨25, 12⟩, ⟨60, 39⟩, ⟨60, 40⟩, ⟨60, 47⟩, ⟨92, 60⟩, ⟨130, 63⟩, ⟨86, 81⟩, ⟨87, 81⟩, ⟨90, 81⟩, ⟨86, 83⟩, ⟨88, 83⟩, ⟨90, 83⟩, ⟨91, 83⟩, ⟨92, 90⟩]
  repealed := [10, 61]
  artNums := [1, 2, 3, 4, 5, 6, 7, 9, 10, 16]
  gaps := [(7, 9), (10, 16)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139]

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
-- luka: art. 7 -> art. 9
-- luka: art. 10 -> art. 16

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2006_1381
