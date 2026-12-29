import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/1359: Rozporządzenie Rady Ministrów z dnia 8 października 2025 r. w sprawie realizacji przez Agencję Restrukturyzacji i Modernizacji Rolnictwa zadań związanych z ustanowieniem nadzwyczajnych środków wspierania rynku w sektorach jaj i mięsa drobiowego w Polsce (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_1359
open PlLaw

def act : Act where
  eli := "DU/2025/1359"
  title := "Rozporządzenie Rady Ministrów z dnia 8 października 2025 r. w sprawie realizacji przez Agencję Restrukturyzacji i Modernizacji Rolnictwa zadań związanych z ustanowieniem nadzwyczajnych środków wspierania rynku w sektorach jaj i mięsa drobiowego w Polsce"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 2 lit. c", "ust. 1 pkt 2 lit. d", "ust. 1 pkt 2 lit. e", "ust. 1 pkt 2 lit. f", "ust. 1 pkt 2 lit. g", "ust. 1 pkt 2 lit. h", "ust. 1 pkt 2 lit. i", "ust. 1 pkt 2 lit. j", "ust. 1 pkt 2 lit. k", "ust. 1 pkt 2 lit. l", "ust. 1 pkt 2 lit. m", "ust. 1 pkt 2 lit. n", "ust. 1 pkt 2 lit. o", "ust. 1 pkt 2 lit. p", "ust. 1 pkt 2 lit. q", "ust. 1 pkt 2 lit. r", "ust. 1 pkt 3", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 2 lit. a", "ust. 3 pkt 2 lit. b", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 1 lit. a", "ust. 5 pkt 1 lit. b", "ust. 5 pkt 1 lit. c", "ust. 5 pkt 1 lit. d", "ust. 5 pkt 1 lit. e", "ust. 5 pkt 1 lit. f", "ust. 5 pkt 1 lit. g", "ust. 5 pkt 1 lit. h", "ust. 5 pkt 1 lit. i", "ust. 5 pkt 1 lit. j", "ust. 5 pkt 1 lit. k", "ust. 5 pkt 1 lit. l", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b", "ust. 5 pkt 2 lit. c", "ust. 5 pkt 2 lit. d", "ust. 5 pkt 2 lit. e", "ust. 5 pkt 2 lit. f", "ust. 6", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩]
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

end PlLaw.Acts.DU_2025_1359
