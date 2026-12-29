import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1939/264: Rozporządzenie Prezydenta Rzeczypospolitej z dnia 27 kwietnia 1939 r. o tymczasowym wprowadzeniu w życie postanowień porozumienia dotyczącego zmiany traktatu handlowego i nawigacyjnego między Polską a Francją. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1939_264
open PlLaw

def act : Act where
  eli := "DU/1939/264"
  title := "Rozporządzenie Prezydenta Rzeczypospolitej z dnia 27 kwietnia 1939 r. o tymczasowym wprowadzeniu w życie postanowień porozumienia dotyczącego zmiany traktatu handlowego i nawigacyjnego między Polską a Francją."
  addrs := #["art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩]
  refs := []
  repealed := []
  artNums := [2, 3]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 2, 3, 4, 3, 4]

/-- dubel: art. 3 ust. 1 -/
theorem dup_0 : own[2]! = own[3]! := by decide +kernel
/-- dubel: art. 3 ust. 2 -/
theorem dup_1 : own[4]! = own[6]! := by decide +kernel
/-- dubel: art. 3 ust. 3 -/
theorem dup_2 : own[5]! = own[7]! := by decide +kernel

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[2]! = own[3]! ∧ own[4]! = own[6]! ∧ own[5]! = own[7]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2⟩

end PlLaw.Acts.DU_1939_264
