import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/1148: Ustawa z dnia 24 sierpnia 2001 r - Kodeks postępowania w sprawach o wykroczenia. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-06-13), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_1148
open PlLaw

def act : Act where
  eli := "DU/2001/1148"
  title := "Ustawa z dnia 24 sierpnia 2001 r - Kodeks postępowania w sprawach o wykroczenia."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 6", "art. 5 pkt 6 lit. a", "art. 5 pkt 6 lit. b", "art. 5 pkt 6 lit. c", "art. 5 pkt 6 lit. d", "art. 5 pkt 6 lit. e", "art. 5 pkt 6 lit. f", "art. 5 pkt 7", "art. 5 pkt 8", "art. 5 pkt 9", "art. 5 pkt 10", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 1 lit. a", "art. 10 pkt 1 lit. b", "art. 10 pkt 1 lit. c", "art. 10 pkt 2", "art. 11", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18a", "art. 19", "art. 20", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 37 pkt 1", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 37 pkt 5", "art. 37a", "art. 37a pkt 1", "art. 37a pkt 2", "art. 37a pkt 3", "art. 37a pkt 4", "art. 37b", "art. 38", "art. 39", "art. 40", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 42", "art. 43", "art. 44", "art. 45", "art. 45 pkt 2", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 55", "art. 56", "art. 56a", "art. 57", "art. 57 pkt 1", "art. 57 pkt 2", "art. 57 pkt 3", "art. 57 pkt 4", "art. 57 pkt 5", "art. 57 pkt 6", "art. 57 pkt 7", "art. 58", "art. 59", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 60 pkt 3", "art. 60 pkt 4", "art. 60 pkt 5", "art. 60 pkt 6", "art. 60 pkt 7", "art. 60 pkt 8", "art. 61", "art. 61 pkt 1", "art. 61 pkt 2", "art. 62", "art. 63", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 75", "art. 75a", "art. 76", "art. 77", "art. 78", "art. 79", "art. 80", "art. 81", "art. 82", "art. 82 pkt 1", "art. 82 pkt 2", "art. 82 pkt 3", "art. 83", "art. 84", "art. 85", "art. 86", "art. 86a", "art. 87", "art. 88", "art. 89", "art. 90", "art. 90 pkt 1", "art. 90 pkt 2", "art. 91", "art. 92", "art. 92 pkt 1", "art. 92 pkt 2", "art. 92 pkt 3", "art. 92 pkt 4", "art. 92 pkt 5", "art. 92 pkt 6", "art. 92 pkt 7", "art. 92a", "art. 92a pkt 1", "art. 92a pkt 2", "art. 92a pkt 3", "art. 92a pkt 4", "art. 92a pkt 5", "art. 92a pkt 6", "art. 93", "art. 94", "art. 95", "art. 96", "art. 96 pkt 1", "art. 96 pkt 3", "art. 96 pkt 2", "art. 97", "art. 97 pkt 1", "art. 97 pkt 2", "art. 97 pkt 3", "art. 98", "art. 98 pkt 1", "art. 98 pkt 2", "art. 98 pkt 3", "art. 99", "art. 100", "art. 100 pkt 1", "art. 100 pkt 2", "art. 100 pkt 2 lit. a", "art. 100 pkt 2 lit. b", "art. 100 pkt 3", "art. 100 pkt 4", "art. 101", "art. 101 pkt 1", "art. 101 pkt 2", "art. 102", "art. 102a", "art. 103", "art. 104", "art. 104 pkt 1", "art. 104 pkt 2", "art. 104 pkt 3", "art. 104 pkt 3a", "art. 104 pkt 4", "art. 104 pkt 5", "art. 104 pkt 6", "art. 104 pkt 7", "art. 105", "art. 106", "art. 106a", "art. 107", "art. 108", "art. 109", "art. 110", "art. 111", "art. 112", "art. 113", "art. 114", "art. 115", "art. 116", "art. 116a", "art. 116b", "art. 116c", "art. 117", "art. 118", "art. 118 pkt 1", "art. 118 pkt 2", "art. 119", "art. 119 pkt 1", "art. 119 pkt 2", "art. 120", "art. 120 pkt 1", "art. 120 pkt 2", "art. 121", "art. 121 pkt 1", "art. 121 pkt 2", "art. 121 pkt 3", "art. 121 pkt 4", "art. 121 pkt 5", "art. 121 pkt 6", "art. 121 pkt 7", "art. 121 pkt 8", "art. 121 pkt 9", "art. 121 pkt 10", "art. 121 pkt 11", "art. 121 pkt 12", "art. 26 ust. 3", "art. 37 ust. 2 pkt 2", "art. 57 ust. 2", "art. 57 ust. 5", "art. 67 ust. 3", "art. 58 ust. 3", "art. 37 ust. 2", "art. 82 ust. 2 pkt 2", "art. 71 ust. 4", "art. 82 ust. 7", "art. 82 ust. 5 pkt 2", "art. 30 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .art⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .art⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .art⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .art⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .art⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .art⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .pkt⟩]
  refs := [⟨122, 8⟩, ⟨211, 11⟩, ⟨211, 11⟩, ⟨126, 14⟩, ⟨126, 19⟩, ⟨27, 28⟩, ⟨34, 28⟩, ⟨88, 28⟩, ⟨149, 28⟩, ⟨149, 28⟩, ⟨150, 28⟩, ⟨151, 29⟩, ⟨151, 32⟩, ⟨150, 33⟩, ⟨36, 35⟩, ⟨6, 47⟩, ⟨44, 47⟩, ⟨118, 47⟩, ⟨174, 47⟩, ⟨210, 47⟩, ⟨213, 47⟩, ⟨6, 50⟩, ⟨58, 50⟩, ⟨127, 50⟩, ⟨6, 51⟩, ⟨58, 51⟩, ⟨6, 52⟩, ⟨56, 55⟩, ⟨57, 55⟩, ⟨59, 55⟩, ⟨99, 55⟩, ⟨100, 55⟩, ⟨234, 59⟩, ⟨246, 61⟩, ⟨212, 63⟩, ⟨90, 85⟩, ⟨92, 89⟩, ⟨93, 91⟩, ⟨93, 91⟩, ⟨158, 91⟩, ⟨93, 92⟩, ⟨93, 92⟩, ⟨149, 92⟩, ⟨158, 92⟩, ⟨149, 95⟩, ⟨98, 96⟩, ⟨98, 96⟩, ⟨98, 97⟩, ⟨83, 98⟩, ⟨96, 99⟩, ⟨123, 108⟩, ⟨127, 111⟩, ⟨97, 116⟩, ⟨109, 119⟩, ⟨124, 123⟩, ⟨133, 124⟩, ⟨135, 134⟩, ⟨151, 150⟩, ⟨158, 155⟩, ⟨158, 155⟩, ⟨146, 164⟩, ⟨159, 167⟩, ⟨77, 176⟩, ⟨197, 177⟩, ⟨77, 190⟩, ⟨219, 203⟩, ⟨77, 212⟩, ⟨77, 215⟩, ⟨77, 216⟩, ⟨223, 222⟩, ⟨77, 224⟩, ⟨77, 228⟩, ⟨77, 229⟩, ⟨232, 230⟩, ⟨77, 232⟩, ⟨77, 235⟩, ⟨77, 238⟩]
  repealed := [94, 183]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨59, 251⟩, ⟨127, 251⟩, ⟨153, 251⟩, ⟨71, 252⟩, ⟨74, 252⟩, ⟨109, 253⟩, ⟨160, 253⟩, ⟨166, 253⟩, ⟨109, 254⟩, ⟨124, 255⟩, ⟨127, 256⟩, ⟨137, 257⟩, ⟨148, 258⟩, ⟨158, 259⟩, ⟨212, 260⟩, ⟨222, 261⟩, ⟨223, 262⟩]
-- usterka: art. 31 -> art. 26 § 3
-- usterka: art. 67 -> art. 26 § 3
-- usterka: art. 88 -> art. 26 § 3
-- usterka: art. 37a -> art. 37 § 2 pkt 2
-- usterka: art. 37a pkt 3 -> art. 37 § 2 pkt 2
-- usterka: art. 59 -> art. 57 § 2
-- usterka: art. 92 pkt 1 -> art. 57 § 2
-- usterka: art. 92 pkt 7 -> art. 57 § 2
-- usterka: art. 59 -> art. 57 § 5
-- usterka: art. 64 -> art. 67 § 3
-- usterka: art. 67 -> art. 58 § 3
-- usterka: art. 76 -> art. 37 § 2
-- usterka: art. 84 -> art. 82 § 2 pkt 2
-- usterka: art. 91 -> art. 71 § 4
-- usterka: art. 105 -> art. 82 § 7
-- usterka: art. 114 -> art. 82 § 5 pkt 2
-- usterka: art. 115 -> art. 30 § 2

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

end PlLaw.Acts.DU_2001_1148
