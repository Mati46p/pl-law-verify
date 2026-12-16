import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/588: Ustawa z dnia 9 marca 2023 r. o rejestracji i ochronie nazw pochodzenia, oznaczeń geograficznych oraz gwarantowanych tradycyjnych specjalności produktów rolnych i środków spożywczych, win lub napojów spirytusowych oraz o produktach tradycyjnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lexifina, wersja 2023-04-28), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_588
open PlLaw

def act : Act where
  eli := "DU/2023/588"
  title := "Ustawa z dnia 9 marca 2023 r. o rejestracji i ochronie nazw pochodzenia, oznaczeń geograficznych oraz gwarantowanych tradycyjnych specjalności produktów rolnych i środków spożywczych, win lub napojów spirytusowych oraz o produktach tradycyjnych"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 7", "art. 10 ust. 8", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 19 ust. 6", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 23", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30 ust. 4", "art. 30 ust. 5", "art. 30 ust. 6", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 3", "art. 31 ust. 4", "art. 31 ust. 5", "art. 31 ust. 6", "art. 31 ust. 7", "art. 31 ust. 8", "art. 31 ust. 9", "art. 31 ust. 10", "art. 31 ust. 11", "art. 31 ust. 12", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 5", "art. 32 ust. 6", "art. 32 ust. 7", "art. 32 ust. 8", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 35 ust. 5", "art. 35 ust. 6", "art. 35 ust. 7", "art. 35 ust. 8", "art. 35 ust. 9", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 36 ust. 5", "art. 36 ust. 6", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 37 ust. 3", "art. 37 ust. 4", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 38 ust. 3", "art. 39", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 40 ust. 5", "art. 40 ust. 6", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 41 ust. 3", "art. 41 ust. 4", "art. 41 ust. 5", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 43 ust. 3", "art. 44", "art. 45", "art. 45 ust. 1", "art. 45 ust. 2", "art. 46", "art. 46 ust. 1", "art. 46 ust. 2", "art. 46 ust. 3", "art. 47", "art. 48", "art. 48 ust. 1", "art. 48 ust. 2", "art. 48 ust. 3", "art. 48 ust. 4", "art. 48 ust. 5", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 3", "art. 50", "art. 50 ust. 1", "art. 50 ust. 2", "art. 51", "art. 51 ust. 1", "art. 51 ust. 2", "art. 51 ust. 3", "art. 52", "art. 52 ust. 1", "art. 52 ust. 2", "art. 53", "art. 53 ust. 1", "art. 53 ust. 2", "art. 53 ust. 3", "art. 53 ust. 4", "art. 53 ust. 5", "art. 54", "art. 54 ust. 1", "art. 54 ust. 2", "art. 54 ust. 3", "art. 55", "art. 56", "art. 56 ust. 1", "art. 56 ust. 2", "art. 56 ust. 3", "art. 56 ust. 4", "art. 56 ust. 5", "art. 57", "art. 57 ust. 1", "art. 57 ust. 2", "art. 57 ust. 3", "art. 57 ust. 4", "art. 57 ust. 5", "art. 57 ust. 6", "art. 58", "art. 59", "art. 60", "art. 61", "art. 62", "art. 63", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 70 ust. 1", "art. 70 ust. 2", "art. 71", "art. 71 ust. 1", "art. 71 ust. 2", "art. 72", "art. 73", "art. 74", "art. 75", "art. 76", "art. 77", "art. 78", "art. 78 ust. 1", "art. 78 ust. 2", "art. 79", "art. 79 ust. 1", "art. 79 ust. 2", "art. 80", "art. 81", "art. 82", "art. 6 ust. 2 pkt 2", "art. 40 ust. 5 pkt 1", "art. 50 ust. 1 pkt 1", "art. 55 pkt 1", "art. 55 pkt 2", "art. 81 pkt 1", "art. 81 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .art⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .art⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .art⟩, ⟨253, .ust⟩, ⟨254, .ust⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .art⟩, ⟨258, .art⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .art⟩, ⟨262, .ust⟩, ⟨263, .ust⟩, ⟨264, .art⟩, ⟨265, .ust⟩, ⟨266, .ust⟩, ⟨267, .art⟩, ⟨268, .art⟩, ⟨269, .art⟩]
  refs := [⟨1, 1⟩, ⟨25, 17⟩, ⟨26, 17⟩, ⟨35, 19⟩, ⟨36, 19⟩, ⟨38, 19⟩, ⟨71, 19⟩, ⟨72, 19⟩, ⟨74, 19⟩, ⟨78, 19⟩, ⟨79, 19⟩, ⟨80, 19⟩, ⟨25, 23⟩, ⟨26, 23⟩, ⟨35, 23⟩, ⟨36, 23⟩, ⟨38, 23⟩, ⟨71, 23⟩, ⟨72, 23⟩, ⟨74, 23⟩, ⟨78, 23⟩, ⟨79, 23⟩, ⟨80, 23⟩, ⟨183, 23⟩, ⟨74, 28⟩, ⟨80, 28⟩, ⟨74, 29⟩, ⟨80, 29⟩, ⟨10, 31⟩, ⟨51, 31⟩, ⟨74, 31⟩, ⟨81, 31⟩, ⟨85, 32⟩, ⟨89, 32⟩, ⟨74, 39⟩, ⟨80, 39⟩, ⟨85, 41⟩, ⟨89, 41⟩, ⟨74, 44⟩, ⟨80, 44⟩, ⟨74, 47⟩, ⟨81, 47⟩, ⟨74, 50⟩, ⟨81, 50⟩, ⟨54, 51⟩, ⟨61, 51⟩, ⟨81, 53⟩, ⟨81, 57⟩, ⟨65, 58⟩, ⟨97, 61⟩, ⟨74, 64⟩, ⟨81, 64⟩, ⟨80, 66⟩, ⟨87, 83⟩, ⟨97, 96⟩, ⟨220, 107⟩, ⟨220, 114⟩, ⟨142, 117⟩, ⟨144, 117⟩, ⟨223, 119⟩, ⟨223, 119⟩, ⟨220, 124⟩, ⟨223, 124⟩, ⟨220, 142⟩, ⟨220, 144⟩, ⟨267, 146⟩, ⟨220, 148⟩, ⟨220, 148⟩, ⟨220, 149⟩, ⟨220, 149⟩, ⟨220, 155⟩, ⟨172, 169⟩, ⟨212, 188⟩, ⟨194, 189⟩, ⟨200, 189⟩, ⟨201, 189⟩, ⟨204, 189⟩, ⟨204, 189⟩, ⟨209, 189⟩, ⟨211, 192⟩, ⟨212, 192⟩, ⟨215, 192⟩, ⟨212, 193⟩, ⟨212, 199⟩, ⟨204, 201⟩, ⟨212, 203⟩, ⟨212, 206⟩, ⟨233, 219⟩, ⟨234, 219⟩, ⟨235, 219⟩, ⟨236, 219⟩, ⟨231, 220⟩, ⟨233, 223⟩, ⟨234, 223⟩, ⟨235, 223⟩, ⟨236, 223⟩, ⟨232, 224⟩, ⟨233, 224⟩, ⟨234, 224⟩, ⟨235, 224⟩, ⟨236, 224⟩, ⟨253, 244⟩, ⟨255, 244⟩, ⟨256, 244⟩, ⟨257, 244⟩, ⟨259, 244⟩, ⟨259, 244⟩, ⟨254, 268⟩, ⟨263, 268⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨23, 270⟩, ⟨173, 271⟩, ⟨207, 272⟩, ⟨231, 273⟩, ⟨232, 274⟩, ⟨253, 275⟩, ⟨255, 275⟩, ⟨253, 276⟩, ⟨255, 276⟩]
-- usterka: art. 7 -> art. 6 ust. 2 pkt 2
-- usterka: art. 41 ust. 2 -> art. 40 ust. 5 pkt 1
-- usterka: art. 51 ust. 1 -> art. 50 ust. 1 pkt 1
-- usterka: art. 57 ust. 1 -> art. 55 pkt 1
-- usterka: art. 57 ust. 2 -> art. 55 pkt 2
-- usterka: art. 71 ust. 1 -> art. 81 pkt 1
-- usterka: art. 72 -> art. 81 pkt 1
-- usterka: art. 71 ust. 1 -> art. 81 pkt 2
-- usterka: art. 72 -> art. 81 pkt 2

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

end PlLaw.Acts.DU_2023_588
