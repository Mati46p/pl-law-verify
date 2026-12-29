import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1088: Rozporządzenie Ministra Finansów z dnia 30 sierpnia 2013 r. w sprawie warunków emitowania bonów skarbowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_1088
open PlLaw

def act : Act where
  eli := "DU/2013/1088"
  title := "Rozporządzenie Ministra Finansów z dnia 30 sierpnia 2013 r. w sprawie warunków emitowania bonów skarbowych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 16 pkt 4", "ust. 16 pkt 5", "ust. 16 pkt 6", "ust. 16 pkt 7", "ust. 16 pkt 8", "ust. 16 pkt 9", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 18 pkt 4", "ust. 18 pkt 5", "ust. 18 pkt 5 lit. a", "ust. 18 pkt 5 lit. b", "ust. 18 pkt 6", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 10", "ust. 20 pkt 11", "ust. 20 pkt 12", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 20 pkt 4", "ust. 20 pkt 5", "ust. 20 pkt 6", "ust. 20 pkt 7", "ust. 20 pkt 8", "ust. 20 pkt 9", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 2", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 3", "ust. 24 pkt 4", "ust. 24 pkt 5", "ust. 24 pkt 6", "ust. 24 pkt 7", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 3", "ust. 25 pkt 4", "ust. 25 pkt 5", "ust. 25 pkt 5 lit. a", "ust. 25 pkt 5 lit. b", "ust. 26", "ust. 27", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 2", "ust. 28 pkt 3", "ust. 28 pkt 4", "ust. 28 pkt 5", "ust. 28 pkt 6", "ust. 28 pkt 7", "ust. 28 pkt 8", "ust. 29", "ust. 3", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 34 pkt 1", "ust. 34 pkt 2", "ust. 34 pkt 3", "ust. 34 pkt 4", "ust. 34 pkt 5", "ust. 34 pkt 6", "ust. 34 pkt 7", "ust. 35", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 2", "ust. 36 pkt 3", "ust. 36 pkt 4", "ust. 36 pkt 5", "ust. 36 pkt 6", "ust. 36 pkt 7", "ust. 37", "ust. 37 pkt 1", "ust. 37 pkt 2", "ust. 38", "ust. 38 pkt 1", "ust. 38 pkt 10", "ust. 38 pkt 2", "ust. 38 pkt 3", "ust. 38 pkt 4", "ust. 38 pkt 5", "ust. 38 pkt 6", "ust. 38 pkt 7", "ust. 38 pkt 8", "ust. 38 pkt 9", "ust. 39", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 40", "ust. 41", "ust. 42", "ust. 43", "ust. 44", "ust. 45", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩]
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

end PlLaw.Acts.DU_2013_1088
