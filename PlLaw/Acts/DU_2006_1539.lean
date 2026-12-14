import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1539: Ustawa z dnia 18 października 2006 r. o wyrobie napojów spirytusowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-12-05), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2006_1539
open PlLaw

def act : Act where
  eli := "DU/2006/1539"
  title := "Ustawa z dnia 18 października 2006 r. o wyrobie napojów spirytusowych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1a", "art. 1a pkt 1", "art. 1a pkt 2", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 1 lit. a", "art. 4 ust. 1 pkt 1 lit. b", "art. 4 ust. 1 pkt 1 lit. c", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 2 lit. a", "art. 4 ust. 1 pkt 2 lit. b", "art. 4 ust. 1 pkt 2 lit. c", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 2 lit. a", "art. 4 ust. 3 pkt 2 lit. b", "art. 4 ust. 3 pkt 2 lit. c", "art. 4 ust. 3 pkt 2 lit. d", "art. 4 ust. 3 pkt 3", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2 pkt 4 lit. a", "art. 6 ust. 2 pkt 4 lit. b", "art. 6 ust. 2 pkt 5", "art. 6 ust. 2 pkt 6", "art. 6 ust. 2 pkt 6 lit. a", "art. 6 ust. 2 pkt 6 lit. b", "art. 6 ust. 3", "art. 6 ust. 3a", "art. 6 ust. 3a pkt 1", "art. 6 ust. 3a pkt 2", "art. 6 ust. 3a pkt 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 4 lit. a", "art. 8 ust. 1 pkt 4 lit. b", "art. 8 ust. 1 pkt 4 lit. c", "art. 8 ust. 1 pkt 4 lit. d", "art. 8 ust. 1a", "art. 8 ust. 1b", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 1 pkt 1", "art. 8b ust. 1 pkt 2", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8b ust. 4", "art. 8b ust. 5", "art. 8b ust. 6", "art. 8b ust. 7", "art. 8b ust. 8", "art. 9", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 1 pkt 1", "art. 9a ust. 1 pkt 2", "art. 9a ust. 1 pkt 2 lit. a", "art. 9a ust. 1 pkt 2 lit. b", "art. 9a ust. 1 pkt 2 lit. c", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 1 pkt 1", "art. 12a ust. 2", "art. 12a ust. 2 pkt 1", "art. 12a ust. 2 pkt 2", "art. 12a ust. 2 pkt 2 lit. a", "art. 12a ust. 2 pkt 2 lit. b", "art. 12a ust. 2 pkt 2 lit. c", "art. 12a ust. 2 pkt 2 lit. d", "art. 12a ust. 2 pkt 2 lit. e", "art. 12a ust. 2 pkt 2 lit. f", "art. 12a ust. 2 pkt 2 lit. g", "art. 12a ust. 2 pkt 8", "art. 12a ust. 2 pkt 3", "art. 12a ust. 2 pkt 3 lit. a", "art. 12a ust. 2 pkt 3 lit. b", "art. 12a ust. 2 pkt 3 lit. c", "art. 12a ust. 2 pkt 4", "art. 12a ust. 2 pkt 5", "art. 12a ust. 2 pkt 5 lit. a", "art. 12a ust. 2 pkt 5 lit. b", "art. 12a ust. 2 pkt 5 lit. c", "art. 12a ust. 2 pkt 5 lit. d", "art. 12a ust. 2 pkt 5 lit. e", "art. 12a ust. 3", "art. 12a ust. 4", "art. 12a ust. 4 pkt 1", "art. 12a ust. 4 pkt 1 lit. a", "art. 12a ust. 4 pkt 1 lit. b", "art. 12a ust. 4 pkt 2", "art. 12a ust. 4 pkt 2 lit. a", "art. 12a ust. 4 pkt 2 lit. b", "art. 12a ust. 5", "art. 12a ust. 6", "art. 12a ust. 6 pkt 1", "art. 12a ust. 6 pkt 2", "art. 12a ust. 6 pkt 3", "art. 12a ust. 6 pkt 3 lit. a", "art. 12a ust. 6 pkt 3 lit. b", "art. 12a ust. 6 pkt 4", "art. 12a ust. 6 pkt 4 lit. a", "art. 12a ust. 6 pkt 4 lit. b", "art. 12a ust. 7", "art. 12b", "art. 12b ust. 1", "art. 12b ust. 1 pkt 1", "art. 12b ust. 1 pkt 2", "art. 12b ust. 2", "art. 12b ust. 3", "art. 12b ust. 4", "art. 12b ust. 4 pkt 1", "art. 12b ust. 4 pkt 2", "art. 12b ust. 4 pkt 3", "art. 12b ust. 4 pkt 4", "art. 12b ust. 4 pkt 5", "art. 12b ust. 4 pkt 6", "art. 12b ust. 4 pkt 7", "art. 12b ust. 4 pkt 8", "art. 12b ust. 5", "art. 12b ust. 5 pkt 1", "art. 12b ust. 5 pkt 2", "art. 12b ust. 5 pkt 2 lit. a", "art. 12b ust. 5 pkt 2 lit. b", "art. 12b ust. 6", "art. 12b ust. 7", "art. 12b ust. 7 pkt 1", "art. 12b ust. 7 pkt 2", "art. 12b ust. 8", "art. 12b ust. 8 pkt 1", "art. 12b ust. 8 pkt 2", "art. 12c", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42 ust. 3", "art. 43", "art. 43a", "art. 43a pkt 1", "art. 43a pkt 1 lit. a", "art. 43a pkt 1 lit. b", "art. 43a pkt 2", "art. 43a pkt 3", "art. 43a pkt 4", "art. 43a pkt 5", "art. 43a pkt 6", "art. 43a pkt 7", "art. 43a pkt 8", "art. 43a pkt 9", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44a", "art. 44a pkt 1", "art. 44a pkt 1 lit. a", "art. 44a pkt 1 lit. b", "art. 44a pkt 2", "art. 44a pkt 3", "art. 44b", "art. 44b ust. 1", "art. 44b ust. 2", "art. 45", "art. 46", "art. 47", "art. 48", "art. 48 ust. 1", "art. 48 ust. 1 pkt 1", "art. 48 ust. 1 pkt 2", "art. 48 ust. 2", "art. 48 ust. 3", "art. 49", "art. 50", "art. 50 pkt 1", "art. 50 pkt 2", "art. 50 pkt 3", "art. 50 pkt 4", "art. 50 pkt 5", "art. 50 pkt 6", "art. 50 pkt 7", "art. 50 pkt 9"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .ust⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .pkt⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .art⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .pkt⟩, ⟨213, .lit⟩, ⟨214, .lit⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩]
  refs := [⟨77, 12⟩, ⟨78, 12⟩, ⟨212, 19⟩, ⟨52, 24⟩, ⟨98, 43⟩, ⟨64, 44⟩, ⟨76, 51⟩, ⟨94, 51⟩, ⟨99, 51⟩, ⟨225, 52⟩, ⟨215, 69⟩, ⟨90, 72⟩, ⟨89, 75⟩, ⟨108, 75⟩, ⟨109, 93⟩, ⟨109, 96⟩, ⟨216, 102⟩, ⟨163, 119⟩, ⟨178, 119⟩, ⟨183, 119⟩, ⟨186, 119⟩, ⟨197, 119⟩, ⟨200, 121⟩, ⟨201, 144⟩, ⟨202, 151⟩, ⟨203, 152⟩, ⟨204, 163⟩, ⟨204, 166⟩, ⟨205, 184⟩, ⟨206, 185⟩, ⟨207, 186⟩, ⟨218, 191⟩, ⟨220, 191⟩, ⟨219, 196⟩, ⟨218, 208⟩, ⟨220, 208⟩, ⟨219, 211⟩, ⟨222, 229⟩, ⟨224, 229⟩]
  repealed := [3, 59, 65, 86, 114, 117, 190, 195]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]
  gaps := [(12, 41)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238]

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
-- luka: art. 12 -> art. 41

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2006_1539
