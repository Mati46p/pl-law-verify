import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1972/324: Rozporządzenie Rady Ministrów z dnia 30 listopada 1972 r. w sprawie zmiany granic niektórych powiatów. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1972_324
open PlLaw

def act : Act where
  eli := "DU/1972/324"
  title := "Rozporządzenie Rady Ministrów z dnia 30 listopada 1972 r. w sprawie zmiany granic niektórych powiatów."
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 2", "pkt 3", "pkt 8", "pkt 8 lit. a", "pkt 9", "pkt 9 lit. a", "pkt 9 lit. b", "pkt 9 lit. c", "ust. 10", "ust. 10 lit. a", "ust. 10 lit. b", "ust. 10 pkt 8", "ust. 10 pkt 8 lit. a", "ust. 10 pkt 8 lit. b", "ust. 12", "ust. 12 pkt 4", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 10", "ust. 15 pkt 11", "ust. 15 pkt 11 lit. a", "ust. 15 pkt 11 lit. b", "ust. 15 pkt 12", "ust. 15 pkt 12 lit. a", "ust. 15 pkt 12 lit. b", "ust. 15 pkt 13", "ust. 15 pkt 13 lit. a", "ust. 15 pkt 13 lit. b", "ust. 15 pkt 13 lit. c", "ust. 15 pkt 13 lit. d", "ust. 15 pkt 2", "ust. 15 pkt 3", "ust. 15 pkt 4", "ust. 15 pkt 5", "ust. 15 pkt 5 lit. b", "ust. 15 pkt 6", "ust. 15 pkt 7", "ust. 15 pkt 8", "ust. 15 pkt 8 lit. a", "ust. 15 pkt 8 lit. b", "ust. 15 pkt 8 lit. c", "ust. 15 pkt 9", "ust. 17", "ust. 19", "ust. 2", "ust. 2 lit. a", "ust. 2 lit. b", "ust. 3", "ust. 37", "ust. 37 pkt 2", "ust. 4", "ust. 4 lit. a", "ust. 4 lit. b", "ust. 5", "ust. 5 lit. a", "ust. 5 lit. b", "ust. 5 lit. c", "ust. 5 lit. d", "ust. 5 lit. e", "ust. 5 lit. f", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 4", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 8 pkt 4 lit. a", "ust. 8 pkt 4 lit. b", "ust. 8 pkt 4 lit. c", "ust. 9", "ust. 9 lit. a", "ust. 9 lit. b", "ust. 9 pkt 4", "ust. 9 pkt 4 lit. a", "ust. 9 pkt 4 lit. b"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .ust⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .ust⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .ust⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩]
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

end PlLaw.Acts.DU_1972_324
