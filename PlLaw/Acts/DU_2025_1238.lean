import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/1238: Rozporządzenie Rady Ministrów z dnia 5 września 2025 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2025 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_1238
open PlLaw

def act : Act where
  eli := "DU/2025/1238"
  title := "Rozporządzenie Rady Ministrów z dnia 5 września 2025 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2025"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 2 lit. c", "ust. 1 pkt 2 lit. d", "ust. 1 pkt 2 lit. e", "ust. 1 pkt 2 lit. f", "ust. 1 pkt 2 lit. g", "ust. 1 pkt 2 lit. h", "ust. 1 pkt 2 lit. i", "ust. 1 pkt 2 lit. j", "ust. 1 pkt 2 lit. k", "ust. 1 pkt 2 lit. l", "ust. 1 pkt 2 lit. m", "ust. 1 pkt 2 lit. n", "ust. 1 pkt 2 lit. o", "ust. 1 pkt 2 lit. p", "ust. 1 pkt 2 lit. q", "ust. 1 pkt 2 lit. r", "ust. 1 pkt 2 lit. s", "ust. 1 pkt 2 lit. t", "ust. 1 pkt 2 lit. u", "ust. 1 pkt 2 lit. v", "ust. 1 pkt 2 lit. w", "ust. 1 pkt 2 lit. x", "ust. 1 pkt 2 lit. y", "ust. 1 pkt 2 lit. z", "ust. 1 pkt 2 lit. za", "ust. 1 pkt 2 lit. zb", "ust. 1 pkt 2 lit. zc", "ust. 1 pkt 2 lit. zd", "ust. 1 pkt 2 lit. ze", "ust. 1 pkt 2 lit. zf", "ust. 1 pkt 2 lit. zg", "ust. 1 pkt 2 lit. zh", "ust. 1 pkt 2 lit. zi", "ust. 1 pkt 2 lit. zj", "ust. 1 pkt 2 lit. zk", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 3 lit. c", "ust. 1 pkt 3 lit. d", "ust. 1 pkt 3 lit. e", "ust. 1 pkt 3 lit. f", "ust. 1 pkt 3 lit. g", "ust. 1 pkt 3 lit. h", "ust. 1 pkt 3 lit. i", "ust. 1 pkt 3 lit. j", "ust. 1 pkt 3 lit. k", "ust. 1 pkt 3 lit. l", "ust. 1 pkt 3 lit. m", "ust. 1 pkt 3 lit. n", "ust. 1 pkt 3 lit. o", "ust. 1 pkt 3 lit. p", "ust. 1 pkt 3 lit. r", "ust. 1 pkt 3 lit. s", "ust. 1 pkt 3 lit. t", "ust. 1 pkt 3 lit. u", "ust. 1 pkt 3 lit. v", "ust. 1 pkt 3 lit. w", "ust. 1 pkt 3 lit. x", "ust. 1 pkt 3 lit. y", "ust. 1 pkt 3 lit. z", "ust. 1 pkt 3 lit. za", "ust. 1 pkt 3 lit. zb", "ust. 1 pkt 3 lit. zc", "ust. 1 pkt 3 lit. zd", "ust. 1 pkt 3 lit. ze", "ust. 1 pkt 3 lit. zf", "ust. 1 pkt 3 lit. zg", "ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .ust⟩]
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

end PlLaw.Acts.DU_2025_1238
