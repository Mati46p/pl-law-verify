import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1982/147: Ustawa z dnia 6 lipca 1982 r. o księgach wieczystych i hipotece. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-07-31), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1982_147
open PlLaw

def act : Act where
  eli := "DU/1982/147"
  title := "Ustawa z dnia 6 lipca 1982 r. o księgach wieczystych i hipotece."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 8", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 16 ust. 2 pkt 3", "art. 16 ust. 2 pkt 4", "art. 16 ust. 2 pkt 5", "art. 16 ust. 2 pkt 6", "art. 17", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 3 pkt 1", "art. 19 ust. 3 pkt 2", "art. 19 ust. 3 pkt 3", "art. 19 ust. 3 pkt 4", "art. 19 ust. 3 pkt 5", "art. 19 ust. 3 pkt 6", "art. 19 ust. 3 pkt 7", "art. 19 ust. 3 pkt 8", "art. 19 ust. 3 pkt 9", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23a", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 25", "art. 25 ust. 1", "art. 25 ust. 1 pkt 1", "art. 25 ust. 1 pkt 2", "art. 25 ust. 1 pkt 3", "art. 25 ust. 1 pkt 4", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 2", "art. 25 ust. 2 pkt 3", "art. 25 ust. 2 pkt 4", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 28", "art. 29", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 36", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 36 ust. 5", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 1 pkt 4", "art. 36 ust. 6", "art. 36 ust. 7", "art. 36 ust. 8", "art. 36 ust. 8 pkt 1", "art. 36 ust. 8 pkt 2", "art. 36 ust. 8 pkt 2a", "art. 36 ust. 8 pkt 3", "art. 36 ust. 8 pkt 4", "art. 36 ust. 8 pkt 5", "art. 36 ust. 8 pkt 6", "art. 36 ust. 8 pkt 7", "art. 36 ust. 8 pkt 7a", "art. 36 ust. 8 pkt 8", "art. 36 ust. 8 pkt 9", "art. 36 ust. 8 pkt 10", "art. 36 ust. 8 pkt 11", "art. 36 ust. 8 pkt 12", "art. 36 ust. 8 pkt 13", "art. 36 ust. 8 pkt 14", "art. 36 ust. 8 pkt 15", "art. 36 ust. 8 pkt 16", "art. 36 ust. 8 pkt 17", "art. 36 ust. 8 pkt 18", "art. 36 ust. 8 pkt 19", "art. 36 ust. 8 pkt 20", "art. 36 ust. 8 pkt 21", "art. 36 ust. 8 pkt 22", "art. 36 ust. 8 pkt 23", "art. 36 ust. 8 pkt 24", "art. 36 ust. 8 pkt 25a", "art. 36 ust. 8 pkt 25b", "art. 36 ust. 8 pkt 25c", "art. 36 ust. 8 pkt 25d", "art. 36 ust. 8 pkt 25e", "art. 36 ust. 8 pkt 26", "art. 36 ust. 8 pkt 26a", "art. 36 ust. 8 pkt 27", "art. 36 ust. 8 pkt 28", "art. 36 ust. 9", "art. 36 ust. 10", "art. 36 ust. 10 pkt 1", "art. 36 ust. 10 pkt 2", "art. 36 ust. 10 pkt 3", "art. 36 ust. 11", "art. 36 ust. 12", "art. 36 ust. 13", "art. 36 ust. 13 pkt 1", "art. 36 ust. 13 pkt 2", "art. 36 ust. 13 pkt 3", "art. 36 ust. 13 pkt 4", "art. 36 ust. 14", "art. 36 ust. 15", "art. 36 ust. 16", "art. 36 ust. 17", "art. 36 ust. 17 pkt 1", "art. 36 ust. 17 pkt 2", "art. 36 ust. 17 pkt 3", "art. 36 ust. 17 pkt 4", "art. 36 ust. 17 pkt 5", "art. 36 ust. 17 pkt 7", "art. 36 ust. 17 pkt 8", "art. 58", "art. 58 pkt 1", "art. 58 pkt 2", "art. 65", "art. 65 ust. 1", "art. 65 ust. 2", "art. 65 ust. 2 pkt 1", "art. 65 ust. 2 pkt 2", "art. 65 ust. 2 pkt 3", "art. 65 ust. 3", "art. 65 ust. 4", "art. 66", "art. 67", "art. 68", "art. 68 ust. 1", "art. 68 ust. 2", "art. 68 ust. 2a", "art. 68 ust. 3", "art. 68 ust. 4", "art. 68 ust. 5", "art. 68 ust. 6", "art. 68 ust. 7", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 75", "art. 76", "art. 76 ust. 1", "art. 76 ust. 2", "art. 76 ust. 3", "art. 76 ust. 4", "art. 76 ust. 5", "art. 77", "art. 78", "art. 78 ust. 1", "art. 78 ust. 2", "art. 78 ust. 3", "art. 79", "art. 79 ust. 1", "art. 79 ust. 2", "art. 80", "art. 81", "art. 82", "art. 83", "art. 84", "art. 85", "art. 85 ust. 1", "art. 85 ust. 2", "art. 86", "art. 87", "art. 88", "art. 88 ust. 1", "art. 88 ust. 2", "art. 89", "art. 89 ust. 1", "art. 89 ust. 2", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 97", "art. 98", "art. 98 ust. 1", "art. 98 ust. 2", "art. 99", "art. 99 ust. 1", "art. 99 ust. 2", "art. 100", "art. 101", "art. 101 ust. 1", "art. 101 ust. 2", "art. 109", "art. 109 ust. 1", "art. 109 ust. 2", "art. 110", "art. 110 pkt 1", "art. 110 pkt 2", "art. 110 pkt 3", "art. 110 pkt 4", "art. 110 pkt 5", "art. 111", "art. 111 ust. 1", "art. 111 ust. 2", "art. 111 ust. 3", "art. 111 ust. 4", "art. 112", "art. 113", "art. 114", "art. 115", "art. 116", "art. 116 ust. 1", "art. 116 ust. 2", "art. 117", "art. 118", "art. 119", "art. 120", "art. 121", "art. 122", "art. 123", "art. 123 ust. 1", "art. 123 ust. 2", "art. 123 ust. 3", "art. 124", "art. 124 ust. 1", "art. 124 ust. 2", "art. 124 ust. 3", "art. 125", "art. 125 ust. 1", "art. 125 ust. 1 pkt 1", "art. 125 ust. 1 pkt 2", "art. 125 ust. 2", "art. 126", "art. 126 pkt 1", "art. 126 pkt 2", "art. 126 pkt 3", "art. 126 pkt 4", "art. 127", "art. 128", "art. 128 pkt 1", "art. 128 pkt 2", "art. 128 pkt 3", "art. 128 pkt 4", "art. 128 pkt 5", "art. 128 pkt 6", "art. 128 pkt 7", "art. 128 pkt 8", "art. 128 pkt 9", "art. 128 pkt 10"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .art⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .art⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .art⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .ust⟩, ⟨257, .ust⟩, ⟨258, .art⟩, ⟨259, .ust⟩, ⟨260, .ust⟩, ⟨261, .art⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .pkt⟩, ⟨266, .pkt⟩, ⟨267, .art⟩, ⟨268, .ust⟩, ⟨269, .ust⟩, ⟨270, .ust⟩, ⟨271, .ust⟩, ⟨272, .art⟩, ⟨273, .art⟩, ⟨274, .art⟩, ⟨275, .art⟩, ⟨276, .art⟩, ⟨277, .ust⟩, ⟨278, .ust⟩, ⟨279, .art⟩, ⟨280, .art⟩, ⟨281, .art⟩, ⟨282, .art⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .ust⟩, ⟨287, .ust⟩, ⟨288, .ust⟩, ⟨289, .art⟩, ⟨290, .ust⟩, ⟨291, .ust⟩, ⟨292, .ust⟩, ⟨293, .art⟩, ⟨294, .ust⟩, ⟨295, .pkt⟩, ⟨296, .pkt⟩, ⟨297, .ust⟩, ⟨298, .art⟩, ⟨299, .pkt⟩, ⟨300, .pkt⟩, ⟨301, .pkt⟩, ⟨302, .pkt⟩, ⟨303, .art⟩, ⟨304, .art⟩, ⟨305, .pkt⟩, ⟨306, .pkt⟩, ⟨307, .pkt⟩, ⟨308, .pkt⟩, ⟨309, .pkt⟩, ⟨310, .pkt⟩, ⟨311, .pkt⟩, ⟨312, .pkt⟩, ⟨313, .pkt⟩, ⟨314, .pkt⟩]
  refs := [⟨21, 9⟩, ⟨21, 9⟩, ⟨21, 10⟩, ⟨21, 14⟩, ⟨21, 20⟩, ⟨34, 25⟩, ⟨34, 26⟩, ⟨34, 29⟩, ⟨34, 33⟩, ⟨66, 35⟩, ⟨89, 69⟩, ⟨85, 73⟩, ⟨227, 221⟩, ⟨244, 251⟩, ⟨257, 255⟩, ⟨269, 262⟩, ⟨270, 263⟩, ⟨271, 265⟩, ⟨290, 274⟩, ⟨292, 276⟩, ⟨291, 286⟩]
  repealed := [97, 126, 192, 197, 204, 205, 224, 225, 226, 246, 282]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 58, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128]
  gaps := [(36, 58), (58, 65), (101, 109)]
  held := [211]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314]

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
-- luka: art. 36 -> art. 58
-- luka: art. 58 -> art. 65
-- luka: art. 101 -> art. 109

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [211]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 76 ust. 1 (P 15/12)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1982_147
