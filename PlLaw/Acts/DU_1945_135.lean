import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1945/135: Rozporządzenie Ministra Skarbu z dnia 27 czerwca 1945 r. w sprawie wykonania dekretu o nadzwyczajnym podatku od wzbogacenia wojennego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1945_135
open PlLaw

def act : Act where
  eli := "DU/1945/135"
  title := "Rozporządzenie Ministra Skarbu z dnia 27 czerwca 1945 r. w sprawie wykonania dekretu o nadzwyczajnym podatku od wzbogacenia wojennego."
  addrs := #["lit. a", "lit. b", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 19 pkt 5", "ust. 19 pkt 6", "ust. 19 pkt 7", "ust. 2", "ust. 20", "ust. 21", "ust. 21 pkt 7", "ust. 23", "ust. 24", "ust. 25", "ust. 28", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 1 lit. a", "ust. 29 pkt 1 lit. b", "ust. 29 pkt 1 lit. c", "ust. 29 pkt 1 lit. d", "ust. 29 pkt 1 lit. e", "ust. 29 pkt 1 lit. f", "ust. 29 pkt 1 lit. g", "ust. 29 pkt 1 lit. h", "ust. 29 pkt 2", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 3 lit. c", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 2", "ust. 32 pkt 3", "ust. 32 pkt 4", "ust. 32 pkt 5", "ust. 32 pkt 5 lit. eee", "ust. 32 pkt 7", "ust. 32 pkt 8", "ust. 32 pkt 8 lit. a", "ust. 32 pkt 8 lit. b", "ust. 32 pkt 8 lit. c", "ust. 32 pkt 8 lit. d", "ust. 4", "ust. 6", "ust. 7", "ust. 8", "ust. 8 lit. a", "ust. 8 lit. b", "ust. 8 lit. c", "ust. 8 lit. d", "ust. 8 lit. e", "ust. 8 lit. f", "art. 1", "art. 9", "art. 5", "art. 7", "art. 10"]
  units := [⟨0, .lit⟩, ⟨1, .lit⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩]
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
def faults : List Ref := [⟨1, 57⟩, ⟨47, 58⟩, ⟨29, 58⟩, ⟨29, 58⟩, ⟨29, 58⟩, ⟨17, 59⟩, ⟨17, 60⟩, ⟨29, 61⟩, ⟨36, 61⟩, ⟨37, 61⟩]
-- usterka: lit. b -> art. 1
-- usterka: ust. 4 -> art. 9
-- usterka: ust. 29 pkt 2 -> art. 9
-- usterka: ust. 29 pkt 2 -> art. 9
-- usterka: ust. 29 pkt 2 -> art. 9
-- usterka: ust. 25 -> art. 5
-- usterka: ust. 25 -> art. 7
-- usterka: ust. 29 pkt 2 -> art. 10
-- usterka: ust. 32 pkt 2 -> art. 10
-- usterka: ust. 32 pkt 3 -> art. 10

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

end PlLaw.Acts.DU_1945_135
