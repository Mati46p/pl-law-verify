import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1932/236: Ustawa z dnia 9 marca 1932 r. o Funduszu Obrotowym Reformy Rolnej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/1934/364 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1932_236
open PlLaw

def act : Act where
  eli := "DU/1932/236"
  title := "Ustawa z dnia 9 marca 1932 r. o Funduszu Obrotowym Reformy Rolnej."
  addrs := #["art. 1", "art. 2", "art. 2 lit. a", "art. 2 lit. b", "art. 2 lit. c", "art. 2 lit. d", "art. 2 lit. e", "art. 2 lit. f", "art. 2 lit. h", "art. 2 lit. i", "art. 2 lit. j", "art. 2 lit. k", "art. 2 lit. l", "art. 2 lit. m", "art. 2 lit. n", "art. 2 lit. o", "art. 2 lit. p", "art. 2 lit. r", "art. 2 lit. s", "art. 3", "art. 3 lit. a", "art. 3 lit. b", "art. 3 lit. c", "art. 3 lit. d", "art. 3 lit. e", "art. 3 lit. f", "art. 3 lit. h", "art. 3 lit. i", "art. 3 lit. j", "art. 3 lit. k", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 11", "art. 10"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .art⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩]
  refs := [⟨30, 19⟩]
  repealed := []
  artNums := [1, 2, 3, 5, 6, 7, 8, 9]
  gaps := [(3, 5)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 20, 21, 22, 23, 30, 31, 32, 33, 34]

/-- dubel: art. 3 lit. a -/
theorem dup_0 : own[20]! = own[30]! := by decide +kernel
/-- dubel: art. 3 lit. b -/
theorem dup_1 : own[21]! = own[31]! := by decide +kernel
/-- dubel: art. 3 lit. c -/
theorem dup_2 : own[22]! = own[32]! := by decide +kernel
/-- dubel: art. 3 lit. d -/
theorem dup_3 : own[23]! = own[33]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨23, 35⟩, ⟨23, 35⟩, ⟨34, 36⟩]
-- usterka: art. 3 lit. d -> art. 11
-- usterka: art. 3 lit. d -> art. 11
-- usterka: art. 9 -> art. 10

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
-- luka: art. 3 -> art. 5

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) ∧ own[20]! = own[30]! ∧ own[21]! = own[31]! ∧ own[22]! = own[32]! ∧ own[23]! = own[33]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real, dup_0, dup_1, dup_2, dup_3⟩

end PlLaw.Acts.DU_1932_236
