import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1976/144: Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 24 czerwca 1976 r. w sprawie zmiany granic niektórych miast w województwach: bielskim, jeleniogórskim, kaliskim, płockim i toruńskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1976_144
open PlLaw

def act : Act where
  eli := "DU/1976/144"
  title := "Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 24 czerwca 1976 r. w sprawie zmiany granic niektórych miast w województwach: bielskim, jeleniogórskim, kaliskim, płockim i toruńskim."
  addrs := #["lit. e", "lit. f", "lit. g", "lit. h", "lit. i", "lit. j", "lit. k", "pkt 1", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 2 lit. a", "ust. 14 pkt 2 lit. b", "ust. 14 pkt 2 lit. c", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 51", "ust. 3 pkt 51 lit. a", "ust. 3 pkt 51 lit. b", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b"]
  units := [⟨0, .lit⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩]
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

end PlLaw.Acts.DU_1976_144
