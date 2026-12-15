import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2003/1840: Ustawa z dnia 2 października 2003 r. o zmianie ustawy o specjalnych strefach ekonomicznych i niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2003_1840
open PlLaw

def act : Act where
  eli := "DU/2003/1840"
  title := "Ustawa z dnia 2 października 2003 r. o zmianie ustawy o specjalnych strefach ekonomicznych i niektórych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 1 lit. a", "art. 5 ust. 2 pkt 1 lit. b", "art. 5 ust. 2 pkt 1 lit. c", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5 pkt 1", "art. 5 ust. 5 pkt 2", "art. 5 ust. 5 pkt 2 lit. a", "art. 5 ust. 5 pkt 2 lit. b", "art. 5 ust. 5 pkt 3", "art. 5 ust. 6", "art. 5 ust. 6 pkt 1", "art. 5 ust. 6 pkt 2", "art. 5 ust. 6 pkt 3", "art. 5 ust. 7", "art. 5 ust. 8", "art. 5 ust. 8 pkt 1", "art. 5 ust. 8 pkt 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7 ust. 6 pkt 1", "art. 7 ust. 6 pkt 2", "art. 7 ust. 7", "art. 7 ust. 8", "art. 7 ust. 9", "art. 7 ust. 10", "art. 7 ust. 10 pkt 1", "art. 7 ust. 10 pkt 2", "art. 7 ust. 10 pkt 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 3 pkt 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 8 ust. 8 pkt 1", "art. 8 ust. 8 pkt 2", "art. 8 ust. 9", "art. 8 ust. 10", "art. 8 ust. 11", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 7", "art. 10 ust. 8", "art. 10 ust. 8 pkt 1", "art. 10 ust. 8 pkt 2", "art. 10 ust. 8 pkt 3", "art. 10 ust. 9", "art. 10 ust. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩]
  refs := [⟨15, 0⟩, ⟨18, 0⟩, ⟨43, 0⟩, ⟨46, 0⟩, ⟨50, 0⟩, ⟨103, 9⟩, ⟨102, 11⟩, ⟨43, 14⟩, ⟨49, 15⟩, ⟨85, 18⟩, ⟨87, 18⟩, ⟨100, 18⟩, ⟨66, 23⟩, ⟨70, 31⟩, ⟨49, 42⟩, ⟨85, 42⟩, ⟨102, 42⟩, ⟨65, 48⟩, ⟨71, 48⟩, ⟨68, 49⟩, ⟨82, 49⟩, ⟨71, 58⟩, ⟨53, 64⟩, ⟨103, 84⟩, ⟨102, 98⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103]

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

end PlLaw.Acts.DU_2003_1840
