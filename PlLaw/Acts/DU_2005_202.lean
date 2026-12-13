import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/202: Ustawa z dnia 20 stycznia 2005 r. o recyklingu pojazdów wycofanych z eksploatacji (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2020/2056 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2005_202
open PlLaw

def act : Act where
  eli := "DU/2005/202"
  title := "Ustawa z dnia 20 stycznia 2005 r. o recyklingu pojazdów wycofanych z eksploatacji"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1a", "art. 2 ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2a", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 10 lit. a", "art. 3 pkt 10 lit. b", "art. 3 pkt 10 lit. c", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 15 lit. a", "art. 3 pkt 15 lit. b", "art. 3 pkt 15 lit. c", "art. 3 pkt 15 lit. d", "art. 3 pkt 16", "art. 3a", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 11a ust. 2 pkt 1", "art. 11a ust. 2 pkt 2", "art. 12", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17a", "art. 17b", "art. 17b ust. 1", "art. 17b ust. 2", "art. 17b ust. 2 pkt 1", "art. 17b ust. 2 pkt 2", "art. 17b ust. 2 pkt 3", "art. 17b ust. 3", "art. 17b ust. 4", "art. 17b ust. 5", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21a", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 4 pkt 1", "art. 23 ust. 4 pkt 2", "art. 23 ust. 4 pkt 2 lit. a", "art. 23 ust. 4 pkt 2 lit. b", "art. 23 ust. 5", "art. 23 ust. 6", "art. 23 ust. 7", "art. 23 ust. 8", "art. 23 ust. 9", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 1 pkt 1", "art. 24 ust. 1 pkt 2", "art. 24 ust. 1a", "art. 24 ust. 1b", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 2a", "art. 28 ust. 3", "art. 28 ust. 4", "art. 28 ust. 5", "art. 28 ust. 5a", "art. 28 ust. 6", "art. 28 ust. 7", "art. 28 ust. 7 pkt 1", "art. 28 ust. 7 pkt 2", "art. 28 ust. 7 pkt 3", "art. 28 ust. 7 pkt 4", "art. 28a", "art. 28a ust. 1", "art. 28a ust. 2", "art. 28a ust. 3", "art. 28a ust. 3 pkt 1", "art. 28a ust. 3 pkt 2", "art. 28a ust. 4", "art. 28a ust. 5", "art. 28a ust. 6", "art. 28a ust. 7", "art. 29", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 2 pkt 1", "art. 31 ust. 2 pkt 2", "art. 31 ust. 2 pkt 3", "art. 31 ust. 3", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32a", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33 ust. 5", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 2 pkt 1", "art. 36 ust. 2 pkt 2", "art. 36 ust. 2 pkt 3", "art. 36 ust. 3", "art. 37", "art. 37 ust. 1", "art. 37 ust. 1a", "art. 37 ust. 2", "art. 38", "art. 38 ust. 1", "art. 38 ust. 1a", "art. 38 ust. 1b", "art. 38 ust. 2", "art. 38 ust. 3", "art. 38 ust. 4", "art. 38a", "art. 39", "art. 39 ust. 1", "art. 39 ust. 1 pkt 1", "art. 39 ust. 1 pkt 1 lit. a", "art. 39 ust. 1 pkt 1 lit. b", "art. 39 ust. 1 pkt 2", "art. 39 ust. 2", "art. 39 ust. 3", "art. 39 ust. 4", "art. 39 ust. 5", "art. 39 ust. 6", "art. 39 ust. 7", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 40 ust. 5", "art. 40 ust. 6", "art. 40 ust. 7", "art. 41", "art. 41 ust. 1", "art. 41 ust. 1a", "art. 41 ust. 2", "art. 41 ust. 3", "art. 41 ust. 4", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42 ust. 2 pkt 1", "art. 42 ust. 2 pkt 2", "art. 43", "art. 43a", "art. 43a ust. 1", "art. 43a ust. 2", "art. 43a ust. 3", "art. 44", "art. 45", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 47", "art. 48", "art. 48a", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 50", "art. 51", "art. 51 ust. 1", "art. 51 ust. 2", "art. 52", "art. 52a", "art. 52b", "art. 52b ust. 1", "art. 52b ust. 1 pkt 1", "art. 52b ust. 1 pkt 2", "art. 52b ust. 1 pkt 3", "art. 52b ust. 2", "art. 53", "art. 53 ust. 1", "art. 53 ust. 2", "art. 53a", "art. 53a ust. 1", "art. 53a ust. 1 pkt 1", "art. 53a ust. 1 pkt 2", "art. 53a ust. 1 pkt 3", "art. 53a ust. 2", "art. 53a ust. 3", "art. 53a ust. 4", "art. 53a ust. 5", "art. 54", "art. 60", "art. 61", "art. 62", "art. 63", "art. 63 pkt 1", "art. 63 pkt 2", "art. 63 pkt 3", "art. 63 pkt 4", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .art⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .art⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .ust⟩, ⟨216, .art⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .ust⟩, ⟨230, .pkt⟩, ⟨231, .lit⟩, ⟨232, .lit⟩, ⟨233, .pkt⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .art⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .art⟩, ⟨255, .ust⟩, ⟨256, .ust⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .ust⟩, ⟨262, .ust⟩, ⟨263, .ust⟩, ⟨264, .art⟩, ⟨265, .art⟩, ⟨266, .art⟩, ⟨267, .pkt⟩, ⟨268, .pkt⟩, ⟨269, .art⟩, ⟨270, .art⟩, ⟨271, .art⟩, ⟨272, .art⟩, ⟨273, .ust⟩, ⟨274, .ust⟩, ⟨275, .art⟩, ⟨276, .art⟩, ⟨277, .ust⟩, ⟨278, .ust⟩, ⟨279, .art⟩, ⟨280, .art⟩, ⟨281, .art⟩, ⟨282, .ust⟩, ⟨283, .pkt⟩, ⟨284, .pkt⟩, ⟨285, .pkt⟩, ⟨286, .ust⟩, ⟨287, .art⟩, ⟨288, .ust⟩, ⟨289, .ust⟩, ⟨290, .art⟩, ⟨291, .ust⟩, ⟨292, .pkt⟩, ⟨293, .pkt⟩, ⟨294, .pkt⟩, ⟨295, .ust⟩, ⟨296, .ust⟩, ⟨297, .ust⟩, ⟨298, .ust⟩, ⟨299, .art⟩, ⟨300, .art⟩, ⟨301, .art⟩, ⟨302, .art⟩, ⟨303, .art⟩, ⟨304, .pkt⟩, ⟨305, .pkt⟩, ⟨306, .pkt⟩, ⟨307, .pkt⟩, ⟨308, .pkt⟩, ⟨309, .pkt⟩]
  refs := [⟨73, 49⟩, ⟨73, 49⟩, ⟨73, 55⟩, ⟨73, 55⟩, ⟨264, 55⟩, ⟨304, 55⟩, ⟨302, 56⟩, ⟨73, 60⟩, ⟨73, 60⟩, ⟨265, 60⟩, ⟨304, 60⟩, ⟨73, 66⟩, ⟨73, 66⟩, ⟨266, 66⟩, ⟨8, 74⟩, ⟨305, 74⟩, ⟨8, 84⟩, ⟨305, 84⟩, ⟨8, 85⟩, ⟨305, 85⟩, ⟨8, 92⟩, ⟨305, 92⟩, ⟨8, 93⟩, ⟨305, 93⟩, ⟨8, 96⟩, ⟨305, 96⟩, ⟨8, 110⟩, ⟨270, 110⟩, ⟨8, 111⟩, ⟨8, 116⟩, ⟨271, 118⟩, ⟨8, 120⟩, ⟨199, 121⟩, ⟨199, 121⟩, ⟨273, 121⟩, ⟨8, 122⟩, ⟨306, 124⟩, ⟨139, 134⟩, ⟨199, 138⟩, ⟨199, 138⟩, ⟨277, 138⟩, ⟨277, 138⟩, ⟨149, 140⟩, ⟨149, 140⟩, ⟨199, 148⟩, ⟨199, 148⟩, ⟨278, 148⟩, ⟨278, 148⟩, ⟨158, 152⟩, ⟨305, 159⟩, ⟨174, 160⟩, ⟨300, 160⟩, ⟨233, 195⟩, ⟨274, 197⟩, ⟨277, 197⟩, ⟨277, 197⟩, ⟨278, 197⟩, ⟨278, 197⟩, ⟨280, 207⟩, ⟨250, 219⟩, ⟨282, 220⟩, ⟨286, 224⟩, ⟨8, 228⟩, ⟨8, 240⟩, ⟨8, 248⟩, ⟨247, 255⟩, ⟨288, 264⟩, ⟨289, 264⟩, ⟨304, 264⟩, ⟨288, 265⟩, ⟨289, 265⟩, ⟨304, 265⟩, ⟨288, 266⟩, ⟨289, 266⟩, ⟨288, 270⟩, ⟨289, 270⟩, ⟨288, 272⟩, ⟨289, 272⟩, ⟨288, 276⟩, ⟨289, 276⟩, ⟨288, 280⟩, ⟨289, 280⟩, ⟨288, 281⟩, ⟨289, 281⟩, ⟨305, 300⟩, ⟨304, 302⟩]
  repealed := [37, 83, 100, 115, 146, 147, 150, 161, 171, 183, 227, 259, 269, 275, 279]
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 113, 114, 115, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 140, 141, 142, 142, 143, 144, 144, 145, 145, 146, 146, 147, 147, 148, 149, 149, 150, 151, 152, 153, 154, 154, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 199, 200, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 277, 278, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307]

