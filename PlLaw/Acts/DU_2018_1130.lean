import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/1130: Ustawa z dnia 12 kwietnia 2018 r. o zasadach pozyskiwania informacji o niekaralności osób ubiegających się o zatrudnienie i osób zatrudnionych w podmiotach sektora finansowego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-04-23), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2018_1130
open PlLaw

def act : Act where
  eli := "DU/2018/1130"
  title := "Ustawa z dnia 12 kwietnia 2018 r. o zasadach pozyskiwania informacji o niekaralności osób ubiegających się o zatrudnienie i osób zatrudnionych w podmiotach sektora finansowego"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 4 pkt 1", "art. 1 ust. 4 pkt 2", "art. 1 ust. 4 pkt 3", "art. 1 ust. 4 pkt 4", "art. 1 ust. 4 pkt 5", "art. 1 ust. 5", "art. 1 ust. 6", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 1 pkt 6", "art. 2 ust. 1 pkt 7", "art. 2 ust. 1 pkt 7a", "art. 2 ust. 1 pkt 7b", "art. 2 ust. 1 pkt 7c", "art. 2 ust. 1 pkt 8", "art. 2 ust. 1 pkt 9", "art. 2 ust. 1 pkt 10", "art. 2 ust. 1 pkt 11", "art. 2 ust. 1 pkt 12", "art. 2 ust. 1 pkt 13", "art. 2 ust. 1 pkt 14", "art. 2 ust. 1 pkt 15", "art. 2 ust. 1 pkt 16", "art. 2 ust. 1 pkt 17", "art. 2 ust. 1 pkt 18", "art. 2 ust. 1 pkt 19", "art. 2 ust. 1 pkt 20", "art. 2 ust. 1 pkt 21", "art. 2 ust. 1 pkt 22", "art. 2 ust. 1 pkt 23", "art. 2 ust. 1 pkt 24", "art. 2 ust. 1 pkt 25", "art. 2 ust. 1 pkt 26", "art. 2 ust. 1 pkt 27", "art. 2 ust. 1 pkt 28", "art. 2 ust. 1 pkt 29", "art. 2 ust. 1 pkt 30", "art. 2 ust. 1 pkt 31", "art. 2 ust. 1 pkt 32", "art. 2 ust. 1 pkt 32a", "art. 2 ust. 1 pkt 33", "art. 2 ust. 1 pkt 34", "art. 2 ust. 1 pkt 35", "art. 2 ust. 1 pkt 36", "art. 2 ust. 1 pkt 37", "art. 2 ust. 1 pkt 38", "art. 2 ust. 1 pkt 39", "art. 2 ust. 1 pkt 40", "art. 2 ust. 1 pkt 41", "art. 2 ust. 1 pkt 42", "art. 2 ust. 1 pkt 43", "art. 2 ust. 1 pkt 44", "art. 2 ust. 1 pkt 45", "art. 2 ust. 1 pkt 46", "art. 2 ust. 1 pkt 47", "art. 2 ust. 1 pkt 48", "art. 2 ust. 1 pkt 49", "art. 2 ust. 1 pkt 50", "art. 2 ust. 1 pkt 51", "art. 2 ust. 1 pkt 52", "art. 2 ust. 1 pkt 53", "art. 2 ust. 1 pkt 54", "art. 2 ust. 1 pkt 55", "art. 2 ust. 1 pkt 56", "art. 2 ust. 1 pkt 57", "art. 2 ust. 1 pkt 58", "art. 2 ust. 1 pkt 59", "art. 2 ust. 1 pkt 59a", "art. 2 ust. 1 pkt 60", "art. 2 ust. 1 pkt 61", "art. 2 ust. 1 pkt 62", "art. 2 ust. 1 pkt 63", "art. 2 ust. 1 pkt 64", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 2 ust. 2 pkt 3", "art. 2 ust. 2 pkt 4", "art. 2 ust. 2 pkt 5", "art. 2 ust. 2 pkt 6", "art. 2 ust. 2 pkt 7", "art. 2 ust. 2 pkt 8", "art. 2 ust. 2 pkt 9", "art. 2 ust. 2 pkt 10", "art. 2 ust. 2 pkt 11", "art. 2 ust. 2 pkt 12", "art. 2 ust. 2 pkt 13", "art. 2 ust. 2 pkt 14", "art. 2 ust. 2 pkt 15", "art. 2 ust. 2 pkt 16", "art. 2 ust. 2 pkt 17", "art. 2 ust. 2 pkt 18", "art. 2 ust. 2 pkt 19", "art. 2 ust. 2 pkt 20", "art. 2 ust. 2 pkt 21", "art. 2 ust. 2 pkt 22", "art. 2 ust. 2 pkt 23", "art. 2 ust. 2 pkt 24", "art. 2 ust. 2 pkt 25", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 2 ust. 3 pkt 3", "art. 2 ust. 3 pkt 4", "art. 2 ust. 3 pkt 5", "art. 2 ust. 3 pkt 5 lit. a", "art. 2 ust. 3 pkt 5 lit. b", "art. 2 ust. 3 pkt 6", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 5", "art. 3 ust. 1 pkt 6", "art. 3 ust. 1 pkt 7", "art. 3 ust. 1 pkt 8", "art. 3 ust. 1 pkt 9", "art. 3 ust. 1 pkt 10", "art. 3 ust. 1 pkt 11", "art. 3 ust. 1 pkt 12", "art. 3 ust. 1 pkt 13", "art. 3 ust. 1 pkt 14", "art. 3 ust. 1 pkt 15", "art. 3 ust. 1 pkt 16", "art. 3 ust. 1 pkt 17", "art. 3 ust. 1 pkt 18", "art. 3 ust. 1 pkt 19", "art. 3 ust. 1 pkt 20", "art. 3 ust. 1 pkt 21", "art. 3 ust. 1 pkt 22", "art. 3 ust. 1 pkt 23", "art. 3 ust. 1 pkt 24", "art. 3 ust. 1 pkt 25", "art. 3 ust. 1 pkt 26", "art. 3 ust. 1 pkt 27", "art. 3 ust. 1 pkt 28", "art. 3 ust. 1 pkt 29", "art. 3 ust. 1 pkt 30", "art. 3 ust. 1 pkt 31", "art. 3 ust. 1 pkt 32", "art. 3 ust. 1 pkt 33", "art. 3 ust. 1 pkt 34", "art. 3 ust. 1 pkt 35", "art. 3 ust. 1 pkt 36", "art. 3 ust. 1 pkt 37", "art. 3 ust. 1 pkt 38", "art. 3 ust. 1 pkt 39", "art. 3 ust. 1 pkt 40", "art. 3 ust. 1 pkt 41", "art. 3 ust. 1 pkt 42", "art. 3 ust. 1 pkt 43", "art. 3 ust. 1 pkt 44", "art. 3 ust. 1 pkt 45", "art. 3 ust. 1 pkt 46", "art. 3 ust. 1 pkt 47", "art. 3 ust. 1 pkt 48", "art. 3 ust. 1 pkt 49", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 1 lit. a", "art. 3 ust. 2 pkt 1 lit. b", "art. 3 ust. 2 pkt 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 7 ust. 3", "art. 8", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 12 pkt 6", "art. 12 pkt 7", "art. 12 pkt 8", "art. 12 pkt 9", "art. 12 pkt 10", "art. 12 pkt 11", "art. 12 pkt 12", "art. 12 pkt 13", "art. 12 pkt 14", "art. 12 pkt 15", "art. 12 pkt 16"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .pkt⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .art⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩]
  refs := [⟨206, 104⟩, ⟨185, 114⟩, ⟨187, 118⟩, ⟨191, 118⟩, ⟨196, 118⟩, ⟨198, 118⟩, ⟨10, 119⟩, ⟨176, 119⟩, ⟨177, 119⟩, ⟨180, 119⟩, ⟨182, 119⟩, ⟨182, 119⟩, ⟨182, 119⟩, ⟨183, 119⟩, ⟨183, 119⟩, ⟨183, 119⟩, ⟨184, 119⟩, ⟨184, 119⟩, ⟨185, 119⟩, ⟨206, 166⟩, ⟨207, 167⟩, ⟨184, 173⟩, ⟨182, 177⟩, ⟨183, 177⟩, ⟨197, 177⟩, ⟨183, 179⟩, ⟨183, 179⟩]
  repealed := [74, 75, 76]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221]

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

end PlLaw.Acts.DU_2018_1130
