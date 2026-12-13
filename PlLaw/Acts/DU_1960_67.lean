import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1960/67: Ustawa z dnia 17 lutego 1960 r. o utracie mocy prawnej niektórych ksiąg wieczystych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-07-23), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1960_67
open PlLaw

def act : Act where
  eli := "DU/1960/67"
  title := "Ustawa z dnia 17 lutego 1960 r. o utracie mocy prawnej niektórych ksiąg wieczystych."
  addrs := #["art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 4", "art. 4 ust. 1", "art. 5", "art. 6", "art. 6 ust. 1", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 12", "art. 1", "art. 3", "art. 4 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩]
  refs := [⟨10, 0⟩, ⟨11, 0⟩, ⟨10, 4⟩, ⟨11, 4⟩, ⟨8, 5⟩, ⟨8, 6⟩, ⟨8, 6⟩]
  repealed := []
  artNums := [2, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := [(2, 4)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 21⟩, ⟨3, 21⟩, ⟨10, 21⟩, ⟨11, 21⟩, ⟨5, 22⟩, ⟨8, 22⟩, ⟨11, 23⟩]
-- usterka: art. 2 ust. 1 -> art. 1
-- usterka: art. 2 ust. 3 -> art. 1
-- usterka: art. 7 ust. 1 -> art. 1
-- usterka: art. 7 ust. 2 -> art. 1
-- usterka: art. 4 ust. 1 -> art. 3
-- usterka: art. 6 ust. 1 -> art. 3
-- usterka: art. 7 ust. 2 -> art. 4 ust. 3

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
-- luka: art. 2 -> art. 4

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1960_67
