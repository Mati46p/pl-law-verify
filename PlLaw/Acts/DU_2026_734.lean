import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/734: Ustawa z dnia 15 maja 2026 r. o zmianie ustawy o systemie teleinformatycznym do obsługi niektórych umów oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-05-15), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2026_734
open PlLaw

def act : Act where
  eli := "DU/2026/734"
  title := "Ustawa z dnia 15 maja 2026 r. o zmianie ustawy o systemie teleinformatycznym do obsługi niektórych umów oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 5 pkt 4", "art. 2 ust. 5 pkt 4 lit. a", "art. 2 ust. 5 pkt 4 lit. b", "art. 2 ust. 5 pkt 4 lit. c", "art. 2 ust. 5 pkt 4 lit. d", "art. 2 ust. 5 pkt 5", "art. 2 ust. 5 pkt 5 lit. a", "art. 2 ust. 5 pkt 5 lit. b", "art. 2 ust. 5 pkt 6", "art. 2 ust. 5 pkt 7", "art. 2 ust. 5 pkt 7 lit. a", "art. 2 ust. 5 pkt 7 lit. b", "art. 2 ust. 5 pkt 7 lit. c", "art. 2 ust. 5 pkt 7 lit. d", "art. 2 ust. 5 pkt 7 lit. e", "art. 2 ust. 5 pkt 7 lit. f", "art. 2 ust. 5 pkt 8", "art. 2 ust. 5 pkt 8 lit. a", "art. 2 ust. 5 pkt 8 lit. b", "art. 2 ust. 5 pkt 8 lit. c", "art. 2 ust. 5 pkt 8 lit. d", "art. 2 ust. 5 pkt 9", "art. 2 ust. 5 pkt 9 lit. a", "art. 2 ust. 5 pkt 9 lit. b", "art. 2 ust. 5 pkt 10", "art. 2 ust. 5 pkt 10 lit. a", "art. 2 ust. 5 pkt 10 lit. b", "art. 2 ust. 5 pkt 10 lit. c", "art. 2 ust. 5 pkt 10 lit. d", "art. 2 ust. 5 pkt 11", "art. 2 ust. 5 pkt 12", "art. 2 ust. 5 pkt 13", "art. 2 ust. 5 pkt 14", "art. 2 ust. 5 pkt 15", "art. 2 ust. 5 pkt 16", "art. 2 ust. 5 pkt 17", "art. 2 ust. 5 pkt 1", "art. 2 ust. 5 pkt 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .art⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩]
  refs := [⟨59, 0⟩, ⟨10, 48⟩, ⟨15, 49⟩, ⟨19, 52⟩, ⟨26, 55⟩, ⟨31, 59⟩, ⟨34, 60⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64]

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

end PlLaw.Acts.DU_2026_734
