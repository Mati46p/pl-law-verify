import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2003/401: Rozporządzenie Ministra Infrastruktury z dnia 6 lutego 2003 r. w sprawie bezpieczeństwa i higieny pracy podczas wykonywania robót budowlanych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2003_401
open PlLaw

def act : Act where
  eli := "DU/2003/401"
  title := "Rozporządzenie Ministra Infrastruktury z dnia 6 lutego 2003 r. w sprawie bezpieczeństwa i higieny pracy podczas wykonywania robót budowlanych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 10", "ust. 100", "ust. 101", "ust. 102", "ust. 103", "ust. 103 pkt 1", "ust. 103 pkt 2", "ust. 103 pkt 3", "ust. 104", "ust. 105", "ust. 106", "ust. 107", "ust. 108", "ust. 109", "ust. 11", "ust. 110", "ust. 111", "ust. 112", "ust. 112 pkt 1", "ust. 112 pkt 2", "ust. 112 pkt 3", "ust. 112 pkt 4", "ust. 112 pkt 5", "ust. 112 pkt 6", "ust. 113", "ust. 114", "ust. 115", "ust. 116", "ust. 117", "ust. 118", "ust. 119", "ust. 12", "ust. 120", "ust. 121", "ust. 122", "ust. 123", "ust. 123 pkt 1", "ust. 123 pkt 2", "ust. 123 pkt 3", "ust. 124", "ust. 125", "ust. 126", "ust. 127", "ust. 128", "ust. 129", "ust. 13", "ust. 130", "ust. 131", "ust. 132", "ust. 133", "ust. 134", "ust. 135", "ust. 136", "ust. 137", "ust. 138", "ust. 139", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 3", "ust. 140", "ust. 141", "ust. 142", "ust. 143", "ust. 144", "ust. 145", "ust. 146", "ust. 147", "ust. 148", "ust. 148 pkt 1", "ust. 148 pkt 2", "ust. 148 pkt 3", "ust. 149", "ust. 149 pkt 1", "ust. 149 pkt 2", "ust. 149 pkt 3", "ust. 149 pkt 4", "ust. 149 pkt 5", "ust. 15", "ust. 150", "ust. 151", "ust. 152", "ust. 153", "ust. 154", "ust. 154 pkt 1", "ust. 154 pkt 2", "ust. 155", "ust. 156", "ust. 157", "ust. 158", "ust. 159", "ust. 16", "ust. 160", "ust. 161", "ust. 162", "ust. 163", "ust. 164", "ust. 165", "ust. 166", "ust. 167", "ust. 168", "ust. 169", "ust. 17", "ust. 170", "ust. 171", "ust. 172", "ust. 173", "ust. 174", "ust. 175", "ust. 176", "ust. 177", "ust. 177 pkt 1", "ust. 177 pkt 2", "ust. 178", "ust. 179", "ust. 18", "ust. 180", "ust. 181", "ust. 182", "ust. 183", "ust. 184", "ust. 184 pkt 1", "ust. 184 pkt 2", "ust. 184 pkt 3", "ust. 185", "ust. 186", "ust. 187", "ust. 188", "ust. 189", "ust. 19", "ust. 190", "ust. 191", "ust. 192", "ust. 193", "ust. 194", "ust. 195", "ust. 196", "ust. 197", "ust. 198", "ust. 199", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 20", "ust. 200", "ust. 200 pkt 1", "ust. 200 pkt 2", "ust. 200 pkt 3", "ust. 201", "ust. 202", "ust. 203", "ust. 204", "ust. 205", "ust. 206", "ust. 207", "ust. 208", "ust. 209", "ust. 21", "ust. 210", "ust. 211", "ust. 212", "ust. 213", "ust. 214", "ust. 215", "ust. 216", "ust. 217", "ust. 218", "ust. 218 pkt 1", "ust. 218 pkt 2", "ust. 218 pkt 3", "ust. 218 pkt 4", "ust. 219", "ust. 22", "ust. 220", "ust. 221", "ust. 222", "ust. 223", "ust. 224", "ust. 225", "ust. 226", "ust. 227", "ust. 228", "ust. 229", "ust. 23", "ust. 230", "ust. 231", "ust. 232", "ust. 233", "ust. 234", "ust. 235", "ust. 236", "ust. 237", "ust. 238", "ust. 239", "ust. 24", "ust. 240", "ust. 241", "ust. 242", "ust. 243", "ust. 244", "ust. 245", "ust. 246", "ust. 247", "ust. 248", "ust. 249", "ust. 25", "ust. 250", "ust. 251", "ust. 252", "ust. 253", "ust. 254", "ust. 255", "ust. 256", "ust. 257", "ust. 258", "ust. 259", "ust. 26", "ust. 260", "ust. 261", "ust. 262", "ust. 263", "ust. 264", "ust. 265", "ust. 266", "ust. 266 pkt 1", "ust. 266 pkt 2", "ust. 267", "ust. 27", "ust. 28", "ust. 29", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 30", "ust. 31", "ust. 32", "ust. 33", "ust. 34", "ust. 35", "ust. 36", "ust. 37", "ust. 38", "ust. 39", "ust. 4", "ust. 40", "ust. 41", "ust. 42", "ust. 43", "ust. 44", "ust. 45", "ust. 46", "ust. 47", "ust. 48", "ust. 49", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 50", "ust. 51", "ust. 52", "ust. 53", "ust. 54", "ust. 55", "ust. 56", "ust. 57", "ust. 58", "ust. 58 pkt 1", "ust. 58 pkt 2", "ust. 58 pkt 3", "ust. 59", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 60", "ust. 61", "ust. 62", "ust. 63", "ust. 64", "ust. 65", "ust. 66", "ust. 67", "ust. 68", "ust. 69", "ust. 7", "ust. 70", "ust. 71", "ust. 72", "ust. 73", "ust. 74", "ust. 75", "ust. 76", "ust. 77", "ust. 78", "ust. 79", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 8 pkt 5", "ust. 8 pkt 6", "ust. 8 pkt 7", "ust. 8 pkt 8", "ust. 80", "ust. 81", "ust. 82", "ust. 83", "ust. 84", "ust. 85", "ust. 86", "ust. 87", "ust. 88", "ust. 89", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 90", "ust. 90 pkt 1", "ust. 90 pkt 2", "ust. 90 pkt 3", "ust. 90 pkt 4", "ust. 90 pkt 5", "ust. 90 pkt 6", "ust. 90 pkt 7", "ust. 91", "ust. 92", "ust. 93", "ust. 94", "ust. 95", "ust. 96", "ust. 97", "ust. 98", "ust. 99"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .ust⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .ust⟩, ⟨255, .ust⟩, ⟨256, .ust⟩, ⟨257, .ust⟩, ⟨258, .ust⟩, ⟨259, .ust⟩, ⟨260, .ust⟩, ⟨261, .ust⟩, ⟨262, .ust⟩, ⟨263, .ust⟩, ⟨264, .ust⟩, ⟨265, .ust⟩, ⟨266, .ust⟩, ⟨267, .ust⟩, ⟨268, .ust⟩, ⟨269, .ust⟩, ⟨270, .pkt⟩, ⟨271, .pkt⟩, ⟨272, .pkt⟩, ⟨273, .pkt⟩, ⟨274, .ust⟩, ⟨275, .ust⟩, ⟨276, .ust⟩, ⟨277, .ust⟩, ⟨278, .ust⟩, ⟨279, .ust⟩, ⟨280, .ust⟩, ⟨281, .ust⟩, ⟨282, .ust⟩, ⟨283, .pkt⟩, ⟨284, .pkt⟩, ⟨285, .pkt⟩, ⟨286, .ust⟩, ⟨287, .ust⟩, ⟨288, .pkt⟩, ⟨289, .pkt⟩, ⟨290, .pkt⟩, ⟨291, .ust⟩, ⟨292, .ust⟩, ⟨293, .ust⟩, ⟨294, .ust⟩, ⟨295, .ust⟩, ⟨296, .ust⟩, ⟨297, .ust⟩, ⟨298, .ust⟩, ⟨299, .ust⟩, ⟨300, .ust⟩, ⟨301, .ust⟩, ⟨302, .ust⟩, ⟨303, .ust⟩, ⟨304, .ust⟩, ⟨305, .ust⟩, ⟨306, .ust⟩, ⟨307, .ust⟩, ⟨308, .ust⟩, ⟨309, .ust⟩, ⟨310, .ust⟩, ⟨311, .ust⟩, ⟨312, .ust⟩, ⟨313, .pkt⟩, ⟨314, .pkt⟩, ⟨315, .pkt⟩, ⟨316, .pkt⟩, ⟨317, .pkt⟩, ⟨318, .pkt⟩, ⟨319, .pkt⟩, ⟨320, .pkt⟩, ⟨321, .ust⟩, ⟨322, .ust⟩, ⟨323, .ust⟩, ⟨324, .ust⟩, ⟨325, .ust⟩, ⟨326, .ust⟩, ⟨327, .ust⟩, ⟨328, .ust⟩, ⟨329, .ust⟩, ⟨330, .ust⟩, ⟨331, .ust⟩, ⟨332, .pkt⟩, ⟨333, .pkt⟩, ⟨334, .ust⟩, ⟨335, .pkt⟩, ⟨336, .pkt⟩, ⟨337, .pkt⟩, ⟨338, .pkt⟩, ⟨339, .pkt⟩, ⟨340, .pkt⟩, ⟨341, .pkt⟩, ⟨342, .ust⟩, ⟨343, .ust⟩, ⟨344, .ust⟩, ⟨345, .ust⟩, ⟨346, .ust⟩, ⟨347, .ust⟩, ⟨348, .ust⟩, ⟨349, .ust⟩, ⟨350, .ust⟩]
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

end PlLaw.Acts.DU_2003_401
