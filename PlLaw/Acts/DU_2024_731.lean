import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/731: Ustawa z dnia 26 kwietnia 2024 r. o zapewnianiu spełniania wymagań dostępności niektórych produktów i usług przez podmioty gospodarcze (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lexifina, wersja 2025-06-28), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2024_731
open PlLaw

def act : Act where
  eli := "DU/2024/731"
  title := "Ustawa z dnia 26 kwietnia 2024 r. o zapewnianiu spełniania wymagań dostępności niektórych produktów i usług przez podmioty gospodarcze"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 5", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 21 ust. 6", "art. 21 ust. 7", "art. 21 ust. 8", "art. 21 ust. 9", "art. 21 ust. 10", "art. 21 ust. 11", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 5", "art. 23 ust. 6", "art. 23 ust. 7", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 6", "art. 24 ust. 7", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 3", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 37 ust. 3", "art. 37 ust. 4", "art. 37 ust. 5", "art. 37 ust. 6", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 38 ust. 3", "art. 39", "art. 40", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 43", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44 ust. 3", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 45 ust. 3", "art. 45 ust. 4", "art. 45 ust. 5", "art. 46", "art. 47", "art. 47 ust. 1", "art. 47 ust. 2", "art. 47 ust. 3", "art. 47 ust. 4", "art. 47 ust. 5", "art. 47 ust. 6", "art. 47 ust. 7", "art. 47 ust. 8", "art. 48", "art. 48 ust. 1", "art. 48 ust. 2", "art. 48 ust. 3", "art. 48 ust. 4", "art. 48 ust. 5", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 3", "art. 50", "art. 50 ust. 1", "art. 50 ust. 2", "art. 50 ust. 3", "art. 50 ust. 4", "art. 50 ust. 5", "art. 50 ust. 6", "art. 50 ust. 7", "art. 51", "art. 51 ust. 1", "art. 51 ust. 2", "art. 51 ust. 3", "art. 52", "art. 52 ust. 1", "art. 52 ust. 2", "art. 53", "art. 54", "art. 55", "art. 55 ust. 1", "art. 55 ust. 2", "art. 56", "art. 56 ust. 1", "art. 56 ust. 2", "art. 56 ust. 3", "art. 56 ust. 4", "art. 56 ust. 5", "art. 56 ust. 6", "art. 57", "art. 58", "art. 58 ust. 1", "art. 58 ust. 2", "art. 58 ust. 3", "art. 58 ust. 4", "art. 59", "art. 60", "art. 61", "art. 61 ust. 1", "art. 61 ust. 2", "art. 61 ust. 3", "art. 61 ust. 4", "art. 61 ust. 5", "art. 61 ust. 6", "art. 61 ust. 7", "art. 61 ust. 8", "art. 61 ust. 9", "art. 62", "art. 62 ust. 1", "art. 62 ust. 2", "art. 63", "art. 64", "art. 65", "art. 65 ust. 1", "art. 65 ust. 2", "art. 65 ust. 3", "art. 65 ust. 4", "art. 65 ust. 5", "art. 66", "art. 67", "art. 67 ust. 1", "art. 67 ust. 2", "art. 67 ust. 3", "art. 67 ust. 4", "art. 67 ust. 5", "art. 68", "art. 68 ust. 1", "art. 68 ust. 2", "art. 68 ust. 3", "art. 68 ust. 4", "art. 68 ust. 5", "art. 68 ust. 6", "art. 69", "art. 70", "art. 71", "art. 71 ust. 1", "art. 71 ust. 2", "art. 71 ust. 3", "art. 72", "art. 72 ust. 1", "art. 72 ust. 2", "art. 72 ust. 3", "art. 72 ust. 4", "art. 73", "art. 73 ust. 1", "art. 73 ust. 2", "art. 73 ust. 3", "art. 73 ust. 4", "art. 73 ust. 5", "art. 73 ust. 6", "art. 73 ust. 7", "art. 74", "art. 75", "art. 76", "art. 77", "art. 78", "art. 79", "art. 80", "art. 81", "art. 82", "art. 83", "art. 84", "art. 85", "art. 85 ust. 1", "art. 85 ust. 2", "art. 85 ust. 3", "art. 86", "art. 87", "art. 88", "art. 7 ust. 1 pkt 1", "art. 29 pkt 2", "art. 32 ust. 2 pkt 1 lit. a", "art. 45 ust. 1 pkt 1", "art. 45 ust. 1 pkt 3", "art. 52 ust. 1 pkt 1", "art. 52 ust. 1 pkt 2", "art. 62 ust. 1 pkt 1", "art. 62 ust. 1 pkt 2", "art. 68 ust. 1 pkt 2", "art. 32 ust. 2 pkt 7", "art. 32 ust. 2 pkt 6", "art. 29 pkt 10", "art. 29 pkt 12", "art. 30 pkt 6", "art. 30 pkt 7"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .art⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .ust⟩, ⟨257, .ust⟩, ⟨258, .ust⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .art⟩]
  refs := [⟨233, 3⟩, ⟨18, 9⟩, ⟨19, 9⟩, ⟨21, 9⟩, ⟨32, 9⟩, ⟨34, 9⟩, ⟨115, 9⟩, ⟨115, 9⟩, ⟨237, 9⟩, ⟨74, 10⟩, ⟨10, 12⟩, ⟨14, 12⟩, ⟨18, 12⟩, ⟨19, 12⟩, ⟨21, 12⟩, ⟨32, 12⟩, ⟨34, 12⟩, ⟨115, 12⟩, ⟨115, 12⟩, ⟨237, 12⟩, ⟨10, 13⟩, ⟨21, 13⟩, ⟨32, 13⟩, ⟨34, 13⟩, ⟨115, 13⟩, ⟨115, 13⟩, ⟨237, 13⟩, ⟨10, 18⟩, ⟨21, 18⟩, ⟨32, 18⟩, ⟨34, 18⟩, ⟨115, 18⟩, ⟨115, 18⟩, ⟨237, 18⟩, ⟨10, 19⟩, ⟨21, 19⟩, ⟨32, 19⟩, ⟨34, 19⟩, ⟨115, 19⟩, ⟨115, 19⟩, ⟨237, 19⟩, ⟨23, 20⟩, ⟨24, 20⟩, ⟨26, 20⟩, ⟨28, 20⟩, ⟨29, 20⟩, ⟨30, 20⟩, ⟨32, 20⟩, ⟨34, 20⟩, ⟨51, 20⟩, ⟨115, 20⟩, ⟨115, 20⟩, ⟨237, 20⟩, ⟨90, 22⟩, ⟨90, 22⟩, ⟨32, 23⟩, ⟨34, 23⟩, ⟨51, 23⟩, ⟨115, 23⟩, ⟨115, 23⟩, ⟨237, 23⟩, ⟨32, 24⟩, ⟨34, 24⟩, ⟨115, 24⟩, ⟨115, 24⟩, ⟨237, 24⟩, ⟨32, 25⟩, ⟨34, 25⟩, ⟨115, 25⟩, ⟨115, 25⟩, ⟨237, 25⟩, ⟨93, 27⟩, ⟨32, 28⟩, ⟨34, 28⟩, ⟨115, 28⟩, ⟨115, 28⟩, ⟨237, 28⟩, ⟨32, 29⟩, ⟨34, 29⟩, ⟨115, 29⟩, ⟨115, 29⟩, ⟨237, 29⟩, ⟨32, 30⟩, ⟨34, 30⟩, ⟨115, 30⟩, ⟨115, 30⟩, ⟨237, 30⟩, ⟨115, 31⟩, ⟨115, 31⟩, ⟨237, 31⟩, ⟨237, 31⟩, ⟨119, 39⟩, ⟨233, 39⟩, ⟨168, 40⟩, ⟨201, 40⟩, ⟨63, 41⟩, ⟨122, 41⟩, ⟨164, 41⟩, ⟨164, 41⟩, ⟨165, 41⟩, ⟨166, 41⟩, ⟨164, 42⟩, ⟨165, 42⟩, ⟨115, 51⟩, ⟨115, 51⟩, ⟨124, 51⟩, ⟨168, 51⟩, ⟨176, 51⟩, ⟨115, 52⟩, ⟨115, 52⟩, ⟨124, 52⟩, ⟨168, 52⟩, ⟨176, 52⟩, ⟨83, 53⟩, ⟨85, 54⟩, ⟨122, 54⟩, ⟨237, 54⟩, ⟨85, 55⟩, ⟨84, 57⟩, ⟨115, 61⟩, ⟨115, 61⟩, ⟨124, 61⟩, ⟨168, 61⟩, ⟨176, 61⟩, ⟨84, 67⟩, ⟨115, 68⟩, ⟨115, 68⟩, ⟨124, 68⟩, ⟨168, 68⟩, ⟨176, 68⟩, ⟨85, 71⟩, ⟨86, 71⟩, ⟨115, 71⟩, ⟨115, 71⟩, ⟨124, 71⟩, ⟨168, 71⟩, ⟨176, 71⟩, ⟨83, 72⟩, ⟨115, 75⟩, ⟨115, 75⟩, ⟨124, 75⟩, ⟨168, 75⟩, ⟨176, 75⟩, ⟨237, 77⟩, ⟨84, 79⟩, ⟨237, 79⟩, ⟨115, 83⟩, ⟨115, 83⟩, ⟨124, 83⟩, ⟨168, 83⟩, ⟨176, 83⟩, ⟨115, 85⟩, ⟨115, 85⟩, ⟨124, 85⟩, ⟨168, 85⟩, ⟨176, 85⟩, ⟨115, 86⟩, ⟨115, 86⟩, ⟨124, 86⟩, ⟨168, 86⟩, ⟨176, 86⟩, ⟨115, 88⟩, ⟨115, 88⟩, ⟨124, 88⟩, ⟨201, 88⟩, ⟨206, 88⟩, ⟨122, 89⟩, ⟨237, 89⟩, ⟨115, 91⟩, ⟨115, 91⟩, ⟨124, 91⟩, ⟨201, 91⟩, ⟨206, 91⟩, ⟨115, 95⟩, ⟨115, 95⟩, ⟨124, 95⟩, ⟨168, 95⟩, ⟨176, 95⟩, ⟨78, 100⟩, ⟨85, 100⟩, ⟨217, 109⟩, ⟨8, 117⟩, ⟨46, 117⟩, ⟨47, 117⟩, ⟨48, 117⟩, ⟨49, 117⟩, ⟨77, 117⟩, ⟨79, 117⟩, ⟨79, 117⟩, ⟨80, 117⟩, ⟨85, 117⟩, ⟨85, 117⟩, ⟨85, 117⟩, ⟨85, 117⟩, ⟨85, 117⟩, ⟨86, 117⟩, ⟨86, 117⟩, ⟨86, 117⟩, ⟨86, 117⟩, ⟨90, 117⟩, ⟨90, 117⟩, ⟨90, 117⟩, ⟨95, 117⟩, ⟨98, 117⟩, ⟨118, 124⟩, ⟨119, 124⟩, ⟨161, 130⟩, ⟨185, 168⟩, ⟨118, 170⟩, ⟨119, 170⟩, ⟨141, 170⟩, ⟨166, 170⟩, ⟨171, 170⟩, ⟨222, 170⟩, ⟨226, 170⟩, ⟨185, 176⟩, ⟨186, 176⟩, ⟨187, 176⟩, ⟨237, 176⟩, ⟨238, 176⟩, ⟨239, 176⟩, ⟨118, 203⟩, ⟨119, 203⟩, ⟨166, 203⟩, ⟨204, 203⟩, ⟨222, 203⟩, ⟨226, 203⟩, ⟨237, 206⟩, ⟨238, 206⟩, ⟨239, 206⟩, ⟨113, 212⟩, ⟨118, 212⟩, ⟨219, 215⟩, ⟨221, 215⟩, ⟨222, 215⟩, ⟨224, 215⟩, ⟨118, 227⟩, ⟨8, 231⟩, ⟨118, 231⟩, ⟨120, 231⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨14, 262⟩, ⟨86, 263⟩, ⟨92, 264⟩, ⟨153, 265⟩, ⟨161, 266⟩, ⟨170, 267⟩, ⟨237, 267⟩, ⟨238, 267⟩, ⟨238, 267⟩, ⟨171, 268⟩, ⟨186, 268⟩, ⟨187, 268⟩, ⟨203, 269⟩, ⟨237, 269⟩, ⟨204, 270⟩, ⟨215, 271⟩, ⟨237, 272⟩, ⟨237, 273⟩, ⟨238, 274⟩, ⟨238, 275⟩, ⟨238, 276⟩, ⟨238, 277⟩]
