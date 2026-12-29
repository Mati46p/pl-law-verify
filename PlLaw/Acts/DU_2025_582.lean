import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/582: Rozporządzenie Ministra Nauki i Szkolnictwa Wyższego z dnia 29 kwietnia 2025 r. zmieniające rozporządzenie w sprawie sposobu podziału środków finansowych na utrzymanie i rozwój potencjału dydaktycznego oraz potencjału badawczego znajdujących się w dyspozycji ministra właściwego do spraw szkolnictwa wyższego i nauki oraz na zadania związane z utrzymaniem powietrznych statków szkolnych i specjalistycznych ośrodków szkoleniowych kadr powietrznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_582
open PlLaw

def act : Act where
  eli := "DU/2025/582"
  title := "Rozporządzenie Ministra Nauki i Szkolnictwa Wyższego z dnia 29 kwietnia 2025 r. zmieniające rozporządzenie w sprawie sposobu podziału środków finansowych na utrzymanie i rozwój potencjału dydaktycznego oraz potencjału badawczego znajdujących się w dyspozycji ministra właściwego do spraw szkolnictwa wyższego i nauki oraz na zadania związane z utrzymaniem powietrznych statków szkolnych i specjalistycznych ośrodków szkoleniowych kadr powietrznych"
  addrs := #["ust. 1", "ust. 2", "ust. 3"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .ust⟩]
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

end PlLaw.Acts.DU_2025_582
