import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2009/156: Ustawa z dnia 9 stycznia 2009 r. o zmianie ustawy - Kodeks postępowania cywilnego oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2009_156
open PlLaw

def act : Act where
  eli := "DU/2009/156"
  title := "Ustawa z dnia 9 stycznia 2009 r. o zmianie ustawy - Kodeks postępowania cywilnego oraz niektórych innych ustaw"
  addrs := #["art. 50528", "art. 50529", "art. 50530", "art. 50530 ust. 1", "art. 50530 ust. 2", "art. 50531", "art. 50531 ust. 1", "art. 50531 ust. 2", "art. 50531 ust. 3", "art. 50531 ust. 4", "art. 50531 ust. 5", "art. 50531 ust. 6", "art. 50532", "art. 50532 ust. 1", "art. 50532 ust. 2", "art. 50532 ust. 2 pkt 1", "art. 50532 ust. 2 pkt 2", "art. 50533", "art. 50533 ust. 1", "art. 50533 ust. 2", "art. 50534", "art. 50534 ust. 1", "art. 50534 ust. 2", "art. 50535", "art. 50536", "art. 50536 ust. 1", "art. 50536 ust. 2", "art. 50537", "art. 50537 ust. 1", "art. 50537 ust. 2", "art. 50537 ust. 3", "art. 50537 ust. 3 pkt 14", "art. 50537 ust. 3 pkt 14 lit. a", "art. 50537 ust. 3 pkt 14 lit. b", "art. 50537 ust. 3 pkt 15", "art. 50537 ust. 3 pkt 16", "art. 50537 ust. 3 pkt 17", "art. 50537 ust. 3 pkt 17 lit. a", "art. 50537 ust. 3 pkt 17 lit. b", "art. 50537 ust. 3 pkt 18", "art. 50537 ust. 3 pkt 19", "art. 50537 ust. 3 pkt 20", "art. 50537 ust. 3 pkt 21", "art. 50537 ust. 3 pkt 22", "art. 50537 ust. 3 pkt 23", "art. 50537 ust. 3 pkt 24", "art. 50537 ust. 3 pkt 25", "art. 2", "art. 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 505", "art. 502", "art. 503", "art. 46", "art. 6262", "art. 773"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩]
  refs := [⟨28, 17⟩, ⟨28, 20⟩, ⟨64, 50⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 66⟩, ⟨28, 66⟩, ⟨21, 67⟩, ⟨23, 68⟩, ⟨26, 69⟩, ⟨31, 70⟩, ⟨36, 71⟩]
-- usterka: art. 50529 -> art. 505
-- usterka: art. 50537 ust. 1 -> art. 505 (z: art. 50533, 50534 oraz 505)
-- usterka: art. 50534 ust. 1 -> art. 502
-- usterka: art. 50535 -> art. 503 § 1
-- usterka: art. 50536 ust. 2 -> art. 46 § 1
-- usterka: art. 50537 ust. 3 pkt 14 -> art. 6262
-- usterka: art. 50537 ust. 3 pkt 17 -> art. 773

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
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

end PlLaw.Acts.DU_2009_156
