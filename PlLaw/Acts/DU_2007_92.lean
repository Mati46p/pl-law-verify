import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/92: Rozporządzenie Ministra Gospodarki z dnia 15 stycznia 2007 r. w sprawie szczegółowych warunków funkcjonowania systemów ciepłowniczych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2007_92
open PlLaw

def act : Act where
  eli := "DU/2007/92"
  title := "Rozporządzenie Ministra Gospodarki z dnia 15 stycznia 2007 r. w sprawie szczegółowych warunków funkcjonowania systemów ciepłowniczych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 1 lit. d", "ust. 1 pkt 2", "ust. 1 pkt 2 lit. a", "ust. 1 pkt 2 lit. b", "ust. 1 pkt 2 lit. c", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 3 lit. a", "ust. 14 pkt 3 lit. b", "ust. 14 pkt 4", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 1 lit. d", "ust. 2 pkt 1 lit. e", "ust. 2 pkt 1 lit. f", "ust. 2 pkt 1 lit. g", "ust. 2 pkt 1 lit. h", "ust. 2 pkt 1 lit. i", "ust. 2 pkt 1 lit. j", "ust. 2 pkt 1 lit. k", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 15 lit. a", "ust. 2 pkt 15 lit. b", "ust. 2 pkt 15 lit. c", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 17 lit. a", "ust. 2 pkt 17 lit. b", "ust. 2 pkt 18", "ust. 2 pkt 18 lit. a", "ust. 2 pkt 18 lit. b", "ust. 2 pkt 18 lit. c", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 3 lit. c", "ust. 2 pkt 3 lit. d", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 20", "ust. 21", "ust. 21 pkt 1", "ust. 21 pkt 10", "ust. 21 pkt 11", "ust. 21 pkt 12", "ust. 21 pkt 2", "ust. 21 pkt 3", "ust. 21 pkt 4", "ust. 21 pkt 5", "ust. 21 pkt 6", "ust. 21 pkt 7", "ust. 21 pkt 8", "ust. 21 pkt 9", "ust. 21 pkt 9 lit. a", "ust. 21 pkt 9 lit. b", "ust. 21 pkt 9 lit. c", "ust. 21 pkt 9 lit. d", "ust. 22", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 1 lit. a", "ust. 24 pkt 1 lit. b", "ust. 24 pkt 1 lit. c", "ust. 24 pkt 1 lit. d", "ust. 24 pkt 2", "ust. 24 pkt 3", "ust. 24 pkt 3 lit. a", "ust. 24 pkt 3 lit. b", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 1 lit. a", "ust. 26 pkt 1 lit. b", "ust. 26 pkt 2", "ust. 26 pkt 2 lit. a", "ust. 26 pkt 2 lit. b", "ust. 26 pkt 2 lit. c", "ust. 27", "ust. 28", "ust. 29", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 3 lit. a", "ust. 3 pkt 3 lit. b", "ust. 3 pkt 3 lit. c", "ust. 3 pkt 3 lit. d", "ust. 3 pkt 4", "ust. 3 pkt 4 lit. a", "ust. 3 pkt 4 lit. b", "ust. 3 pkt 4 lit. c", "ust. 3 pkt 4 lit. d", "ust. 3 pkt 4 lit. e", "ust. 3 pkt 5", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 5 lit. a", "ust. 4 pkt 5 lit. b", "ust. 4 pkt 6", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩]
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

end PlLaw.Acts.DU_2007_92
