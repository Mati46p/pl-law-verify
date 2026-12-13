import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/1459: Ustawa z dnia 29 lipca 2005 r. o przekształceniu prawa użytkowania wieczystego w prawo własności nieruchomości (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-06-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2005_1459
open PlLaw

def act : Act where
  eli := "DU/2005/1459"
  title := "Ustawa z dnia 29 lipca 2005 r. o przekształceniu prawa użytkowania wieczystego w prawo własności nieruchomości"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1a", "art. 1 ust. 1a pkt 1", "art. 1 ust. 1a pkt 2", "art. 1 ust. 1b", "art. 1 ust. 1b pkt 1", "art. 1 ust. 1b pkt 2", "art. 1 ust. 1b pkt 3", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1a", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 7 pkt 1", "art. 4 ust. 7 pkt 2", "art. 4 ust. 8", "art. 4 ust. 9", "art. 4 ust. 11", "art. 4 ust. 11a", "art. 4 ust. 12", "art. 4 ust. 14", "art. 4 ust. 15", "art. 4 ust. 16", "art. 4 ust. 17", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 4 pkt 1", "art. 5 ust. 4 pkt 2", "art. 5 ust. 4 pkt 3", "art. 5 ust. 5", "art. 6", "art. 7", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩]
  refs := [⟨55, 0⟩, ⟨44, 2⟩, ⟨45, 3⟩, ⟨55, 15⟩, ⟨55, 18⟩, ⟨26, 19⟩, ⟨28, 19⟩, ⟨30, 19⟩, ⟨38, 19⟩, ⟨40, 19⟩, ⟨47, 19⟩, ⟨26, 43⟩, ⟨55, 56⟩]
  repealed := [6, 7, 14, 34]
  artNums := [1, 2, 3, 4, 5, 6, 7, 9, 10]
  gaps := [(7, 9)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def
-- luka: art. 7 -> art. 9

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2005_1459
