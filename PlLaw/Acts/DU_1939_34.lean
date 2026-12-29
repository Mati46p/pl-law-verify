import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1939/34: Rozporządzenie Ministra Spraw Wewnętrznych z dnia 19 stycznia 1939 r. o zmianie granic gmin miejskich i wiejskich w powiecie chodzieskim, województwie poznańskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1939_34
open PlLaw

def act : Act where
  eli := "DU/1939/34"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych z dnia 19 stycznia 1939 r. o zmianie granic gmin miejskich i wiejskich w powiecie chodzieskim, województwie poznańskim."
  addrs := #["ust. 1", "ust. 1 lit. a", "ust. 1 lit. b", "ust. 1 lit. c", "ust. 10", "ust. 10 lit. a", "ust. 10 lit. b", "ust. 10 lit. c", "ust. 10 lit. d", "ust. 2", "ust. 2 lit. a", "ust. 2 lit. b", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 3 lit. c", "ust. 3 lit. d", "ust. 3 lit. e", "ust. 4", "ust. 4 lit. a", "ust. 4 lit. b", "ust. 4 lit. c", "ust. 5", "ust. 5 lit. a", "ust. 5 lit. b", "ust. 6", "ust. 6 lit. b", "ust. 6 lit. c", "ust. 6 lit. d", "ust. 6 lit. e", "ust. 6 lit. f", "ust. 6 lit. g", "ust. 6 lit. h", "ust. 6 lit. i", "ust. 6 lit. k", "ust. 6 lit. m", "ust. 6 lit. n", "ust. 7", "ust. 7 lit. a", "ust. 7 lit. b", "ust. 7 lit. c", "ust. 8", "ust. 8 lit. a", "ust. 8 lit. b", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .ust⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .ust⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .ust⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .ust⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .ust⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .ust⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .ust⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .ust⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .ust⟩]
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

end PlLaw.Acts.DU_1939_34
