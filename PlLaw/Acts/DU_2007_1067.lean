import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/1067: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 6 sierpnia 2007 r. w sprawie szczegółowego zakresu zadań instytucji zarządzającej wykonywanych przez niektóre podmioty jako zadania delegowane oraz sposobu ich wykonywania w ramach Programu Rozwoju Obszarów Wiejskich na lata 2007-2013 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2007_1067
open PlLaw

def act : Act where
  eli := "DU/2007/1067"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 6 sierpnia 2007 r. w sprawie szczegółowego zakresu zadań instytucji zarządzającej wykonywanych przez niektóre podmioty jako zadania delegowane oraz sposobu ich wykonywania w ramach Programu Rozwoju Obszarów Wiejskich na lata 2007-2013"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 2 lit. c", "ust. 2 pkt 2 lit. d", "ust. 2 pkt 2 lit. e", "ust. 2 pkt 2 lit. f", "ust. 2 pkt 2 lit. g", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 3", "ust. 4", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "art. 6 pkt 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩]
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
def faults : List Ref := [⟨4, 23⟩, ⟨0, 23⟩, ⟨4, 23⟩, ⟨0, 23⟩, ⟨4, 23⟩, ⟨6, 23⟩, ⟨12, 23⟩, ⟨21, 23⟩]
-- usterka: ust. 2 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 1 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 2 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 1 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 2 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 2 pkt 2 -> art. 6 ust. 1 pkt 2
-- usterka: ust. 2 pkt 2 lit. f -> art. 6 ust. 1 pkt 2
-- usterka: ust. 7 -> art. 6 ust. 1 pkt 2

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

end PlLaw.Acts.DU_2007_1067
