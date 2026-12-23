import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/623: Ustawa z dnia 19 marca 2004 r. Przepisy wprowadzające ustawę - Prawo celne (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2004_623
open PlLaw

def act : Act where
  eli := "DU/2004/623"
  title := "Ustawa z dnia 19 marca 2004 r. Przepisy wprowadzające ustawę - Prawo celne"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 4", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 4", "art. 18 pkt 5", "art. 18 pkt 6", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 1 lit. a", "art. 20 pkt 1 lit. b", "art. 20 pkt 1 lit. c", "art. 20 pkt 1 lit. d", "art. 20 pkt 2", "art. 1b", "art. 1b pkt 1", "art. 1b pkt 2", "art. 1b pkt 3", "art. 1b pkt 4", "art. 1b pkt 5", "art. 1b pkt 6", "art. 1b pkt 7", "art. 1b pkt 8", "art. 1c", "art. 1c pkt 1", "art. 1c pkt 2", "art. 1c pkt 3", "art. 1c pkt 4", "art. 1c pkt 5", "art. 1c pkt 6", "art. 1c pkt 7", "art. 1c pkt 8", "art. 1d", "art. 1d ust. 1", "art. 1d ust. 2", "art. 1d ust. 3", "art. 1d ust. 4", "art. 1d ust. 5", "art. 1e", "art. 1e ust. 1", "art. 1e ust. 2", "art. 1f", "art. 1f ust. 1", "art. 1f ust. 2", "art. 1f ust. 3", "art. 1g", "art. 1g ust. 1", "art. 1g ust. 2", "art. 1g ust. 2 pkt 3", "art. 1g ust. 2 pkt 4", "art. 6h", "art. 6h ust. 1", "art. 6h ust. 2", "art. 6i", "art. 6i ust. 1", "art. 6i ust. 2", "art. 6i ust. 2 pkt 1", "art. 6i ust. 2 pkt 2", "art. 6i ust. 3", "art. 6j", "art. 6k", "art. 6l", "art. 6l ust. 1", "art. 6l ust. 1 pkt 1", "art. 6l ust. 1 pkt 2", "art. 6l ust. 1 pkt 3", "art. 6l ust. 1 pkt 4", "art. 6l ust. 1 pkt 5", "art. 6l ust. 1 pkt 6", "art. 6l ust. 1 pkt 7", "art. 6l ust. 1 pkt 8", "art. 6l ust. 2", "art. 6l ust. 3", "art. 6m", "art. 6m ust. 1", "art. 6m ust. 2", "art. 6n", "art. 6n pkt 1", "art. 6n pkt 1 lit. a", "art. 6n pkt 1 lit. b", "art. 6n pkt 1 lit. c", "art. 6n pkt 2", "art. 6o", "art. 6o ust. 1", "art. 6o ust. 2", "art. 6o ust. 3", "art. 6o ust. 4", "art. 6p", "art. 6p ust. 1", "art. 6p ust. 2", "art. 6p ust. 3", "art. 6p ust. 4", "art. 6q", "art. 6r", "art. 6s", "art. 6s ust. 1", "art. 6s ust. 1 pkt 1", "art. 6s ust. 1 pkt 2", "art. 6s ust. 2", "art. 6s ust. 3", "art. 6s ust. 3 pkt 1", "art. 6s ust. 3 pkt 2", "art. 6s ust. 3 pkt 3", "art. 6t", "art. 6u", "art. 6u ust. 1", "art. 6u ust. 2", "art. 6w", "art. 6w pkt 1", "art. 6w pkt 2", "art. 6w pkt 3", "art. 6x", "art. 6x ust. 1", "art. 6x ust. 2", "art. 6x ust. 3", "art. 6x ust. 3 pkt 1", "art. 6x ust. 3 pkt 2", "art. 6x ust. 3 pkt 3", "art. 6x ust. 3 pkt 4", "art. 6x ust. 4", "art. 6x ust. 4 pkt 1", "art. 6x ust. 4 pkt 2", "art. 6x ust. 4 pkt 3", "art. 6x ust. 4 pkt 4", "art. 6x ust. 5", "art. 6x ust. 6", "art. 6y", "art. 6y ust. 1", "art. 6y ust. 1 pkt 1", "art. 6y ust. 1 pkt 2", "art. 6y ust. 1 pkt 3", "art. 6y ust. 1 pkt 4", "art. 6y ust. 2", "art. 6y ust. 3", "art. 6z", "art. 6z ust. 1", "art. 6z ust. 1 pkt 1", "art. 6z ust. 1 pkt 2", "art. 6z ust. 1 pkt 3", "art. 6z ust. 2", "art. 6z ust. 3", "art. 6za", "art. 6za ust. 1", "art. 6za ust. 2", "art. 6zb", "art. 6zb ust. 1", "art. 6zb ust. 2", "art. 6zb ust. 3", "art. 6zb ust. 4", "art. 6zb ust. 5", "art. 6zb ust. 6", "art. 6zc", "art. 6zc ust. 1", "art. 6zc ust. 2", "art. 6zc ust. 3", "art. 6zc ust. 4", "art. 6zd", "art. 6zd ust. 1", "art. 6zd ust. 1 pkt 1", "art. 6zd ust. 1 pkt 2", "art. 6zd ust. 1 pkt 3", "art. 6zd ust. 1 pkt 4", "art. 6zd ust. 1 pkt 5", "art. 6zd ust. 1 pkt 6", "art. 6zd ust. 1 pkt 7", "art. 6zd ust. 1 pkt 8", "art. 6zd ust. 1 pkt 9", "art. 6zd ust. 1 pkt 10", "art. 6zd ust. 1 pkt 11", "art. 6zd ust. 2", "art. 6zd ust. 3", "art. 6zd ust. 4", "art. 6zd ust. 5", "art. 6ze", "art. 6ze ust. 1", "art. 6ze ust. 1 pkt 1", "art. 6ze ust. 1 pkt 2", "art. 6ze ust. 1 pkt 3", "art. 6ze ust. 1 pkt 4", "art. 6ze ust. 1 pkt 5", "art. 6ze ust. 2", "art. 6ze ust. 3", "art. 6ze ust. 4", "art. 6zf", "art. 6zf ust. 1", "art. 6zf ust. 2", "art. 6zf ust. 2 pkt 1", "art. 6zf ust. 2 pkt 2", "art. 6zf ust. 2 pkt 3", "art. 6zf ust. 2 pkt 4", "art. 6zf ust. 2 pkt 5", "art. 6zf ust. 2 pkt 6", "art. 6zf ust. 2 pkt 7", "art. 6zf ust. 3", "art. 6zf ust. 4", "art. 6zf ust. 5", "art. 6zf ust. 6", "art. 6zf ust. 7", "art. 6zf ust. 8", "art. 6zf ust. 9", "art. 6zf ust. 10", "art. 6zf ust. 11", "art. 6zg", "art. 6zg ust. 1", "art. 6zg ust. 2", "art. 6zg ust. 3", "art. 6zg ust. 4", "art. 6zh", "art. 6zi", "art. 6zi ust. 1", "art. 6zi ust. 2", "art. 6zi ust. 3", "art. 6zi ust. 4", "art. 6zi ust. 5", "art. 6zj", "art. 6zj ust. 1", "art. 6zj ust. 1 pkt 1", "art. 6zj ust. 1 pkt 2", "art. 6zj ust. 1 pkt 3", "art. 6zj ust. 2", "art. 6zj ust. 3", "art. 6zj ust. 4", "art. 6zk", "art. 6zk ust. 1", "art. 6zk ust. 2", "art. 6zk ust. 3", "art. 6zk ust. 4", "art. 6zk ust. 5", "art. 6zl", "art. 6zl ust. 1", "art. 6zl ust. 2", "art. 6zm", "art. 6zm ust. 1", "art. 6zm ust. 2", "art. 6zm ust. 3", "art. 6zn", "art. 6zn ust. 1", "art. 6zn ust. 1 pkt 1", "art. 6zn ust. 1 pkt 2", "art. 6zn ust. 2", "art. 6zn ust. 2 pkt 5", "art. 6zn ust. 2 pkt 6", "art. 6zn ust. 2 pkt 7", "art. 6zn ust. 2 pkt 7 lit. a", "art. 6zn ust. 2 pkt 7 lit. b", "art. 6zn ust. 2 pkt 8", "art. 6zn ust. 2 pkt 9", "art. 21", "art. 21 pkt 1", "art. 21 pkt 1 lit. a", "art. 21 pkt 1 lit. b", "art. 21 pkt 1 lit. c", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 4 lit. a", "art. 21 pkt 4 lit. b", "art. 22", "art. 23", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 2 lit. a", "art. 24 pkt 2 lit. b", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 4 lit. a", "art. 24 pkt 4 lit. b", "art. 24 pkt 5", "art. 24 pkt 6", "art. 25", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 37 pkt 1", "art. 37 pkt 2", "art. 38", "art. 39"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .pkt⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .art⟩, ⟨245, .ust⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .art⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .art⟩, ⟨254, .ust⟩, ⟨255, .ust⟩, ⟨256, .ust⟩, ⟨257, .art⟩, ⟨258, .ust⟩, ⟨259, .pkt⟩, ⟨260, .pkt⟩, ⟨261, .ust⟩, ⟨262, .pkt⟩, ⟨263, .pkt⟩, ⟨264, .pkt⟩, ⟨265, .lit⟩, ⟨266, .lit⟩, ⟨267, .pkt⟩, ⟨268, .pkt⟩, ⟨269, .art⟩, ⟨270, .pkt⟩, ⟨271, .lit⟩, ⟨272, .lit⟩, ⟨273, .lit⟩, ⟨274, .pkt⟩, ⟨275, .pkt⟩, ⟨276, .pkt⟩, ⟨277, .lit⟩, ⟨278, .lit⟩, ⟨279, .art⟩, ⟨280, .art⟩, ⟨281, .art⟩, ⟨282, .pkt⟩, ⟨283, .pkt⟩, ⟨284, .lit⟩, ⟨285, .lit⟩, ⟨286, .pkt⟩, ⟨287, .pkt⟩, ⟨288, .lit⟩, ⟨289, .lit⟩, ⟨290, .pkt⟩, ⟨291, .pkt⟩, ⟨292, .art⟩, ⟨293, .art⟩, ⟨294, .art⟩, ⟨295, .ust⟩, ⟨296, .ust⟩, ⟨297, .ust⟩, ⟨298, .ust⟩, ⟨299, .art⟩, ⟨300, .ust⟩, ⟨301, .ust⟩, ⟨302, .art⟩, ⟨303, .art⟩, ⟨304, .art⟩, ⟨305, .pkt⟩, ⟨306, .pkt⟩, ⟨307, .art⟩, ⟨308, .art⟩, ⟨309, .art⟩, ⟨310, .art⟩, ⟨311, .art⟩, ⟨312, .art⟩, ⟨313, .pkt⟩, ⟨314, .pkt⟩, ⟨315, .art⟩, ⟨316, .art⟩]
  refs := [⟨313, 0⟩, ⟨262, 13⟩, ⟨264, 20⟩, ⟨315, 29⟩, ⟨161, 150⟩, ⟨162, 155⟩, ⟨176, 168⟩, ⟨177, 168⟩, ⟨251, 230⟩, ⟨251, 244⟩, ⟨313, 292⟩, ⟨314, 292⟩, ⟨302, 294⟩, ⟨303, 294⟩, ⟨307, 295⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39]
  gaps := []
  held := [279]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 275, 276, 277, 278, 279, 280, 281, 282, 283, 284, 285, 286, 287, 288, 289, 290, 291, 292, 293, 294, 295, 296, 297, 298, 299, 300, 301, 302, 303, 304, 305, 306, 307, 308, 309, 310, 311, 312, 313, 314, 315, 316]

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

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [279]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 22 (P 9/04)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_2004_623
