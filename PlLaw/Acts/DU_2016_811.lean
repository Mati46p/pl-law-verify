import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/811: Rozporządzenie Ministra Rozwoju z dnia 3 czerwca 2016 r. w sprawie wymagań dla dźwigów i elementów bezpieczeństwa do dźwigów (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_811
open PlLaw

def act : Act where
  eli := "DU/2016/811"
  title := "Rozporządzenie Ministra Rozwoju z dnia 3 czerwca 2016 r. w sprawie wymagań dla dźwigów i elementów bezpieczeństwa do dźwigów"
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 10", "pkt 11", "pkt 12", "pkt 13", "pkt 14", "pkt 2", "pkt 2 lit. a", "pkt 2 lit. b", "pkt 2 lit. c", "pkt 2 lit. d", "pkt 2 lit. e", "pkt 2 lit. f", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 3 lit. e", "pkt 3 lit. f", "pkt 3 lit. g", "pkt 3 lit. h", "pkt 3 lit. i", "pkt 3 lit. j", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 4 lit. c", "pkt 4 lit. d", "pkt 4 lit. e", "pkt 4 lit. f", "pkt 5", "pkt 5 lit. a", "pkt 5 lit. b", "pkt 5 lit. c", "pkt 5 lit. d", "pkt 6", "pkt 6 lit. a", "pkt 6 lit. b", "pkt 6 lit. c", "pkt 6 lit. d", "pkt 7", "pkt 7 lit. a", "pkt 7 lit. b", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 1 lit. a", "ust. 20 pkt 1 lit. b", "ust. 20 pkt 2", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 2", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 1 lit. a", "ust. 27 pkt 1 lit. b", "ust. 27 pkt 1 lit. c", "ust. 27 pkt 2", "ust. 27 pkt 2 lit. a", "ust. 27 pkt 2 lit. b", "ust. 27 pkt 2 lit. c", "ust. 27 pkt 2 lit. d", "ust. 27 pkt 2 lit. e", "ust. 28", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 3", "ust. 30", "ust. 31", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩]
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

end PlLaw.Acts.DU_2016_811
