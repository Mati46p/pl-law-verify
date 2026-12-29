import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1958/392: Rozporządzenie Rady Ministrów z dnia 15 grudnia 1958 r. w sprawie zmiany granic niektórych powiatów w województwach: białostockim, bydgoskim, kieleckim, lubelskim, łódzkim, poznańskim, warszawskim i zielonogórskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1958_392
open PlLaw

def act : Act where
  eli := "DU/1958/392"
  title := "Rozporządzenie Rady Ministrów z dnia 15 grudnia 1958 r. w sprawie zmiany granic niektórych powiatów w województwach: białostockim, bydgoskim, kieleckim, lubelskim, łódzkim, poznańskim, warszawskim i zielonogórskim."
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 10", "ust. 2", "ust. 2 lit. a", "ust. 2 lit. b", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 4 lit. a", "ust. 5 pkt 4 lit. b", "ust. 5 pkt 4 lit. c", "ust. 5 pkt 4 lit. d", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 5 pkt 6 lit. a", "ust. 5 pkt 6 lit. b", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 3", "ust. 7 pkt 3 lit. a", "ust. 7 pkt 3 lit. b", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 7 pkt 6", "ust. 7 pkt 7", "ust. 7 pkt 8", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .ust⟩]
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
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1958_392
