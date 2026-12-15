import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/110: Ustawa z dnia 6 lipca 2001 r. o usługach detektywistycznych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2020/129 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2002_110
open PlLaw

def act : Act where
  eli := "DU/2002/110"
  title := "Ustawa z dnia 6 lipca 2001 r. o usługach detektywistycznych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 2 lit. a", "art. 2 ust. 1 pkt 2 lit. b", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 1 pkt 6", "art. 2 ust. 2", "art. 3", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11a", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 14", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 4", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 1 pkt 3", "art. 16 ust. 1 pkt 4", "art. 16 ust. 1 pkt 4 lit. a", "art. 16 ust. 1 pkt 4 lit. b", "art. 16 ust. 1 pkt 5", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 3 pkt 1", "art. 16 ust. 3 pkt 2", "art. 16 ust. 3 pkt 3", "art. 16 ust. 4", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 2", "art. 16a ust. 2 pkt 1", "art. 16a ust. 2 pkt 2", "art. 16a ust. 2 pkt 3", "art. 16a ust. 2 pkt 4", "art. 16a ust. 2 pkt 5", "art. 16a ust. 2 pkt 6", "art. 16b", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 4", "art. 19 pkt 5", "art. 19 pkt 6", "art. 19 pkt 7", "art. 19 pkt 8", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 2", "art. 19b", "art. 19b ust. 1", "art. 19b ust. 1 pkt 1", "art. 19b ust. 1 pkt 2", "art. 19b ust. 1 pkt 3", "art. 19b ust. 2", "art. 19b ust. 3", "art. 19c", "art. 19c ust. 1", "art. 19c ust. 2", "art. 19d", "art. 20", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 1 pkt 1", "art. 23 ust. 1 pkt 2", "art. 23 ust. 1 pkt 3", "art. 23 ust. 1 pkt 4", "art. 23 ust. 2", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 2", "art. 23a ust. 3", "art. 23b", "art. 23b ust. 1", "art. 23b ust. 1 pkt 1", "art. 23b ust. 1 pkt 2", "art. 23b ust. 1 pkt 3", "art. 23b ust. 1 pkt 4", "art. 23b ust. 1 pkt 5", "art. 23b ust. 2", "art. 23b ust. 3", "art. 23c", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25a", "art. 25b", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 3 pkt 1", "art. 27 ust. 3 pkt 2", "art. 27 ust. 4", "art. 27 ust. 4 pkt 1", "art. 27 ust. 4 pkt 2", "art. 27 ust. 5", "art. 27 ust. 5 pkt 1", "art. 27 ust. 5 pkt 2", "art. 27 ust. 5 pkt 3", "art. 27 ust. 5 pkt 4", "art. 27 ust. 5 pkt 5", "art. 27a", "art. 27b", "art. 27c", "art. 28", "art. 28a", "art. 28b", "art. 28b ust. 1", "art. 28b ust. 2", "art. 28b ust. 3", "art. 28b ust. 3 pkt 1", "art. 28b ust. 3 pkt 2", "art. 28b ust. 3 pkt 3", "art. 28b ust. 4", "art. 28b ust. 5", "art. 28c", "art. 28d", "art. 29", "art. 29 ust. 1", "art. 29 ust. 1 pkt 1", "art. 29 ust. 1 pkt 2", "art. 29 ust. 1 pkt 3", "art. 29 ust. 1 pkt 4", "art. 29 ust. 1 pkt 5", "art. 29 ust. 1 pkt 6", "art. 29 ust. 1 pkt 7", "art. 29 ust. 1 pkt 8", "art. 29 ust. 1 pkt 9", "art. 29 ust. 1 pkt 10", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 4", "art. 29 ust. 5", "art. 30", "art. 30a", "art. 30b", "art. 30c", "art. 31", "art. 32", "art. 33", "art. 33a", "art. 33b", "art. 33c", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 2", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 37 ust. 2 pkt 1", "art. 37 ust. 2 pkt 2", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 38 ust. 3", "art. 39", "art. 39a", "art. 39a ust. 1", "art. 39a ust. 2", "art. 39a ust. 3", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 2 pkt 1", "art. 40 ust. 2 pkt 2", "art. 40 ust. 2 pkt 3", "art. 40 ust. 2 pkt 4", "art. 40 ust. 3", "art. 41", "art. 41a", "art. 41a pkt 1", "art. 41a pkt 2", "art. 42", "art. 42 ust. 1", "art. 42 ust. 1 pkt 1", "art. 42 ust. 1 pkt 2", "art. 42 ust. 1 pkt 3", "art. 42 ust. 1 pkt 3 lit. a", "art. 42 ust. 1 pkt 3 lit. b", "art. 42 ust. 1 pkt 3 lit. c", "art. 42 ust. 1 pkt 4", "art. 42 ust. 1 pkt 5", "art. 42 ust. 2", "art. 43", "art. 44", "art. 45", "art. 46", "art. 46 ust. 1", "art. 46 ust. 2", "art. 47", "art. 50", "art. 51", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .art⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .ust⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .art⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .art⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .art⟩, ⟨235, .ust⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .lit⟩, ⟨240, .lit⟩, ⟨241, .lit⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .ust⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .pkt⟩, ⟨255, .pkt⟩]
  refs := [⟨2, 5⟩, ⟨20, 5⟩, ⟨24, 5⟩, ⟨25, 5⟩, ⟨27, 5⟩, ⟨29, 5⟩, ⟨34, 5⟩, ⟨35, 5⟩, ⟨37, 5⟩, ⟨42, 5⟩, ⟨119, 5⟩, ⟨120, 5⟩, ⟨123, 5⟩, ⟨135, 5⟩, ⟨158, 5⟩, ⟨160, 5⟩, ⟨161, 5⟩, ⟨167, 5⟩, ⟨168, 5⟩, ⟨180, 5⟩, ⟨130, 13⟩, ⟨43, 15⟩, ⟨66, 16⟩, ⟨137, 24⟩, ⟨137, 29⟩, ⟨88, 44⟩, ⟨99, 59⟩, ⟨106, 96⟩, ⟨105, 98⟩, ⟨49, 133⟩, ⟨246, 135⟩, ⟨169, 168⟩, ⟨209, 171⟩, ⟨211, 175⟩, ⟨232, 180⟩, ⟨237, 180⟩, ⟨221, 210⟩, ⟨221, 214⟩, ⟨219, 223⟩, ⟨32, 225⟩, ⟨220, 225⟩, ⟨233, 230⟩]
  repealed := [23, 26, 108, 109, 110, 113, 136, 138, 183, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 252]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 50, 51]
  gaps := [(47, 50)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253]

/-- dubel: art. 15 pkt 2 -/
theorem dup_0 : own[47]! = own[48]! := by decide +kernel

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
-- luka: art. 47 -> art. 50

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) ∧ own[47]! = own[48]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real, dup_0⟩

end PlLaw.Acts.DU_2002_110
