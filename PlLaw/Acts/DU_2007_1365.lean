import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/1365: Ustawa z dnia 7 września 2007 r. o ujawnieniu w księgach wieczystych prawa własności nieruchomości Skarbu Państwa oraz jednostek samorządu terytorialnego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2012/1460 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2007_1365
open PlLaw

def act : Act where
  eli := "DU/2007/1365"
  title := "Ustawa z dnia 7 września 2007 r. o ujawnieniu w księgach wieczystych prawa własności nieruchomości Skarbu Państwa oraz jednostek samorządu terytorialnego"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 1 ust. 6", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 1a ust. 4", "art. 1a ust. 5", "art. 1a ust. 6", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2a", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3a", "art. 4", "art. 4a", "art. 4a ust. 1", "art. 4a ust. 2", "art. 4a ust. 3", "art. 4a ust. 4", "art. 4a ust. 5", "art. 4b", "art. 4b pkt 1", "art. 4b pkt 2", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 8", "art. 9", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩]
  refs := [⟨8, 1⟩, ⟨32, 1⟩, ⟨36, 2⟩, ⟨13, 4⟩, ⟨19, 8⟩, ⟨27, 8⟩, ⟨32, 8⟩, ⟨27, 13⟩, ⟨32, 13⟩, ⟨19, 14⟩, ⟨26, 14⟩, ⟨27, 14⟩, ⟨28, 14⟩, ⟨34, 14⟩, ⟨21, 15⟩, ⟨21, 15⟩, ⟨21, 15⟩, ⟨23, 15⟩, ⟨26, 15⟩, ⟨26, 16⟩, ⟨23, 19⟩, ⟨26, 19⟩, ⟨27, 19⟩, ⟨28, 19⟩, ⟨26, 20⟩, ⟨27, 20⟩, ⟨28, 20⟩, ⟨22, 23⟩, ⟨26, 23⟩, ⟨27, 23⟩, ⟨28, 23⟩, ⟨33, 26⟩, ⟨33, 26⟩, ⟨33, 27⟩]
  repealed := [24, 47]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48]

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

end PlLaw.Acts.DU_2007_1365
