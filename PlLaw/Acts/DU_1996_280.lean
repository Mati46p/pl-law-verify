import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1996/280: Rozporządzenie Rady Ministrów z dnia 28 maja 1996 r. zmieniające rozporządzenie w sprawie uprawnień pracowniczych osób wykonujących pracę nakładczą. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1996_280
open PlLaw

def act : Act where
  eli := "DU/1996/280"
  title := "Rozporządzenie Rady Ministrów z dnia 28 maja 1996 r. zmieniające rozporządzenie w sprawie uprawnień pracowniczych osób wykonujących pracę nakładczą."
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 4", "ust. 2", "ust. 3", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 11 lit. a", "ust. 3 pkt 11 lit. b", "ust. 3 pkt 11 lit. c", "ust. 3 pkt 11 lit. d", "ust. 3 pkt 11 lit. e", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 14 lit. a", "ust. 3 pkt 14 lit. b", "ust. 3 pkt 15", "ust. 3 pkt 31", "ust. 3 pkt 31 lit. a", "ust. 3 pkt 31 lit. b", "ust. 3 pkt 32", "ust. 3 pkt 33", "ust. 3 pkt 5", "ust. 3 pkt 5 lit. a", "ust. 3 pkt 5 lit. b", "ust. 3 pkt 6", "ust. 3 pkt 6 lit. a", "ust. 3 pkt 6 lit. b", "ust. 3 pkt 7", "ust. 3 pkt 7 lit. a", "ust. 3 pkt 7 lit. b", "ust. 3 pkt 7 lit. c", "ust. 3 pkt 7 lit. d", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4", "ust. 4 pkt 21", "ust. 4 pkt 22", "ust. 4 pkt 22 lit. a", "ust. 4 pkt 22 lit. b", "ust. 4 pkt 22 lit. c", "ust. 4 pkt 23", "ust. 4 pkt 23 lit. a", "ust. 4 pkt 23 lit. b", "ust. 4 pkt 24", "ust. 4 pkt 24 lit. a", "ust. 4 pkt 24 lit. b", "ust. 4 pkt 24 lit. c", "ust. 4 pkt 25", "ust. 4 pkt 26", "ust. 4 pkt 26 lit. a", "ust. 4 pkt 26 lit. b", "ust. 4 pkt 26 lit. c", "ust. 4 pkt 27", "ust. 4 pkt 27 lit. a", "ust. 4 pkt 27 lit. b", "ust. 4 pkt 28", "ust. 4 pkt 29", "ust. 4 pkt 30", "ust. 5", "ust. 5 pkt 16", "ust. 5 pkt 17", "ust. 5 pkt 18", "ust. 5 pkt 19", "ust. 5 pkt 19 lit. a", "ust. 5 pkt 19 lit. b", "ust. 5 pkt 20"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩]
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

end PlLaw.Acts.DU_1996_280
