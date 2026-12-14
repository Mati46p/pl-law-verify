import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1989/155: Ustawa z dnia 17 maja 1989 r. o gwarancjach wolności sumienia i wyznania. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2023-01-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1989_155
open PlLaw

def act : Act where
  eli := "DU/1989/155"
  title := "Ustawa z dnia 17 maja 1989 r. o gwarancjach wolności sumienia i wyznania."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2a", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 13 ust. 6", "art. 13 ust. 7", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 2", "art. 16a ust. 3", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2 pkt 1", "art. 19 ust. 2 pkt 2", "art. 19 ust. 2 pkt 3", "art. 19 ust. 2 pkt 4", "art. 19 ust. 2 pkt 5", "art. 19 ust. 2 pkt 6", "art. 19 ust. 2 pkt 7", "art. 19 ust. 2 pkt 8", "art. 19 ust. 2 pkt 9", "art. 19 ust. 2 pkt 10", "art. 19 ust. 2 pkt 11", "art. 19 ust. 2 pkt 12", "art. 19 ust. 2 pkt 13", "art. 19 ust. 2 pkt 14", "art. 19 ust. 2 pkt 15", "art. 19 ust. 2 pkt 16", "art. 19 ust. 2 pkt 17", "art. 19 ust. 2 pkt 18", "art. 19 ust. 3", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21a", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 2 pkt 2", "art. 24 ust. 2 pkt 3", "art. 24 ust. 2 pkt 4", "art. 24 ust. 2 pkt 5", "art. 24 ust. 2 pkt 6", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 26 ust. 4", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 3", "art. 32", "art. 32 ust. 1", "art. 32 ust. 1 pkt 1", "art. 32 ust. 1 pkt 2", "art. 32 ust. 1 pkt 3", "art. 32 ust. 1 pkt 4", "art. 32 ust. 1 pkt 4 lit. a", "art. 32 ust. 1 pkt 4 lit. b", "art. 32 ust. 1 pkt 4 lit. c", "art. 32 ust. 1 pkt 4 lit. d", "art. 32 ust. 1 pkt 4 lit. e", "art. 32 ust. 1 pkt 5", "art. 32 ust. 1a", "art. 32 ust. 1a pkt 1", "art. 32 ust. 1a pkt 2", "art. 32 ust. 1a pkt 3", "art. 32 ust. 1a pkt 4", "art. 32 ust. 1a pkt 5", "art. 32 ust. 2", "art. 32 ust. 2 pkt 1", "art. 32 ust. 2 pkt 2", "art. 32 ust. 2 pkt 3", "art. 32 ust. 2 pkt 4", "art. 32 ust. 2 pkt 5", "art. 32 ust. 2 pkt 6", "art. 32 ust. 2 pkt 7", "art. 32 ust. 2 pkt 8", "art. 32 ust. 2 pkt 9", "art. 32 ust. 2 pkt 10", "art. 32 ust. 3", "art. 32 ust. 4", "art. 32 ust. 5", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 4", "art. 36 ust. 5", "art. 36 ust. 5 pkt 1", "art. 36 ust. 5 pkt 2", "art. 36 ust. 6", "art. 36 ust. 7", "art. 36 ust. 8", "art. 36a", "art. 36a ust. 1", "art. 36a ust. 2", "art. 37", "art. 38", "art. 38a", "art. 38a ust. 1", "art. 38a ust. 1 pkt 1", "art. 38a ust. 1 pkt 2", "art. 38a ust. 1 pkt 3", "art. 38a ust. 1 pkt 4", "art. 38a ust. 2", "art. 38a ust. 3", "art. 38a ust. 4", "art. 38a ust. 5", "art. 38b", "art. 38b ust. 1", "art. 38b ust. 2", "art. 38c", "art. 38d", "art. 38d ust. 1", "art. 38d ust. 2", "art. 38d ust. 3", "art. 38d ust. 4", "art. 38d ust. 5", "art. 38d ust. 6", "art. 38d ust. 7", "art. 38d ust. 8", "art. 38d ust. 8 pkt 1", "art. 38d ust. 8 pkt 2", "art. 38d ust. 8 pkt 3", "art. 38d ust. 9", "art. 38e", "art. 38e ust. 1", "art. 38e ust. 2", "art. 38f", "art. 38f ust. 1", "art. 38f ust. 2", "art. 38g", "art. 38g ust. 1", "art. 38g ust. 2", "art. 39", "art. 40", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42 ust. 3", "art. 42 ust. 4", "art. 43", "art. 44", "art. 45"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .art⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .pkt⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .ust⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .art⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .ust⟩, ⟨243, .art⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .art⟩, ⟨247, .ust⟩, ⟨248, .ust⟩, ⟨249, .art⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .ust⟩, ⟨257, .ust⟩, ⟨258, .ust⟩, ⟨259, .ust⟩, ⟨260, .art⟩, ⟨261, .art⟩, ⟨262, .art⟩]
  refs := [⟨83, 22⟩, ⟨179, 52⟩, ⟨193, 61⟩, ⟨71, 67⟩, ⟨212, 138⟩, ⟨149, 147⟩, ⟨153, 147⟩, ⟨254, 147⟩, ⟨254, 148⟩, ⟨154, 150⟩, ⟨164, 151⟩, ⟨212, 152⟩, ⟨254, 152⟩, ⟨196, 155⟩, ⟨192, 181⟩, ⟨208, 181⟩, ⟨210, 181⟩, ⟨190, 186⟩, ⟨203, 213⟩, ⟨206, 213⟩, ⟨251, 216⟩, ⟨231, 218⟩, ⟨251, 226⟩]
  repealed := [56, 57, 66, 96, 117]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258, 259, 260, 261, 262]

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

end PlLaw.Acts.DU_1989_155
