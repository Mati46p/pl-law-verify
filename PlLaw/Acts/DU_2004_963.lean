import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/963: Ustawa z dnia 16 kwietnia 2004 r. o administrowaniu obrotem towarowym z zagranicą (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2019-08-01), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2004_963
open PlLaw

def act : Act where
  eli := "DU/2004/963"
  title := "Ustawa z dnia 16 kwietnia 2004 r. o administrowaniu obrotem towarowym z zagranicą"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2a", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 5", "art. 3 ust. 1 pkt 6", "art. 3 ust. 1 pkt 7", "art. 3 ust. 1 pkt 8", "art. 3 ust. 1 pkt 9", "art. 3 ust. 1 pkt 10", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8b", "art. 8b pkt 1", "art. 8b pkt 2", "art. 8b pkt 3", "art. 8c", "art. 8c ust. 1", "art. 8c ust. 1 pkt 1", "art. 8c ust. 1 pkt 2", "art. 8c ust. 1 pkt 3", "art. 8c ust. 2", "art. 8c ust. 3", "art. 8d", "art. 8e", "art. 8e pkt 1", "art. 8e pkt 2", "art. 8e pkt 3", "art. 8e pkt 4", "art. 8f", "art. 8f ust. 1", "art. 8f ust. 1 pkt 1", "art. 8f ust. 1 pkt 2", "art. 8f ust. 1 pkt 3", "art. 8f ust. 1 pkt 4", "art. 8f ust. 2", "art. 8g", "art. 8g pkt 1", "art. 8g pkt 2", "art. 8g pkt 3", "art. 8g pkt 4", "art. 8h", "art. 8i", "art. 8j", "art. 8j ust. 1", "art. 8j ust. 1 pkt 1", "art. 8j ust. 1 pkt 2", "art. 8j ust. 1 pkt 3", "art. 8j ust. 1 pkt 4", "art. 8j ust. 1 pkt 5", "art. 8j ust. 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 1 lit. a", "art. 9 pkt 1 lit. b", "art. 9 pkt 1 lit. c", "art. 9 pkt 2", "art. 9 pkt 2 lit. a", "art. 9 pkt 2 lit. b", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 2", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 14 ust. 3 pkt 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 2", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 20 pkt 3", "art. 20 pkt 4", "art. 20 pkt 5", "art. 20 pkt 6", "art. 20 pkt 7", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 5", "art. 21 pkt 6", "art. 21 pkt 7", "art. 21 pkt 8", "art. 21 pkt 9", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 26 ust. 1", "art. 26 ust. 1 pkt 1", "art. 26 ust. 1 pkt 2", "art. 26 ust. 1 pkt 3", "art. 26 ust. 1 pkt 4", "art. 26 ust. 1 pkt 5", "art. 26 ust. 2", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 3 pkt 1", "art. 28 ust. 3 pkt 2", "art. 28 ust. 3 pkt 3", "art. 28 ust. 4", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 4", "art. 29 ust. 5", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 1 pkt 1", "art. 31 ust. 1 pkt 2", "art. 31 ust. 1 pkt 3", "art. 31 ust. 1 pkt 4", "art. 31 ust. 1 pkt 5", "art. 31 ust. 2", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 ust. 1", "art. 36 ust. 1 pkt 1", "art. 36 ust. 1 pkt 2", "art. 36 ust. 1 pkt 3", "art. 36 ust. 2", "art. 36 ust. 2 pkt 1", "art. 36 ust. 2 pkt 2", "art. 37", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 39", "art. 39a", "art. 39a ust. 1", "art. 39a ust. 1 pkt 1", "art. 39a ust. 1 pkt 2", "art. 39a ust. 1 pkt 3", "art. 39a ust. 2", "art. 39a ust. 3", "art. 39a ust. 4", "art. 39a ust. 5", "art. 39a ust. 6", "art. 40", "art. 41", "art. 42"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .art⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .ust⟩, ⟨186, .art⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .ust⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .ust⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩]
  refs := [⟨46, 19⟩, ⟨29, 30⟩, ⟨51, 49⟩, ⟨56, 49⟩, ⟨54, 57⟩, ⟨53, 59⟩, ⟨53, 61⟩, ⟨52, 63⟩, ⟨234, 68⟩, ⟨80, 75⟩, ⟨233, 78⟩, ⟨100, 82⟩, ⟨99, 83⟩, ⟨109, 90⟩, ⟨123, 90⟩, ⟨132, 90⟩, ⟨211, 90⟩, ⟨90, 102⟩, ⟨89, 129⟩, ⟨171, 133⟩, ⟨152, 138⟩, ⟨160, 138⟩, ⟨180, 138⟩, ⟨136, 141⟩, ⟨137, 143⟩, ⟨147, 143⟩, ⟨138, 144⟩, ⟨151, 144⟩, ⟨139, 145⟩, ⟨140, 145⟩, ⟨159, 145⟩, ⟨121, 200⟩, ⟨150, 200⟩, ⟨158, 200⟩, ⟨168, 200⟩, ⟨183, 204⟩, ⟨224, 214⟩, ⟨224, 215⟩, ⟨223, 225⟩]
  repealed := [26, 27, 28]
  artNums := [1, 2, 3, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42]
  gaps := [(3, 5)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242]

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
-- luka: art. 3 -> art. 5

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2004_963
