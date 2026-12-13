import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/5: Ustawa z dnia 8 grudnia 2017 r. o Sądzie Najwyższym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-04-02), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2018_5
open PlLaw

def act : Act where
  eli := "DU/2018/5"
  title := "Ustawa z dnia 8 grudnia 2017 r. o Sądzie Najwyższym"
  addrs := #["art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 4a", "art. 3 pkt 5", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 9a", "art. 10", "art. 11", "art. 12", "art. 13", "art. 13a", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 15", "art. 15a", "art. 15a pkt 1", "art. 15a pkt 2", "art. 15b", "art. 15c", "art. 15d", "art. 16", "art. 16a", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 4", "art. 19 pkt 5", "art. 19a", "art. 19a pkt 1", "art. 19a pkt 2", "art. 19a pkt 3", "art. 19a pkt 4", "art. 19a pkt 5", "art. 19b", "art. 20", "art. 21", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 22 pkt 4", "art. 22 pkt 5", "art. 22 pkt 6", "art. 22a", "art. 22b", "art. 22c", "art. 22c pkt 1", "art. 22c pkt 2", "art. 22c pkt 3", "art. 22d", "art. 22e", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 4", "art. 26 pkt 5", "art. 26 pkt 6", "art. 26 pkt 7", "art. 26 pkt 8", "art. 26 pkt 8a", "art. 26 pkt 9", "art. 26 pkt 10", "art. 26 pkt 11", "art. 27", "art. 27a", "art. 27a pkt 1", "art. 27a pkt 1 lit. a", "art. 27a pkt 1 lit. b", "art. 27a pkt 2", "art. 27a pkt 3", "art. 27a pkt 3 lit. a", "art. 27a pkt 3 lit. b", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3", "art. 29 pkt 4", "art. 29 pkt 5", "art. 30", "art. 30 pkt 1", "art. 30 pkt 2", "art. 30 pkt 3", "art. 30 pkt 4", "art. 30 pkt 5", "art. 30 pkt 6", "art. 30 pkt 7", "art. 30 pkt 8", "art. 30 pkt 9", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 36 pkt 3", "art. 36 pkt 4", "art. 36 pkt 5", "art. 36 pkt 6", "art. 36 pkt 7", "art. 36 pkt 8", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 44", "art. 44 pkt 1", "art. 44 pkt 2", "art. 44 pkt 3", "art. 44 pkt 4", "art. 44 pkt 5", "art. 45", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 50 pkt 1", "art. 50 pkt 2", "art. 50 pkt 3", "art. 50 pkt 4", "art. 50 pkt 5", "art. 50 pkt 6", "art. 51", "art. 51 pkt 1", "art. 51 pkt 2", "art. 51 pkt 3", "art. 51 pkt 4", "art. 51 pkt 5", "art. 51 pkt 5 lit. a", "art. 51 pkt 5 lit. b", "art. 51 pkt 5 lit. c", "art. 52", "art. 53", "art. 54", "art. 55", "art. 56", "art. 57", "art. 58", "art. 59", "art. 59 pkt 1", "art. 59 pkt 2", "art. 59 pkt 3", "art. 59 pkt 4", "art. 59 pkt 5", "art. 59 pkt 6", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 60 pkt 3", "art. 60 pkt 4", "art. 60 pkt 5", "art. 60 pkt 6", "art. 60 pkt 7", "art. 60 pkt 8", "art. 60 pkt 9", "art. 60 pkt 10", "art. 60 pkt 11", "art. 60 pkt 12", "art. 60 pkt 13", "art. 60 pkt 14", "art. 60 pkt 15", "art. 61", "art. 62", "art. 63", "art. 64", "art. 65", "art. 65 pkt 1", "art. 65 pkt 2", "art. 65 pkt 3", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 72 pkt 1", "art. 72 pkt 1a", "art. 72 pkt 2", "art. 72 pkt 3", "art. 72 pkt 4", "art. 72 pkt 5", "art. 73", "art. 73 pkt 1", "art. 73 pkt 2", "art. 74", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 3", "art. 75 pkt 3a", "art. 75 pkt 4", "art. 75 pkt 5", "art. 76", "art. 77", "art. 78", "art. 79", "art. 79 pkt 1", "art. 79 pkt 2", "art. 80", "art. 81", "art. 82", "art. 83", "art. 84", "art. 85", "art. 86", "art. 87", "art. 88", "art. 89", "art. 89 pkt 1", "art. 89 pkt 2", "art. 89 pkt 3", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 94 pkt 1", "art. 94 pkt 2", "art. 95", "art. 95 pkt 1", "art. 95 pkt 2", "art. 96", "art. 96 pkt 1", "art. 96 pkt 2", "art. 96 pkt 3", "art. 96 pkt 4", "art. 96a", "art. 96a pkt 1", "art. 96a pkt 2", "art. 96a pkt 3", "art. 97", "art. 97a", "art. 98", "art. 99", "art. 100", "art. 101", "art. 102", "art. 103", "art. 111", "art. 111a", "art. 112", "art. 112a", "art. 113", "art. 114", "art. 115", "art. 116", "art. 117", "art. 118", "art. 119", "art. 120", "art. 121", "art. 122", "art. 122 pkt 1", "art. 122 pkt 2", "art. 122 pkt 3", "art. 122 pkt 4", "art. 122 pkt 5", "art. 122 pkt 6", "art. 122 pkt 7", "art. 122 pkt 8", "art. 122 pkt 9", "art. 122 pkt 10", "art. 122 pkt 11", "art. 122 pkt 12", "art. 122 pkt 13", "art. 122 pkt 14", "art. 123", "art. 124", "art. 125", "art. 126", "art. 127", "art. 128", "art. 128 pkt 1", "art. 128 pkt 2", "art. 129", "art. 129 pkt 1", "art. 129 pkt 2", "art. 129a", "art. 130", "art. 131", "art. 132", "art. 133", "art. 134", "art. 135", "art. 136", "art. 12 ust. 2", "art. 13a ust. 2", "art. 14 ust. 2", "art. 22c ust. 3", "art. 22b ust. 2", "art. 88 ust. 3", "art. 1 pkt 1", "art. 111 ust. 4", "art. 27 pkt 1", "art. 63 ust. 6"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .art⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .art⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .art⟩, ⟨253, .pkt⟩, ⟨254, .pkt⟩, ⟨255, .art⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩, ⟨259, .pkt⟩, ⟨260, .art⟩, ⟨261, .pkt⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .art⟩, ⟨265, .art⟩, ⟨266, .art⟩, ⟨267, .art⟩, ⟨268, .art⟩, ⟨269, .art⟩, ⟨270, .art⟩, ⟨271, .art⟩, ⟨272, .art⟩, ⟨273, .art⟩, ⟨274, .art⟩, ⟨275, .art⟩, ⟨276, .art⟩, ⟨277, .art⟩, ⟨278, .art⟩, ⟨279, .art⟩, ⟨280, .art⟩, ⟨281, .art⟩, ⟨282, .art⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .pkt⟩, ⟨287, .pkt⟩, ⟨288, .pkt⟩, ⟨289, .pkt⟩, ⟨290, .pkt⟩, ⟨291, .pkt⟩, ⟨292, .pkt⟩, ⟨293, .pkt⟩, ⟨294, .pkt⟩, ⟨295, .pkt⟩, ⟨296, .pkt⟩, ⟨297, .pkt⟩, ⟨298, .pkt⟩, ⟨299, .pkt⟩, ⟨300, .art⟩, ⟨301, .art⟩, ⟨302, .art⟩, ⟨303, .art⟩, ⟨304, .art⟩, ⟨305, .art⟩, ⟨306, .pkt⟩, ⟨307, .pkt⟩, ⟨308, .art⟩, ⟨309, .pkt⟩, ⟨310, .pkt⟩, ⟨311, .art⟩, ⟨312, .art⟩, ⟨313, .art⟩, ⟨314, .art⟩, ⟨315, .art⟩, ⟨316, .art⟩, ⟨317, .art⟩, ⟨318, .art⟩]
  refs := [⟨8, 2⟩, ⟨8, 2⟩, ⟨60, 8⟩, ⟨274, 8⟩, ⟨25, 9⟩, ⟨40, 9⟩, ⟨43, 9⟩, ⟨19, 18⟩, ⟨29, 18⟩, ⟨32, 18⟩, ⟨32, 18⟩, ⟨35, 18⟩, ⟨29, 19⟩, ⟨29, 19⟩, ⟨35, 19⟩, ⟨35, 19⟩, ⟨60, 26⟩, ⟨14, 29⟩, ⟨35, 30⟩, ⟨51, 30⟩, ⟨56, 30⟩, ⟨56, 30⟩, ⟨30, 33⟩, ⟨14, 36⟩, ⟨71, 66⟩, ⟨72, 66⟩, ⟨66, 67⟩, ⟨71, 67⟩, ⟨72, 71⟩, ⟨315, 74⟩, ⟨315, 75⟩, ⟨315, 76⟩, ⟨315, 77⟩, ⟨171, 92⟩, ⟨281, 124⟩, ⟨202, 195⟩, ⟨225, 211⟩, ⟨66, 221⟩, ⟨70, 221⟩, ⟨235, 232⟩, ⟨235, 232⟩, ⟨105, 239⟩, ⟨234, 240⟩, ⟨278, 241⟩, ⟨244, 246⟩, ⟨278, 246⟩, ⟨304, 312⟩, ⟨304, 312⟩, ⟨309, 317⟩, ⟨310, 317⟩]
  repealed := [7, 24, 57, 61, 90, 228, 268]
  artNums := [2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136]
  gaps := [(103, 111)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316, 317, 318]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨18, 319⟩, ⟨18, 319⟩, ⟨29, 319⟩, ⟨42, 320⟩, ⟨42, 320⟩, ⟨42, 321⟩, ⟨66, 322⟩, ⟨71, 323⟩, ⟨251, 324⟩, ⟨260, 325⟩, ⟨273, 326⟩, ⟨277, 326⟩, ⟨303, 326⟩, ⟨303, 326⟩, ⟨304, 326⟩, ⟨304, 326⟩, ⟨304, 326⟩, ⟨304, 326⟩, ⟨304, 327⟩, ⟨304, 328⟩]
