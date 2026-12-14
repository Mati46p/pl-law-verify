import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/1700: Ustawa z dnia 3 grudnia 2010 r. o wdrożeniu niektórych przepisów Unii Europejskiej w zakresie równego traktowania (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-09-04), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2010_1700
open PlLaw

def act : Act where
  eli := "DU/2010/1700"
  title := "Ustawa z dnia 3 grudnia 2010 r. o wdrożeniu niektórych przepisów Unii Europejskiej w zakresie równego traktowania"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 4 lit. a", "art. 4 pkt 4 lit. b", "art. 4 pkt 4 lit. c", "art. 4 pkt 4 lit. d", "art. 4 pkt 4 lit. e", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 6", "art. 5 pkt 7", "art. 5 pkt 8", "art. 5 pkt 8 lit. a", "art. 5 pkt 8 lit. b", "art. 5 pkt 9", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 2", "art. 9", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18a", "art. 18a ust. 1", "art. 18a ust. 1 pkt 1", "art. 18a ust. 1 pkt 2", "art. 18a ust. 1 pkt 3", "art. 18a ust. 1 pkt 4", "art. 18a ust. 2", "art. 18a ust. 2 pkt 1", "art. 18a ust. 2 pkt 2", "art. 19", "art. 20", "art. 20a", "art. 20a ust. 1", "art. 20a ust. 2", "art. 20a ust. 3", "art. 20a ust. 4", "art. 20a ust. 5", "art. 20a ust. 6", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2 pkt 1", "art. 21 ust. 2 pkt 3", "art. 21 ust. 2 pkt 4", "art. 21 ust. 2 pkt 5", "art. 21 ust. 2 pkt 6", "art. 21 ust. 2 pkt 7", "art. 21 ust. 3", "art. 21 ust. 3 pkt 1", "art. 21 ust. 3 pkt 2", "art. 21 ust. 3 pkt 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 31", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 33 pkt 3", "art. 33 pkt 4", "art. 33 pkt 5", "art. 33 pkt 6", "art. 33 pkt 7", "art. 33 pkt 8", "art. 33 pkt 9", "art. 33 pkt 10", "art. 33 pkt 11"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .art⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩]
  refs := [⟨47, 0⟩, ⟨45, 36⟩, ⟨46, 36⟩, ⟨45, 37⟩, ⟨46, 37⟩, ⟨45, 39⟩, ⟨46, 39⟩, ⟨46, 45⟩, ⟨50, 46⟩, ⟨49, 51⟩, ⟨50, 51⟩, ⟨63, 51⟩, ⟨63, 54⟩, ⟨63, 58⟩, ⟨68, 66⟩, ⟨70, 66⟩, ⟨71, 66⟩, ⟨72, 66⟩, ⟨75, 66⟩, ⟨86, 66⟩, ⟨87, 66⟩, ⟨88, 66⟩, ⟨94, 66⟩, ⟨99, 66⟩, ⟨100, 66⟩, ⟨104, 66⟩, ⟨107, 100⟩, ⟨109, 104⟩]
  repealed := [77, 98, 105]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 31, 32, 33]
  gaps := [(23, 31)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121]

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
-- luka: art. 23 -> art. 31

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2010_1700
