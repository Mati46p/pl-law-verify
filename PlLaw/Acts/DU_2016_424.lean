import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/424: Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 25 marca 2016 r. w sprawie umundurowania funkcjonariuszy Straży Granicznej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_424
open PlLaw

def act : Act where
  eli := "DU/2016/424"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 25 marca 2016 r. w sprawie umundurowania funkcjonariuszy Straży Granicznej"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 2", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 1 lit. a", "ust. 14 pkt 1 lit. b", "ust. 14 pkt 2", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 17", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 10", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 19 pkt 5", "ust. 19 pkt 6", "ust. 19 pkt 7", "ust. 19 pkt 8", "ust. 19 pkt 9", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 20 pkt 4", "ust. 20 pkt 5", "ust. 20 pkt 6", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 2", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 23", "ust. 23 pkt 1", "ust. 23 pkt 2", "ust. 23 pkt 3", "ust. 23 pkt 4", "ust. 23 pkt 5", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 2", "ust. 24 pkt 3", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 2", "ust. 28 pkt 3", "ust. 28 pkt 4", "ust. 28 pkt 5", "ust. 29", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 30", "ust. 31", "ust. 31 pkt 1", "ust. 31 pkt 2", "ust. 31 pkt 3", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 2", "ust. 32 pkt 3", "ust. 32 pkt 4", "ust. 33", "ust. 34", "ust. 34 pkt 1", "ust. 34 pkt 2", "ust. 35", "ust. 35 pkt 1", "ust. 35 pkt 2", "ust. 35 pkt 3", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 10", "ust. 36 pkt 11", "ust. 36 pkt 12", "ust. 36 pkt 13", "ust. 36 pkt 14", "ust. 36 pkt 15", "ust. 36 pkt 16", "ust. 36 pkt 17", "ust. 36 pkt 18", "ust. 36 pkt 19", "ust. 36 pkt 2", "ust. 36 pkt 20", "ust. 36 pkt 21", "ust. 36 pkt 22", "ust. 36 pkt 3", "ust. 36 pkt 4", "ust. 36 pkt 5", "ust. 36 pkt 6", "ust. 36 pkt 7", "ust. 36 pkt 8", "ust. 36 pkt 9", "ust. 37", "ust. 37 pkt 1", "ust. 37 pkt 2", "ust. 38", "ust. 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 10", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 5 pkt 7", "ust. 5 pkt 8", "ust. 5 pkt 9", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 10", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 7 pkt 6", "ust. 7 pkt 7", "ust. 7 pkt 8", "ust. 7 pkt 9", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .ust⟩, ⟨173, .ust⟩]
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

end PlLaw.Acts.DU_2016_424
