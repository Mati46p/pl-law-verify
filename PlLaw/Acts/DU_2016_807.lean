import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/807: Rozporządzenie Ministra Rozwoju z dnia 2 czerwca 2016 r. w sprawie wymagań dla rekreacyjnych jednostek pływających i skuterów wodnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_807
open PlLaw

def act : Act where
  eli := "DU/2016/807"
  title := "Rozporządzenie Ministra Rozwoju z dnia 2 czerwca 2016 r. w sprawie wymagań dla rekreacyjnych jednostek pływających i skuterów wodnych"
  addrs := #["pkt 1", "pkt 2", "pkt 3", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 1 lit. a", "ust. 10 pkt 1 lit. b", "ust. 10 pkt 1 lit. c", "ust. 10 pkt 2", "ust. 10 pkt 2 lit. a", "ust. 10 pkt 2 lit. b", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 1 lit. a", "ust. 11 pkt 1 lit. b", "ust. 11 pkt 1 lit. c", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 11 pkt 3 lit. a", "ust. 11 pkt 3 lit. b", "ust. 11 pkt 3 lit. c", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 1 lit. a", "ust. 12 pkt 1 lit. b", "ust. 12 pkt 1 lit. c", "ust. 12 pkt 2", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 1 lit. a", "ust. 13 pkt 1 lit. b", "ust. 13 pkt 1 lit. c", "ust. 13 pkt 1 lit. d", "ust. 13 pkt 1 lit. e", "ust. 13 pkt 1 lit. f", "ust. 13 pkt 2", "ust. 13 pkt 3", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 1 lit. a", "ust. 14 pkt 1 lit. b", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 21", "ust. 22", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. a", "ust. 4 pkt 1 lit. b", "ust. 4 pkt 1 lit. c", "ust. 4 pkt 1 lit. d", "ust. 4 pkt 1 lit. e", "ust. 4 pkt 1 lit. f", "ust. 4 pkt 1 lit. g", "ust. 4 pkt 1 lit. h", "ust. 4 pkt 1 lit. i", "ust. 4 pkt 1 lit. j", "ust. 4 pkt 1 lit. k", "ust. 4 pkt 1 lit. l", "ust. 4 pkt 1 lit. m", "ust. 4 pkt 2", "ust. 4 pkt 2 lit. a", "ust. 4 pkt 2 lit. b", "ust. 4 pkt 2 lit. c", "ust. 4 pkt 3", "ust. 4 pkt 3 lit. a", "ust. 4 pkt 3 lit. b", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 10", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 6", "ust. 6 pkt 7", "ust. 6 pkt 8", "ust. 6 pkt 9", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 1 lit. c", "ust. 7 pkt 1 lit. d", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 2 lit. c", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 8 pkt 5", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩]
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

end PlLaw.Acts.DU_2016_807
