import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2011/133: Rozporządzenie Ministra Środowiska z dnia 12 stycznia 2011 r. w sprawie obszarów specjalnej ochrony ptaków (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2011_133
open PlLaw

def act : Act where
  eli := "DU/2011/133"
  title := "Rozporządzenie Ministra Środowiska z dnia 12 stycznia 2011 r. w sprawie obszarów specjalnej ochrony ptaków"
  addrs := #["ust. 1", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 10", "ust. 2 pkt 100", "ust. 2 pkt 101", "ust. 2 pkt 102", "ust. 2 pkt 102 lit. a", "ust. 2 pkt 102 lit. b", "ust. 2 pkt 103", "ust. 2 pkt 104", "ust. 2 pkt 105", "ust. 2 pkt 105 lit. a", "ust. 2 pkt 105 lit. b", "ust. 2 pkt 105 lit. c", "ust. 2 pkt 106", "ust. 2 pkt 106 lit. a", "ust. 2 pkt 106 lit. b", "ust. 2 pkt 107", "ust. 2 pkt 108", "ust. 2 pkt 109", "ust. 2 pkt 11", "ust. 2 pkt 110", "ust. 2 pkt 111", "ust. 2 pkt 112", "ust. 2 pkt 112 lit. a", "ust. 2 pkt 112 lit. b", "ust. 2 pkt 113", "ust. 2 pkt 113 lit. a", "ust. 2 pkt 113 lit. b", "ust. 2 pkt 114", "ust. 2 pkt 115", "ust. 2 pkt 116", "ust. 2 pkt 117", "ust. 2 pkt 118", "ust. 2 pkt 119", "ust. 2 pkt 12", "ust. 2 pkt 120", "ust. 2 pkt 120 lit. a", "ust. 2 pkt 120 lit. b", "ust. 2 pkt 121", "ust. 2 pkt 121 lit. a", "ust. 2 pkt 121 lit. b", "ust. 2 pkt 122", "ust. 2 pkt 123", "ust. 2 pkt 123 lit. a", "ust. 2 pkt 123 lit. b", "ust. 2 pkt 124", "ust. 2 pkt 125", "ust. 2 pkt 126", "ust. 2 pkt 126 lit. a", "ust. 2 pkt 126 lit. b", "ust. 2 pkt 127", "ust. 2 pkt 128", "ust. 2 pkt 129", "ust. 2 pkt 13", "ust. 2 pkt 13 lit. a", "ust. 2 pkt 13 lit. b", "ust. 2 pkt 130", "ust. 2 pkt 131", "ust. 2 pkt 132", "ust. 2 pkt 133", "ust. 2 pkt 134", "ust. 2 pkt 135", "ust. 2 pkt 136", "ust. 2 pkt 137", "ust. 2 pkt 137 lit. a", "ust. 2 pkt 137 lit. b", "ust. 2 pkt 138", "ust. 2 pkt 138 lit. a", "ust. 2 pkt 138 lit. b", "ust. 2 pkt 138 lit. c", "ust. 2 pkt 139", "ust. 2 pkt 14", "ust. 2 pkt 14 lit. a", "ust. 2 pkt 14 lit. b", "ust. 2 pkt 140", "ust. 2 pkt 141", "ust. 2 pkt 142", "ust. 2 pkt 143", "ust. 2 pkt 144", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 20", "ust. 2 pkt 20 lit. a", "ust. 2 pkt 20 lit. b", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 23 lit. a", "ust. 2 pkt 23 lit. b", "ust. 2 pkt 24", "ust. 2 pkt 24 lit. a", "ust. 2 pkt 24 lit. b", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 26 lit. a", "ust. 2 pkt 26 lit. b", "ust. 2 pkt 27", "ust. 2 pkt 28", "ust. 2 pkt 29", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 30", "ust. 2 pkt 31", "ust. 2 pkt 32", "ust. 2 pkt 33", "ust. 2 pkt 34", "ust. 2 pkt 35", "ust. 2 pkt 36", "ust. 2 pkt 36 lit. a", "ust. 2 pkt 36 lit. b", "ust. 2 pkt 37", "ust. 2 pkt 38", "ust. 2 pkt 38 lit. a", "ust. 2 pkt 38 lit. b", "ust. 2 pkt 39", "ust. 2 pkt 39 lit. a", "ust. 2 pkt 39 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 40", "ust. 2 pkt 41", "ust. 2 pkt 41 lit. a", "ust. 2 pkt 41 lit. b", "ust. 2 pkt 42", "ust. 2 pkt 42 lit. a", "ust. 2 pkt 42 lit. b", "ust. 2 pkt 43", "ust. 2 pkt 44", "ust. 2 pkt 45", "ust. 2 pkt 45 lit. a", "ust. 2 pkt 45 lit. b", "ust. 2 pkt 46", "ust. 2 pkt 47", "ust. 2 pkt 48", "ust. 2 pkt 49", "ust. 2 pkt 5", "ust. 2 pkt 5 lit. a", "ust. 2 pkt 5 lit. b", "ust. 2 pkt 50", "ust. 2 pkt 50 lit. a", "ust. 2 pkt 50 lit. b", "ust. 2 pkt 51", "ust. 2 pkt 52", "ust. 2 pkt 53", "ust. 2 pkt 53 lit. a", "ust. 2 pkt 53 lit. b", "ust. 2 pkt 53 lit. c", "ust. 2 pkt 54", "ust. 2 pkt 55", "ust. 2 pkt 55 lit. a", "ust. 2 pkt 55 lit. b", "ust. 2 pkt 56", "ust. 2 pkt 56 lit. a", "ust. 2 pkt 56 lit. b", "ust. 2 pkt 57", "ust. 2 pkt 57 lit. a", "ust. 2 pkt 57 lit. b", "ust. 2 pkt 58", "ust. 2 pkt 58 lit. a", "ust. 2 pkt 58 lit. b", "ust. 2 pkt 58 lit. c", "ust. 2 pkt 59", "ust. 2 pkt 6", "ust. 2 pkt 60", "ust. 2 pkt 60 lit. a", "ust. 2 pkt 60 lit. b", "ust. 2 pkt 61", "ust. 2 pkt 62", "ust. 2 pkt 63", "ust. 2 pkt 64", "ust. 2 pkt 64 lit. a", "ust. 2 pkt 64 lit. b", "ust. 2 pkt 65", "ust. 2 pkt 66", "ust. 2 pkt 67", "ust. 2 pkt 68", "ust. 2 pkt 69", "ust. 2 pkt 7", "ust. 2 pkt 70", "ust. 2 pkt 71", "ust. 2 pkt 71 lit. a", "ust. 2 pkt 71 lit. b", "ust. 2 pkt 72", "ust. 2 pkt 73", "ust. 2 pkt 74", "ust. 2 pkt 75", "ust. 2 pkt 76", "ust. 2 pkt 77", "ust. 2 pkt 78", "ust. 2 pkt 79", "ust. 2 pkt 8", "ust. 2 pkt 8 lit. a", "ust. 2 pkt 8 lit. b", "ust. 2 pkt 80", "ust. 2 pkt 81", "ust. 2 pkt 82", "ust. 2 pkt 83", "ust. 2 pkt 84", "ust. 2 pkt 85", "ust. 2 pkt 86", "ust. 2 pkt 87", "ust. 2 pkt 87 lit. a", "ust. 2 pkt 87 lit. b", "ust. 2 pkt 88", "ust. 2 pkt 88 lit. a", "ust. 2 pkt 88 lit. b", "ust. 2 pkt 89", "ust. 2 pkt 9", "ust. 2 pkt 90", "ust. 2 pkt 91", "ust. 2 pkt 92", "ust. 2 pkt 92 lit. a", "ust. 2 pkt 92 lit. b", "ust. 2 pkt 93", "ust. 2 pkt 94", "ust. 2 pkt 95", "ust. 2 pkt 96", "ust. 2 pkt 97", "ust. 2 pkt 98", "ust. 2 pkt 99", "ust. 3", "ust. 4", "ust. 5", "ust. 6"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .pkt⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .lit⟩, ⟨222, .lit⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩]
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

end PlLaw.Acts.DU_2011_133
