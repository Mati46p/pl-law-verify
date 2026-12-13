import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1291: Ustawa z dnia 11 października 2013 r. o szczególnych rozwiązaniach związanych z ochroną miejsc pracy (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-11-20), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2013_1291
open PlLaw

def act : Act where
  eli := "DU/2013/1291"
  title := "Ustawa z dnia 11 października 2013 r. o szczególnych rozwiązaniach związanych z ochroną miejsc pracy"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2a", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 2 lit. a", "art. 3 ust. 1 pkt 2 lit. b", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1a", "art. 3 ust. 1a pkt 1", "art. 3 ust. 1a pkt 2", "art. 3 ust. 1a pkt 3", "art. 3 ust. 1a pkt 3 lit. a", "art. 3 ust. 1a pkt 3 lit. b", "art. 3 ust. 1a pkt 4", "art. 3 ust. 2", "art. 3 ust. 2 pkt 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 2 pkt 2", "art. 5 ust. 3", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 3 pkt 3", "art. 8 ust. 3 pkt 4", "art. 8 ust. 3 pkt 5", "art. 8 ust. 3 pkt 6", "art. 8 ust. 3 pkt 7", "art. 8 ust. 3 pkt 8", "art. 8 ust. 3 pkt 9", "art. 8 ust. 3 pkt 10", "art. 8 ust. 4", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 pkt 1", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 17 pkt 5", "art. 17 pkt 6", "art. 17 pkt 7", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 18 ust. 2 pkt 5", "art. 18 ust. 2 pkt 6", "art. 18 ust. 3", "art. 18 ust. 3 pkt 1", "art. 18 ust. 3 pkt 2", "art. 18 ust. 3 pkt 3", "art. 18 ust. 3 pkt 4", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 18 ust. 7", "art. 18 ust. 8", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2a", "art. 19 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 5", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2a", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 3 pkt 1", "art. 28 ust. 3 pkt 2", "art. 28 ust. 3 pkt 3", "art. 28 ust. 3 pkt 3 lit. a", "art. 28 ust. 3 pkt 3 lit. b", "art. 28 ust. 5", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29a", "art. 30", "art. 30 ust. 1", "art. 30 ust. 1 pkt 1", "art. 30 ust. 1 pkt 1 lit. a", "art. 30 ust. 1 pkt 1 lit. b", "art. 30 ust. 1 pkt 1 lit. c", "art. 30 ust. 1 pkt 1 lit. d", "art. 30 ust. 1 pkt 1 lit. e", "art. 30 ust. 1 pkt 1 lit. f", "art. 30 ust. 1 pkt 1 lit. g", "art. 30 ust. 1 pkt 1 lit. h", "art. 30 ust. 1 pkt 1 lit. i", "art. 30 ust. 1 pkt 1 lit. j", "art. 30 ust. 1 pkt 2", "art. 30 ust. 1 pkt 2 lit. a", "art. 30 ust. 1 pkt 2 lit. b", "art. 30 ust. 1 pkt 2 lit. c", "art. 30 ust. 1 pkt 2 lit. d", "art. 30 ust. 1 pkt 2 lit. e", "art. 30 ust. 1 pkt 2 lit. f", "art. 30 ust. 1 pkt 2 lit. g", "art. 30 ust. 1 pkt 2 lit. h", "art. 30 ust. 1 pkt 2 lit. i", "art. 30 ust. 1 pkt 2 lit. j", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30a", "art. 30a ust. 1", "art. 30a ust. 2", "art. 30a ust. 4", "art. 30a ust. 5", "art. 30a ust. 6", "art. 30a ust. 7", "art. 30a ust. 8", "art. 30a ust. 9", "art. 30a ust. 9 pkt 1", "art. 30a ust. 9 pkt 2", "art. 30b", "art. 31", "art. 32", "art. 33", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 34 pkt 3", "art. 34 pkt 4", "art. 34 pkt 5", "art. 34 pkt 6", "art. 5 ust. 1 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .pkt⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .pkt⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩]
  refs := [⟨2, 11⟩, ⟨41, 11⟩, ⟨64, 11⟩, ⟨65, 11⟩, ⟨114, 11⟩, ⟨136, 11⟩, ⟨141, 11⟩, ⟨52, 12⟩, ⟨54, 13⟩, ⟨46, 14⟩, ⟨47, 15⟩, ⟨3, 17⟩, ⟨114, 17⟩, ⟨136, 17⟩, ⟨141, 17⟩, ⟨170, 17⟩, ⟨198, 17⟩, ⟨199, 17⟩, ⟨199, 17⟩, ⟨52, 18⟩, ⟨55, 24⟩, ⟨42, 27⟩, ⟨48, 28⟩, ⟨74, 35⟩, ⟨73, 37⟩, ⟨55, 40⟩, ⟨64, 40⟩, ⟨66, 40⟩, ⟨67, 40⟩, ⟨71, 40⟩, ⟨76, 40⟩, ⟨80, 40⟩, ⟨85, 40⟩, ⟨92, 40⟩, ⟨93, 40⟩, ⟨125, 41⟩, ⟨145, 62⟩, ⟨145, 63⟩, ⟨195, 64⟩, ⟨68, 66⟩, ⟨71, 66⟩, ⟨90, 67⟩, ⟨84, 68⟩, ⟨93, 68⟩, ⟨75, 71⟩, ⟨145, 71⟩, ⟨83, 81⟩, ⟨145, 81⟩, ⟨146, 81⟩, ⟨145, 85⟩, ⟨131, 94⟩, ⟨125, 95⟩, ⟨133, 95⟩, ⟨135, 95⟩, ⟨136, 95⟩, ⟨147, 109⟩, ⟨147, 113⟩, ⟨195, 114⟩, ⟨140, 116⟩, ⟨132, 129⟩, ⟨147, 129⟩, ⟨148, 129⟩, ⟨147, 135⟩, ⟨145, 136⟩, ⟨170, 150⟩, ⟨170, 156⟩, ⟨167, 159⟩, ⟨167, 159⟩, ⟨168, 159⟩, ⟨169, 159⟩, ⟨170, 166⟩, ⟨149, 172⟩, ⟨198, 176⟩, ⟨91, 208⟩]
  repealed := [49]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨41, 219⟩, ⟨55, 219⟩, ⟨64, 219⟩, ⟨66, 219⟩, ⟨67, 219⟩, ⟨69, 219⟩, ⟨70, 219⟩, ⟨71, 219⟩, ⟨76, 219⟩, ⟨77, 219⟩, ⟨77, 219⟩, ⟨79, 219⟩, ⟨80, 219⟩, ⟨85, 219⟩, ⟨92, 219⟩, ⟨93, 219⟩]
