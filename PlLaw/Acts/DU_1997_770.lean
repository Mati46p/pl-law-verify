import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/770: Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1997_770
open PlLaw

def act : Act where
  eli := "DU/1997/770"
  title := "Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym."
  addrs := #["art. 1", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 4", "art. 7a ust. 5", "art. 7a ust. 6", "art. 8", "art. 8 ust. 1", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2a", "art. 9 ust. 2b", "art. 9 ust. 2c", "art. 9 ust. 2d", "art. 9 ust. 2e", "art. 9 ust. 2f", "art. 9 ust. 2g", "art. 9 ust. 2h", "art. 9 ust. 2i", "art. 9 ust. 2j", "art. 9 ust. 2k", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9a", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 9b ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10a", "art. 10a pkt 1", "art. 10a pkt 2", "art. 10a pkt 3", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 3 lit. a", "art. 21 pkt 3 lit. b", "art. 21 pkt 4", "art. 21 pkt 4 lit. a", "art. 21 pkt 4 lit. b", "art. 21 pkt 5", "art. 21 pkt 6", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 3 lit. a", "art. 26 pkt 3 lit. b", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 6", "art. 27 pkt 7", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 1 lit. a", "art. 33 pkt 1 lit. b", "art. 33 pkt 2", "art. 33 pkt 3", "art. 33 pkt 4", "art. 33 pkt 5", "art. 33 pkt 6", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 1 lit. a", "art. 43 pkt 1 lit. b", "art. 43 pkt 1 lit. c", "art. 43 pkt 2", "art. 43 pkt 3", "art. 43 pkt 3 lit. a", "art. 43 pkt 3 lit. b", "art. 43 pkt 4", "art. 43 pkt 5", "art. 43 pkt 6", "art. 44", "art. 45", "art. 45 pkt 1", "art. 45 pkt 2", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 55 pkt 3", "art. 55 pkt 4", "art. 55 pkt 5", "art. 56", "art. 57", "art. 58", "art. 59", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 60 pkt 2 lit. a", "art. 60 pkt 2 lit. b", "art. 61", "art. 62", "art. 63", "art. 63 pkt 1", "art. 63 pkt 1 lit. a", "art. 63 pkt 1 lit. b", "art. 63 pkt 2", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 2 lit. a", "art. 75 pkt 2 lit. b", "art. 75 pkt 3", "art. 75 pkt 4", "art. 75 pkt 4 lit. a", "art. 75 pkt 4 lit. b", "art. 75 pkt 5", "art. 75 pkt 6", "art. 76", "art. 76 pkt 1", "art. 76 pkt 2", "art. 76 pkt 3", "art. 77", "art. 77 pkt 1", "art. 77 pkt 2", "art. 77 pkt 3", "art. 78", "art. 79", "art. 80", "art. 80 pkt 1", "art. 80 pkt 2", "art. 81", "art. 81 pkt 1", "art. 81 pkt 2", "art. 82", "art. 83", "art. 83 pkt 1", "art. 83 pkt 1 lit. a", "art. 83 pkt 1 lit. b", "art. 83 pkt 1 lit. c", "art. 83 pkt 2", "art. 83 pkt 2 lit. a", "art. 83 pkt 2 lit. b", "art. 83 pkt 3", "art. 83 pkt 4", "art. 83 pkt 5", "art. 83 pkt 5 lit. a", "art. 83 pkt 5 lit. b", "art. 83 pkt 6", "art. 83 pkt 6 lit. a", "art. 83 pkt 6 lit. b", "art. 83 pkt 6 lit. c", "art. 83 pkt 7", "art. 84", "art. 85", "art. 86", "art. 86 pkt 1", "art. 86 pkt 2", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99", "art. 99 pkt 1", "art. 99 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .art⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .art⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .art⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .art⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .art⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .pkt⟩, ⟨224, .lit⟩, ⟨225, .lit⟩, ⟨226, .lit⟩, ⟨227, .pkt⟩, ⟨228, .lit⟩, ⟨229, .lit⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .lit⟩, ⟨234, .lit⟩, ⟨235, .pkt⟩, ⟨236, .lit⟩, ⟨237, .lit⟩, ⟨238, .lit⟩, ⟨239, .pkt⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .art⟩, ⟨258, .pkt⟩, ⟨259, .pkt⟩]
  refs := [⟨6, 0⟩, ⟨7, 0⟩, ⟨8, 0⟩, ⟨10, 0⟩, ⟨10, 0⟩, ⟨11, 0⟩, ⟨12, 0⟩, ⟨13, 0⟩, ⟨16, 0⟩, ⟨22, 0⟩, ⟨29, 0⟩, ⟨30, 0⟩, ⟨43, 0⟩, ⟨45, 0⟩, ⟨45, 0⟩, ⟨49, 0⟩, ⟨59, 0⟩, ⟨26, 16⟩, ⟨45, 16⟩, ⟨10, 48⟩, ⟨257, 66⟩, ⟨257, 67⟩, ⟨257, 68⟩, ⟨257, 69⟩, ⟨257, 70⟩, ⟨257, 75⟩, ⟨257, 76⟩, ⟨257, 80⟩, ⟨257, 83⟩, ⟨257, 84⟩, ⟨257, 95⟩, ⟨257, 96⟩, ⟨257, 97⟩, ⟨257, 98⟩, ⟨257, 99⟩, ⟨257, 105⟩, ⟨257, 113⟩, ⟨257, 114⟩, ⟨257, 115⟩, ⟨257, 116⟩, ⟨257, 117⟩, ⟨257, 118⟩, ⟨257, 127⟩, ⟨257, 128⟩, ⟨257, 129⟩, ⟨257, 130⟩, ⟨257, 131⟩, ⟨257, 132⟩, ⟨257, 133⟩, ⟨257, 134⟩, ⟨257, 135⟩, ⟨257, 136⟩, ⟨257, 148⟩, ⟨257, 149⟩, ⟨257, 152⟩, ⟨257, 153⟩, ⟨257, 154⟩, ⟨257, 155⟩, ⟨257, 156⟩, ⟨257, 157⟩, ⟨257, 158⟩, ⟨257, 159⟩, ⟨257, 160⟩, ⟨257, 161⟩, ⟨257, 167⟩, ⟨257, 168⟩, ⟨257, 169⟩, ⟨257, 170⟩, ⟨257, 171⟩, ⟨257, 176⟩, ⟨257, 177⟩, ⟨257, 178⟩, ⟨257, 183⟩, ⟨257, 184⟩, ⟨257, 185⟩, ⟨257, 186⟩, ⟨257, 187⟩, ⟨257, 188⟩, ⟨257, 189⟩, ⟨257, 190⟩, ⟨257, 191⟩, ⟨257, 192⟩, ⟨257, 193⟩, ⟨257, 194⟩, ⟨257, 205⟩, ⟨257, 209⟩, ⟨257, 213⟩, ⟨257, 214⟩, ⟨257, 215⟩, ⟨257, 218⟩, ⟨257, 221⟩, ⟨257, 222⟩, ⟨257, 240⟩, ⟨257, 241⟩, ⟨257, 242⟩, ⟨257, 245⟩, ⟨257, 246⟩, ⟨257, 247⟩, ⟨257, 248⟩, ⟨257, 249⟩, ⟨257, 250⟩, ⟨257, 251⟩, ⟨257, 252⟩, ⟨257, 253⟩, ⟨257, 254⟩, ⟨257, 255⟩, ⟨257, 256⟩]
  repealed := [2, 17, 18, 28]
  artNums := [1, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99]
  gaps := [(1, 5)]
  held := [31]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259]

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
-- luka: art. 1 -> art. 5

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [31]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := []
-- wyrok TK: art. 9 ust. 2b (P 13/18)

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1997_770
