import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1679: Ustawa z dnia 10 października 2002 r. o minimalnym wynagrodzeniu za pracę. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-11-27), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2002_1679
open PlLaw

def act : Act where
  eli := "DU/2002/1679"
  title := "Ustawa z dnia 10 października 2002 r. o minimalnym wynagrodzeniu za pracę."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1a", "art. 1 pkt 1b", "art. 1 pkt 1b lit. a", "art. 1 pkt 1b lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3a", "art. 1 pkt 4", "art. 1 pkt 4a", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 2 ust. 2 pkt 3", "art. 2 ust. 2 pkt 4", "art. 2 ust. 2 pkt 5", "art. 2 ust. 2 pkt 6", "art. 2 ust. 2 pkt 7", "art. 2 ust. 2 pkt 8", "art. 2 ust. 2 pkt 9", "art. 2 ust. 2 pkt 10", "art. 2 ust. 3", "art. 2 ust. 3a", "art. 2 ust. 3b", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 6", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 5 pkt 1", "art. 6 ust. 5 pkt 2", "art. 6 ust. 5 pkt 3", "art. 6 ust. 5 pkt 4", "art. 6 ust. 5 pkt 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 8a ust. 5", "art. 8a ust. 6", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8b ust. 4", "art. 8b ust. 5", "art. 8c", "art. 8d", "art. 8d ust. 1", "art. 8d ust. 1 pkt 1", "art. 8d ust. 1 pkt 2", "art. 8d ust. 1 pkt 3", "art. 8d ust. 1 pkt 3 lit. a", "art. 8d ust. 1 pkt 3 lit. b", "art. 8d ust. 1 pkt 3 lit. c", "art. 8d ust. 1 pkt 3 lit. d", "art. 8d ust. 1 pkt 3 lit. e", "art. 8d ust. 1 pkt 3 lit. f", "art. 8d ust. 1 pkt 4", "art. 8d ust. 1 pkt 5", "art. 8d ust. 2", "art. 8d ust. 3", "art. 8d ust. 3 pkt 1", "art. 8d ust. 3 pkt 2", "art. 8e", "art. 8f", "art. 25", "art. 26"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .art⟩]
  refs := [⟨43, 17⟩, ⟨49, 17⟩, ⟨45, 20⟩, ⟨36, 22⟩, ⟨46, 23⟩, ⟨68, 31⟩, ⟨69, 31⟩, ⟨20, 36⟩, ⟨49, 39⟩, ⟨47, 42⟩, ⟨32, 47⟩, ⟨60, 52⟩, ⟨62, 52⟩, ⟨63, 52⟩, ⟨66, 62⟩, ⟨82, 67⟩, ⟨82, 80⟩, ⟨99, 98⟩]
  repealed := [50, 51]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 25, 26]
  gaps := [(8, 25)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101]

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
-- luka: art. 8 -> art. 25

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2002_1679
