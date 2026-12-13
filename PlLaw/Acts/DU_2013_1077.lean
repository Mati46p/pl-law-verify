import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1077: Rozporządzenie Ministra Transportu, Budownictwa i Gospodarki Morskiej z dnia 2 września 2013 r. w sprawie licencjonowania personelu lotniczego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_1077
open PlLaw

def act : Act where
  eli := "DU/2013/1077"
  title := "Rozporządzenie Ministra Transportu, Budownictwa i Gospodarki Morskiej z dnia 2 września 2013 r. w sprawie licencjonowania personelu lotniczego"
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 1 lit. c", "pkt 1 lit. d", "pkt 1 lit. e", "pkt 10", "pkt 2", "pkt 2 lit. a", "pkt 2 lit. b", "pkt 2 lit. c", "pkt 2 lit. d", "pkt 2 lit. e", "pkt 2 lit. f", "pkt 2 lit. g", "pkt 2 lit. h", "pkt 2 lit. i", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 5", "pkt 6", "pkt 6 lit. a", "pkt 6 lit. b", "pkt 6 lit. c", "pkt 7", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 4 lit. c", "ust. 1 pkt 4 lit. d", "ust. 1 pkt 4 lit. e", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 4", "ust. 10 pkt 5", "ust. 10 pkt 6", "ust. 10 pkt 7", "ust. 10 pkt 8", "ust. 10 pkt 9", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 15 pkt 3", "ust. 15 pkt 3 lit. a", "ust. 15 pkt 3 lit. b", "ust. 15 pkt 3 lit. c", "ust. 15 pkt 4", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 24", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 27", "ust. 2 pkt 28", "ust. 2 pkt 29", "ust. 2 pkt 3", "ust. 2 pkt 30", "ust. 2 pkt 31", "ust. 2 pkt 32", "ust. 2 pkt 33", "ust. 2 pkt 34", "ust. 2 pkt 35", "ust. 2 pkt 36", "ust. 2 pkt 37", "ust. 2 pkt 38", "ust. 2 pkt 39", "ust. 2 pkt 4", "ust. 2 pkt 40", "ust. 2 pkt 41", "ust. 2 pkt 42", "ust. 2 pkt 43", "ust. 2 pkt 44", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 8 lit. a", "ust. 2 pkt 8 lit. b", "ust. 2 pkt 9", "ust. 20", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 2", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 23", "ust. 24", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 26 pkt 4", "ust. 27", "ust. 28", "ust. 28 pkt 1", "ust. 28 pkt 1 lit. a", "ust. 28 pkt 1 lit. b", "ust. 28 pkt 1 lit. c", "ust. 28 pkt 1 lit. d", "ust. 28 pkt 2", "ust. 28 pkt 3", "ust. 28 pkt 4", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 29 pkt 3", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 30", "ust. 31", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 2", "ust. 32 pkt 3", "ust. 32 pkt 4", "ust. 32 pkt 5", "ust. 33", "ust. 33 pkt 1", "ust. 33 pkt 2", "ust. 34", "ust. 35", "ust. 36", "ust. 37", "ust. 37 pkt 1", "ust. 37 pkt 2", "ust. 37 pkt 3", "ust. 37 pkt 4", "ust. 38", "ust. 38 pkt 1", "ust. 38 pkt 2", "ust. 38 pkt 3", "ust. 39", "ust. 39 pkt 1", "ust. 39 pkt 2", "ust. 39 pkt 2 lit. a", "ust. 39 pkt 2 lit. b", "ust. 39 pkt 2 lit. c", "ust. 4", "ust. 40", "ust. 41", "ust. 41 pkt 1", "ust. 41 pkt 1 lit. a", "ust. 41 pkt 1 lit. b", "ust. 41 pkt 1 lit. c", "ust. 41 pkt 1 lit. d", "ust. 41 pkt 2", "ust. 41 pkt 3", "ust. 41 pkt 3 lit. a", "ust. 41 pkt 3 lit. b", "ust. 41 pkt 3 lit. c", "ust. 41 pkt 3 lit. d", "ust. 41 pkt 3 lit. e", "ust. 41 pkt 4", "ust. 41 pkt 5", "ust. 41 pkt 6", "ust. 41 pkt 7", "ust. 41 pkt 8", "ust. 42", "ust. 43", "ust. 43 pkt 1", "ust. 43 pkt 2", "ust. 43 pkt 3", "ust. 44", "ust. 44 pkt 1", "ust. 44 pkt 2", "ust. 44 pkt 3", "ust. 44 pkt 4", "ust. 44 pkt 5", "ust. 44 pkt 6", "ust. 44 pkt 7", "ust. 44 pkt 8", "ust. 44 pkt 9", "ust. 45", "ust. 46", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 50", "ust. 6", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .pkt⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .lit⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .ust⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩]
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

end PlLaw.Acts.DU_2013_1077
