import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1996/55: Ustawa z dnia 9 listopada 1995 r. o ochronie zdrowia przed następstwami używania tytoniu i wyrobów tytoniowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-09-01), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1996_55
open PlLaw

def act : Act where
  eli := "DU/1996/55"
  title := "Ustawa z dnia 9 listopada 1995 r. o ochronie zdrowia przed następstwami używania tytoniu i wyrobów tytoniowych."
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 3 lit. a", "art. 2 pkt 3 lit. b", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 16", "art. 2 pkt 19", "art. 2 pkt 19 lit. a", "art. 2 pkt 19 lit. b", "art. 2 pkt 19 lit. c", "art. 2 pkt 22", "art. 2 pkt 22 lit. a", "art. 2 pkt 22 lit. b", "art. 2 pkt 22 lit. c", "art. 2 pkt 22 lit. d", "art. 2 pkt 26", "art. 2 pkt 27", "art. 2 pkt 29", "art. 2 pkt 30", "art. 2 pkt 31", "art. 2 pkt 32", "art. 2 pkt 33", "art. 2 pkt 34", "art. 2 pkt 35", "art. 2 pkt 35 lit. a", "art. 2 pkt 35 lit. b", "art. 2 pkt 36", "art. 2 pkt 37", "art. 2 pkt 38", "art. 2 pkt 39", "art. 2 pkt 40", "art. 2 pkt 41", "art. 2 pkt 42", "art. 2 pkt 43", "art. 2 pkt 44", "art. 2 pkt 45", "art. 2 pkt 46", "art. 2 pkt 47", "art. 2 pkt 48", "art. 2 pkt 49", "art. 2 pkt 50", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2a", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 1 pkt 1", "art. 3a ust. 1 pkt 2", "art. 3a ust. 1 pkt 3", "art. 3a ust. 1 pkt 4", "art. 3a ust. 2", "art. 3a ust. 2 pkt 1", "art. 3a ust. 2 pkt 2", "art. 3a ust. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 4", "art. 5 ust. 1 pkt 5", "art. 5 ust. 1 pkt 6", "art. 5 ust. 1 pkt 7", "art. 5 ust. 1 pkt 8", "art. 5 ust. 1 pkt 9", "art. 5 ust. 1 pkt 10", "art. 5 ust. 1 pkt 11", "art. 5 ust. 1a", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 1a", "art. 5a ust. 1b", "art. 5a ust. 1c", "art. 5a ust. 1c pkt 1", "art. 5a ust. 1c pkt 2", "art. 5a ust. 1c pkt 3", "art. 5a ust. 1c pkt 4", "art. 5a ust. 1c pkt 5", "art. 5a ust. 1c pkt 6", "art. 5a ust. 1d", "art. 5a ust. 1e", "art. 5a ust. 2", "art. 5a ust. 2a", "art. 5a ust. 3", "art. 5a ust. 3 pkt 1", "art. 5a ust. 3 pkt 1a", "art. 5a ust. 3 pkt 2", "art. 5a ust. 3 pkt 3", "art. 5a ust. 3 pkt 4", "art. 5a ust. 3 pkt 5", "art. 5a ust. 3 pkt 6", "art. 5a ust. 4", "art. 5a ust. 4 pkt 1", "art. 5a ust. 4 pkt 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 7 pkt 1", "art. 6 ust. 7 pkt 2", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6a ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7a", "art. 7b", "art. 7c", "art. 7c ust. 1", "art. 7c ust. 1 pkt 1", "art. 7c ust. 1 pkt 2", "art. 7c ust. 2", "art. 7c ust. 3", "art. 7c ust. 3 pkt 1", "art. 7c ust. 3 pkt 2", "art. 7c ust. 3 pkt 3", "art. 7c ust. 3 pkt 4", "art. 7c ust. 3 pkt 5", "art. 7c ust. 4", "art. 7c ust. 5", "art. 7c ust. 6", "art. 7d", "art. 7d ust. 1", "art. 7d ust. 1 pkt 1", "art. 7d ust. 1 pkt 2", "art. 7d ust. 1 pkt 3", "art. 7d ust. 1 pkt 4", "art. 7d ust. 2", "art. 7d ust. 3", "art. 7d ust. 4", "art. 7d ust. 5", "art. 7d ust. 6", "art. 7d ust. 7", "art. 7d ust. 7 pkt 1", "art. 7d ust. 7 pkt 2", "art. 7d ust. 8", "art. 7d ust. 9", "art. 7d ust. 10", "art. 7e", "art. 7e ust. 1", "art. 7e ust. 2", "art. 7f", "art. 7f pkt 12", "art. 7f pkt 1", "art. 7f pkt 2", "art. 7f pkt 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 2", "art. 8 ust. 4", "art. 8 ust. 4 pkt 1", "art. 8 ust. 4 pkt 2", "art. 8 ust. 4 pkt 3", "art. 8 ust. 4 pkt 4", "art. 8 ust. 4 pkt 5", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 1 pkt 1", "art. 8a ust. 1 pkt 2", "art. 8a ust. 1 pkt 3", "art. 8a ust. 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 11a ust. 3", "art. 11f ust. 2", "art. 8ab ust. 2", "art. 11d ust. 3", "art. 8a ust. 5b", "art. 11a", "art. 11b ust. 11", "art. 11f", "art. 15a ust. 2", "art. 3a ust. 5", "art. 8aa ust. 6", "art. 8ab ust. 5", "art. 10 ust. 7 pkt 1", "art. 11b ust. 7", "art. 11e ust. 5", "art. 8aa ust. 5", "art. 11b ust. 5", "art. 11d", "art. 11e", "art. 11h", "art. 11ha", "art. 10", "art. 10 ust. 10"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩]
  refs := [⟨95, 77⟩, ⟨117, 77⟩, ⟨78, 94⟩, ⟨171, 141⟩, ⟨171, 150⟩, ⟨68, 152⟩, ⟨74, 160⟩, ⟨69, 162⟩, ⟨70, 167⟩, ⟨75, 194⟩, ⟨75, 194⟩]
  repealed := [76, 91, 92, 136, 138]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨68, 201⟩, ⟨75, 201⟩, ⟨75, 201⟩, ⟨68, 202⟩, ⟨71, 203⟩, ⟨71, 204⟩, ⟨73, 205⟩, ⟨73, 206⟩, ⟨73, 207⟩, ⟨73, 208⟩, ⟨73, 209⟩, ⟨74, 210⟩, ⟨74, 211⟩, ⟨74, 212⟩, ⟨74, 213⟩, ⟨74, 214⟩, ⟨74, 215⟩, ⟨75, 216⟩, ⟨75, 216⟩, ⟨75, 217⟩, ⟨75, 217⟩, ⟨75, 218⟩, ⟨75, 218⟩, ⟨75, 219⟩, ⟨75, 219⟩, ⟨75, 220⟩, ⟨75, 220⟩, ⟨75, 221⟩, ⟨75, 221⟩, ⟨196, 222⟩, ⟨196, 223⟩]
