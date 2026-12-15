import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/2212: Ustawa z dnia 9 listopada 2018 r. o kołach gospodyń wiejskich (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2025/310 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2018_2212
open PlLaw

def act : Act where
  eli := "DU/2018/2212"
  title := "Ustawa z dnia 9 listopada 2018 r. o kołach gospodyń wiejskich"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 2 ust. 3 pkt 3", "art. 2 ust. 3 pkt 4", "art. 2 ust. 3 pkt 5", "art. 2 ust. 3 pkt 6", "art. 2 ust. 3 pkt 7", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 5 pkt 1", "art. 3 ust. 5 pkt 2", "art. 3 ust. 5 pkt 3", "art. 3 ust. 5 pkt 4", "art. 3 ust. 5 pkt 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1a", "art. 4 ust. 1a pkt 1", "art. 4 ust. 1a pkt 2", "art. 4 ust. 1b", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 5", "art. 5 ust. 2 pkt 6", "art. 5 ust. 2 pkt 7", "art. 5 ust. 2 pkt 8", "art. 5 ust. 2 pkt 9", "art. 5 ust. 2 pkt 10", "art. 5 ust. 2 pkt 11", "art. 5 ust. 2 pkt 12", "art. 5 ust. 2 pkt 13", "art. 5 ust. 2 pkt 14", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2 pkt 5", "art. 8 ust. 2 pkt 6", "art. 8 ust. 2 pkt 7", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 3a", "art. 10 ust. 4", "art. 10a", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 4", "art. 15 pkt 5", "art. 15 pkt 6", "art. 15 pkt 7", "art. 15 pkt 8", "art. 15 pkt 9", "art. 15 pkt 10", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 2", "art. 23a ust. 3", "art. 23a ust. 4", "art. 23a ust. 5", "art. 23a ust. 6", "art. 23a ust. 7", "art. 23a ust. 8", "art. 23a ust. 9", "art. 23b", "art. 23b ust. 1", "art. 23b ust. 2", "art. 23b ust. 3", "art. 23b ust. 4", "art. 23b ust. 5", "art. 24", "art. 24 ust. 1", "art. 24 ust. 1 pkt 1", "art. 24 ust. 1 pkt 1 lit. a", "art. 24 ust. 1 pkt 1 lit. b", "art. 24 ust. 1 pkt 1 lit. c", "art. 24 ust. 1 pkt 1 lit. d", "art. 24 ust. 1 pkt 2", "art. 24 ust. 1 pkt 2a", "art. 24 ust. 1 pkt 3", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 5 pkt 1", "art. 24 ust. 5 pkt 2", "art. 24 ust. 6", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 4 pkt 1", "art. 25 ust. 4 pkt 2", "art. 25 ust. 4 pkt 3", "art. 25 ust. 5", "art. 25 ust. 6", "art. 25 ust. 7", "art. 25a", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 1 pkt 1", "art. 27 ust. 1 pkt 2", "art. 27 ust. 1 pkt 3", "art. 27 ust. 1 pkt 4", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 27 ust. 6", "art. 27a", "art. 27a ust. 1", "art. 27a ust. 2", "art. 27a ust. 3", "art. 27b", "art. 27b ust. 1", "art. 27b ust. 2", "art. 27b ust. 2 pkt 1", "art. 27b ust. 2 pkt 2", "art. 27b ust. 2 pkt 3", "art. 27b ust. 3", "art. 27b ust. 4", "art. 27b ust. 4a", "art. 27b ust. 5", "art. 27c", "art. 27d", "art. 27d ust. 1", "art. 27d ust. 2", "art. 28–33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 34 ust. 4a", "art. 34 ust. 4b", "art. 34 ust. 4c", "art. 34 ust. 5", "art. 34 ust. 6", "art. 34 ust. 7", "art. 34 ust. 8", "art. 34 ust. 8 pkt 1", "art. 34 ust. 8 pkt 2", "art. 34 ust. 8 pkt 3", "art. 34a", "art. 34a ust. 1", "art. 34a ust. 2", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 35 ust. 5", "art. 35 ust. 6", "art. 35 ust. 7", "art. 35 ust. 8", "art. 35 ust. 9", "art. 35 ust. 10", "art. 35 ust. 11", "art. 35 ust. 12", "art. 35a", "art. 35a ust. 1", "art. 35a ust. 2", "art. 35a ust. 3", "art. 35a ust. 4", "art. 35a ust. 5", "art. 35a ust. 6", "art. 35a ust. 7", "art. 35a ust. 8", "art. 35a ust. 9", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 36 ust. 5", "art. 36a", "art. 36a ust. 1", "art. 36a ust. 2", "art. 36a ust. 3", "art. 36a ust. 4", "art. 36a ust. 5", "art. 36b", "art. 36b ust. 1", "art. 36b ust. 2", "art. 36b ust. 3", "art. 36b ust. 4", "art. 36b ust. 5", "art. 36c", "art. 36c ust. 1", "art. 36c ust. 1 pkt 1", "art. 36c ust. 1 pkt 2", "art. 36c ust. 1 pkt 3", "art. 36c ust. 1 pkt 4", "art. 36c ust. 1 pkt 5", "art. 36c ust. 1 pkt 6", "art. 36c ust. 1 pkt 7", "art. 36c ust. 1 pkt 8", "art. 36c ust. 1 pkt 9", "art. 36c ust. 1 pkt 10", "art. 36c ust. 2", "art. 37"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .art⟩, ⟨253, .ust⟩, ⟨254, .ust⟩, ⟨255, .ust⟩, ⟨256, .ust⟩, ⟨257, .ust⟩, ⟨258, .ust⟩, ⟨259, .ust⟩, ⟨260, .ust⟩, ⟨261, .ust⟩, ⟨262, .art⟩, ⟨263, .ust⟩, ⟨264, .ust⟩, ⟨265, .ust⟩, ⟨266, .ust⟩, ⟨267, .ust⟩, ⟨268, .art⟩, ⟨269, .ust⟩, ⟨270, .ust⟩, ⟨271, .ust⟩, ⟨272, .ust⟩, ⟨273, .ust⟩, ⟨274, .art⟩, ⟨275, .ust⟩, ⟨276, .ust⟩, ⟨277, .ust⟩, ⟨278, .ust⟩, ⟨279, .ust⟩, ⟨280, .art⟩, ⟨281, .ust⟩, ⟨282, .pkt⟩, ⟨283, .pkt⟩, ⟨284, .pkt⟩, ⟨285, .pkt⟩, ⟨286, .pkt⟩, ⟨287, .pkt⟩, ⟨288, .pkt⟩, ⟨289, .pkt⟩, ⟨290, .pkt⟩, ⟨291, .pkt⟩, ⟨292, .ust⟩, ⟨293, .art⟩]
  refs := [⟨13, 4⟩, ⟨29, 4⟩, ⟨144, 4⟩, ⟨146, 4⟩, ⟨154, 4⟩, ⟨240, 4⟩, ⟨253, 4⟩, ⟨263, 4⟩, ⟨269, 4⟩, ⟨225, 24⟩, ⟨226, 24⟩, ⟨88, 27⟩, ⟨238, 29⟩, ⟨35, 30⟩, ⟨17, 33⟩, ⟨195, 35⟩, ⟨17, 36⟩, ⟨87, 36⟩, ⟨17, 53⟩, ⟨17, 57⟩, ⟨17, 64⟩, ⟨157, 74⟩, ⟨17, 77⟩, ⟨228, 80⟩, ⟨17, 88⟩, ⟨17, 90⟩, ⟨17, 95⟩, ⟨92, 101⟩, ⟨17, 103⟩, ⟨17, 106⟩, ⟨17, 117⟩, ⟨17, 123⟩, ⟨17, 129⟩, ⟨17, 132⟩, ⟨17, 133⟩, ⟨17, 139⟩, ⟨156, 146⟩, ⟨157, 146⟩, ⟨292, 150⟩, ⟨17, 155⟩, ⟨17, 178⟩, ⟨17, 190⟩, ⟨17, 193⟩, ⟨214, 198⟩, ⟨214, 204⟩, ⟨237, 222⟩, ⟨266, 240⟩, ⟨264, 241⟩, ⟨266, 251⟩, ⟨275, 253⟩]
  repealed := [81, 89, 158, 159, 160, 163, 164, 165, 166, 167, 183, 186]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 34, 35, 36, 37]
  gaps := [(27, 34)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 163, 168, 169, 170, 170, 171, 172, 172, 173, 174, 175, 176, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293]

/-- dubel: art. 24 ust. 1 pkt 1 -/
theorem dup_0 : own[163]! = own[168]! := by decide +kernel
/-- dubel: art. 24 ust. 1 pkt 3 -/
theorem dup_1 : own[171]! = own[172]! := by decide +kernel
/-- dubel: art. 24 ust. 3 -/
theorem dup_2 : own[174]! = own[175]! := by decide +kernel
/-- dubel: art. 24 ust. 5 -/
theorem dup_3 : own[177]! = own[180]! := by decide +kernel
/-- dubel: art. 24 ust. 5 pkt 1 -/
theorem dup_4 : own[178]! = own[181]! := by decide +kernel
/-- dubel: art. 24 ust. 5 pkt 2 -/
theorem dup_5 : own[179]! = own[182]! := by decide +kernel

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
-- luka: art. 27 -> art. 34

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) ∧ own[163]! = own[168]! ∧ own[171]! = own[172]! ∧ own[174]! = own[175]! ∧ own[177]! = own[180]! ∧ own[178]! = own[181]! ∧ own[179]! = own[182]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5⟩

end PlLaw.Acts.DU_2018_2212
