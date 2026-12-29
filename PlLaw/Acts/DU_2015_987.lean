import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/987: Rozporządzenie Ministra Środowiska z dnia 1 lipca 2015 r. w sprawie dokumentacji geologicznej złoża kopaliny, z wyłączeniem złoża węglowodorów (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_987
open PlLaw

def act : Act where
  eli := "DU/2015/987"
  title := "Rozporządzenie Ministra Środowiska z dnia 1 lipca 2015 r. w sprawie dokumentacji geologicznej złoża kopaliny, z wyłączeniem złoża węglowodorów"
  addrs := #["ust. 1", "ust. 10", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 3", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. a", "ust. 4 pkt 1 lit. b", "ust. 4 pkt 1 lit. c", "ust. 4 pkt 1 lit. d", "ust. 4 pkt 1 lit. e", "ust. 4 pkt 1 lit. f", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 3 lit. a", "ust. 4 pkt 3 lit. b", "ust. 4 pkt 3 lit. c", "ust. 4 pkt 3 lit. d", "ust. 4 pkt 3 lit. e", "ust. 4 pkt 3 lit. f", "ust. 4 pkt 3 lit. g", "ust. 4 pkt 3 lit. h", "ust. 4 pkt 3 lit. i", "ust. 4 pkt 3 lit. j", "ust. 4 pkt 3 lit. k", "ust. 4 pkt 3 lit. l", "ust. 4 pkt 3 lit. m", "ust. 4 pkt 4", "ust. 4 pkt 4 lit. a", "ust. 4 pkt 4 lit. b", "ust. 4 pkt 4 lit. c", "ust. 4 pkt 4 lit. d", "ust. 4 pkt 4 lit. e", "ust. 4 pkt 4 lit. f", "ust. 4 pkt 4 lit. g", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 7", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 1 lit. c", "ust. 8 pkt 1 lit. d", "ust. 8 pkt 1 lit. e", "ust. 8 pkt 2", "ust. 8 pkt 2 lit. a", "ust. 8 pkt 2 lit. b", "ust. 8 pkt 2 lit. c", "ust. 8 pkt 2 lit. d", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 8 pkt 4 lit. a", "ust. 8 pkt 4 lit. b", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .ust⟩]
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

end PlLaw.Acts.DU_2015_987
