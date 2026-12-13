import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/603: Ustawa z dnia 24 lipca 1998 r. o wprowadzeniu zasadniczego trójstopniowego podziału terytorialnego państwa. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1998_603
open PlLaw

def act : Act where
  eli := "DU/1998/603"
  title := "Ustawa z dnia 24 lipca 1998 r. o wprowadzeniu zasadniczego trójstopniowego podziału terytorialnego państwa."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 1 pkt 6", "art. 2 ust. 1 pkt 7", "art. 2 ust. 1 pkt 8", "art. 2 ust. 1 pkt 9", "art. 2 ust. 1 pkt 10", "art. 2 ust. 1 pkt 11", "art. 2 ust. 1 pkt 12", "art. 2 ust. 1 pkt 13", "art. 2 ust. 1 pkt 14", "art. 2 ust. 1 pkt 15", "art. 2 ust. 1 pkt 16", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 16", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 4 pkt 10", "art. 4 pkt 11", "art. 4 pkt 12", "art. 4 pkt 13", "art. 4 pkt 14", "art. 4 pkt 15", "art. 4 pkt 16", "art. 5", "art. 5a", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 8 ust. 9", "art. 8 ust. 10", "art. 8 ust. 11", "art. 8 ust. 12", "art. 8 ust. 13", "art. 8 ust. 14", "art. 8 ust. 15", "art. 8 ust. 16", "art. 8 ust. 16 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .art⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩]
  refs := [⟨59, 1⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8]
  gaps := []
  held := [57]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80]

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

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [57]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 5 (K. 10/99)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1998_603