-- usterka: art. 13 -> art. 12 § 2
-- usterka: art. 13 -> art. 12 § 2
-- usterka: art. 15 -> art. 12 § 2
-- usterka: art. 17 pkt 4 -> art. 13a § 2
-- usterka: art. 17 pkt 4 -> art. 13a § 2
-- usterka: art. 17 pkt 4 -> art. 14 § 2
-- usterka: art. 22a -> art. 22c § 3
-- usterka: art. 22c pkt 3 -> art. 22b § 2
-- usterka: art. 94 pkt 2 -> art. 88 § 3
-- usterka: art. 96a -> art. 1 pkt 1
-- usterka: art. 111a -> art. 111 § 4
-- usterka: art. 114 -> art. 111 § 4
-- usterka: art. 126 -> art. 111 § 4
-- usterka: art. 126 -> art. 111 § 4
-- usterka: art. 127 -> art. 111 § 4
-- usterka: art. 127 -> art. 111 § 4
-- usterka: art. 127 -> art. 111 § 4
-- usterka: art. 127 -> art. 111 § 4
-- usterka: art. 127 -> art. 27 § 1 pkt 1
-- usterka: art. 127 -> art. 63 § 6

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := [⟨315, 90⟩]
-- uchylone: art. 133 -> art. 27 (z: art. 23-27)

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def
-- luka: art. 103 -> art. 111

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2018_5
