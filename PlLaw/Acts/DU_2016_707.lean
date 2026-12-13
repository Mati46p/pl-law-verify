import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/707: Rozporządzenie Ministra Finansów z dnia 18 maja 2016 r. w sprawie egzaminów na maklera papierów wartościowych i doradcę inwestycyjnego oraz sprawdzianu umiejętności (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_707
open PlLaw

def act : Act where
  eli := "DU/2016/707"
  title := "Rozporządzenie Ministra Finansów z dnia 18 maja 2016 r. w sprawie egzaminów na maklera papierów wartościowych i doradcę inwestycyjnego oraz sprawdzianu umiejętności"
  addrs := #["pkt 1", "pkt 10", "pkt 10 lit. a", "pkt 10 lit. b", "pkt 10 lit. c", "pkt 11", "pkt 11 lit. a", "pkt 11 lit. b", "pkt 11 lit. c", "pkt 11 lit. d", "pkt 11 lit. e", "pkt 11 lit. f", "pkt 11 lit. g", "pkt 11 lit. h", "pkt 11 lit. i", "pkt 11 lit. j", "pkt 11 lit. k", "pkt 11 lit. l", "pkt 11 lit. m", "pkt 11 lit. n", "pkt 11 lit. o", "pkt 12", "pkt 12 lit. a", "pkt 12 lit. b", "pkt 12 lit. c", "pkt 12 lit. d", "pkt 12 lit. e", "pkt 12 lit. f", "pkt 12 lit. g", "pkt 12 lit. h", "pkt 12 lit. i", "pkt 12 lit. j", "pkt 12 lit. k", "pkt 13", "pkt 13 lit. a", "pkt 13 lit. b", "pkt 13 lit. c", "pkt 13 lit. d", "pkt 13 lit. e", "pkt 13 lit. f", "pkt 13 lit. g", "pkt 13 lit. h", "pkt 13 lit. i", "pkt 13 lit. j", "pkt 14", "pkt 14 lit. a", "pkt 14 lit. b", "pkt 14 lit. c", "pkt 15", "pkt 16", "pkt 16 lit. a", "pkt 16 lit. b", "pkt 16 lit. c", "pkt 17", "pkt 18", "pkt 18 lit. a", "pkt 18 lit. b", "pkt 18 lit. c", "pkt 19", "pkt 19 lit. a", "pkt 19 lit. b", "pkt 19 lit. c", "pkt 2", "pkt 20", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 4 lit. c", "pkt 4 lit. d", "pkt 5", "pkt 5 lit. a", "pkt 5 lit. b", "pkt 5 lit. c", "pkt 6", "pkt 6 lit. a", "pkt 6 lit. b", "pkt 6 lit. c", "pkt 6 lit. d", "pkt 6 lit. e", "pkt 7", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 12", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 2", "ust. 8 pkt 2 lit. a", "ust. 8 pkt 2 lit. b", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 1 lit. a", "ust. 9 pkt 1 lit. b", "ust. 9 pkt 2", "ust. 9 pkt 2 lit. a", "ust. 9 pkt 2 lit. b", "ust. 9 pkt 3", "ust. 9 pkt 3 lit. a", "ust. 9 pkt 3 lit. b"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .ust⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .pkt⟩, ⟨124, .lit⟩, ⟨125, .lit⟩]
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

end PlLaw.Acts.DU_2016_707
