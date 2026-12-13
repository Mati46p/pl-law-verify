import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/538: Rozporządzenie Ministra Sprawiedliwości z dnia 28 marca 2025 r. w sprawie informacji przekazywanych przez sądy i komorników sądowych właściwym organom podatkowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_538
open PlLaw

def act : Act where
  eli := "DU/2025/538"
  title := "Rozporządzenie Ministra Sprawiedliwości z dnia 28 marca 2025 r. w sprawie informacji przekazywanych przez sądy i komorników sądowych właściwym organom podatkowym"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 1 lit. d", "ust. 2 pkt 1 lit. e", "ust. 2 pkt 1 lit. f", "ust. 2 pkt 1 lit. g", "ust. 2 pkt 1 lit. h", "ust. 2 pkt 1 lit. i", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 3", "ust. 4", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 2 lit. a", "ust. 6 pkt 2 lit. b", "ust. 6 pkt 2 lit. c", "ust. 6 pkt 3", "ust. 6 pkt 3 lit. a", "ust. 6 pkt 3 lit. b", "ust. 6 pkt 3 lit. c", "ust. 6 pkt 3 lit. d", "ust. 6 pkt 3 lit. e", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 6", "ust. 6 pkt 7", "ust. 6 pkt 8", "ust. 6 pkt 9", "ust. 7", "ust. 8", "ust. 9", "art. 610 ust. 2", "art. 619", "art. 622", "art. 625", "art. 669", "art. 669^1 ust. 2", "art. 677", "art. 681", "art. 690 ust. 2", "art. 669^1", "art. 678", "art. 679", "art. 688", "art. 998", "art. 1142^1", "art. 1142^4"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩]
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
def faults : List Ref := [⟨13, 47⟩, ⟨2, 47⟩, ⟨14, 48⟩, ⟨14, 49⟩, ⟨3, 49⟩, ⟨14, 50⟩, ⟨3, 50⟩, ⟨15, 51⟩, ⟨4, 51⟩, ⟨15, 52⟩, ⟨15, 53⟩, ⟨4, 53⟩, ⟨15, 54⟩, ⟨4, 54⟩, ⟨15, 55⟩, ⟨4, 55⟩, ⟨16, 56⟩, ⟨16, 57⟩, ⟨5, 57⟩, ⟨16, 58⟩, ⟨17, 58⟩, ⟨6, 58⟩, ⟨18, 59⟩, ⟨7, 59⟩, ⟨20, 60⟩, ⟨9, 60⟩, ⟨21, 61⟩, ⟨8, 61⟩, ⟨21, 62⟩, ⟨8, 62⟩]
-- usterka: ust. 2 pkt 1 lit. b -> art. 610 § 2
-- usterka: ust. 1 pkt 2 -> art. 610 § 2
-- usterka: ust. 2 pkt 1 lit. c -> art. 619
-- usterka: ust. 2 pkt 1 lit. c -> art. 622
-- usterka: ust. 1 pkt 3 -> art. 622
-- usterka: ust. 2 pkt 1 lit. c -> art. 625 (z: art. 622–625)
-- usterka: ust. 1 pkt 3 -> art. 625 (z: art. 622–625)
-- usterka: ust. 2 pkt 1 lit. d -> art. 669
-- usterka: ust. 1 pkt 4 -> art. 669
-- usterka: ust. 2 pkt 1 lit. d -> art. 669^1 § 2
-- usterka: ust. 2 pkt 1 lit. d -> art. 677
-- usterka: ust. 1 pkt 4 -> art. 677
-- usterka: ust. 2 pkt 1 lit. d -> art. 681
-- usterka: ust. 1 pkt 4 -> art. 681
-- usterka: ust. 2 pkt 1 lit. d -> art. 690 § 2
-- usterka: ust. 1 pkt 4 -> art. 690 § 2
-- usterka: ust. 2 pkt 1 lit. e -> art. 669^1 § 1
-- usterka: ust. 2 pkt 1 lit. e -> art. 678
-- usterka: ust. 1 pkt 5 -> art. 678
-- usterka: ust. 2 pkt 1 lit. e -> art. 679 § 1
-- usterka: ust. 2 pkt 1 lit. f -> art. 679 § 1
-- usterka: ust. 1 pkt 6 -> art. 679 § 1
-- usterka: ust. 2 pkt 1 lit. g -> art. 688
-- usterka: ust. 1 pkt 7 -> art. 688
-- usterka: ust. 2 pkt 1 lit. i -> art. 998
-- usterka: ust. 1 pkt 9 -> art. 998
-- usterka: ust. 2 pkt 2 -> art. 1142^1
-- usterka: ust. 1 pkt 8 -> art. 1142^1
-- usterka: ust. 2 pkt 2 -> art. 1142^4
-- usterka: ust. 1 pkt 8 -> art. 1142^4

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

end PlLaw.Acts.DU_2025_538
