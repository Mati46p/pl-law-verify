import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1991/234: Ustawa z dnia 23 maja 1991 r. o związkach zawodowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-04-17), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1991_234
open PlLaw

def act : Act where
  eli := "DU/1991/234"
  title := "Ustawa z dnia 23 maja 1991 r. o związkach zawodowych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1^1", "art. 1^1 pkt 1", "art. 1^1 pkt 2", "art. 1^1 pkt 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 4^1", "art. 2 ust. 5", "art. 2 ust. 6", "art. 2 ust. 7", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 4", "art. 5", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11^1", "art. 11^1 ust. 1", "art. 11^1 ust. 2", "art. 11^1 ust. 3", "art. 11^1 ust. 4", "art. 11^1 ust. 5", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 13 pkt 8", "art. 13 pkt 9", "art. 13 pkt 10", "art. 13 pkt 11", "art. 13 pkt 12", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 1 pkt 3", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2^1", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19^1", "art. 19^1 ust. 1", "art. 19^1 ust. 2", "art. 19^1 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 25 ust. 6", "art. 25 ust. 7", "art. 25 ust. 8", "art. 25^1", "art. 25^1 ust. 1", "art. 25^1 ust. 1 pkt 1", "art. 25^1 ust. 1 pkt 2", "art. 25^1 ust. 2", "art. 25^1 ust. 3", "art. 25^1 ust. 4", "art. 25^1 ust. 5", "art. 25^1 ust. 6", "art. 25^1 ust. 7", "art. 25^1 ust. 8", "art. 25^1 ust. 9", "art. 25^1 ust. 10", "art. 25^1 ust. 11", "art. 25^1 ust. 12", "art. 25^2", "art. 25^2 ust. 1", "art. 25^2 ust. 1 pkt 1", "art. 25^2 ust. 1 pkt 2", "art. 25^2 ust. 1 pkt 3", "art. 25^2 ust. 2", "art. 25^2 ust. 3", "art. 25^3", "art. 25^3 ust. 1", "art. 25^3 ust. 1 pkt 1", "art. 25^3 ust. 1 pkt 2", "art. 25^3 ust. 2", "art. 25^3 ust. 3", "art. 25^3 ust. 4", "art. 25^3 ust. 5", "art. 25^3 ust. 6", "art. 25^3 ust. 7", "art. 25^3 ust. 8", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 4", "art. 26 pkt 5", "art. 26^1", "art. 26^1 ust. 1", "art. 26^1 ust. 2", "art. 26^1 ust. 3", "art. 26^1 ust. 4", "art. 26^1 ust. 5", "art. 26^1 ust. 6", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 28", "art. 28 ust. 1", "art. 28 ust. 1 pkt 1", "art. 28 ust. 1 pkt 2", "art. 28 ust. 1 pkt 3", "art. 28 ust. 1 pkt 4", "art. 28 ust. 2", "art. 28^1", "art. 28^1 ust. 1", "art. 28^1 ust. 2", "art. 28^1 ust. 2 pkt 1", "art. 28^1 ust. 2 pkt 2", "art. 28^1 ust. 3", "art. 28^1 ust. 4", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30 ust. 4", "art. 30 ust. 5", "art. 30 ust. 6", "art. 30 ust. 6 pkt 1", "art. 30 ust. 6 pkt 2", "art. 30 ust. 6 pkt 3", "art. 30 ust. 6 pkt 4", "art. 30 ust. 6 pkt 5", "art. 30 ust. 6 pkt 6", "art. 30 ust. 6 pkt 7", "art. 30 ust. 7", "art. 31", "art. 31 ust. 1", "art. 31 ust. 1 pkt 1", "art. 31 ust. 1 pkt 2", "art. 31 ust. 1 pkt 3", "art. 31 ust. 1 pkt 4", "art. 31 ust. 1 pkt 5", "art. 31 ust. 1 pkt 6", "art. 31 ust. 2", "art. 31 ust. 2 pkt 1", "art. 31 ust. 2 pkt 2", "art. 31 ust. 2^1", "art. 31 ust. 3", "art. 31 ust. 4", "art. 31 ust. 5", "art. 32", "art. 32 ust. 1", "art. 32 ust. 1 pkt 1", "art. 32 ust. 1 pkt 2", "art. 32 ust. 1^1", "art. 32 ust. 1^1 pkt 1", "art. 32 ust. 1^1 pkt 2", "art. 32 ust. 1^2", "art. 32 ust. 1^3", "art. 32 ust. 1^4", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 4 pkt 1", "art. 32 ust. 4 pkt 2", "art. 32 ust. 4 pkt 3", "art. 32 ust. 4 pkt 4", "art. 32 ust. 4 pkt 5", "art. 32 ust. 5", "art. 32 ust. 6", "art. 32 ust. 7", "art. 32 ust. 8", "art. 32 ust. 9", "art. 32 ust. 9^1", "art. 32 ust. 9^2", "art. 32 ust. 10", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33^1", "art. 33^1 ust. 1", "art. 33^1 ust. 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34^1", "art. 34^1 ust. 1", "art. 34^1 ust. 1 pkt 1", "art. 34^1 ust. 1 pkt 2", "art. 34^1 ust. 2", "art. 34^1 ust. 3", "art. 34^1 ust. 4", "art. 34^1 ust. 5", "art. 34^2", "art. 34^2 ust. 1", "art. 34^2 ust. 1 pkt 1", "art. 34^2 ust. 1 pkt 2", "art. 34^2 ust. 2", "art. 35", "art. 35 ust. 1", "art. 35 ust. 1 pkt 1", "art. 35 ust. 1 pkt 2", "art. 35 ust. 1 pkt 3", "art. 35 ust. 1 pkt 4", "art. 35 ust. 1 pkt 5", "art. 35 ust. 1 pkt 6", "art. 35 ust. 1 pkt 7", "art. 35 ust. 2", "art. 35 ust. 2^1", "art. 35 ust. 2^1 pkt 1", "art. 35 ust. 2^1 pkt 2", "art. 35 ust. 2^1 pkt 3", "art. 35 ust. 3", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 2 pkt 1", "art. 36 ust. 2 pkt 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 36 ust. 5", "art. 37", "art. 38", "art. 39", "art. 46", "art. 47", "art. 48", "art. 48 ust. 1", "art. 48 ust. 2", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 49 pkt 4", "art. 49 pkt 5", "art. 49 pkt 6", "art. 49 pkt 7", "art. 49 pkt 8", "art. 39 ust. 5"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .art⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .ust⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .ust⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .art⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .art⟩, ⟨247, .ust⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .art⟩, ⟨255, .ust⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩, ⟨258, .ust⟩, ⟨259, .art⟩, ⟨260, .ust⟩, ⟨261, .pkt⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .pkt⟩, ⟨266, .pkt⟩, ⟨267, .pkt⟩, ⟨268, .ust⟩, ⟨269, .ust⟩, ⟨270, .pkt⟩, ⟨271, .pkt⟩, ⟨272, .pkt⟩, ⟨273, .ust⟩, ⟨274, .art⟩, ⟨275, .ust⟩, ⟨276, .ust⟩, ⟨277, .pkt⟩, ⟨278, .pkt⟩, ⟨279, .ust⟩, ⟨280, .ust⟩, ⟨281, .ust⟩, ⟨282, .art⟩, ⟨283, .art⟩, ⟨284, .art⟩, ⟨285, .art⟩, ⟨286, .art⟩, ⟨287, .art⟩, ⟨288, .ust⟩, ⟨289, .ust⟩, ⟨290, .art⟩, ⟨291, .pkt⟩, ⟨292, .pkt⟩, ⟨293, .pkt⟩, ⟨294, .pkt⟩, ⟨295, .pkt⟩, ⟨296, .pkt⟩, ⟨297, .pkt⟩, ⟨298, .pkt⟩]
  refs := [⟨18, 9⟩, ⟨25, 9⟩, ⟨26, 9⟩, ⟨29, 9⟩, ⟨31, 9⟩, ⟨32, 9⟩, ⟨176, 9⟩, ⟨263, 18⟩, ⟨267, 33⟩, ⟨283, 36⟩, ⟨283, 46⟩, ⟨270, 68⟩, ⟨283, 73⟩, ⟨22, 76⟩, ⟨22, 76⟩, ⟨271, 99⟩, ⟨142, 101⟩, ⟨154, 101⟩, ⟨220, 101⟩, ⟨221, 101⟩, ⟨255, 101⟩, ⟨272, 101⟩, ⟨272, 101⟩, ⟨244, 110⟩, ⟨245, 111⟩, ⟨153, 133⟩, ⟨257, 133⟩, ⟨258, 133⟩, ⟨264, 143⟩, ⟨265, 152⟩, ⟨267, 168⟩, ⟨267, 168⟩, ⟨245, 195⟩, ⟨248, 195⟩, ⟨249, 206⟩, ⟨249, 207⟩, ⟨255, 210⟩, ⟨258, 210⟩, ⟨256, 220⟩, ⟨257, 220⟩, ⟨244, 240⟩, ⟨266, 240⟩, ⟨267, 243⟩, ⟨272, 243⟩, ⟨272, 243⟩, ⟨248, 245⟩, ⟨244, 246⟩, ⟨267, 247⟩, ⟨267, 252⟩, ⟨244, 254⟩]
  repealed := [67, 75, 94, 160, 234, 280]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 46, 47, 48, 49]
  gaps := [(39, 46)]
  held := [268]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨289, 299⟩]
-- usterka: art. 48 ust. 2 -> art. 39 ust. 5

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
-- luka: art. 39 -> art. 46

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [268]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 35 ust. 2 (P 50/07)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1991_234
