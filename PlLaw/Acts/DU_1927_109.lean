import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1927/109: Rozporządzenie Ministra Reform Rolnych z dnia 14 lutego 1927 r. w sprawie wykonywania rozporządzenia Prezydenta Rzeczypospolitej z dnia 1 lutego 1927 r. o zniesieniu służebności w województwie kieleckiem, lubelskiem, łódzkiem, warszawskiem i w zachodniej części województwa białostockiego, wydane w porozumieniu z Ministrem Sprawiedliwości. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1927_109
open PlLaw

def act : Act where
  eli := "DU/1927/109"
  title := "Rozporządzenie Ministra Reform Rolnych z dnia 14 lutego 1927 r. w sprawie wykonywania rozporządzenia Prezydenta Rzeczypospolitej z dnia 1 lutego 1927 r. o zniesieniu służebności w województwie kieleckiem, lubelskiem, łódzkiem, warszawskiem i w zachodniej części województwa białostockiego, wydane w porozumieniu z Ministrem Sprawiedliwości."
  addrs := #["ust. 1", "ust. 1 lit. a", "ust. 1 lit. b", "ust. 1 lit. d", "ust. 1 lit. e", "ust. 1 lit. f", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 18", "ust. 19", "ust. 2", "ust. 20", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 26", "ust. 27", "ust. 29", "ust. 3", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 36", "ust. 5", "ust. 8", "ust. 9", "art. 8", "art. 5i", "art. 18", "art. 19", "art. 3", "art. 6", "art. 20", "art. 22", "art. 25", "art. 26", "art. 28", "art. 30", "art. 31", "art. 32", "art. 36", "art. 37", "art. 38", "art. 39", "art. 44", "art. 46"]
  units := [⟨0, .ust⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩]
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
def faults : List Ref := [⟨0, 35⟩, ⟨14, 36⟩, ⟨34, 37⟩, ⟨34, 38⟩, ⟨7, 39⟩, ⟨0, 40⟩, ⟨14, 41⟩, ⟨10, 41⟩, ⟨10, 42⟩, ⟨12, 43⟩, ⟨15, 44⟩, ⟨16, 44⟩, ⟨16, 45⟩, ⟨14, 46⟩, ⟨14, 47⟩, ⟨20, 48⟩, ⟨24, 49⟩, ⟨24, 50⟩, ⟨23, 50⟩, ⟨23, 51⟩, ⟨25, 51⟩, ⟨27, 52⟩, ⟨28, 53⟩, ⟨29, 54⟩]
-- usterka: ust. 1 -> art. 8
-- usterka: ust. 2 -> art. 5i
-- usterka: ust. 9 -> art. 18
-- usterka: ust. 9 -> art. 19
-- usterka: ust. 12 -> art. 3
-- usterka: ust. 1 -> art. 6
-- usterka: ust. 2 -> art. 20
-- usterka: ust. 15 -> art. 20
-- usterka: ust. 15 -> art. 22
-- usterka: ust. 18 -> art. 25
-- usterka: ust. 20 -> art. 26
-- usterka: ust. 21 -> art. 26
-- usterka: ust. 21 -> art. 28
-- usterka: ust. 2 -> art. 30
-- usterka: ust. 2 -> art. 31
-- usterka: ust. 25 -> art. 32
-- usterka: ust. 3 -> art. 36
-- usterka: ust. 3 -> art. 37
-- usterka: ust. 29 -> art. 37
-- usterka: ust. 29 -> art. 38
-- usterka: ust. 30 -> art. 38
-- usterka: ust. 32 -> art. 39
-- usterka: ust. 33 -> art. 44
-- usterka: ust. 34 -> art. 46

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

end PlLaw.Acts.DU_1927_109
