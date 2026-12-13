import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/1084: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 7 sierpnia 2026 r. w sprawie szczegółowego zakresu zadań realizowanych przez Krajowy Ośrodek Wsparcia Rolnictwa związanych z wdrożeniem na terytorium Rzeczypospolitej Polskiej programu dla szkół (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2026_1084
open PlLaw

def act : Act where
  eli := "DU/2026/1084"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 7 sierpnia 2026 r. w sprawie szczegółowego zakresu zadań realizowanych przez Krajowy Ośrodek Wsparcia Rolnictwa związanych z wdrożeniem na terytorium Rzeczypospolitej Polskiej programu dla szkół"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 2 lit. c", "ust. 2 pkt 2 lit. d", "ust. 2 pkt 2 lit. e", "ust. 2 pkt 2 lit. f", "ust. 2 pkt 2 lit. g", "ust. 2 pkt 2 lit. h", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 2 lit. c", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 4 lit. a", "ust. 3 pkt 4 lit. b", "ust. 3 pkt 4 lit. c", "ust. 3 pkt 4 lit. d", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 8", "ust. 9", "art. 6"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩]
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
def faults : List Ref := [⟨10, 54⟩]
-- usterka: ust. 2 -> art. 6 ust. 1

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

end PlLaw.Acts.DU_2026_1084
