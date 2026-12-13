import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2008/1654: Ustawa z dnia 6 grudnia 2008 r. o zmianie ustawy - Kodeks pracy oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2008_1654
open PlLaw

def act : Act where
  eli := "DU/2008/1654"
  title := "Ustawa z dnia 6 grudnia 2008 r. o zmianie ustawy - Kodeks pracy oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 2 lit. a", "art. 4 pkt 2 lit. b", "art. 4 pkt 2 lit. c", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 3 lit. a", "art. 5 pkt 3 lit. b", "art. 5 pkt 3 lit. c", "art. 5 pkt 4", "art. 5 pkt 5", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 14 ust. 1", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 4", "art. 19 pkt 5", "art. 19 pkt 6", "art. 19 pkt 7", "art. 19 pkt 8", "art. 19 pkt 9", "art. 19 pkt 10"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩]
  refs := [⟨42, 0⟩, ⟨45, 0⟩, ⟨48, 0⟩, ⟨58, 0⟩, ⟨58, 0⟩, ⟨62, 15⟩, ⟨64, 31⟩, ⟨53, 46⟩, ⟨54, 46⟩, ⟨54, 49⟩]
  repealed := [55]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75]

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

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2008_1654
