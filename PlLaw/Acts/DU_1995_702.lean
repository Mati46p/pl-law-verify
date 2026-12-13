import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1995/702: Ustawa z dnia 13 października 1995 r. o zasadach ewidencji i identyfikacji podatników i płatników (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-02-05), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1995_702
open PlLaw

def act : Act where
  eli := "DU/1995/702"
  title := "Ustawa z dnia 13 października 1995 r. o zasadach ewidencji i identyfikacji podatników i płatników"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 1", "art. 3 ust. 2", "art. 3a", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 3 lit. a", "art. 4 pkt 3 lit. b", "art. 4 pkt 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2b", "art. 5 ust. 2b pkt 1", "art. 5 ust. 2b pkt 2", "art. 5 ust. 2c", "art. 5 ust. 3", "art. 5 ust. 3 pkt 1", "art. 5 ust. 3 pkt 2", "art. 5 ust. 3 pkt 3", "art. 5 ust. 3 pkt 4", "art. 5 ust. 4", "art. 5 ust. 4a", "art. 5 ust. 4b", "art. 5 ust. 5", "art. 5 ust. 5a", "art. 5 ust. 6", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5a ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1a", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 8", "art. 6 ust. 9", "art. 6 ust. 10", "art. 7", "art. 8", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 8a ust. 5", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8c", "art. 8c ust. 1", "art. 8c ust. 1 pkt 1", "art. 8c ust. 1 pkt 2", "art. 8c ust. 1 pkt 3", "art. 8c ust. 1 pkt 4", "art. 8c ust. 2", "art. 8c ust. 2 pkt 1", "art. 8c ust. 2 pkt 2", "art. 8c ust. 2a", "art. 8c ust. 3", "art. 8c ust. 4", "art. 8d", "art. 8d ust. 1", "art. 8d ust. 2", "art. 8d ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1a", "art. 9 ust. 1b", "art. 9 ust. 1c", "art. 9 ust. 1d", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 6 pkt 1", "art. 9 ust. 6 pkt 2", "art. 10", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1a", "art. 10a ust. 1b", "art. 10a ust. 1c", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 1 pkt 1", "art. 10b ust. 1 pkt 2", "art. 10b ust. 2", "art. 10b ust. 2 pkt 1", "art. 10b ust. 2 pkt 2", "art. 10b ust. 2 pkt 3", "art. 10b ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 2 pkt 3", "art. 11 ust. 2 pkt 4", "art. 11 ust. 2 pkt 5", "art. 11 ust. 2 pkt 6", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 4 pkt 1", "art. 11 ust. 4 pkt 2", "art. 11 ust. 4 pkt 3", "art. 11 ust. 4 pkt 4", "art. 11 ust. 4 pkt 5", "art. 11 ust. 5", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1a", "art. 12 ust. 1b", "art. 12 ust. 1c", "art. 12 ust. 1d", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 3a", "art. 12a", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 3 pkt 1", "art. 13 ust. 3 pkt 2", "art. 13 ust. 3a", "art. 13 ust. 3b", "art. 13 ust. 4", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 1 lit. a", "art. 14 ust. 2 pkt 1 lit. b", "art. 14 ust. 2 pkt 2", "art. 14 ust. 2 pkt 3", "art. 14 ust. 3", "art. 14 ust. 3a", "art. 14 ust. 3b", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 14 ust. 8", "art. 14 ust. 9", "art. 14a", "art. 14b", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1a", "art. 15 ust. 1a pkt 1", "art. 15 ust. 1a pkt 2", "art. 15 ust. 1a pkt 3", "art. 15 ust. 1a pkt 4", "art. 15 ust. 1b", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 1a", "art. 15 ust. 2 pkt 1b", "art. 15 ust. 2 pkt 1c", "art. 15 ust. 2 pkt 1d", "art. 15 ust. 2 pkt 1e", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 4", "art. 15 ust. 2 pkt 5", "art. 15 ust. 2 pkt 6", "art. 15 ust. 2 pkt 7", "art. 15 ust. 2 pkt 8", "art. 15 ust. 2 pkt 9", "art. 15 ust. 2 pkt 10", "art. 15 ust. 2a", "art. 15 ust. 2b", "art. 15 ust. 2c", "art. 15 ust. 3", "art. 15 ust. 3 pkt 1", "art. 15 ust. 3 pkt 2", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15a", "art. 15aa", "art. 15aa ust. 1", "art. 15aa ust. 2", "art. 15aa ust. 3", "art. 15aa ust. 3 pkt 1", "art. 15aa ust. 3 pkt 2", "art. 15aa ust. 3 pkt 3", "art. 15aa ust. 3 pkt 4", "art. 15aa ust. 3 pkt 5", "art. 15aa ust. 3 pkt 6", "art. 15aa ust. 3 pkt 7", "art. 15b", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 23 pkt 4", "art. 23 pkt 5", "art. 23 pkt 6", "art. 23 pkt 7", "art. 23 pkt 8", "art. 23 pkt 9", "art. 23 pkt 10", "art. 23 pkt 11", "art. 23 pkt 12", "art. 23 pkt 13"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .art⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .ust⟩, ⟨232, .art⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩]
  refs := [⟨196, 7⟩, ⟨50, 14⟩, ⟨93, 14⟩, ⟨28, 16⟩, ⟨105, 19⟩, ⟨19, 27⟩, ⟨99, 39⟩, ⟨104, 39⟩, ⟨93, 41⟩, ⟨100, 41⟩, ⟨111, 41⟩, ⟨60, 49⟩, ⟨89, 49⟩, ⟨83, 62⟩, ⟨19, 68⟩, ⟨85, 68⟩, ⟨19, 72⟩, ⟨85, 72⟩, ⟨46, 88⟩, ⟨19, 89⟩, ⟨19, 142⟩, ⟨165, 149⟩, ⟨177, 149⟩, ⟨208, 160⟩, ⟨183, 166⟩, ⟨200, 168⟩, ⟨182, 174⟩, ⟨212, 174⟩, ⟨213, 174⟩, ⟨221, 176⟩]
  repealed := [21, 40, 51, 52, 53, 54, 55, 56, 57, 58, 61, 90, 91, 92, 94, 96, 97, 101, 108, 114, 130, 134, 145, 146, 156, 175, 187, 195, 206, 222]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245]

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

end PlLaw.Acts.DU_1995_702
