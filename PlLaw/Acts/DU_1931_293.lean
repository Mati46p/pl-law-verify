import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1931/293: Ustawa z dnia 17 marca 1931 r. w sprawie ratyfikacji: 1) traktatu przyjaźni, handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Chińską, podpisanego wraz z protokółem końcowym w Nankinie dnia 18 września 1929 r., 2) dwóch not w sprawie wzajemnego udzielania opieki kulturalnej i religijnej, wymienionych pomiędzy Rządem Polskim a Rządem Chińskim dnia 18 września 1929 r. w Nankinie, 3) protokółu dodatkowego do traktatu przyjaźni, handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Chińską z dnia 18 września 1929 r., podpisanego w Nankinie dnia 1 lipca 1930 r. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1931_293
open PlLaw

def act : Act where
  eli := "DU/1931/293"
  title := "Ustawa z dnia 17 marca 1931 r. w sprawie ratyfikacji: 1) traktatu przyjaźni, handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Chińską, podpisanego wraz z protokółem końcowym w Nankinie dnia 18 września 1929 r., 2) dwóch not w sprawie wzajemnego udzielania opieki kulturalnej i religijnej, wymienionych pomiędzy Rządem Polskim a Rządem Chińskim dnia 18 września 1929 r. w Nankinie, 3) protokółu dodatkowego do traktatu przyjaźni, handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Chińską z dnia 18 września 1929 r., podpisanego w Nankinie dnia 1 lipca 1930 r."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .art⟩]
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
def own : List Nat := [0, 1, 2, 3, 4, 5]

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

end PlLaw.Acts.DU_1931_293
