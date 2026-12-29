import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/561: Rozporządzenie Prezesa Rady Ministrów z dnia 18 marca 2015 r. w sprawie określenia wzorów formularzy sprawozdawczych, objaśnień co do sposobu ich wypełniania oraz wzorów kwestionariuszy i ankiet statystycznych stosowanych w badaniach statystycznych ustalonych w programie badań statystycznych statystyki publicznej na rok 2015 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2015_561
open PlLaw

def act : Act where
  eli := "DU/2015/561"
  title := "Rozporządzenie Prezesa Rady Ministrów z dnia 18 marca 2015 r. w sprawie określenia wzorów formularzy sprawozdawczych, objaśnień co do sposobu ich wypełniania oraz wzorów kwestionariuszy i ankiet statystycznych stosowanych w badaniach statystycznych ustalonych w programie badań statystycznych statystyki publicznej na rok 2015"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 100", "ust. 1 pkt 101", "ust. 1 pkt 102", "ust. 1 pkt 103", "ust. 1 pkt 104", "ust. 1 pkt 105", "ust. 1 pkt 106", "ust. 1 pkt 107", "ust. 1 pkt 108", "ust. 1 pkt 109", "ust. 1 pkt 11", "ust. 1 pkt 110", "ust. 1 pkt 111", "ust. 1 pkt 112", "ust. 1 pkt 113", "ust. 1 pkt 114", "ust. 1 pkt 115", "ust. 1 pkt 116", "ust. 1 pkt 117", "ust. 1 pkt 118", "ust. 1 pkt 119", "ust. 1 pkt 12", "ust. 1 pkt 120", "ust. 1 pkt 121", "ust. 1 pkt 122", "ust. 1 pkt 123", "ust. 1 pkt 124", "ust. 1 pkt 125", "ust. 1 pkt 126", "ust. 1 pkt 127", "ust. 1 pkt 128", "ust. 1 pkt 129", "ust. 1 pkt 13", "ust. 1 pkt 130", "ust. 1 pkt 131", "ust. 1 pkt 132", "ust. 1 pkt 133", "ust. 1 pkt 134", "ust. 1 pkt 135", "ust. 1 pkt 136", "ust. 1 pkt 137", "ust. 1 pkt 138", "ust. 1 pkt 139", "ust. 1 pkt 14", "ust. 1 pkt 140", "ust. 1 pkt 141", "ust. 1 pkt 142", "ust. 1 pkt 143", "ust. 1 pkt 144", "ust. 1 pkt 145", "ust. 1 pkt 146", "ust. 1 pkt 147", "ust. 1 pkt 148", "ust. 1 pkt 149", "ust. 1 pkt 15", "ust. 1 pkt 150", "ust. 1 pkt 151", "ust. 1 pkt 152", "ust. 1 pkt 153", "ust. 1 pkt 154", "ust. 1 pkt 155", "ust. 1 pkt 156", "ust. 1 pkt 157", "ust. 1 pkt 158", "ust. 1 pkt 159", "ust. 1 pkt 16", "ust. 1 pkt 160", "ust. 1 pkt 161", "ust. 1 pkt 162", "ust. 1 pkt 163", "ust. 1 pkt 164", "ust. 1 pkt 165", "ust. 1 pkt 166", "ust. 1 pkt 167", "ust. 1 pkt 168", "ust. 1 pkt 169", "ust. 1 pkt 17", "ust. 1 pkt 170", "ust. 1 pkt 171", "ust. 1 pkt 172", "ust. 1 pkt 18", "ust. 1 pkt 19", "ust. 1 pkt 2", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 22", "ust. 1 pkt 23", "ust. 1 pkt 24", "ust. 1 pkt 25", "ust. 1 pkt 26", "ust. 1 pkt 27", "ust. 1 pkt 28", "ust. 1 pkt 29", "ust. 1 pkt 3", "ust. 1 pkt 30", "ust. 1 pkt 31", "ust. 1 pkt 32", "ust. 1 pkt 33", "ust. 1 pkt 34", "ust. 1 pkt 35", "ust. 1 pkt 36", "ust. 1 pkt 37", "ust. 1 pkt 38", "ust. 1 pkt 39", "ust. 1 pkt 4", "ust. 1 pkt 40", "ust. 1 pkt 41", "ust. 1 pkt 42", "ust. 1 pkt 43", "ust. 1 pkt 44", "ust. 1 pkt 45", "ust. 1 pkt 46", "ust. 1 pkt 47", "ust. 1 pkt 48", "ust. 1 pkt 49", "ust. 1 pkt 5", "ust. 1 pkt 50", "ust. 1 pkt 51", "ust. 1 pkt 52", "ust. 1 pkt 53", "ust. 1 pkt 54", "ust. 1 pkt 55", "ust. 1 pkt 56", "ust. 1 pkt 57", "ust. 1 pkt 58", "ust. 1 pkt 59", "ust. 1 pkt 6", "ust. 1 pkt 60", "ust. 1 pkt 61", "ust. 1 pkt 62", "ust. 1 pkt 63", "ust. 1 pkt 64", "ust. 1 pkt 65", "ust. 1 pkt 66", "ust. 1 pkt 67", "ust. 1 pkt 68", "ust. 1 pkt 69", "ust. 1 pkt 7", "ust. 1 pkt 70", "ust. 1 pkt 71", "ust. 1 pkt 72", "ust. 1 pkt 73", "ust. 1 pkt 74", "ust. 1 pkt 75", "ust. 1 pkt 76", "ust. 1 pkt 77", "ust. 1 pkt 78", "ust. 1 pkt 79", "ust. 1 pkt 8", "ust. 1 pkt 80", "ust. 1 pkt 81", "ust. 1 pkt 82", "ust. 1 pkt 83", "ust. 1 pkt 84", "ust. 1 pkt 85", "ust. 1 pkt 86", "ust. 1 pkt 87", "ust. 1 pkt 88", "ust. 1 pkt 89", "ust. 1 pkt 9", "ust. 1 pkt 90", "ust. 1 pkt 91", "ust. 1 pkt 92", "ust. 1 pkt 93", "ust. 1 pkt 94", "ust. 1 pkt 95", "ust. 1 pkt 96", "ust. 1 pkt 97", "ust. 1 pkt 98", "ust. 1 pkt 99", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 19", "ust. 2 pkt 2", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 24", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 27", "ust. 2 pkt 28", "ust. 2 pkt 29", "ust. 2 pkt 3", "ust. 2 pkt 30", "ust. 2 pkt 31", "ust. 2 pkt 32", "ust. 2 pkt 33", "ust. 2 pkt 34", "ust. 2 pkt 35", "ust. 2 pkt 36", "ust. 2 pkt 37", "ust. 2 pkt 38", "ust. 2 pkt 39", "ust. 2 pkt 4", "ust. 2 pkt 40", "ust. 2 pkt 41", "ust. 2 pkt 42", "ust. 2 pkt 43", "ust. 2 pkt 44", "ust. 2 pkt 45", "ust. 2 pkt 46", "ust. 2 pkt 47", "ust. 2 pkt 48", "ust. 2 pkt 49", "ust. 2 pkt 5", "ust. 2 pkt 50", "ust. 2 pkt 51", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 10", "ust. 3 pkt 11", "ust. 3 pkt 12", "ust. 3 pkt 13", "ust. 3 pkt 14", "ust. 3 pkt 15", "ust. 3 pkt 16", "ust. 3 pkt 17", "ust. 3 pkt 18", "ust. 3 pkt 19", "ust. 3 pkt 2", "ust. 3 pkt 20", "ust. 3 pkt 21", "ust. 3 pkt 22", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .ust⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .ust⟩]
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

end PlLaw.Acts.DU_2015_561