/-- dubel: art. 10 -/
theorem dup_0 : own[73]! = own[74]! := by decide +kernel
/-- dubel: art. 19 pkt 2 -/
theorem dup_1 : own[114]! = own[115]! := by decide +kernel
/-- dubel: art. 20 -/
theorem dup_2 : own[117]! = own[118]! := by decide +kernel
/-- dubel: art. 24 ust. 1 pkt 1 -/
theorem dup_3 : own[143]! = own[144]! := by decide +kernel
/-- dubel: art. 24 ust. 1a -/
theorem dup_4 : own[146]! = own[147]! := by decide +kernel
/-- dubel: art. 24 ust. 2 -/
theorem dup_5 : own[149]! = own[150]! := by decide +kernel
/-- dubel: art. 24 ust. 3 -/
theorem dup_6 : own[151]! = own[152]! := by decide +kernel
/-- dubel: art. 24 ust. 4 -/
theorem dup_7 : own[153]! = own[154]! := by decide +kernel
/-- dubel: art. 24 ust. 5 -/
theorem dup_8 : own[155]! = own[156]! := by decide +kernel
/-- dubel: art. 25 ust. 1 -/
theorem dup_9 : own[158]! = own[159]! := by decide +kernel
/-- dubel: art. 27 pkt 1 -/
theorem dup_10 : own[164]! = own[165]! := by decide +kernel
/-- dubel: art. 33 ust. 2 -/
theorem dup_11 : own[211]! = own[212]! := by decide +kernel
/-- dubel: art. 33 ust. 3 -/
theorem dup_12 : own[213]! = own[214]! := by decide +kernel
/-- dubel: art. 51 ust. 1 -/
theorem dup_13 : own[291]! = own[292]! := by decide +kernel
/-- dubel: art. 51 ust. 2 -/
theorem dup_14 : own[293]! = own[294]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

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
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[73]! = own[74]! ∧ own[114]! = own[115]! ∧ own[117]! = own[118]! ∧ own[143]! = own[144]! ∧ own[146]! = own[147]! ∧ own[149]! = own[150]! ∧ own[151]! = own[152]! ∧ own[153]! = own[154]! ∧ own[155]! = own[156]! ∧ own[158]! = own[159]! ∧ own[164]! = own[165]! ∧ own[211]! = own[212]! ∧ own[213]! = own[214]! ∧ own[291]! = own[292]! ∧ own[293]! = own[294]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9, dup_10, dup_11, dup_12, dup_13, dup_14⟩

end PlLaw.Acts.DU_2005_202
