import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1945/51: Rozporządzenie Ministra Rolnictwa i Reform Rolnych z dnia 1 marca 1945 r. w sprawie wykonania dekretu Polskiego Komitetu Wyzwolenia Narodowego z dnia 6 września 1944 r. o przeprowadzeniu reformy rolnej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1945_51
open PlLaw

def act : Act where
  eli := "DU/1945/51"
  title := "Rozporządzenie Ministra Rolnictwa i Reform Rolnych z dnia 1 marca 1945 r. w sprawie wykonania dekretu Polskiego Komitetu Wyzwolenia Narodowego z dnia 6 września 1944 r. o przeprowadzeniu reformy rolnej."
  addrs := #["ust. 1", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 10 pkt 42", "ust. 12", "ust. 14", "ust. 15", "ust. 15 lit. a", "ust. 15 lit. b", "ust. 15 lit. c", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 20", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 25 lit. a", "ust. 25 lit. b", "ust. 25 pkt 1", "ust. 25 pkt 1 lit. a", "ust. 25 pkt 1 lit. b", "ust. 25 pkt 1 lit. d", "ust. 25 pkt 1 lit. e", "ust. 25 pkt 2", "ust. 26", "ust. 27", "ust. 28", "ust. 29", "ust. 3", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 36", "ust. 37", "ust. 38", "ust. 39", "ust. 4", "ust. 41", "ust. 42", "ust. 44", "ust. 44 pkt 1", "ust. 44 pkt 3", "ust. 44 pkt 4", "ust. 44 pkt 5", "ust. 44 pkt 6", "ust. 44 pkt 8", "ust. 44 pkt 8 lit. b", "ust. 44 pkt 8 lit. c", "ust. 44 pkt 8 lit. d", "ust. 44 pkt 8 lit. e", "ust. 45", "ust. 46", "ust. 48", "ust. 5", "ust. 6", "ust. 7", "ust. 7 lit. a", "ust. 7 lit. b", "ust. 8", "ust. 9", "art. 2", "art. 15", "art. 9", "art. 10", "art. 14"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .ust⟩, ⟨70, .ust⟩]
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
def faults : List Ref := [⟨64, 71⟩, ⟨65, 71⟩, ⟨66, 71⟩, ⟨68, 71⟩, ⟨7, 71⟩, ⟨15, 72⟩, ⟨49, 72⟩, ⟨63, 72⟩, ⟨19, 73⟩, ⟨20, 74⟩, ⟨43, 75⟩]
-- usterka: ust. 5 -> art. 2
-- usterka: ust. 6 -> art. 2
-- usterka: ust. 7 -> art. 2
-- usterka: ust. 7 lit. b -> art. 2
-- usterka: ust. 12 -> art. 2
-- usterka: ust. 18 -> art. 15
-- usterka: ust. 42 -> art. 15
-- usterka: ust. 48 -> art. 15
-- usterka: ust. 21 -> art. 9
-- usterka: ust. 22 -> art. 10
-- usterka: ust. 36 -> art. 14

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

end PlLaw.Acts.DU_1945_51
