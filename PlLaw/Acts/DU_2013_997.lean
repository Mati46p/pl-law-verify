import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/997: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 12 lipca 2013 r. w sprawie wysokości kar pieniężnych za naruszenia przepisów o organizacji rynku rybnego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_997
open PlLaw

def act : Act where
  eli := "DU/2013/997"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 12 lipca 2013 r. w sprawie wysokości kar pieniężnych za naruszenia przepisów o organizacji rynku rybnego"
  addrs := #["ust. 1", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 10", "ust. 2 pkt 10 lit. a", "ust. 2 pkt 10 lit. b", "ust. 2 pkt 11", "ust. 2 pkt 11 lit. a", "ust. 2 pkt 11 lit. b", "ust. 2 pkt 12", "ust. 2 pkt 12 lit. a", "ust. 2 pkt 12 lit. b", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 5", "ust. 2 pkt 5 lit. a", "ust. 2 pkt 5 lit. b", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 7", "ust. 2 pkt 7 lit. a", "ust. 2 pkt 7 lit. b", "ust. 2 pkt 8", "ust. 2 pkt 8 lit. a", "ust. 2 pkt 8 lit. b", "ust. 2 pkt 9", "ust. 2 pkt 9 lit. a", "ust. 2 pkt 9 lit. b", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 4"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩]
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

end PlLaw.Acts.DU_2013_997
