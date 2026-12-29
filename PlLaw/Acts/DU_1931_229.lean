import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1931/229: Ustawa z dnia 17 marca 1931 r. w sprawie ratyfikacji: a) porozumienia polsko-niemieckiego, podpisanego w Warszawie dnia 31 października 1929 r. wraz z protokółem końcowym ad art. II porozumienia, b) umów, podpisanych przez Polskę w Hadze dnia 20 stycznia 1930 r., c) umów z Francją, Wielką Brytanją i Włochami w sprawie uregulowania przez Polskę długu, powstałego w okupacji terytorjów plebiscytowych, oraz d) układów, podpisanych w Paryżu dnia 28 kwietnia 1930 r., w sprawie zobowiązań Węgier, wynikających z traktatu w Trianon. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1931_229
open PlLaw

def act : Act where
  eli := "DU/1931/229"
  title := "Ustawa z dnia 17 marca 1931 r. w sprawie ratyfikacji: a) porozumienia polsko-niemieckiego, podpisanego w Warszawie dnia 31 października 1929 r. wraz z protokółem końcowym ad art. II porozumienia, b) umów, podpisanych przez Polskę w Hadze dnia 20 stycznia 1930 r., c) umów z Francją, Wielką Brytanją i Włochami w sprawie uregulowania przez Polskę długu, powstałego w okupacji terytorjów plebiscytowych, oraz d) układów, podpisanych w Paryżu dnia 28 kwietnia 1930 r., w sprawie zobowiązań Węgier, wynikających z traktatu w Trianon."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 1 ust. 6", "art. 1 ust. 7", "art. 1 ust. 8", "art. 1 ust. 9", "art. 1 ust. 10", "art. 1 ust. 11", "art. 1 ust. 12", "art. 1 ust. 13", "art. 1 ust. 14", "art. 1 ust. 15", "art. 1 ust. 16", "art. 1 ust. 17", "art. 2", "art. 2 ust. (1", "art. 2 ust. (2", "art. 3", "art. 3 lit. a", "art. 3 lit. b", "art. 4", "art. 5"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .art⟩, ⟨25, .art⟩]
  refs := [⟨19, 0⟩, ⟨19, 0⟩, ⟨24, 0⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25]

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

end PlLaw.Acts.DU_1931_229
