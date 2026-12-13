import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1999/930: Ustawa z dnia 10 września 1999 r. Kodeks karny skarbowy. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-04-10), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1999_930
open PlLaw

def act : Act where
  eli := "DU/1999/930"
  title := "Ustawa z dnia 10 września 1999 r. Kodeks karny skarbowy."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16a", "art. 16b", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 21", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 22 pkt 4", "art. 22 pkt 4a", "art. 22 pkt 5", "art. 22 pkt 6", "art. 22 pkt 7", "art. 22 pkt 8", "art. 22 pkt 8 lit. a", "art. 22 pkt 8 lit. b", "art. 22 pkt 8 lit. c", "art. 23", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 26", "art. 27", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3", "art. 29 pkt 4", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 36 pkt 3", "art. 36 pkt 4", "art. 37", "art. 37 pkt 1", "art. 37 pkt 1a", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 37 pkt 5", "art. 37 pkt 6", "art. 37 pkt 7", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 39", "art. 40", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41a", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 43 pkt 3", "art. 43 pkt 4", "art. 43 pkt 5", "art. 43a", "art. 44", "art. 44 pkt 1", "art. 44 pkt 2", "art. 45", "art. 46", "art. 47", "art. 47 pkt 1", "art. 47 pkt 2", "art. 47 pkt 3", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 53 pkt 1", "art. 53 pkt 2", "art. 53 pkt 3", "art. 53 pkt 4", "art. 53 pkt 5", "art. 54", "art. 55", "art. 56", "art. 56a", "art. 56a pkt 1", "art. 56a pkt 2", "art. 56a pkt 2a", "art. 56a pkt 3", "art. 56b", "art. 56c", "art. 56d", "art. 56d pkt 1", "art. 56d pkt 2", "art. 56e", "art. 56f", "art. 57", "art. 57a", "art. 57b", "art. 57c", "art. 58", "art. 59", "art. 60", "art. 61", "art. 61a", "art. 62", "art. 63", "art. 63a", "art. 64", "art. 65", "art. 66", "art. 67", "art. 67a", "art. 68", "art. 69", "art. 69a", "art. 69b", "art. 69c", "art. 70", "art. 71", "art. 72", "art. 73", "art. 73a", "art. 74", "art. 75", "art. 75a", "art. 75b", "art. 75c", "art. 76", "art. 76a", "art. 76b", "art. 77", "art. 78", "art. 79", "art. 80", "art. 80a", "art. 80b", "art. 80c", "art. 80c pkt 1", "art. 80c pkt 2", "art. 80c pkt 3", "art. 80c pkt 4", "art. 80ca", "art. 80cb", "art. 80cb pkt 1", "art. 80cb pkt 2", "art. 80cb pkt 3", "art. 80cb pkt 4", "art. 80d", "art. 80e", "art. 80f", "art. 80f pkt 1", "art. 80f pkt 2", "art. 80f pkt 3", "art. 80f pkt 4", "art. 80g", "art. 80h", "art. 80i", "art. 81", "art. 81 pkt 1", "art. 81 pkt 2", "art. 81 pkt 3", "art. 82", "art. 83", "art. 84", "art. 85", "art. 86", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99", "art. 100", "art. 101", "art. 102", "art. 102 pkt 1", "art. 102 pkt 2", "art. 102 pkt 3", "art. 102 pkt 4", "art. 102 pkt 5", "art. 102 pkt 6", "art. 103", "art. 104", "art. 105", "art. 106", "art. 106a", "art. 106b", "art. 106c", "art. 106d", "art. 106e", "art. 106f", "art. 106g", "art. 106h", "art. 106i", "art. 106j", "art. 106k", "art. 106l", "art. 107", "art. 107a", "art. 107b", "art. 107c", "art. 107d", "art. 108", "art. 109", "art. 110", "art. 110a", "art. 110b", "art. 111", "art. 113", "art. 113 pkt 1", "art. 113 pkt 2", "art. 114", "art. 114a", "art. 114b", "art. 114c", "art. 114c pkt 1", "art. 114c pkt 2", "art. 115", "art. 115 pkt 1", "art. 115 pkt 2", "art. 116", "art. 116a", "art. 117", "art. 117 pkt 1", "art. 117 pkt 2", "art. 117 pkt 3", "art. 117 pkt 4", "art. 118", "art. 118 pkt 1", "art. 118 pkt 2", "art. 118 pkt 3", "art. 118 pkt 4", "art. 118 pkt 5", "art. 118 pkt 6", "art. 118a", "art. 119", "art. 120", "art. 121", "art. 122", "art. 122 pkt 1", "art. 122 pkt 2", "art. 122 pkt 3", "art. 122a", "art. 123", "art. 124", "art. 125", "art. 126", "art. 127", "art. 128", "art. 129", "art. 129a", "art. 130", "art. 131", "art. 132", "art. 132a", "art. 133", "art. 133 pkt 1", "art. 133 pkt 2", "art. 133 pkt 3", "art. 134", "art. 134 pkt 2", "art. 134 pkt 3", "art. 134 pkt 4", "art. 134 pkt 5", "art. 134a", "art. 135", "art. 136", "art. 137", "art. 137 pkt 1", "art. 137 pkt 2", "art. 137 pkt 3", "art. 137 pkt 4", "art. 138", "art. 138 pkt 1", "art. 138 pkt 2", "art. 139", "art. 140", "art. 141", "art. 142", "art. 143", "art. 143 pkt 1", "art. 143 pkt 2", "art. 143 pkt 3", "art. 143a", "art. 144", "art. 145", "art. 145 pkt 1", "art. 145 pkt 2", "art. 145 pkt 3", "art. 145 pkt 4", "art. 145 pkt 5", "art. 146", "art. 146 pkt 1", "art. 146 pkt 2", "art. 146 pkt 3", "art. 147", "art. 148", "art. 149", "art. 149 pkt 1", "art. 149 pkt 2", "art. 150", "art. 151", "art. 151a", "art. 151a pkt 1", "art. 151a pkt 2", "art. 151a pkt 3", "art. 151a pkt 4", "art. 151b", "art. 151c", "art. 152", "art. 153", "art. 153a", "art. 154", "art. 154a", "art. 155", "art. 156", "art. 156 pkt 1", "art. 156 pkt 2", "art. 157", "art. 158", "art. 159", "art. 160", "art. 161", "art. 161a", "art. 162", "art. 163", "art. 163a", "art. 164", "art. 165", "art. 166", "art. 167", "art. 167a", "art. 168", "art. 169", "art. 170", "art. 171", "art. 171 pkt 1", "art. 171 pkt 2", "art. 172", "art. 173", "art. 173 pkt 1", "art. 173 pkt 2", "art. 174", "art. 175", "art. 176", "art. 177", "art. 178", "art. 179", "art. 179a", "art. 180", "art. 180a", "art. 181", "art. 182", "art. 183", "art. 184", "art. 185", "art. 186", "art. 186 pkt 1", "art. 186 pkt 2", "art. 187", "art. 188", "art. 189", "art. 190", "art. 191", "art. 191 pkt 1", "art. 191 pkt 2", "art. 191 pkt 3", "art. 191 pkt 4", "art. 191 pkt 5", "art. 191 pkt 6", "art. 191 pkt 7", "art. 191 pkt 8", "art. 191 pkt 9", "art. 191 pkt 10", "art. 191 pkt 11", "art. 191 pkt 12", "art. 191 pkt 13", "art. 191 pkt 14", "art. 191 pkt 15", "art. 191 pkt 16", "art. 191 pkt 17", "art. 191 pkt 18", "art. 191 pkt 19", "art. 191 pkt 20", "art. 106f ust. 2", "art. 22 ust. 2 pkt 2", "art. 38 ust. 2", "art. 37 ust. 2", "art. 38 ust. 3", "art. 22 ust. 2 pkt 5", "art. 62 ust. 2", "art. 22 ust. 3 pkt 5", "art. 54 ust. 3", "art. 55 ust. 3", "art. 56 ust. 3", "art. 63 ust. 7", "art. 63a ust. 3", "art. 64 ust. 7", "art. 66 ust. 2", "art. 67 ust. 4", "art. 68 ust. 3", "art. 69a ust. 2", "art. 69b ust. 2", "art. 69c ust. 2", "art. 73a ust. 3", "art. 88 ust. 3", "art. 90 ust. 3", "art. 107a ust. 2", "art. 65 ust. 4", "art. 91 ust. 4", "art. 106d ust. 2", "art. 53 ust. 32", "art. 53 ust. 36", "art. 134 pkt 1", "art. 54 ust. 2", "art. 55 ust. 2", "art. 56 ust. 2", "art. 69 ust. 2", "art. 134 ust. 1a", "art. 137 ust. 3", "art. 137 ust. 2 pkt 2", "art. 151a ust. 2 pkt 2", "art. 24 ust. 5", "art. 33 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .art⟩, ⟨262, .art⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .art⟩, ⟨266, .pkt⟩, ⟨267, .pkt⟩, ⟨268, .art⟩, ⟨269, .art⟩, ⟨270, .art⟩, ⟨271, .pkt⟩, ⟨272, .pkt⟩, ⟨273, .pkt⟩, ⟨274, .pkt⟩, ⟨275, .art⟩, ⟨276, .pkt⟩, ⟨277, .pkt⟩, ⟨278, .pkt⟩, ⟨279, .pkt⟩, ⟨280, .pkt⟩, ⟨281, .pkt⟩, ⟨282, .art⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .art⟩, ⟨287, .pkt⟩, ⟨288, .pkt⟩, ⟨289, .pkt⟩, ⟨290, .art⟩, ⟨291, .art⟩, ⟨292, .art⟩, ⟨293, .art⟩, ⟨294, .art⟩, ⟨295, .art⟩, ⟨296, .art⟩, ⟨297, .art⟩, ⟨298, .art⟩, ⟨299, .art⟩, ⟨300, .art⟩, ⟨301, .art⟩, ⟨302, .art⟩, ⟨303, .art⟩, ⟨304, .pkt⟩, ⟨305, .pkt⟩, ⟨306, .pkt⟩, ⟨307, .art⟩, ⟨308, .pkt⟩, ⟨309, .pkt⟩, ⟨310, .pkt⟩, ⟨311, .pkt⟩, ⟨312, .art⟩, ⟨313, .art⟩, ⟨314, .art⟩, ⟨315, .art⟩, ⟨316, .pkt⟩, ⟨317, .pkt⟩, ⟨318, .pkt⟩, ⟨319, .pkt⟩, ⟨320, .art⟩, ⟨321, .pkt⟩, ⟨322, .pkt⟩, ⟨323, .art⟩, ⟨324, .art⟩, ⟨325, .art⟩, ⟨326, .art⟩, ⟨327, .art⟩, ⟨328, .pkt⟩, ⟨329, .pkt⟩, ⟨330, .pkt⟩, ⟨331, .art⟩, ⟨332, .art⟩, ⟨333, .art⟩, ⟨334, .pkt⟩, ⟨335, .pkt⟩, ⟨336, .pkt⟩, ⟨337, .pkt⟩, ⟨338, .pkt⟩, ⟨339, .art⟩, ⟨340, .pkt⟩, ⟨341, .pkt⟩, ⟨342, .pkt⟩, ⟨343, .art⟩, ⟨344, .art⟩, ⟨345, .art⟩, ⟨346, .pkt⟩, ⟨347, .pkt⟩, ⟨348, .art⟩, ⟨349, .art⟩, ⟨350, .art⟩, ⟨351, .pkt⟩, ⟨352, .pkt⟩, ⟨353, .pkt⟩, ⟨354, .pkt⟩, ⟨355, .art⟩, ⟨356, .art⟩, ⟨357, .art⟩, ⟨358, .art⟩, ⟨359, .art⟩, ⟨360, .art⟩, ⟨361, .art⟩, ⟨362, .art⟩, ⟨363, .art⟩, ⟨364, .pkt⟩, ⟨365, .pkt⟩, ⟨366, .art⟩, ⟨367, .art⟩, ⟨368, .art⟩, ⟨369, .art⟩, ⟨370, .art⟩, ⟨371, .art⟩, ⟨372, .art⟩, ⟨373, .art⟩, ⟨374, .art⟩, ⟨375, .art⟩, ⟨376, .art⟩, ⟨377, .art⟩, ⟨378, .art⟩, ⟨379, .art⟩, ⟨380, .art⟩, ⟨381, .art⟩, ⟨382, .art⟩, ⟨383, .art⟩, ⟨384, .pkt⟩, ⟨385, .pkt⟩, ⟨386, .art⟩, ⟨387, .art⟩, ⟨388, .pkt⟩, ⟨389, .pkt⟩, ⟨390, .art⟩, ⟨391, .art⟩, ⟨392, .art⟩, ⟨393, .art⟩, ⟨394, .art⟩, ⟨395, .art⟩, ⟨396, .art⟩, ⟨397, .art⟩, ⟨398, .art⟩, ⟨399, .art⟩, ⟨400, .art⟩, ⟨401, .art⟩, ⟨402, .art⟩, ⟨403, .art⟩, ⟨404, .art⟩, ⟨405, .pkt⟩, ⟨406, .pkt⟩, ⟨407, .art⟩, ⟨408, .art⟩, ⟨409, .art⟩, ⟨410, .art⟩, ⟨411, .art⟩, ⟨412, .pkt⟩, ⟨413, .pkt⟩, ⟨414, .pkt⟩, ⟨415, .pkt⟩, ⟨416, .pkt⟩, ⟨417, .pkt⟩, ⟨418, .pkt⟩, ⟨419, .pkt⟩, ⟨420, .pkt⟩, ⟨421, .pkt⟩, ⟨422, .pkt⟩, ⟨423, .pkt⟩, ⟨424, .pkt⟩, ⟨425, .pkt⟩, ⟨426, .pkt⟩, ⟨427, .pkt⟩, ⟨428, .pkt⟩, ⟨429, .pkt⟩, ⟨430, .pkt⟩, ⟨431, .pkt⟩]
  refs := [⟨313, 6⟩, ⟨317, 6⟩, ⟨399, 7⟩, ⟨33, 30⟩, ⟨33, 33⟩, ⟨33, 35⟩, ⟨55, 35⟩, ⟨33, 48⟩, ⟨33, 49⟩, ⟨362, 49⟩, ⟨33, 54⟩, ⟨65, 56⟩, ⟨111, 56⟩, ⟨61, 57⟩, ⟨61, 57⟩, ⟨61, 57⟩, ⟨62, 57⟩, ⟨66, 57⟩, ⟨62, 58⟩, ⟨111, 58⟩, ⟨61, 59⟩, ⟨9, 60⟩, ⟨10, 60⟩, ⟨10, 60⟩, ⟨15, 60⟩, ⟨15, 60⟩, ⟨32, 60⟩, ⟨33, 60⟩, ⟨61, 60⟩, ⟨64, 60⟩, ⟨65, 60⟩, ⟨330, 60⟩, ⟨341, 60⟩, ⟨111, 61⟩, ⟨109, 62⟩, ⟨111, 62⟩, ⟨109, 65⟩, ⟨26, 74⟩, ⟨31, 74⟩, ⟨53, 74⟩, ⟨351, 74⟩, ⟨364, 74⟩, ⟨89, 75⟩, ⟨73, 77⟩, ⟨92, 77⟩, ⟨92, 77⟩, ⟨93, 77⟩, ⟨88, 78⟩, ⟨88, 78⟩, ⟨29, 79⟩, ⟨67, 83⟩, ⟨67, 83⟩, ⟨82, 83⟩, ⟨88, 83⟩, ⟨33, 88⟩, ⟨33, 88⟩, ⟨33, 89⟩, ⟨109, 95⟩, ⟨301, 100⟩, ⟨269, 101⟩, ⟨33, 104⟩, ⟨269, 113⟩, ⟨61, 121⟩, ⟨67, 121⟩, ⟨86, 121⟩, ⟨304, 121⟩, ⟨61, 122⟩, ⟨67, 122⟩, ⟨86, 122⟩, ⟨304, 122⟩, ⟨61, 123⟩, ⟨67, 123⟩, ⟨86, 123⟩, ⟨304, 123⟩, ⟨304, 124⟩, ⟨304, 129⟩, ⟨33, 136⟩, ⟨304, 136⟩, ⟨33, 142⟩, ⟨304, 142⟩, ⟨304, 143⟩, ⟨33, 145⟩, ⟨304, 145⟩, ⟨33, 146⟩, ⟨61, 146⟩, ⟨67, 146⟩, ⟨86, 146⟩, ⟨149, 146⟩, ⟨149, 146⟩, ⟨149, 146⟩, ⟨149, 146⟩, ⟨304, 146⟩, ⟨307, 146⟩, ⟨61, 147⟩, ⟨67, 147⟩, ⟨86, 147⟩, ⟨61, 148⟩, ⟨67, 148⟩, ⟨149, 148⟩, ⟨149, 148⟩, ⟨149, 148⟩, ⟨149, 148⟩, ⟨304, 148⟩, ⟨307, 148⟩, ⟨61, 149⟩, ⟨67, 149⟩, ⟨86, 149⟩, ⟨304, 149⟩, ⟨307, 149⟩, ⟨33, 150⟩, ⟨61, 150⟩, ⟨67, 150⟩, ⟨304, 150⟩, ⟨307, 150⟩, ⟨33, 151⟩, ⟨61, 151⟩, ⟨67, 151⟩, ⟨86, 151⟩, ⟨304, 151⟩, ⟨307, 151⟩, ⟨61, 152⟩, ⟨33, 153⟩, ⟨61, 153⟩, ⟨67, 153⟩, ⟨304, 153⟩, ⟨307, 153⟩, ⟨33, 154⟩, ⟨61, 154⟩, ⟨67, 154⟩, ⟨149, 154⟩, ⟨149, 154⟩, ⟨149, 154⟩, ⟨149, 154⟩, ⟨304, 154⟩, ⟨307, 154⟩, ⟨61, 155⟩, ⟨67, 155⟩, ⟨86, 155⟩, ⟨149, 155⟩, ⟨149, 155⟩, ⟨149, 155⟩, ⟨149, 155⟩, ⟨304, 155⟩, ⟨61, 156⟩, ⟨67, 156⟩, ⟨61, 157⟩, ⟨67, 157⟩, ⟨33, 158⟩, ⟨61, 158⟩, ⟨67, 158⟩, ⟨86, 158⟩, ⟨304, 158⟩, ⟨307, 158⟩, ⟨304, 159⟩, ⟨307, 159⟩, ⟨33, 160⟩, ⟨61, 160⟩, ⟨67, 160⟩, ⟨293, 160⟩, ⟨304, 160⟩, ⟨33, 161⟩, ⟨61, 161⟩, ⟨67, 161⟩, ⟨149, 161⟩, ⟨149, 161⟩, ⟨149, 161⟩, ⟨149, 161⟩, ⟨304, 161⟩, ⟨61, 162⟩, ⟨67, 162⟩, ⟨86, 162⟩, ⟨149, 162⟩, ⟨149, 162⟩, ⟨149, 162⟩, ⟨149, 162⟩, ⟨304, 162⟩, ⟨33, 164⟩, ⟨293, 164⟩, ⟨304, 164⟩, ⟨304, 165⟩, ⟨304, 167⟩, ⟨33, 168⟩, ⟨67, 168⟩, ⟨86, 168⟩, ⟨304, 168⟩, ⟨33, 171⟩, ⟨67, 171⟩, ⟨86, 171⟩, ⟨304, 171⟩, ⟨33, 172⟩, ⟨67, 172⟩, ⟨86, 172⟩, ⟨304, 172⟩, ⟨33, 174⟩, ⟨304, 174⟩, ⟨304, 175⟩, ⟨67, 190⟩, ⟨426, 197⟩, ⟨33, 198⟩, ⟨304, 198⟩, ⟨67, 202⟩, ⟨304, 202⟩, ⟨33, 203⟩, ⟨67, 203⟩, ⟨304, 203⟩, ⟨304, 204⟩, ⟨33, 205⟩, ⟨67, 205⟩, ⟨304, 205⟩, ⟨307, 205⟩, ⟨61, 206⟩, ⟨67, 206⟩, ⟨86, 206⟩, ⟨211, 206⟩, ⟨211, 206⟩, ⟨304, 206⟩, ⟨307, 206⟩, ⟨33, 207⟩, ⟨61, 207⟩, ⟨67, 207⟩, ⟨86, 207⟩, ⟨293, 207⟩, ⟨304, 207⟩, ⟨307, 207⟩, ⟨33, 208⟩, ⟨61, 208⟩, ⟨67, 208⟩, ⟨304, 208⟩, ⟨307, 208⟩, ⟨33, 209⟩, ⟨61, 209⟩, ⟨67, 209⟩, ⟨293, 209⟩, ⟨304, 209⟩, ⟨307, 209⟩, ⟨33, 210⟩, ⟨61, 210⟩, ⟨67, 210⟩, ⟨86, 210⟩, ⟨304, 210⟩, ⟨307, 210⟩, ⟨61, 211⟩, ⟨67, 211⟩, ⟨86, 211⟩, ⟨304, 211⟩, ⟨307, 211⟩, ⟨67, 212⟩, ⟨86, 212⟩, ⟨304, 212⟩, ⟨307, 212⟩, ⟨67, 213⟩, ⟨304, 213⟩, ⟨307, 213⟩, ⟨304, 214⟩, ⟨307, 214⟩, ⟨304, 215⟩, ⟨307, 215⟩, ⟨304, 216⟩, ⟨307, 216⟩, ⟨67, 217⟩, ⟨304, 217⟩, ⟨67, 220⟩, ⟨67, 221⟩, ⟨67, 222⟩, ⟨33, 229⟩, ⟨67, 229⟩, ⟨67, 230⟩, ⟨67, 235⟩, ⟨61, 236⟩, ⟨67, 236⟩, ⟨2, 237⟩, ⟨2, 238⟩, ⟨2, 240⟩, ⟨67, 242⟩, ⟨304, 243⟩, ⟨304, 244⟩, ⟨33, 245⟩, ⟨61, 245⟩, ⟨67, 245⟩, ⟨304, 245⟩, ⟨61, 246⟩, ⟨67, 246⟩, ⟨33, 250⟩, ⟨61, 250⟩, ⟨61, 251⟩, ⟨61, 252⟩, ⟨67, 252⟩, ⟨304, 254⟩, ⟨304, 255⟩, ⟨33, 259⟩, ⟨33, 260⟩, ⟨355, 276⟩, ⟨397, 283⟩, ⟨293, 292⟩, ⟨301, 300⟩, ⟨302, 300⟩, ⟨285, 303⟩, ⟨325, 307⟩, ⟨407, 322⟩, ⟨327, 326⟩, ⟨330, 326⟩, ⟨331, 326⟩, ⟨332, 326⟩, ⟨341, 326⟩, ⟨326, 327⟩, ⟨337, 327⟩, ⟨362, 361⟩, ⟨376, 366⟩, ⟨405, 403⟩]
  repealed := [140, 141, 163, 218, 219, 223, 231, 232, 233, 234, 239, 241, 318, 360, 374, 380]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191]
  gaps := [(111, 113)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318, 319, 320, 321, 322, 323, 324, 325, 326, 327, 328, 329, 330, 331, 332, 333, 334, 335, 336, 337, 338, 339, 340, 341, 342, 343, 344, 345, 346, 347, 348, 349, 350, 351, 352, 353, 354, 355, 356, 357, 358, 359, 360, 361, 362, 363, 364, 365, 366, 367, 368, 369, 370, 371, 372, 373, 374, 375, 376, 377, 378, 379, 380, 381, 382, 383, 384, 385, 386, 387, 388, 389, 390, 391, 392, 393, 394, 395, 396, 397, 398, 399, 400, 401, 402, 403, 404, 405, 406, 407, 408, 409, 410, 411, 412, 413, 414, 415, 416, 417, 418, 419, 420, 421, 422, 423, 424, 425, 426, 427, 428, 429, 430, 431]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨2, 432⟩, ⟨10, 433⟩, ⟨30, 433⟩, ⟨32, 433⟩, ⟨71, 433⟩, ⟨72, 433⟩, ⟨114, 433⟩, ⟨300, 433⟩, ⟨364, 433⟩, ⟨386, 433⟩, ⟨26, 434⟩, ⟨31, 434⟩, ⟨89, 434⟩, ⟨351, 434⟩, ⟨364, 434⟩, ⟨31, 435⟩, ⟨86, 435⟩, ⟨89, 435⟩, ⟨364, 435⟩, ⟨31, 436⟩, ⟨89, 436⟩, ⟨364, 436⟩, ⟨67, 437⟩, ⟨411, 437⟩, ⟨411, 437⟩, ⟨76, 438⟩, ⟨86, 438⟩, ⟨304, 438⟩, ⟨94, 439⟩, ⟨111, 440⟩, ⟨111, 441⟩, ⟨111, 442⟩, ⟨111, 443⟩, ⟨111, 444⟩, ⟨111, 445⟩, ⟨111, 446⟩, ⟨111, 447⟩, ⟨111, 448⟩, ⟨111, 449⟩, ⟨111, 450⟩, ⟨111, 451⟩, ⟨111, 452⟩, ⟨111, 453⟩, ⟨111, 454⟩, ⟨111, 455⟩, ⟨111, 456⟩, ⟨111, 457⟩, ⟨111, 458⟩, ⟨205, 459⟩, ⟨265, 460⟩, ⟨310, 460⟩, ⟨285, 461⟩, ⟨304, 462⟩, ⟨304, 463⟩, ⟨304, 464⟩, ⟨304, 465⟩, ⟨312, 466⟩, ⟨323, 467⟩, ⟨324, 468⟩, ⟨355, 469⟩, ⟨373, 470⟩, ⟨398, 471⟩]
