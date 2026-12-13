import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1130: Ustawa z dnia 27 maja 2015 r. o finansowaniu wspólnej polityki rolnej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2022-09-05), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2015_1130
open PlLaw

def act : Act where
  eli := "DU/2015/1130"
  title := "Ustawa z dnia 27 maja 2015 r. o finansowaniu wspólnej polityki rolnej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 1 lit. a", "art. 2 ust. 1 pkt 1 lit. b", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 2", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 2 pkt 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 2", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 4 pkt 1", "art. 9 ust. 4 pkt 2", "art. 9 ust. 4 pkt 2 lit. a", "art. 9 ust. 4 pkt 2 lit. b", "art. 9 ust. 4 pkt 2 lit. c", "art. 9 ust. 5", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 11", "art. 11 ust. 1", "art. 11 ust. 3", "art. 11 ust. 3 pkt 1", "art. 11 ust. 3 pkt 2", "art. 11 ust. 7", "art. 11 ust. 7 pkt 1", "art. 11 ust. 7 pkt 2", "art. 11 ust. 7 pkt 2 lit. a", "art. 11 ust. 7 pkt 2 lit. b", "art. 11 ust. 9", "art. 11 ust. 9 pkt 1", "art. 11 ust. 9 pkt 2", "art. 11 ust. 9 pkt 3", "art. 11 ust. 9 pkt 4", "art. 11 ust. 9 pkt 5", "art. 11 ust. 9 pkt 6", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 3", "art. 13 ust. 1 pkt 4", "art. 13 ust. 1 pkt 5", "art. 13 ust. 2", "art. 13 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 2", "art. 15 ust. 2", "art. 16", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 2 pkt 1", "art. 17 ust. 2 pkt 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 4 pkt 1", "art. 17 ust. 4 pkt 2", "art. 17 ust. 4 pkt 3", "art. 17 ust. 4 pkt 4", "art. 17 ust. 4 pkt 5", "art. 17 ust. 5", "art. 17 ust. 5a", "art. 17 ust. 5a pkt 1", "art. 17 ust. 5a pkt 2", "art. 17 ust. 5a pkt 3", "art. 17 ust. 5b", "art. 17 ust. 6", "art. 17 ust. 7", "art. 17 ust. 8", "art. 17 ust. 9", "art. 17 ust. 9 pkt 1", "art. 17 ust. 9 pkt 2", "art. 17 ust. 9 pkt 2 lit. a", "art. 17 ust. 9 pkt 2 lit. b", "art. 17 ust. 9 pkt 2 lit. c", "art. 17 ust. 9 pkt 2 lit. d", "art. 17 ust. 10", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 4", "art. 18 pkt 5", "art. 18 ust. 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 2", "art. 19 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 1 lit. a", "art. 20 ust. 1 pkt 1 lit. b", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 4", "art. 20 ust. 1 pkt 5", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 20 ust. 3", "art. 20 ust. 3 pkt 1", "art. 20 ust. 3 pkt 2", "art. 20 ust. 3 pkt 3", "art. 20 ust. 4", "art. 20 ust. 4 pkt 1", "art. 20 ust. 4 pkt 2", "art. 20 ust. 4 pkt 3", "art. 20 ust. 4a", "art. 20 ust. 4a pkt 1", "art. 20 ust. 4a pkt 2", "art. 20 ust. 4a pkt 3", "art. 20 ust. 4b", "art. 20 ust. 4b pkt 1", "art. 20 ust. 4b pkt 2", "art. 20 ust. 4b pkt 3", "art. 20 ust. 4c", "art. 20 ust. 5", "art. 20 ust. 5 pkt 1", "art. 20 ust. 5 pkt 2", "art. 20 ust. 5 pkt 3", "art. 20 ust. 6", "art. 20 ust. 7", "art. 20 ust. 7 pkt 1", "art. 20 ust. 7 pkt 2", "art. 20 ust. 7 pkt 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 23 pkt 4", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 24", "art. 25", "art. 26", "art. 26 ust. 1", "art. 26 ust. 1 pkt 1", "art. 26 ust. 1 pkt 2", "art. 26 ust. 1 pkt 3", "art. 26 ust. 1 pkt 3 lit. a", "art. 26 ust. 1 pkt 3 lit. b", "art. 26 ust. 1 pkt 3 lit. c", "art. 26 ust. 1 pkt 3 lit. d", "art. 26 ust. 1 pkt 3 lit. e", "art. 26 ust. 1 pkt 3 lit. f", "art. 26 ust. 1 pkt 3 lit. g", "art. 26 ust. 1 pkt 3 lit. h", "art. 26 ust. 1 pkt 3 lit. i", "art. 26 ust. 1 pkt 3 lit. j", "art. 26 ust. 1 pkt 3 lit. k", "art. 26 ust. 1 pkt 3 lit. l", "art. 26 ust. 1 pkt 3 lit. m", "art. 26 ust. 1 pkt 4", "art. 26 ust. 1 pkt 5", "art. 26 ust. 1 pkt 6", "art. 26 ust. 1 pkt 7", "art. 26 ust. 1 pkt 8", "art. 26 ust. 1 pkt 9", "art. 26 ust. 1 pkt 10", "art. 26 ust. 1 pkt 11", "art. 26 ust. 2", "art. 26 ust. 3", "art. 26 ust. 3 pkt 1", "art. 26 ust. 3 pkt 2", "art. 26 ust. 3 pkt 3", "art. 26 ust. 4", "art. 27", "art. 127", "art. 13 ust. 2a", "art. 14 ust. 3", "art. 18 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .art⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .ust⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .lit⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .ust⟩, ⟨229, .art⟩]
  refs := [⟨9, 0⟩, ⟨198, 17⟩, ⟨223, 40⟩, ⟨186, 60⟩, ⟨78, 61⟩, ⟨78, 61⟩, ⟨82, 62⟩, ⟨97, 65⟩, ⟨97, 78⟩, ⟨186, 83⟩, ⟨89, 84⟩, ⟨89, 84⟩, ⟨90, 84⟩, ⟨90, 84⟩, ⟨96, 84⟩, ⟨96, 84⟩, ⟨89, 90⟩, ⟨90, 90⟩, ⟨89, 91⟩, ⟨90, 91⟩, ⟨91, 91⟩, ⟨93, 91⟩, ⟨96, 91⟩, ⟨97, 93⟩, ⟨186, 127⟩, ⟨186, 142⟩]
  repealed := [12, 55, 155, 163, 167, 172, 177]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 15, 16, 17, 18, 19, 20, 21, 23, 24, 25, 26, 27]
  gaps := [(13, 15), (21, 23)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨62, 230⟩, ⟨89, 231⟩, ⟨90, 231⟩, ⟨97, 232⟩, ⟨137, 233⟩]
-- usterka: art. 11 ust. 3 -> art. 127
-- usterka: art. 13 ust. 1 pkt 5 -> art. 13 ust. 2a
-- usterka: art. 13 ust. 2 -> art. 13 ust. 2a
-- usterka: art. 16 -> art. 14 ust. 3
-- usterka: art. 19 ust. 1 -> art. 18 ust. 1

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
-- luka: art. 13 -> art. 15
-- luka: art. 21 -> art. 23

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2015_1130
