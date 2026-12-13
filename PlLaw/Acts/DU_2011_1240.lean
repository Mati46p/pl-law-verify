import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2011/1240: Ustawa z dnia 18 sierpnia 2011 r. o bezpieczeństwie osób przebywających na obszarach wodnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2023/714 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2011_1240
open PlLaw

def act : Act where
  eli := "DU/2011/1240"
  title := "Ustawa z dnia 18 sierpnia 2011 r. o bezpieczeństwie osób przebywających na obszarach wodnych"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 3 lit. a", "art. 4 ust. 1 pkt 3 lit. b", "art. 4 ust. 1 pkt 3 lit. c", "art. 4 ust. 1 pkt 4", "art. 4 ust. 1 pkt 5", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 1 lit. a", "art. 5 ust. 2 pkt 1 lit. b", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 2 pkt 5", "art. 5 ust. 2 pkt 6", "art. 5 ust. 2 pkt 7", "art. 5 ust. 3", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 2 pkt 3", "art. 12 ust. 2 pkt 4", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 3 pkt 3", "art. 12 ust. 3 pkt 4", "art. 12 ust. 3 pkt 5", "art. 12 ust. 3 pkt 6", "art. 12 ust. 4", "art. 12 ust. 4a", "art. 12 ust. 5", "art. 12 ust. 5 pkt 1", "art. 12 ust. 5 pkt 2", "art. 12 ust. 6", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 3", "art. 14 ust. 1 pkt 4", "art. 14 ust. 1 pkt 5", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 14 ust. 3 pkt 3", "art. 14 ust. 3 pkt 4", "art. 14 ust. 3 pkt 5", "art. 14 ust. 3 pkt 6", "art. 14 ust. 3 pkt 7", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 5 pkt 1", "art. 14 ust. 5 pkt 2", "art. 14 ust. 6", "art. 14 ust. 6 pkt 1", "art. 14 ust. 6 pkt 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 4 pkt 1", "art. 15 ust. 4 pkt 2", "art. 15 ust. 4 pkt 3", "art. 15 ust. 4 pkt 4", "art. 15 ust. 4 pkt 5", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 1 pkt 1", "art. 15a ust. 1 pkt 2", "art. 15a ust. 1 pkt 3", "art. 15a ust. 1 pkt 3 lit. a", "art. 15a ust. 1 pkt 3 lit. b", "art. 15a ust. 1 pkt 4", "art. 15a ust. 2", "art. 15a ust. 3", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16 pkt 5", "art. 16 pkt 6", "art. 16 pkt 7", "art. 16 pkt 8", "art. 16 pkt 9", "art. 16 pkt 10", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 22 ust. 6", "art. 22 ust. 6 pkt 1", "art. 22 ust. 6 pkt 2", "art. 22 ust. 6 pkt 3", "art. 22 ust. 6 pkt 4", "art. 22 ust. 6 pkt 5", "art. 22 ust. 7", "art. 22 ust. 8", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 3 pkt 1", "art. 24 ust. 3 pkt 2", "art. 24 ust. 3 pkt 3", "art. 24 ust. 3 pkt 4", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 6", "art. 24 ust. 7", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 2", "art. 25 ust. 2 pkt 3", "art. 25 ust. 2 pkt 4", "art. 25 ust. 2 pkt 5", "art. 25 ust. 2 pkt 6", "art. 25 ust. 2 pkt 7", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 4 pkt 1", "art. 25 ust. 4 pkt 2", "art. 25 ust. 4 pkt 3", "art. 25 ust. 4 pkt 4", "art. 25 ust. 4 pkt 5", "art. 25 ust. 5", "art. 25 ust. 6", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30 ust. 4", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 2 pkt 1", "art. 31 ust. 2 pkt 2", "art. 31 ust. 2 pkt 3", "art. 31 ust. 2 pkt 4", "art. 31 ust. 2 pkt 5", "art. 31 ust. 3", "art. 31 ust. 4", "art. 31 ust. 5", "art. 31 ust. 6", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 5", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33 ust. 5", "art. 33 ust. 6", "art. 33 ust. 7", "art. 33 ust. 8", "art. 33 ust. 9", "art. 33 ust. 10", "art. 33 ust. 11", "art. 34", "art. 35", "art. 36", "art. 37", "art. 40", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 42"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .art⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .art⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .art⟩, ⟨258, .art⟩, ⟨259, .art⟩, ⟨260, .ust⟩, ⟨261, .ust⟩, ⟨262, .art⟩]
  refs := [⟨124, 10⟩, ⟨254, 52⟩, ⟨17, 61⟩, ⟨20, 61⟩, ⟨23, 61⟩, ⟨27, 61⟩, ⟨258, 61⟩, ⟨124, 80⟩, ⟨131, 80⟩, ⟨175, 80⟩, ⟨175, 89⟩, ⟨70, 122⟩, ⟨140, 152⟩, ⟨214, 171⟩, ⟨218, 213⟩, ⟨244, 220⟩, ⟨225, 222⟩, ⟨252, 223⟩, ⟨243, 225⟩, ⟨256, 254⟩, ⟨256, 255⟩]
  repealed := [11, 149]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 40, 41, 42]
  gaps := [(37, 40)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262]

/-- dubel: art. 15a ust. 1 pkt 3 -/
theorem dup_0 : own[125]! = own[126]! := by decide +kernel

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
-- luka: art. 37 -> art. 40

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) ∧ own[125]! = own[126]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real, dup_0⟩

end PlLaw.Acts.DU_2011_1240
