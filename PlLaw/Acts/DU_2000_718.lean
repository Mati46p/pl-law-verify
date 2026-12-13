import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2000/718: Ustawa z dnia 20 lipca 2000 r. o ogłaszaniu aktów normatywnych i niektórych innych aktów prawnych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2019-07-19), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2000_718
open PlLaw

def act : Act where
  eli := "DU/2000/718"
  title := "Ustawa z dnia 20 lipca 2000 r. o ogłaszaniu aktów normatywnych i niektórych innych aktów prawnych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 1 pkt 6", "art. 9 ust. 1 pkt 7", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 2a", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 2 pkt 7", "art. 9 ust. 2 pkt 8", "art. 9 ust. 2 pkt 9", "art. 9 ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 1 lit. a", "art. 10 ust. 2 pkt 1 lit. b", "art. 10 ust. 2 pkt 1 lit. c", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 2 lit. a", "art. 10 ust. 2 pkt 2 lit. b", "art. 10 ust. 2 pkt 2 lit. c", "art. 10 ust. 2 pkt 2 lit. d", "art. 10 ust. 2 pkt 2 lit. e", "art. 10 ust. 2 pkt 2 lit. f", "art. 10 ust. 2 pkt 2 lit. g", "art. 10 ust. 2 pkt 3", "art. 10 ust. 2 pkt 3 lit. a", "art. 10 ust. 2 pkt 3 lit. b", "art. 10 ust. 2 pkt 4", "art. 10 ust. 2 pkt 4 lit. a", "art. 10 ust. 2 pkt 4 lit. b", "art. 10 ust. 2 pkt 4 lit. c", "art. 10 ust. 2 pkt 4 lit. d", "art. 10 ust. 2 pkt 4 lit. e", "art. 10 ust. 2 pkt 4 lit. f", "art. 10 ust. 2 pkt 4 lit. g", "art. 10 ust. 2 pkt 4 lit. h", "art. 10 ust. 2 pkt 4 lit. i", "art. 10 ust. 2 pkt 4 lit. j", "art. 10 ust. 2 pkt 4 lit. k", "art. 10 ust. 2 pkt 4 lit. l", "art. 10 ust. 2 pkt 4 lit. m", "art. 10 ust. 2 pkt 5", "art. 10 ust. 2 pkt 6", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 5 pkt 1", "art. 10 ust. 5 pkt 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 4", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 3a", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 6 lit. a", "art. 13 pkt 6 lit. b", "art. 13 pkt 7", "art. 13 pkt 8", "art. 13 pkt 8a", "art. 13 pkt 9", "art. 13 pkt 10", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 3 pkt 1", "art. 16 ust. 3 pkt 2", "art. 16 ust. 3 pkt 3", "art. 16 ust. 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 2a", "art. 17 ust. 2b", "art. 17 ust. 3", "art. 17 ust. 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20a", "art. 20b", "art. 20b ust. 1", "art. 20b ust. 2", "art. 20b ust. 3", "art. 20b ust. 4", "art. 20b ust. 5", "art. 20c", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 2", "art. 23a ust. 2 pkt 1", "art. 23a ust. 2 pkt 2", "art. 23a ust. 2 pkt 3", "art. 23a ust. 3", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 4", "art. 24 ust. 4 pkt 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 26 ust. 1", "art. 26 ust. 1 pkt 1", "art. 26 ust. 1 pkt 2", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 2a", "art. 27 ust. 2b", "art. 27 ust. 3", "art. 27 ust. 3a", "art. 27 ust. 4", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28a", "art. 28b", "art. 28b ust. 1", "art. 28b ust. 1 pkt 1", "art. 28b ust. 1 pkt 2", "art. 28b ust. 1a", "art. 28b ust. 1a pkt 1", "art. 28b ust. 1a pkt 2", "art. 28b ust. 2", "art. 28b ust. 3", "art. 28c", "art. 28c pkt 1", "art. 28c pkt 2", "art. 28c pkt 3", "art. 29", "art. 29a", "art. 29a pkt 1", "art. 29a pkt 1 lit. a", "art. 29a pkt 1 lit. b", "art. 29a pkt 1 lit. c", "art. 29a pkt 1 lit. d", "art. 29a pkt 1 lit. e", "art. 29a pkt 2", "art. 29a pkt 2 lit. a", "art. 29a pkt 2 lit. b", "art. 29a pkt 2 lit. c", "art. 29a pkt 2 lit. d", "art. 29a pkt 2 lit. e", "art. 29a pkt 2 lit. f", "art. 29a pkt 2 lit. g", "art. 29a pkt 2 lit. h", "art. 29a pkt 2 lit. i", "art. 29a pkt 3", "art. 29a pkt 3 lit. a", "art. 29a pkt 3 lit. b", "art. 29a pkt 3 lit. c", "art. 29a pkt 3 lit. d", "art. 29a pkt 3 lit. e", "art. 29a pkt 3 lit. f", "art. 29a pkt 3 lit. g", "art. 29a pkt 3 lit. h", "art. 29a pkt 3 lit. i", "art. 29a pkt 3 lit. j", "art. 29b", "art. 29b ust. 1", "art. 29b ust. 2", "art. 41", "art. 42", "art. 42a", "art. 42b", "art. 43", "art. 44", "art. 8", "art. 15 ust. 3a"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .art⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .ust⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .pkt⟩, ⟨216, .lit⟩, ⟨217, .lit⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .lit⟩, ⟨221, .pkt⟩, ⟨222, .lit⟩, ⟨223, .lit⟩, ⟨224, .lit⟩, ⟨225, .lit⟩, ⟨226, .lit⟩, ⟨227, .lit⟩, ⟨228, .lit⟩, ⟨229, .lit⟩, ⟨230, .lit⟩, ⟨231, .pkt⟩, ⟨232, .lit⟩, ⟨233, .lit⟩, ⟨234, .lit⟩, ⟨235, .lit⟩, ⟨236, .lit⟩, ⟨237, .lit⟩, ⟨238, .lit⟩, ⟨239, .lit⟩, ⟨240, .lit⟩, ⟨241, .lit⟩, ⟨242, .art⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩]
  refs := [⟨155, 9⟩, ⟨16, 12⟩, ⟨83, 21⟩, ⟨119, 40⟩, ⟨213, 86⟩, ⟨246, 86⟩, ⟨147, 114⟩, ⟨213, 124⟩, ⟨138, 131⟩, ⟨213, 135⟩, ⟨248, 146⟩, ⟨246, 158⟩, ⟨174, 159⟩, ⟨175, 159⟩, ⟨213, 159⟩, ⟨191, 163⟩, ⟨213, 172⟩, ⟨193, 183⟩, ⟨198, 183⟩, ⟨199, 183⟩, ⟨244, 183⟩, ⟨213, 187⟩, ⟨199, 193⟩, ⟨198, 194⟩, ⟨199, 198⟩, ⟨248, 199⟩, ⟨248, 200⟩, ⟨248, 247⟩]
  repealed := [55, 66, 77, 85, 115, 139, 144, 145, 148, 152, 156, 157, 176, 178, 179, 180, 186, 190, 192, 207, 208]
  artNums := [1, 2, 3, 4, 5, 6, 7, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 41, 42, 43, 44]
  gaps := [(7, 9), (29, 41)]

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
def faults : List Ref := [⟨213, 251⟩, ⟨248, 252⟩]
-- usterka: art. 29 -> art. 8
-- usterka: art. 42b -> art. 15 ust. 3a

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := [⟨248, 145⟩]
-- uchylone: art. 42b -> art. 20a

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def
-- luka: art. 7 -> art. 9
-- luka: art. 29 -> art. 41

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2000_718
