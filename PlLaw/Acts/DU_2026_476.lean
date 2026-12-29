import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/476: Rozporządzenie Ministra Rodziny, Pracy i Polityki Społecznej z dnia 25 marca 2026 r. w sprawie wniosków i realizacji umów o środki na założenie spółdzielni socjalnej lub na przystąpienie do spółdzielni socjalnej, o środki na utworzenie stanowiska pracy oraz o finansowanie kosztów wynagrodzenia (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2026_476
open PlLaw

def act : Act where
  eli := "DU/2026/476"
  title := "Rozporządzenie Ministra Rodziny, Pracy i Polityki Społecznej z dnia 25 marca 2026 r. w sprawie wniosków i realizacji umów o środki na założenie spółdzielni socjalnej lub na przystąpienie do spółdzielni socjalnej, o środki na utworzenie stanowiska pracy oraz o finansowanie kosztów wynagrodzenia"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 1 lit. d", "ust. 1 pkt 10", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 2 lit. c", "ust. 1 pkt 2 lit. d", "ust. 1 pkt 2 lit. e", "ust. 1 pkt 2 lit. f", "ust. 1 pkt 2 lit. g", "ust. 1 pkt 2 lit. h", "ust. 1 pkt 2 lit. i", "ust. 1 pkt 2 lit. j", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 4 lit. c", "ust. 2 pkt 4 lit. d", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 1 lit. a", "ust. 3 pkt 1 lit. b", "ust. 3 pkt 1 lit. c", "ust. 3 pkt 1 lit. d", "ust. 3 pkt 1 lit. e", "ust. 3 pkt 1 lit. f", "ust. 3 pkt 1 lit. g", "ust. 3 pkt 1 lit. h", "ust. 3 pkt 1 lit. i", "ust. 3 pkt 1 lit. j", "ust. 3 pkt 1 lit. k", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 2 lit. a", "ust. 4 pkt 2 lit. b", "ust. 4 pkt 2 lit. c", "ust. 4 pkt 2 lit. d", "ust. 4 pkt 2 lit. e", "ust. 4 pkt 2 lit. f", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b", "ust. 5 pkt 3", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩]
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

end PlLaw.Acts.DU_2026_476
