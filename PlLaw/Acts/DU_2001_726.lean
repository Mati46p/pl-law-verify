import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/726: Ustawa z dnia 7 czerwca 2001 r. o ustanowieniu Medalu za Zasługi dla Policji oraz Medalu imienia podkomisarza Policji Andrzeja Struja (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-08-01), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_726
open PlLaw

def act : Act where
  eli := "DU/2001/726"
  title := "Ustawa z dnia 7 czerwca 2001 r. o ustanowieniu Medalu za Zasługi dla Policji oraz Medalu imienia podkomisarza Policji Andrzeja Struja"
  addrs := #["art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 11", "art. 1 pkt 1", "art. 1 pkt 2", "art. 5", "art. 9 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .art⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩]
  refs := [⟨26, 16⟩]
  repealed := []
  artNums := [2, 4, 8, 9, 11]
  gaps := [(2, 4), (4, 8), (9, 11)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨8, 31⟩, ⟨9, 31⟩, ⟨13, 31⟩, ⟨14, 31⟩, ⟨14, 31⟩, ⟨14, 31⟩, ⟨15, 31⟩, ⟨15, 31⟩, ⟨15, 31⟩, ⟨15, 31⟩, ⟨15, 31⟩, ⟨15, 31⟩, ⟨16, 31⟩, ⟨16, 31⟩, ⟨19, 31⟩, ⟨25, 31⟩, ⟨25, 31⟩, ⟨26, 31⟩, ⟨27, 31⟩, ⟨28, 31⟩, ⟨15, 32⟩, ⟨15, 32⟩, ⟨15, 32⟩, ⟨15, 32⟩, ⟨15, 32⟩, ⟨15, 32⟩, ⟨26, 33⟩, ⟨28, 34⟩]
-- usterka: art. 2 pkt 2 lit. c -> art. 1 pkt 1
-- usterka: art. 4 -> art. 1 pkt 1
-- usterka: art. 4 ust. 1 -> art. 1 pkt 1
-- usterka: art. 4 ust. 2 -> art. 1 pkt 1
-- usterka: art. 4 ust. 2 -> art. 1 pkt 1
-- usterka: art. 4 ust. 2 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 1
-- usterka: art. 8 -> art. 1 pkt 1
-- usterka: art. 8 -> art. 1 pkt 1
-- usterka: art. 9 -> art. 1 pkt 1
-- usterka: art. 9 ust. 2 pkt 5 -> art. 1 pkt 1
-- usterka: art. 9 ust. 2 pkt 5 -> art. 1 pkt 1
-- usterka: art. 9 ust. 3 -> art. 1 pkt 1
-- usterka: art. 9 ust. 3 pkt 1 -> art. 1 pkt 1
-- usterka: art. 9 ust. 3 pkt 2 -> art. 1 pkt 1
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 4 ust. 3 -> art. 1 pkt 2
-- usterka: art. 9 ust. 3 -> art. 5 ust. 1
-- usterka: art. 9 ust. 3 pkt 2 -> art. 9 ust. 1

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
-- luka: art. 4 -> art. 8
-- luka: art. 9 -> art. 11

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2001_726
