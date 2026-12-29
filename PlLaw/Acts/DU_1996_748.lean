import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1996/748: Rozporządzenie Rady Ministrów z dnia 23 grudnia 1996 r. zmieniające rozporządzenie w sprawie ustalenia listy przedsiębiorstw państwowych, wobec których zadania i kompetencje organu założycielskiego wykonuje Minister Skarbu Państwa, oraz listy przedsiębiorstw, wobec których zadania i kompetencje organu założycielskiego wykonują inne niż Minister Skarbu Państwa organy administracji rządowej, a także szczegółowych zasad i trybu przejęcia przez wojewodów i Ministra Skarbu Państwa zadań i kompetencji organu założycielskiego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1996_748
open PlLaw

def act : Act where
  eli := "DU/1996/748"
  title := "Rozporządzenie Rady Ministrów z dnia 23 grudnia 1996 r. zmieniające rozporządzenie w sprawie ustalenia listy przedsiębiorstw państwowych, wobec których zadania i kompetencje organu założycielskiego wykonuje Minister Skarbu Państwa, oraz listy przedsiębiorstw, wobec których zadania i kompetencje organu założycielskiego wykonują inne niż Minister Skarbu Państwa organy administracji rządowej, a także szczegółowych zasad i trybu przejęcia przez wojewodów i Ministra Skarbu Państwa zadań i kompetencji organu założycielskiego."
  addrs := #["ust. 1", "ust. 100", "ust. 102", "ust. 104", "ust. 105", "ust. 106", "ust. 107", "ust. 108", "ust. 109", "ust. 110", "ust. 112", "ust. 113", "ust. 114", "ust. 115", "ust. 2", "ust. 3", "ust. 4", "ust. 5", "ust. 93", "ust. 94", "ust. 95", "ust. 96", "ust. 97", "ust. 98", "ust. 99"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩]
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

end PlLaw.Acts.DU_1996_748
