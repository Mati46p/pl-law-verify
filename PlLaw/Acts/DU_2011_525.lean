import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2011/525: Rozporządzenie Ministra Zdrowia z dnia 22 kwietnia 2011 r. zmieniające rozporządzenie w sprawie dozwolonych substancji dodatkowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2011_525
open PlLaw

def act : Act where
  eli := "DU/2011/525"
  title := "Rozporządzenie Ministra Zdrowia z dnia 22 kwietnia 2011 r. zmieniające rozporządzenie w sprawie dozwolonych substancji dodatkowych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 129a", "ust. 1 pkt 129a lit. b", "ust. 1 pkt 12a", "ust. 1 pkt 151a", "ust. 1 pkt 151a lit. c", "ust. 1 pkt 1a", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 21", "ust. 1 pkt 2a", "ust. 1 pkt 2a lit. f", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 302a", "ust. 1 pkt 302a lit. d", "ust. 1 pkt 321", "ust. 1 pkt 33", "ust. 1 pkt 33 lit. b", "ust. 1 pkt 38", "ust. 1 pkt 4", "ust. 1 pkt 46a", "ust. 1 pkt 48a", "ust. 1 pkt 49", "ust. 1 pkt 5", "ust. 1 pkt 5 lit. e", "ust. 1 pkt 56", "ust. 1 pkt 56 lit. g", "ust. 1 pkt 65", "ust. 1 pkt 66", "ust. 1 pkt 67", "ust. 1 pkt 68", "ust. 1 pkt 68 lit. c", "ust. 1 pkt 68 lit. d", "ust. 1 pkt 82", "ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩]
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

end PlLaw.Acts.DU_2011_525
