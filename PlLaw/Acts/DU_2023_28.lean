import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/28: Ustawa z dnia 4 listopada 2022 r. o kooperatywach mieszkaniowych oraz zasadach zbywania nieruchomości należących do gminnego zasobu nieruchomości w celu wsparcia realizacji inwestycji mieszkaniowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-12-23), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2023_28
open PlLaw

def act : Act where
  eli := "DU/2023/28"
  title := "Ustawa z dnia 4 listopada 2022 r. o kooperatywach mieszkaniowych oraz zasadach zbywania nieruchomości należących do gminnego zasobu nieruchomości w celu wsparcia realizacji inwestycji mieszkaniowych"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 3 lit. a", "art. 2 ust. 1 pkt 3 lit. b", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1 pkt 5", "art. 6 ust. 1 pkt 6", "art. 6 ust. 1 pkt 7", "art. 6 ust. 1 pkt 8", "art. 6 ust. 1 pkt 9", "art. 6 ust. 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 7 pkt 2 lit. c", "art. 7 pkt 3", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 3 pkt 1", "art. 11 ust. 3 pkt 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 1 lit. a", "art. 12 ust. 3 pkt 1 lit. b", "art. 12 ust. 3 pkt 2", "art. 12 ust. 3 pkt 2 lit. a", "art. 12 ust. 3 pkt 2 lit. b", "art. 12 ust. 3 pkt 3", "art. 12 ust. 3 pkt 4", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 1 lit. a", "art. 12 ust. 4 pkt 1 lit. b", "art. 12 ust. 4 pkt 2", "art. 12 ust. 4 pkt 3", "art. 12 ust. 4 pkt 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 1 lit. a", "art. 13 ust. 2 pkt 1 lit. b", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 2 lit. a", "art. 13 ust. 2 pkt 2 lit. b", "art. 13 ust. 2 pkt 2 lit. c", "art. 13 ust. 2 pkt 3", "art. 13 ust. 3", "art. 13 ust. 4", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 14 ust. 3 pkt 2 lit. a", "art. 14 ust. 3 pkt 2 lit. b", "art. 14 ust. 3 pkt 2 lit. c", "art. 14 ust. 3 pkt 2 lit. d", "art. 14 ust. 3 pkt 3", "art. 14 ust. 3 pkt 3 lit. a", "art. 14 ust. 3 pkt 3 lit. b", "art. 14 ust. 3 pkt 3 lit. c", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 16 ust. 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 1 pkt 4", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2 pkt 1", "art. 19 ust. 2 pkt 2", "art. 19 ust. 2 pkt 3", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 4 pkt 1", "art. 19 ust. 4 pkt 2", "art. 19 ust. 5", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 23 ust. 2 pkt 3", "art. 23 ust. 3", "art. 23 ust. 3 pkt 1", "art. 23 ust. 3 pkt 2", "art. 23 ust. 4", "art. 23 ust. 5", "art. 23 ust. 5 pkt 1", "art. 23 ust. 5 pkt 2", "art. 23 ust. 5 pkt 3", "art. 23 ust. 5 pkt 4", "art. 23 ust. 5 pkt 5", "art. 23 ust. 5 pkt 5 lit. a", "art. 23 ust. 5 pkt 5 lit. b", "art. 23 ust. 5 pkt 5 lit. c", "art. 23 ust. 5 pkt 5 lit. d", "art. 23 ust. 5 pkt 5 lit. e", "art. 23 ust. 5 pkt 5 lit. f", "art. 23 ust. 6", "art. 23 ust. 7", "art. 23 ust. 8", "art. 23 ust. 9", "art. 23 ust. 11", "art. 24", "art. 24 pkt 4", "art. 25", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 4 pkt 1", "art. 27 ust. 4 pkt 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 1 pkt 1", "art. 28 ust. 1 pkt 2", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 1 pkt 1", "art. 29 ust. 1 pkt 1 lit. a", "art. 29 ust. 1 pkt 1 lit. b", "art. 29 ust. 1 pkt 2", "art. 29 ust. 1 pkt 3", "art. 29 ust. 1 pkt 3 lit. a", "art. 29 ust. 1 pkt 3 lit. b", "art. 29 ust. 1 pkt 3 lit. c", "art. 29 ust. 2", "art. 29 ust. 2 pkt 1", "art. 29 ust. 2 pkt 2", "art. 29 ust. 2 pkt 3", "art. 30", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 37", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 39 pkt 3", "art. 39 pkt 4", "art. 39 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .ust⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .pkt⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .pkt⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .ust⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩]
  refs := [⟨27, 4⟩, ⟨40, 4⟩, ⟨16, 7⟩, ⟨12, 20⟩, ⟨129, 60⟩, ⟨204, 60⟩, ⟨213, 60⟩, ⟨81, 61⟩, ⟨95, 61⟩, ⟨112, 61⟩, ⟨132, 61⟩, ⟨137, 61⟩, ⟨168, 61⟩, ⟨201, 61⟩, ⟨207, 61⟩, ⟨208, 61⟩, ⟨214, 61⟩, ⟨215, 61⟩, ⟨206, 62⟩, ⟨91, 63⟩, ⟨91, 63⟩, ⟨103, 63⟩, ⟨103, 63⟩, ⟨108, 63⟩, ⟨108, 63⟩, ⟨157, 70⟩, ⟨129, 71⟩, ⟨135, 73⟩, ⟨170, 73⟩, ⟨96, 84⟩, ⟨102, 84⟩, ⟨107, 87⟩, ⟨187, 87⟩, ⟨100, 92⟩, ⟨184, 92⟩, ⟨184, 102⟩, ⟨199, 131⟩, ⟨184, 163⟩, ⟨200, 191⟩, ⟨223, 217⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 36, 37, 38, 39]
  gaps := [(30, 36)]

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
-- luka: art. 30 -> art. 36

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2023_28
