import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/892: Rozporządzenie Ministra Sprawiedliwości z dnia 15 października 1997 r. w sprawie szczegółowej organizacji i sposobu prowadzenia rejestru zastawów. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_892
open PlLaw

def act : Act where
  eli := "DU/1997/892"
  title := "Rozporządzenie Ministra Sprawiedliwości z dnia 15 października 1997 r. w sprawie szczegółowej organizacji i sposobu prowadzenia rejestru zastawów."
  addrs := #["ust. 1", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 1 lit. d", "ust. 2 pkt 1 lit. e", "ust. 2 pkt 1 lit. f", "ust. 2 pkt 1 lit. g", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 2 lit. c", "ust. 2 pkt 2 lit. d", "ust. 2 pkt 2 lit. e", "ust. 2 pkt 2 lit. f", "ust. 2 pkt 2 lit. g", "ust. 2 pkt 2 lit. h", "ust. 2 pkt 2 lit. i", "ust. 2 pkt 2 lit. j", "ust. 2 pkt 2 lit. k", "ust. 2 pkt 2 lit. m", "ust. 2 pkt 2 lit. t", "ust. 2 pkt 2 lit. tf", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 4 lit. c", "ust. 2 pkt 4 lit. d", "ust. 2 pkt 4 lit. e", "ust. 2 pkt 4 lit. f", "ust. 2 pkt 4 lit. g", "ust. 2 pkt 4 lit. h", "ust. 2 pkt 4 lit. i", "ust. 2 pkt 4 lit. j", "ust. 2 pkt 4 lit. k", "ust. 2 pkt 4 lit. m", "ust. 2 pkt 4 lit. t", "ust. 2 pkt 5", "ust. 2 pkt 5 lit. a", "ust. 2 pkt 5 lit. b", "ust. 2 pkt 5 lit. c", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 6 lit. c", "ust. 2 pkt 6 lit. d", "ust. 2 pkt 6 lit. e", "ust. 2 pkt 6 lit. f", "ust. 2 pkt 6 lit. g", "ust. 2 pkt 6 lit. h", "ust. 2 pkt 6 lit. i", "ust. 2 pkt 6 lit. j", "ust. 2 pkt 7", "ust. 20", "ust. 3", "ust. 4", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9", "art. 22", "art. 24", "art. 27", "art. 27 ust. 2", "art. 28", "art. 14", "art. 36 ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨57, 73⟩, ⟨58, 74⟩, ⟨59, 75⟩, ⟨60, 76⟩, ⟨61, 77⟩, ⟨62, 78⟩, ⟨63, 78⟩, ⟨0, 79⟩]
-- usterka: ust. 2 pkt 6 lit. d -> art. 22
-- usterka: ust. 2 pkt 6 lit. e -> art. 24
-- usterka: ust. 2 pkt 6 lit. f -> art. 27 ust. 1
-- usterka: ust. 2 pkt 6 lit. g -> art. 27 ust. 2
-- usterka: ust. 2 pkt 6 lit. h -> art. 28
-- usterka: ust. 2 pkt 6 lit. i -> art. 14 ust. 1
-- usterka: ust. 2 pkt 6 lit. j -> art. 14 ust. 1
-- usterka: ust. 1 -> art. 36 ust. 2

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1997_892
