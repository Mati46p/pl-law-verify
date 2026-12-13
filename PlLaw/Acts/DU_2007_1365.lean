import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/1365: Ustawa z dnia 7 września 2007 r. o ujawnieniu w księgach wieczystych prawa własności nieruchomości Skarbu Państwa oraz jednostek samorządu terytorialnego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2012-09-27), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2007_1365
open PlLaw

def act : Act where
  eli := "DU/2007/1365"
  title := "Ustawa z dnia 7 września 2007 r. o ujawnieniu w księgach wieczystych prawa własności nieruchomości Skarbu Państwa oraz jednostek samorządu terytorialnego"
  addrs := #["art. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 1 ust. 6", "art. 1 ust. 1", "art. 2", "art. 2 ust. 2", "art. 2 ust. 4", "art. 3", "art. 3 ust. 1", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 5 pkt 1", "art. 4 ust. 5 pkt 2", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 8", "art. 9", "art. 1a", "art. 3a", "art. 1a ust. 6", "art. 4a", "art. 4a ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩]
  refs := [⟨21, 1⟩, ⟨18, 6⟩, ⟨9, 7⟩, ⟨13, 7⟩, ⟨14, 7⟩, ⟨15, 7⟩, ⟨20, 7⟩, ⟨13, 8⟩, ⟨13, 10⟩, ⟨14, 10⟩, ⟨15, 10⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨9, 34⟩, ⟨14, 34⟩, ⟨18, 34⟩, ⟨13, 35⟩, ⟨14, 35⟩, ⟨15, 35⟩, ⟨14, 36⟩, ⟨18, 36⟩, ⟨19, 37⟩, ⟨19, 37⟩, ⟨19, 38⟩]
-- usterka: art. 2 ust. 4 -> art. 1a ust. 1
-- usterka: art. 4 ust. 2 -> art. 1a ust. 1
-- usterka: art. 4 ust. 5 pkt 1 -> art. 1a ust. 1
-- usterka: art. 4 ust. 1 -> art. 3a
-- usterka: art. 4 ust. 2 -> art. 3a
-- usterka: art. 4 ust. 3 -> art. 3a
-- usterka: art. 4 ust. 2 -> art. 1a ust. 6
-- usterka: art. 4 ust. 5 pkt 1 -> art. 1a ust. 6
-- usterka: art. 4 ust. 5 pkt 2 -> art. 4a ust. 1
-- usterka: art. 4 ust. 5 pkt 2 -> art. 4a ust. 1
-- usterka: art. 4 ust. 5 pkt 2 -> art. 4a ust. 2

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

end PlLaw.Acts.DU_2007_1365
