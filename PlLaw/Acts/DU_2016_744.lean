import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/744: Ustawa z dnia 1 kwietnia 2016 r. o zakazie propagowania komunizmu lub innego ustroju totalitarnego przez nazwy jednostek organizacyjnych, jednostek pomocniczych gminy, budowli, obiektów i urządzeń użyteczności publicznej oraz pomniki (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2018-05-10), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_744
open PlLaw

def act : Act where
  eli := "DU/2016/744"
  title := "Ustawa z dnia 1 kwietnia 2016 r. o zakazie propagowania komunizmu lub innego ustroju totalitarnego przez nazwy jednostek organizacyjnych, jednostek pomocniczych gminy, budowli, obiektów i urządzeń użyteczności publicznej oraz pomniki"
  addrs := #["art. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5a ust. 3", "art. 5a ust. 3 pkt 1", "art. 5a ust. 3 pkt 2", "art. 5a ust. 3 pkt 3", "art. 5a ust. 3 pkt 4", "art. 5b", "art. 5b ust. 1", "art. 5b ust. 2", "art. 5b ust. 3", "art. 5b ust. 4", "art. 5c", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 4"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩]
  refs := [⟨2, 0⟩, ⟨5, 0⟩, ⟨28, 0⟩, ⟨28, 0⟩, ⟨13, 1⟩, ⟨25, 2⟩, ⟨28, 5⟩, ⟨28, 5⟩, ⟨28, 5⟩, ⟨28, 5⟩, ⟨28, 8⟩, ⟨28, 9⟩, ⟨21, 13⟩, ⟨22, 13⟩, ⟨25, 13⟩, ⟨28, 27⟩, ⟨28, 28⟩, ⟨28, 28⟩, ⟨28, 28⟩]
  repealed := []
  artNums := [1, 2, 3, 5, 6, 7]
  gaps := [(3, 5)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨27, 30⟩, ⟨28, 30⟩, ⟨28, 30⟩, ⟨28, 30⟩, ⟨28, 30⟩]
-- usterka: art. 6 ust. 1 -> art. 4
-- usterka: art. 6 ust. 2 -> art. 4
-- usterka: art. 6 ust. 2 -> art. 4
-- usterka: art. 6 ust. 2 -> art. 4
-- usterka: art. 6 ust. 2 -> art. 4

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
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2016_744
