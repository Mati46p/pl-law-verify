import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1972/327: Rozporządzenie Prezesa Rady Ministrów z dnia 30 listopada 1972 r. w sprawie utworzenia, zniesienia i zmiany granic niektórych miast. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1972_327
open PlLaw

def act : Act where
  eli := "DU/1972/327"
  title := "Rozporządzenie Prezesa Rady Ministrów z dnia 30 listopada 1972 r. w sprawie utworzenia, zniesienia i zmiany granic niektórych miast."
  addrs := #["pkt 1", "pkt 2", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "ust. 10", "ust. 11", "ust. 11 lit. a", "ust. 11 lit. b", "ust. 11 lit. c", "ust. 12", "ust. 12 lit. a", "ust. 12 lit. b", "ust. 12 pkt 3", "ust. 12 pkt 3 lit. a", "ust. 12 pkt 3 lit. b", "ust. 12 pkt 3 lit. c", "ust. 12 pkt 9", "ust. 13", "ust. 13 lit. a", "ust. 13 lit. b", "ust. 13 pkt 3", "ust. 13 pkt 4", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 1 lit. a", "ust. 14 pkt 1 lit. b", "ust. 14 pkt 1 lit. c", "ust. 14 pkt 1 lit. d", "ust. 15", "ust. 15 pkt 2", "ust. 15 pkt 2 lit. a", "ust. 15 pkt 2 lit. b", "ust. 15 pkt 4", "ust. 15 pkt 4 lit. a", "ust. 15 pkt 4 lit. b", "ust. 15 pkt 8", "ust. 15 pkt 8 lit. a", "ust. 15 pkt 8 lit. b", "ust. 15 pkt 9", "ust. 15 pkt 9 lit. a", "ust. 15 pkt 9 lit. b", "ust. 15 pkt 9 lit. c", "ust. 17", "ust. 19", "ust. 2", "ust. 3", "ust. 4", "ust. 4 lit. a", "ust. 4 lit. b", "ust. 4 lit. c", "ust. 5", "ust. 6", "ust. 7", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 7", "ust. 7 pkt 7 lit. a", "ust. 7 pkt 7 lit. b", "ust. 7 pkt 9", "ust. 7 pkt 9 lit. a"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .ust⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩]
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

end PlLaw.Acts.DU_1972_327
