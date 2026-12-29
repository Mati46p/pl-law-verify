import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/130: Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 29 stycznia 2025 r. w sprawie wsparcia dla organu prowadzącego szkołę, w której utworzono oddział o profilu mundurowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2025_130
open PlLaw

def act : Act where
  eli := "DU/2025/130"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 29 stycznia 2025 r. w sprawie wsparcia dla organu prowadzącego szkołę, w której utworzono oddział o profilu mundurowym"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 15", "ust. 3 pkt 16", "ust. 3 pkt 17", "ust. 3 pkt 18", "ust. 3 pkt 19", "ust. 3 pkt 2", "ust. 3 pkt 20", "ust. 3 pkt 21", "ust. 3 pkt 22", "ust. 3 pkt 23", "ust. 3 pkt 24", "ust. 3 pkt 25", "ust. 3 pkt 26", "ust. 3 pkt 27", "ust. 3 pkt 28", "ust. 3 pkt 29", "ust. 3 pkt 3", "ust. 3 pkt 30", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 4 lit. a", "ust. 6 pkt 4 lit. b", "ust. 6 pkt 4 lit. c", "ust. 6 pkt 4 lit. d", "ust. 6 pkt 4 lit. e", "ust. 6 pkt 4 lit. f", "ust. 6 pkt 4 lit. g", "ust. 6 pkt 4 lit. h", "ust. 6 pkt 4 lit. i", "ust. 6 pkt 4 lit. j", "ust. 6 pkt 4 lit. k", "ust. 6 pkt 4 lit. l", "ust. 6 pkt 4 lit. m", "ust. 6 pkt 4 lit. n", "ust. 6 pkt 4 lit. o", "ust. 6 pkt 4 lit. p", "ust. 6 pkt 4 lit. q", "ust. 6 pkt 4 lit. r", "ust. 6 pkt 4 lit. s", "ust. 6 pkt 4 lit. t", "ust. 6 pkt 4 lit. u", "ust. 6 pkt 4 lit. v", "ust. 6 pkt 4 lit. w", "ust. 6 pkt 4 lit. x", "ust. 6 pkt 4 lit. y", "ust. 6 pkt 4 lit. z", "ust. 6 pkt 4 lit. za", "ust. 6 pkt 4 lit. zb", "ust. 6 pkt 4 lit. zc", "ust. 6 pkt 4 lit. zd", "ust. 6 pkt 4 lit. ze", "ust. 6 pkt 4 lit. zf", "ust. 6 pkt 4 lit. zg", "ust. 6 pkt 4 lit. zh", "ust. 6 pkt 4 lit. zi", "ust. 6 pkt 4 lit. zj", "ust. 6 pkt 4 lit. zk", "ust. 6 pkt 4 lit. zl", "ust. 7"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .ust⟩]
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

end PlLaw.Acts.DU_2025_130
