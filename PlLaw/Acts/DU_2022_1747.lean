import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/1747: Ustawa z dnia 23 czerwca 2022 r. o zmianie ustawy o finansach publicznych oraz ustawy - Prawo ochrony środowiska (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_1747
open PlLaw

def act : Act where
  eli := "DU/2022/1747"
  title := "Ustawa z dnia 23 czerwca 2022 r. o zmianie ustawy o finansach publicznych oraz ustawy - Prawo ochrony środowiska"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 2 lit. d", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 3 lit. d", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4a", "art. 4a ust. 1", "art. 4a ust. 1 pkt 1", "art. 4a ust. 1 pkt 2", "art. 4a ust. 1 pkt 3", "art. 4a ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩]
  refs := [⟨20, 0⟩, ⟨23, 0⟩, ⟨23, 0⟩, ⟨24, 0⟩, ⟨24, 0⟩, ⟨25, 0⟩, ⟨27, 0⟩, ⟨27, 0⟩, ⟨38, 0⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44]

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

end PlLaw.Acts.DU_2022_1747
