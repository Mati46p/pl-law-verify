import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1964/59: Ustawa z dnia 25 lutego 1964 r. - Kodeks rodzinny i opiekuńczy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-02-20), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1964_59
open PlLaw

def act : Act where
  eli := "DU/1964/59"
  title := "Ustawa z dnia 25 lutego 1964 r. - Kodeks rodzinny i opiekuńczy."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 41", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 151", "art. 151 pkt 1", "art. 151 pkt 2", "art. 151 pkt 3", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 281", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 31 pkt 3", "art. 31 pkt 4", "art. 31 pkt 5", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 33 pkt 3", "art. 33 pkt 4", "art. 33 pkt 5", "art. 33 pkt 6", "art. 33 pkt 7", "art. 33 pkt 8", "art. 33 pkt 9", "art. 33 pkt 10", "art. 34", "art. 341", "art. 35", "art. 36", "art. 361", "art. 37", "art. 37 pkt 1", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 38", "art. 39", "art. 40", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 47", "art. 471", "art. 48", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 49 pkt 4", "art. 49 pkt 5", "art. 50", "art. 501", "art. 51", "art. 511", "art. 512", "art. 513", "art. 513 pkt 1", "art. 513 pkt 2", "art. 513 pkt 3", "art. 514", "art. 515", "art. 52", "art. 53", "art. 54", "art. 55", "art. 56", "art. 57", "art. 58", "art. 59", "art. 59 pkt 2", "art. 60", "art. 61", "art. 611", "art. 612", "art. 613", "art. 614", "art. 615", "art. 616", "art. 617", "art. 618", "art. 619", "art. 6110", "art. 6111", "art. 6112", "art. 6113", "art. 6114", "art. 6115", "art. 6116", "art. 62", "art. 63", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 701", "art. 71", "art. 72", "art. 73", "art. 74", "art. 75", "art. 751", "art. 76", "art. 77", "art. 78", "art. 79", "art. 80", "art. 81", "art. 811", "art. 82", "art. 83", "art. 84", "art. 85", "art. 86", "art. 87", "art. 88", "art. 89", "art. 891", "art. 90", "art. 901", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 961", "art. 97", "art. 98", "art. 98 pkt 1", "art. 98 pkt 2", "art. 99", "art. 991", "art. 992", "art. 992a", "art. 993", "art. 100", "art. 101", "art. 102", "art. 103", "art. 104", "art. 105", "art. 106", "art. 107", "art. 108", "art. 109", "art. 109 pkt 1", "art. 109 pkt 2", "art. 109 pkt 3", "art. 109 pkt 4", "art. 109 pkt 5", "art. 110", "art. 111", "art. 112", "art. 1121", "art. 1121 pkt 1", "art. 1121 pkt 2", "art. 1122", "art. 1123", "art. 1124", "art. 1125", "art. 1126", "art. 1127", "art. 1128", "art. 113", "art. 1131", "art. 1132", "art. 1132 pkt 1", "art. 1132 pkt 2", "art. 1132 pkt 3", "art. 1132 pkt 4", "art. 1132 pkt 5", "art. 1133", "art. 1134", "art. 1135", "art. 1136", "art. 114", "art. 1141", "art. 1142", "art. 115", "art. 116", "art. 117", "art. 1171", "art. 118", "art. 119", "art. 1191", "art. 1191a", "art. 1192", "art. 120", "art. 1201", "art. 121", "art. 1211", "art. 122", "art. 123", "art. 124", "art. 1241", "art. 125", "art. 1251", "art. 126", "art. 127", "art. 128", "art. 129", "art. 130", "art. 131", "art. 132", "art. 133", "art. 134", "art. 135", "art. 135 pkt 1", "art. 135 pkt 2", "art. 135 pkt 3", "art. 135 pkt 4", "art. 135 pkt 5", "art. 136", "art. 137", "art. 138", "art. 139", "art. 140", "art. 141", "art. 142", "art. 143", "art. 144", "art. 1441", "art. 145", "art. 146", "art. 147", "art. 148", "art. 149", "art. 149 pkt 1", "art. 149 pkt 2", "art. 149 pkt 3", "art. 149 pkt 4", "art. 150", "art. 152", "art. 153", "art. 154", "art. 155", "art. 156", "art. 157", "art. 158", "art. 159", "art. 159 pkt 1", "art. 159 pkt 2", "art. 160", "art. 161", "art. 162", "art. 163", "art. 164", "art. 165", "art. 166", "art. 167", "art. 168", "art. 169", "art. 170", "art. 171", "art. 172", "art. 173", "art. 174", "art. 175", "art. 176", "art. 177", "art. 178", "art. 179", "art. 180", "art. 181", "art. 182", "art. 183", "art. 184", "art. 184 pkt 1", "art. 184 pkt 2", "art. 184 pkt 3", "art. 8 ust. 2", "art. 43 ust. 2", "art. 95 ust. 3", "art. 165 ust. 2", "art. 180 ust. 2", "art. 109 ust. 2 pkt 5", "art. 109 ust. 2 pkt 1", "art. 121 ust. 3", "art. 118 ust. 2", "art. 162 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .art⟩, ⟨258, .art⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .pkt⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .art⟩, ⟨266, .art⟩, ⟨267, .art⟩, ⟨268, .art⟩, ⟨269, .art⟩, ⟨270, .art⟩, ⟨271, .art⟩, ⟨272, .art⟩, ⟨273, .art⟩, ⟨274, .pkt⟩, ⟨275, .pkt⟩, ⟨276, .art⟩, ⟨277, .art⟩, ⟨278, .art⟩, ⟨279, .art⟩, ⟨280, .art⟩, ⟨281, .art⟩, ⟨282, .art⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .art⟩, ⟨287, .art⟩, ⟨288, .art⟩, ⟨289, .art⟩, ⟨290, .art⟩, ⟨291, .art⟩, ⟨292, .art⟩, ⟨293, .art⟩, ⟨294, .art⟩, ⟨295, .art⟩, ⟨296, .art⟩, ⟨297, .art⟩, ⟨298, .art⟩, ⟨299, .art⟩, ⟨300, .art⟩, ⟨301, .pkt⟩, ⟨302, .pkt⟩, ⟨303, .pkt⟩]
  refs := [⟨9, 1⟩, ⟨5, 4⟩, ⟨8, 4⟩, ⟨164, 16⟩, ⟨86, 45⟩, ⟨66, 52⟩, ⟨66, 52⟩, ⟨66, 59⟩, ⟨58, 65⟩, ⟨105, 97⟩, ⟨105, 98⟩, ⟨106, 99⟩, ⟨106, 101⟩, ⟨133, 119⟩, ⟨134, 119⟩, ⟨115, 121⟩, ⟨116, 121⟩, ⟨126, 121⟩, ⟨127, 121⟩, ⟨137, 121⟩, ⟨140, 121⟩, ⟨115, 122⟩, ⟨116, 122⟩, ⟨126, 122⟩, ⟨127, 122⟩, ⟨137, 122⟩, ⟨140, 122⟩, ⟨132, 131⟩, ⟨134, 131⟩, ⟨134, 132⟩, ⟨141, 134⟩, ⟨141, 134⟩, ⟨143, 142⟩, ⟨151, 148⟩, ⟨167, 166⟩, ⟨173, 172⟩, ⟨155, 176⟩, ⟨155, 178⟩, ⟨155, 184⟩, ⟨155, 185⟩, ⟨264, 218⟩, ⟨227, 223⟩, ⟨227, 225⟩, ⟨227, 226⟩, ⟨164, 259⟩, ⟨164, 266⟩, ⟨164, 268⟩, ⟨164, 270⟩, ⟨164, 273⟩, ⟨164, 280⟩, ⟨164, 284⟩, ⟨164, 285⟩, ⟨164, 286⟩]
  repealed := [30, 42, 69, 107]
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨9, 304⟩, ⟨82, 305⟩, ⟨164, 306⟩, ⟨164, 307⟩, ⟨164, 308⟩, ⟨185, 309⟩, ⟨191, 310⟩, ⟨224, 311⟩, ⟨224, 311⟩, ⟨225, 312⟩, ⟨279, 313⟩]
-- usterka: art. 9 -> art. 8 § 2
-- usterka: art. 501 -> art. 43 § 2
-- usterka: art. 99 -> art. 95 § 3
-- usterka: art. 99 -> art. 165 § 2
-- usterka: art. 99 -> art. 180 § 2
-- usterka: art. 111 -> art. 109 § 2 pkt 5
-- usterka: art. 1123 -> art. 109 § 2 pkt 1
-- usterka: art. 1211 -> art. 121 § 3
-- usterka: art. 1211 -> art. 121 § 3
-- usterka: art. 122 -> art. 118 § 2
-- usterka: art. 163 -> art. 162 § 3

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1964_59