-- usterka: art. 9 ust. 1 -> art. 7 ust. 1 pkt 1
-- usterka: art. 30 -> art. 29 pkt 2
-- usterka: art. 33 ust. 1 -> art. 32 ust. 2 pkt 1 lit. a
-- usterka: art. 49 ust. 2 -> art. 45 ust. 1 pkt 1
-- usterka: art. 50 ust. 6 -> art. 45 ust. 1 pkt 3
-- usterka: art. 53 -> art. 52 ust. 1 pkt 1
-- usterka: art. 73 ust. 1 -> art. 52 ust. 1 pkt 1
-- usterka: art. 73 ust. 2 -> art. 52 ust. 1 pkt 1
-- usterka: art. 73 ust. 2 -> art. 52 ust. 1 pkt 1
-- usterka: art. 54 -> art. 52 ust. 1 pkt 2
-- usterka: art. 58 ust. 3 -> art. 52 ust. 1 pkt 2
-- usterka: art. 58 ust. 4 -> art. 52 ust. 1 pkt 2
-- usterka: art. 63 -> art. 62 ust. 1 pkt 1
-- usterka: art. 73 ust. 1 -> art. 62 ust. 1 pkt 1
-- usterka: art. 64 -> art. 62 ust. 1 pkt 2
-- usterka: art. 67 ust. 3 -> art. 68 ust. 1 pkt 2
-- usterka: art. 73 ust. 1 -> art. 32 ust. 2 pkt 7
-- usterka: art. 73 ust. 1 -> art. 32 ust. 2 pkt 6
-- usterka: art. 73 ust. 2 -> art. 29 pkt 10
-- usterka: art. 73 ust. 2 -> art. 29 pkt 12
-- usterka: art. 73 ust. 2 -> art. 30 pkt 6
-- usterka: art. 73 ust. 2 -> art. 30 pkt 7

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2024_731
