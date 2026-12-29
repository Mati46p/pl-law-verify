import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2008/508: Rozporządzenie Rady Ministrów z dnia 22 kwietnia 2008 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2008 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2008_508
open PlLaw

def act : Act where
  eli := "DU/2008/508"
  title := "Rozporządzenie Rady Ministrów z dnia 22 kwietnia 2008 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2008"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. d", "ust. 1 pkt 1 lit. e", "ust. 1 pkt 1 lit. f", "ust. 1 pkt 1 lit. g", "ust. 1 pkt 1 lit. h", "ust. 1 pkt 1 lit. i", "ust. 1 pkt 1 lit. j", "ust. 1 pkt 1 lit. k", "ust. 1 pkt 1 lit. l", "ust. 1 pkt 1 lit. m", "ust. 1 pkt 1 lit. n", "ust. 1 pkt 1 lit. o", "ust. 1 pkt 1 lit. s", "ust. 1 pkt 1 lit. t", "ust. 1 pkt 1 lit. u", "ust. 1 pkt 1 lit. w", "ust. 1 pkt 1 lit. x", "ust. 1 pkt 1 lit. y", "ust. 1 pkt 1 lit. z", "ust. 1 pkt 1 lit. za", "ust. 1 pkt 1 lit. zb", "ust. 1 pkt 1 lit. zc", "ust. 1 pkt 1 lit. zd", "ust. 1 pkt 1 lit. ze", "ust. 1 pkt 1 lit. zf", "ust. 1 pkt 1 lit. zg", "ust. 1 pkt 1 lit. zh", "ust. 1 pkt 1 lit. zi", "ust. 1 pkt 1 lit. zl", "ust. 1 pkt 1 lit. zm", "ust. 1 pkt 1 lit. zn", "ust. 1 pkt 1 lit. zo", "ust. 1 pkt 1 lit. zp", "ust. 1 pkt 1 lit. zr", "ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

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

end PlLaw.Acts.DU_2008_508