-- usterka: art. 3a ust. 1 pkt 1 -> art. 11a ust. 3
-- usterka: art. 3a ust. 3 -> art. 11a ust. 3
-- usterka: art. 3a ust. 3 -> art. 11a ust. 3
-- usterka: art. 3a ust. 1 pkt 1 -> art. 11f ust. 2
-- usterka: art. 3a ust. 1 pkt 4 -> art. 8ab ust. 2
-- usterka: art. 3a ust. 1 pkt 4 -> art. 11d ust. 3
-- usterka: art. 3a ust. 2 pkt 1 -> art. 8a ust. 5b
-- usterka: art. 3a ust. 2 pkt 1 -> art. 11a ust. 1
-- usterka: art. 3a ust. 2 pkt 1 -> art. 11b ust. 11
-- usterka: art. 3a ust. 2 pkt 1 -> art. 11f ust. 1
-- usterka: art. 3a ust. 2 pkt 1 -> art. 15a ust. 2
-- usterka: art. 3a ust. 2 pkt 2 -> art. 3a ust. 5
-- usterka: art. 3a ust. 2 pkt 2 -> art. 8aa ust. 6
-- usterka: art. 3a ust. 2 pkt 2 -> art. 8ab ust. 5
-- usterka: art. 3a ust. 2 pkt 2 -> art. 10 ust. 7 pkt 1
-- usterka: art. 3a ust. 2 pkt 2 -> art. 11b ust. 7
-- usterka: art. 3a ust. 2 pkt 2 -> art. 11e ust. 5
-- usterka: art. 3a ust. 3 -> art. 8aa ust. 5
-- usterka: art. 3a ust. 3 -> art. 8aa ust. 5
-- usterka: art. 3a ust. 3 -> art. 11b ust. 5
-- usterka: art. 3a ust. 3 -> art. 11b ust. 5
-- usterka: art. 3a ust. 3 -> art. 11d ust. 1
-- usterka: art. 3a ust. 3 -> art. 11d ust. 1
-- usterka: art. 3a ust. 3 -> art. 11e ust. 1
-- usterka: art. 3a ust. 3 -> art. 11e ust. 1
-- usterka: art. 3a ust. 3 -> art. 11h ust. 1
-- usterka: art. 3a ust. 3 -> art. 11h ust. 1
-- usterka: art. 3a ust. 3 -> art. 11ha ust. 1
-- usterka: art. 3a ust. 3 -> art. 11ha ust. 1
-- usterka: art. 8a ust. 1 pkt 2 -> art. 10 ust. 1
-- usterka: art. 8a ust. 1 pkt 2 -> art. 10 ust. 10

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

end PlLaw.Acts.DU_1996_55