-- usterka: art. 3 -> art. 106f § 2
-- usterka: art. 11 -> art. 22 § 2 pkt 2
-- usterka: art. 19 -> art. 22 § 2 pkt 2
-- usterka: art. 19 pkt 2 -> art. 22 § 2 pkt 2
-- usterka: art. 36 pkt 2 -> art. 22 § 2 pkt 2
-- usterka: art. 36 pkt 3 -> art. 22 § 2 pkt 2
-- usterka: art. 52 -> art. 22 § 2 pkt 2
-- usterka: art. 131 -> art. 22 § 2 pkt 2
-- usterka: art. 156 pkt 1 -> art. 22 § 2 pkt 2
-- usterka: art. 172 -> art. 22 § 2 pkt 2
-- usterka: art. 17 pkt 4 -> art. 38 § 2
-- usterka: art. 19 pkt 1 -> art. 38 § 2
-- usterka: art. 41 -> art. 38 § 2
-- usterka: art. 151a pkt 1 -> art. 38 § 2
-- usterka: art. 156 pkt 1 -> art. 38 § 2
-- usterka: art. 19 pkt 1 -> art. 37 § 2
-- usterka: art. 38 pkt 3 -> art. 37 § 2
-- usterka: art. 41 -> art. 37 § 2
-- usterka: art. 156 pkt 1 -> art. 37 § 2
-- usterka: art. 19 pkt 1 -> art. 38 § 3
-- usterka: art. 41 -> art. 38 § 3
-- usterka: art. 156 pkt 1 -> art. 38 § 3
-- usterka: art. 34 -> art. 22 § 2 pkt 5
-- usterka: art. 191 -> art. 22 § 2 pkt 5
-- usterka: art. 191 -> art. 22 § 2 pkt 5
-- usterka: art. 37 pkt 1a -> art. 62 § 2
-- usterka: art. 38 pkt 3 -> art. 62 § 2
-- usterka: art. 133 pkt 1 -> art. 62 § 2
-- usterka: art. 43 -> art. 22 § 3 pkt 5
-- usterka: art. 49 -> art. 54 § 3
-- usterka: art. 49 -> art. 55 § 3
-- usterka: art. 49 -> art. 56 § 3
-- usterka: art. 49 -> art. 63 § 7
-- usterka: art. 49 -> art. 63a § 3
-- usterka: art. 49 -> art. 64 § 7
-- usterka: art. 49 -> art. 66 § 2
-- usterka: art. 49 -> art. 67 § 4
-- usterka: art. 49 -> art. 68 § 3
-- usterka: art. 49 -> art. 69a § 2
-- usterka: art. 49 -> art. 69b § 2
-- usterka: art. 49 -> art. 69c § 2
-- usterka: art. 49 -> art. 73a § 3
-- usterka: art. 49 -> art. 88 § 3
-- usterka: art. 49 -> art. 90 § 3
-- usterka: art. 49 -> art. 107a § 2
-- usterka: art. 49 -> art. 65 § 4
-- usterka: art. 49 -> art. 91 § 4
-- usterka: art. 49 -> art. 106d § 2
-- usterka: art. 85 -> art. 53 § 32
-- usterka: art. 115 -> art. 53 § 36
-- usterka: art. 134 pkt 4 -> art. 53 § 36
-- usterka: art. 121 -> art. 134 § 1 pkt 1
-- usterka: art. 133 pkt 1 -> art. 54 § 2
-- usterka: art. 133 pkt 1 -> art. 55 § 2
-- usterka: art. 133 pkt 1 -> art. 56 § 2
-- usterka: art. 133 pkt 1 -> art. 69 § 2
-- usterka: art. 134a -> art. 134 § 1a
-- usterka: art. 139 -> art. 137 § 3
-- usterka: art. 140 -> art. 137 § 2 pkt 2
-- usterka: art. 151b -> art. 151a § 2 pkt 2
-- usterka: art. 163 -> art. 24 § 5
-- usterka: art. 180a -> art. 33 § 2

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := [⟨33, 140⟩, ⟨33, 232⟩, ⟨304, 232⟩]
-- uchylone: art. 20 -> art. 58 § 1
-- uchylone: art. 20 -> art. 106
-- uchylone: art. 133 pkt 1 -> art. 106

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def
-- luka: art. 111 -> art. 113

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1999_930
