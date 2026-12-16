import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1537: Ustawa z dnia 18 października 2006 r. o likwidacji niepodjętych depozytów (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2006_1537
open PlLaw

def act : Act where
  eli := "DU/2006/1537"
  title := "Ustawa z dnia 18 października 2006 r. o likwidacji niepodjętych depozytów"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩]
  refs := [⟨16, 11⟩, ⟨38, 19⟩, ⟨11, 20⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43]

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

end PlLaw.Acts.DU_2006_1537
