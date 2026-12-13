import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/664: Rozporządzenie Ministra Transportu, Budownictwa i Gospodarki Morskiej z dnia 3 czerwca 2013 r. w sprawie świadectw kwalifikacji (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2013_664
open PlLaw

def act : Act where
  eli := "DU/2013/664"
  title := "Rozporządzenie Ministra Transportu, Budownictwa i Gospodarki Morskiej z dnia 3 czerwca 2013 r. w sprawie świadectw kwalifikacji"
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 10", "pkt 11", "pkt 12", "pkt 13", "pkt 2", "pkt 2 lit. a", "pkt 2 lit. b", "pkt 2 lit. c", "pkt 2 lit. d", "pkt 2 lit. e", "pkt 2 lit. f", "pkt 2 lit. g", "pkt 2 lit. h", "pkt 2 lit. i", "pkt 2 lit. j", "pkt 2 lit. k", "pkt 2 lit. l", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 3 lit. e", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 4 lit. c", "pkt 4 lit. d", "pkt 4 lit. e", "pkt 5", "pkt 6", "pkt 7", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 4 lit. a", "ust. 1 pkt 4 lit. b", "ust. 1 pkt 4 lit. c", "ust. 1 pkt 4 lit. d", "ust. 1 pkt 4 lit. e", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 5", "ust. 14 pkt 6", "ust. 14 pkt 7", "ust. 14 pkt 8", "ust. 15", "ust. 16", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 18", "ust. 19", "ust. 2", "ust. 20", "ust. 21", "ust. 21 pkt 1", "ust. 21 pkt 2", "ust. 21 pkt 2 lit. a", "ust. 21 pkt 2 lit. b", "ust. 21 pkt 2 lit. c", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 10", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 26 pkt 4", "ust. 26 pkt 5", "ust. 26 pkt 6", "ust. 26 pkt 7", "ust. 26 pkt 8", "ust. 26 pkt 9", "ust. 27", "ust. 28", "ust. 29", "ust. 29 pkt 1", "ust. 29 pkt 2", "ust. 29 pkt 2 lit. a", "ust. 29 pkt 2 lit. b", "ust. 29 pkt 3", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 30", "ust. 31", "ust. 32", "ust. 32 pkt 1", "ust. 32 pkt 1 lit. a", "ust. 32 pkt 1 lit. b", "ust. 32 pkt 1 lit. c", "ust. 32 pkt 2", "ust. 32 pkt 3", "ust. 32 pkt 4", "ust. 32 pkt 5", "ust. 32 pkt 6", "ust. 32 pkt 6 lit. a", "ust. 32 pkt 6 lit. b", "ust. 32 pkt 6 lit. c", "ust. 32 pkt 6 lit. d", "ust. 32 pkt 7", "ust. 33", "ust. 33 pkt 1", "ust. 33 pkt 2", "ust. 33 pkt 3", "ust. 34", "ust. 34 pkt 1", "ust. 34 pkt 1 lit. a", "ust. 34 pkt 1 lit. b", "ust. 34 pkt 1 lit. c", "ust. 34 pkt 1 lit. d", "ust. 34 pkt 1 lit. e", "ust. 34 pkt 2", "ust. 34 pkt 3", "ust. 35", "ust. 36", "ust. 36 pkt 1", "ust. 36 pkt 1 lit. a", "ust. 36 pkt 1 lit. b", "ust. 36 pkt 1 lit. c", "ust. 36 pkt 1 lit. d", "ust. 36 pkt 2", "ust. 36 pkt 3", "ust. 36 pkt 3 lit. a", "ust. 36 pkt 3 lit. b", "ust. 36 pkt 3 lit. c", "ust. 36 pkt 3 lit. d", "ust. 36 pkt 3 lit. e", "ust. 36 pkt 4", "ust. 36 pkt 5", "ust. 36 pkt 6", "ust. 36 pkt 7", "ust. 36 pkt 8", "ust. 37", "ust. 38", "ust. 38 pkt 1", "ust. 38 pkt 2", "ust. 38 pkt 3", "ust. 39", "ust. 39 pkt 1", "ust. 39 pkt 2", "ust. 39 pkt 3", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 40", "ust. 40 pkt 1", "ust. 40 pkt 2", "ust. 40 pkt 3", "ust. 41", "ust. 41 pkt 1", "ust. 41 pkt 2", "ust. 41 pkt 2 lit. a", "ust. 41 pkt 2 lit. b", "ust. 41 pkt 2 lit. c", "ust. 42", "ust. 43", "ust. 44", "ust. 44 pkt 1", "ust. 44 pkt 1 lit. a", "ust. 44 pkt 1 lit. b", "ust. 44 pkt 2", "ust. 44 pkt 2 lit. a", "ust. 44 pkt 2 lit. b", "ust. 44 pkt 2 lit. c", "ust. 44 pkt 2 lit. d", "ust. 44 pkt 2 lit. e", "ust. 44 pkt 2 lit. f", "ust. 44 pkt 2 lit. g", "ust. 44 pkt 2 lit. h", "ust. 44 pkt 2 lit. i", "ust. 44 pkt 2 lit. j", "ust. 44 pkt 2 lit. k", "ust. 44 pkt 2 lit. l", "ust. 44 pkt 2 lit. m", "ust. 44 pkt 3", "ust. 44 pkt 4", "ust. 44 pkt 5", "ust. 44 pkt 6", "ust. 44 pkt 7", "ust. 44 pkt 7 lit. a", "ust. 44 pkt 7 lit. b", "ust. 44 pkt 7 lit. c", "ust. 44 pkt 7 lit. d", "ust. 44 pkt 7 lit. e", "ust. 44 pkt 7 lit. f", "ust. 45", "ust. 45 pkt 1", "ust. 45 pkt 2", "ust. 45 pkt 3", "ust. 45 pkt 4", "ust. 45 pkt 5", "ust. 46", "ust. 46 pkt 1", "ust. 46 pkt 2", "ust. 46 pkt 3", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 5 pkt 7", "ust. 5 pkt 8", "ust. 50", "ust. 51", "ust. 52", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 8", "ust. 9"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .pkt⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .pkt⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .lit⟩, ⟨221, .lit⟩, ⟨222, .lit⟩, ⟨223, .lit⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .ust⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .ust⟩]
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

end PlLaw.Acts.DU_2013_664
