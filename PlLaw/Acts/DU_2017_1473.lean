import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2017/1473: Ustawa z dnia 8 czerwca 2017 r. o sposobie ustalania najniższego wynagrodzenia zasadniczego niektórych pracowników zatrudnionych w podmiotach leczniczych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2017_1473
open PlLaw

def act : Act where
  eli := "DU/2017/1473"
  title := "Ustawa z dnia 8 czerwca 2017 r. o sposobie ustalania najniższego wynagrodzenia zasadniczego niektórych pracowników zatrudnionych w podmiotach leczniczych"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 3 lit. a", "art. 2 pkt 3 lit. b", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 3 lit. a", "art. 3 ust. 1 pkt 3 lit. b", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1a", "art. 3 ust. 1b", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 1 pkt 1", "art. 3a ust. 1 pkt 2", "art. 3a ust. 1 pkt 3", "art. 3a ust. 1 pkt 4", "art. 3a ust. 1 pkt 4 lit. a", "art. 3a ust. 1 pkt 4 lit. b", "art. 3a ust. 1a", "art. 3a ust. 1b", "art. 3a ust. 2", "art. 3a ust. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5a", "art. 5b", "art. 5c", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .art⟩]
  refs := [⟨2, 10⟩, ⟨35, 10⟩, ⟨49, 14⟩, ⟨2, 23⟩, ⟨35, 23⟩, ⟨16, 36⟩, ⟨30, 36⟩, ⟨35, 38⟩, ⟨44, 43⟩, ⟨2, 46⟩]
  repealed := [21, 45]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2017_1473
