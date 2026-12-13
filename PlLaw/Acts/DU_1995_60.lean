import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1995/60: Ustawa z dnia 5 stycznia 1995 r. o dopłatach do oprocentowania niektórych kredytów bankowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2013-02-20), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1995_60
open PlLaw

def act : Act where
  eli := "DU/1995/60"
  title := "Ustawa z dnia 5 stycznia 1995 r. o dopłatach do oprocentowania niektórych kredytów bankowych."
  addrs := #["art. 1", "art. 1 ust. 2", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 1 lit. a", "art. 4 ust. 1 pkt 1 lit. b", "art. 4 ust. 1 pkt 1 lit. c", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 2 lit. a", "art. 4 ust. 1 pkt 2 lit. b", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 3", "art. 6", "art. 6 pkt 1", "art. 6 pkt 3", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 11", "art. 6 ust. 1 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩]
  refs := [⟨25, 4⟩, ⟨30, 4⟩, ⟨31, 4⟩, ⟨11, 5⟩, ⟨22, 5⟩, ⟨27, 5⟩, ⟨28, 5⟩, ⟨20, 6⟩, ⟨27, 6⟩, ⟨23, 12⟩, ⟨27, 12⟩, ⟨27, 12⟩, ⟨30, 12⟩, ⟨40, 12⟩, ⟨27, 16⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 6, 9, 10, 11]
  gaps := [(4, 6), (6, 9)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨40, 42⟩]
-- usterka: art. 10 ust. 2 pkt 3 -> art. 6 ust. 1 pkt 2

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
-- luka: art. 4 -> art. 6
-- luka: art. 6 -> art. 9

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1995_60
