import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/586: Rozporządzenie Ministra Infrastruktury z dnia 15 kwietnia 2025 r. zmieniające rozporządzenie w sprawie ogólnych warunków prowadzenia ruchu kolejowego i sygnalizacji (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_586
open PlLaw

def act : Act where
  eli := "DU/2025/586"
  title := "Rozporządzenie Ministra Infrastruktury z dnia 15 kwietnia 2025 r. zmieniające rozporządzenie w sprawie ogólnych warunków prowadzenia ruchu kolejowego i sygnalizacji"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 10 lit. a", "ust. 1 pkt 10 lit. b", "ust. 1 pkt 11", "ust. 1 pkt 12", "ust. 1 pkt 12 lit. a", "ust. 1 pkt 12 lit. b", "ust. 1 pkt 13", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 16", "ust. 1 pkt 17", "ust. 1 pkt 18", "ust. 1 pkt 18 lit. a", "ust. 1 pkt 18 lit. b", "ust. 1 pkt 19", "ust. 1 pkt 19 lit. a", "ust. 1 pkt 19 lit. b", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 22", "ust. 1 pkt 23", "ust. 1 pkt 24", "ust. 1 pkt 25", "ust. 1 pkt 26", "ust. 1 pkt 27", "ust. 1 pkt 28", "ust. 1 pkt 28 lit. a", "ust. 1 pkt 28 lit. b", "ust. 1 pkt 29", "ust. 1 pkt 3", "ust. 1 pkt 30", "ust. 1 pkt 30 lit. a", "ust. 1 pkt 30 lit. b", "ust. 1 pkt 30 lit. c", "ust. 1 pkt 30 lit. d", "ust. 1 pkt 30 lit. e", "ust. 1 pkt 30 lit. f", "ust. 1 pkt 30 lit. g", "ust. 1 pkt 30 lit. h", "ust. 1 pkt 30 lit. i", "ust. 1 pkt 30 lit. j", "ust. 1 pkt 30 lit. k", "ust. 1 pkt 31", "ust. 1 pkt 31 lit. a", "ust. 1 pkt 31 lit. b", "ust. 1 pkt 32", "ust. 1 pkt 33", "ust. 1 pkt 34", "ust. 1 pkt 35", "ust. 1 pkt 35 lit. a", "ust. 1 pkt 35 lit. b", "ust. 1 pkt 35 lit. c", "ust. 1 pkt 35 lit. d", "ust. 1 pkt 36", "ust. 1 pkt 36 lit. a", "ust. 1 pkt 36 lit. b", "ust. 1 pkt 36 lit. c", "ust. 1 pkt 37", "ust. 1 pkt 38", "ust. 1 pkt 39", "ust. 1 pkt 39 lit. a", "ust. 1 pkt 39 lit. b", "ust. 1 pkt 39 lit. c", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 40", "ust. 1 pkt 41", "ust. 1 pkt 42", "ust. 1 pkt 43", "ust. 1 pkt 43 lit. a", "ust. 1 pkt 43 lit. b", "ust. 1 pkt 44", "ust. 1 pkt 45", "ust. 1 pkt 46", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 7 lit. a", "ust. 1 pkt 7 lit. b", "ust. 1 pkt 8", "ust. 1 pkt 8 lit. a", "ust. 1 pkt 8 lit. b", "ust. 1 pkt 8 lit. c", "ust. 1 pkt 9", "ust. 1 pkt 9 lit. a", "ust. 1 pkt 9 lit. b", "ust. 2", "ust. 3", "ust. 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩]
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

end PlLaw.Acts.DU_2025_586
