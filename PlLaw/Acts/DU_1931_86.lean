import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1931/86: Ustawa z dnia 3 lutego 1931 r. w sprawie ratyfikacji: 1) konwencji handlowej między Rzecząpospolitą Polską a Francją, podpisanej w Paryżu dnia 24 kwietnia 1929 r. wraz z dołączonemi do niej listami towarów A, B, C, D, protokółem podpisania i załącznikiem do art. 15 konwencji, oraz 2) not, wymienionych 6 i 16 stycznia 1930 r. pomiędzy Rządem Polskim a Francuskim w sprawie odroczenia stosowania postanowienia art. 22 powyższej konwencji handlowej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1931_86
open PlLaw

def act : Act where
  eli := "DU/1931/86"
  title := "Ustawa z dnia 3 lutego 1931 r. w sprawie ratyfikacji: 1) konwencji handlowej między Rzecząpospolitą Polską a Francją, podpisanej w Paryżu dnia 24 kwietnia 1929 r. wraz z dołączonemi do niej listami towarów A, B, C, D, protokółem podpisania i załącznikiem do art. 15 konwencji, oraz 2) not, wymienionych 6 i 16 stycznia 1930 r. pomiędzy Rządem Polskim a Francuskim w sprawie odroczenia stosowania postanowienia art. 22 powyższej konwencji handlowej."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 22"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩]
  refs := []
  repealed := []
  artNums := [1, 2, 3]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨0, 3⟩]
-- usterka: art. 1 -> art. 22

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1931_86
