import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/770: Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1997_770
open PlLaw

def act : Act where
  eli := "DU/1997/770"
  title := "Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym."
  addrs := #["art. 1", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 2", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 7a ust. 4", "art. 7a ust. 5", "art. 7a ust. 6", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2a", "art. 9 ust. 2b", "art. 9 ust. 2c", "art. 9 ust. 2d", "art. 9 ust. 2e", "art. 9 ust. 2f", "art. 9 ust. 2g", "art. 9 ust. 2h", "art. 9 ust. 2i", "art. 9 ust. 2j", "art. 9 ust. 2k", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9a", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 9b ust. 3", "art. 9b ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1 pkt 1", "art. 10a ust. 1 pkt 2", "art. 10a ust. 1 pkt 3", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 3 lit. a", "art. 21 pkt 3 lit. b", "art. 21 pkt 4", "art. 21 pkt 4 lit. a", "art. 21 pkt 4 lit. b", "art. 21 pkt 5", "art. 21 pkt 6", "art. 22", "art. 23", "art. 24", "art. 25", "art. 25 lit. a", "art. 25 lit. b", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 3 lit. a", "art. 26 pkt 3 lit. b", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 6", "art. 27 pkt 7", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 1 lit. a", "art. 33 pkt 1 lit. b", "art. 33 pkt 2", "art. 33 pkt 3", "art. 33 pkt 4", "art. 33 pkt 5", "art. 33 pkt 6", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 1 lit. a", "art. 43 pkt 1 lit. b", "art. 43 pkt 1 lit. c", "art. 43 pkt 2", "art. 43 pkt 3", "art. 43 pkt 3 lit. a", "art. 43 pkt 3 lit. b", "art. 43 pkt 4", "art. 43 pkt 5", "art. 43 pkt 6", "art. 44", "art. 45", "art. 45 pkt 1", "art. 45 pkt 2", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 55 pkt 3", "art. 55 pkt 4", "art. 55 pkt 5", "art. 56", "art. 57", "art. 58", "art. 59", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 60 pkt 2 lit. a", "art. 60 pkt 2 lit. b", "art. 61", "art. 62", "art. 63", "art. 63 pkt 1", "art. 63 pkt 1 lit. a", "art. 63 pkt 1 lit. b", "art. 63 pkt 2", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 74 lit. a", "art. 74 lit. b", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 2 lit. a", "art. 75 pkt 2 lit. b", "art. 75 pkt 3", "art. 75 pkt 4", "art. 75 pkt 4 lit. a", "art. 75 pkt 4 lit. b", "art. 75 pkt 5", "art. 75 pkt 6", "art. 76", "art. 76 pkt 1", "art. 76 pkt 2", "art. 76 pkt 3", "art. 77", "art. 77 pkt 1", "art. 77 pkt 2", "art. 77 pkt 3", "art. 78", "art. 79", "art. 80", "art. 80 pkt 1", "art. 80 pkt 2", "art. 81", "art. 81 pkt 1", "art. 81 pkt 2", "art. 82", "art. 83", "art. 83 pkt 1", "art. 83 pkt 1 lit. a", "art. 83 pkt 1 lit. b", "art. 83 pkt 1 lit. c", "art. 83 pkt 2", "art. 83 pkt 2 lit. a", "art. 83 pkt 2 lit. b", "art. 83 pkt 3", "art. 83 pkt 4", "art. 83 pkt 5", "art. 83 pkt 5 lit. a", "art. 83 pkt 5 lit. b", "art. 83 pkt 6", "art. 83 pkt 6 lit. a", "art. 83 pkt 6 lit. b", "art. 83 pkt 6 lit. c", "art. 83 pkt 7", "art. 84", "art. 85", "art. 86", "art. 86 pkt 1", "art. 86 pkt 2", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 94 lit. a", "art. 94 lit. b", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .pkt⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .art⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .lit⟩, ⟨214, .lit⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .art⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .pkt⟩, ⟨236, .lit⟩, ⟨237, .lit⟩, ⟨238, .lit⟩, ⟨239, .pkt⟩, ⟨240, .lit⟩, ⟨241, .lit⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .lit⟩, ⟨246, .lit⟩, ⟨247, .pkt⟩, ⟨248, .lit⟩, ⟨249, .lit⟩, ⟨250, .lit⟩, ⟨251, .pkt⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .pkt⟩, ⟨256, .pkt⟩, ⟨257, .art⟩, ⟨258, .art⟩, ⟨259, .art⟩, ⟨260, .art⟩, ⟨261, .art⟩, ⟨262, .art⟩, ⟨263, .art⟩, ⟨264, .art⟩, ⟨265, .lit⟩, ⟨266, .lit⟩, ⟨267, .art⟩, ⟨268, .art⟩, ⟨269, .art⟩, ⟨270, .art⟩, ⟨271, .art⟩]
  refs := [⟨9, 0⟩, ⟨10, 0⟩, ⟨11, 0⟩, ⟨13, 0⟩, ⟨14, 0⟩, ⟨15, 0⟩, ⟨16, 0⟩, ⟨17, 0⟩, ⟨20, 0⟩, ⟨27, 0⟩, ⟨35, 0⟩, ⟨36, 0⟩, ⟨49, 0⟩, ⟨51, 0⟩, ⟨51, 0⟩, ⟨56, 0⟩, ⟨67, 0⟩, ⟨31, 20⟩, ⟨51, 20⟩, ⟨29, 32⟩, ⟨13, 55⟩, ⟨271, 74⟩, ⟨271, 75⟩, ⟨271, 76⟩, ⟨271, 77⟩, ⟨271, 78⟩, ⟨271, 83⟩, ⟨271, 84⟩, ⟨271, 88⟩, ⟨271, 91⟩, ⟨271, 92⟩, ⟨271, 103⟩, ⟨271, 104⟩, ⟨271, 105⟩, ⟨271, 106⟩, ⟨271, 109⟩, ⟨271, 115⟩, ⟨271, 123⟩, ⟨271, 124⟩, ⟨271, 125⟩, ⟨271, 126⟩, ⟨271, 127⟩, ⟨271, 128⟩, ⟨271, 137⟩, ⟨271, 138⟩, ⟨271, 139⟩, ⟨271, 140⟩, ⟨271, 141⟩, ⟨271, 142⟩, ⟨271, 143⟩, ⟨271, 144⟩, ⟨271, 145⟩, ⟨271, 146⟩, ⟨271, 158⟩, ⟨271, 159⟩, ⟨271, 162⟩, ⟨271, 163⟩, ⟨271, 164⟩, ⟨271, 165⟩, ⟨271, 166⟩, ⟨271, 167⟩, ⟨271, 168⟩, ⟨271, 169⟩, ⟨271, 170⟩, ⟨271, 171⟩, ⟨271, 177⟩, ⟨271, 178⟩, ⟨271, 179⟩, ⟨271, 180⟩, ⟨271, 181⟩, ⟨271, 186⟩, ⟨271, 187⟩, ⟨271, 188⟩, ⟨271, 193⟩, ⟨271, 194⟩, ⟨271, 195⟩, ⟨271, 196⟩, ⟨271, 197⟩, ⟨271, 198⟩, ⟨271, 199⟩, ⟨271, 200⟩, ⟨271, 201⟩, ⟨271, 202⟩, ⟨271, 203⟩, ⟨271, 206⟩, ⟨271, 217⟩, ⟨271, 221⟩, ⟨271, 225⟩, ⟨271, 226⟩, ⟨271, 227⟩, ⟨271, 230⟩, ⟨271, 233⟩, ⟨271, 234⟩, ⟨271, 252⟩, ⟨271, 253⟩, ⟨271, 254⟩, ⟨271, 257⟩, ⟨271, 258⟩, ⟨271, 259⟩, ⟨271, 260⟩, ⟨271, 261⟩, ⟨271, 262⟩, ⟨271, 263⟩, ⟨271, 264⟩, ⟨271, 267⟩, ⟨271, 268⟩, ⟨271, 269⟩, ⟨271, 270⟩]
  repealed := [2, 5, 6, 7, 21, 22, 25, 34, 73]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99]
  gaps := []
  held := [37]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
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
def heldUnits : List Nat := [37]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 9 ust. 2b (P 13/18)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1997_770