-- usterka: art. 6 -> art. 5 ust. 1 pkt 1
-- usterka: art. 8 ust. 3 pkt 5 -> art. 5 ust. 1 pkt 1
-- usterka: art. 9 ust. 1 -> art. 5 ust. 1 pkt 1
-- usterka: art. 9 ust. 3 -> art. 5 ust. 1 pkt 1
-- usterka: art. 9 ust. 4 -> art. 5 ust. 1 pkt 1
-- usterka: art. 10 pkt 1 -> art. 5 ust. 1 pkt 1
-- usterka: art. 10 pkt 2 -> art. 5 ust. 1 pkt 1
-- usterka: art. 11 -> art. 5 ust. 1 pkt 1
-- usterka: art. 13 -> art. 5 ust. 1 pkt 1
-- usterka: art. 13 pkt 1 -> art. 5 ust. 1 pkt 1
-- usterka: art. 13 pkt 1 -> art. 5 ust. 1 pkt 1
-- usterka: art. 14 ust. 1 -> art. 5 ust. 1 pkt 1
-- usterka: art. 14 ust. 2 -> art. 5 ust. 1 pkt 1
-- usterka: art. 16 -> art. 5 ust. 1 pkt 1
-- usterka: art. 17 pkt 6 -> art. 5 ust. 1 pkt 1
-- usterka: art. 17 pkt 7 -> art. 5 ust. 1 pkt 1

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

end PlLaw.Acts.DU_2013_1291
