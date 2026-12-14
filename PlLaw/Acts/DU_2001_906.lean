import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/906: Ustawa z dnia 11 sierpnia 2001 r. o szczególnych zasadach odbudowy, remontów, przebudowy i rozbiórek obiektów budowlanych zniszczonych lub uszkodzonych w wyniku działania żywiołu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-08-06), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_906
open PlLaw

def act : Act where
  eli := "DU/2001/906"
  title := "Ustawa z dnia 11 sierpnia 2001 r. o szczególnych zasadach odbudowy, remontów, przebudowy i rozbiórek obiektów budowlanych zniszczonych lub uszkodzonych w wyniku działania żywiołu"
  addrs := #["art. 1", "art. 1 pkt 2", "art. 2", "art. 2 pkt 4", "art. 3", "art. 3 pkt 4", "art. 3a", "art. 3a pkt 5", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5a", "art. 5a pkt 11", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 2", "art. 6b", "art. 6b pkt 13", "art. 6b pkt 1", "art. 6b pkt 2", "art. 6c", "art. 6c ust. 1", "art. 6c ust. 2", "art. 6c ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 1a", "art. 7 ust. 1a pkt 1", "art. 7 ust. 3", "art. 7a", "art. 7a pkt 22", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 2b", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 4 pkt 1", "art. 8 ust. 4 pkt 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1a", "art. 9 ust. 2", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2a", "art. 9 ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 1 pkt 6", "art. 10 ust. 1 pkt 7", "art. 10 ust. 1 pkt 8", "art. 10 ust. 2", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 1 pkt 4", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 2 pkt 2", "art. 12 ust. 2 pkt 2 lit. a", "art. 12 ust. 2 pkt 2 lit. b", "art. 12 ust. 2 pkt 4", "art. 12a", "art. 12a pkt 42", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 13a ust. 2 pkt 1", "art. 13a ust. 3", "art. 13b", "art. 13b ust. 1", "art. 13b ust. 2", "art. 13c", "art. 13c ust. 1", "art. 13c ust. 2", "art. 13c ust. 2 pkt 1", "art. 13c ust. 2 pkt 2", "art. 13c ust. 3", "art. 13c ust. 4", "art. 13c ust. 5", "art. 13d", "art. 13d ust. 1", "art. 13d ust. 2", "art. 13d ust. 3", "art. 13d ust. 3 pkt 1", "art. 13d ust. 3 pkt 2", "art. 13d ust. 3 pkt 3", "art. 13d ust. 3 pkt 4", "art. 13d ust. 3 pkt 5", "art. 13d ust. 3 pkt 6", "art. 13d ust. 3 pkt 7", "art. 13d ust. 4", "art. 13d ust. 5", "art. 13d ust. 6", "art. 13d ust. 6 pkt 1", "art. 13d ust. 6 pkt 2", "art. 13d ust. 6 pkt 3", "art. 13d ust. 6 pkt 3 lit. a", "art. 13d ust. 6 pkt 3 lit. b", "art. 13d ust. 6 pkt 3 lit. c", "art. 13d ust. 6 pkt 4", "art. 13d ust. 6 pkt 5", "art. 13d ust. 6 pkt 6", "art. 13d ust. 6 pkt 7", "art. 13d ust. 6 pkt 8", "art. 13d ust. 6 pkt 9", "art. 13d ust. 6 pkt 10", "art. 13d ust. 6 pkt 11", "art. 13d ust. 6 pkt 12", "art. 13d ust. 6 pkt 13", "art. 13d ust. 6 pkt 14", "art. 13d ust. 6 pkt 15", "art. 13d ust. 6 pkt 16", "art. 13d ust. 7", "art. 13d ust. 8", "art. 13d ust. 9", "art. 13d ust. 10", "art. 13d ust. 11", "art. 13d ust. 12", "art. 13d ust. 13", "art. 13d ust. 14", "art. 13d ust. 15", "art. 13d ust. 16", "art. 13d ust. 17", "art. 13d ust. 18", "art. 13da", "art. 13da ust. 1", "art. 13da ust. 2", "art. 13da ust. 3", "art. 13da ust. 3 pkt 1", "art. 13da ust. 3 pkt 2", "art. 13db", "art. 13e", "art. 13f", "art. 13f ust. 1", "art. 13f ust. 2", "art. 13f ust. 3", "art. 13f ust. 4", "art. 13f ust. 5", "art. 13f ust. 6", "art. 13f ust. 7", "art. 13f ust. 8", "art. 13f ust. 9", "art. 13f ust. 10", "art. 13fa", "art. 13g", "art. 13g ust. 1", "art. 13g ust. 2", "art. 13g ust. 3", "art. 13g ust. 4", "art. 13g ust. 5", "art. 13h", "art. 13h ust. 1", "art. 13h ust. 2", "art. 13h ust. 3", "art. 13h ust. 4", "art. 13h ust. 5", "art. 13h ust. 6", "art. 13i", "art. 13i ust. 1", "art. 13i ust. 2", "art. 13ia", "art. 13ia pkt 43", "art. 13ia pkt 1", "art. 13ia pkt 2", "art. 13j", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 14 pkt 9", "art. 14 pkt 10", "art. 14 pkt 11", "art. 14 pkt 12", "art. 14 pkt 13", "art. 14 pkt 14", "art. 14 pkt 15", "art. 14 pkt 16", "art. 14 pkt 17", "art. 14 pkt 18", "art. 14 pkt 19", "art. 14 pkt 20", "art. 14 pkt 21", "art. 14 pkt 22", "art. 14 pkt 23", "art. 14 pkt 24", "art. 14 pkt 25", "art. 14 pkt 26", "art. 14 pkt 27", "art. 14 pkt 28", "art. 14 pkt 29", "art. 14 pkt 30", "art. 14 pkt 31", "art. 14 pkt 32", "art. 14 pkt 33", "art. 14 pkt 34", "art. 14 pkt 35", "art. 14 pkt 36", "art. 14 pkt 37", "art. 14 pkt 38", "art. 14 pkt 39", "art. 14 pkt 40", "art. 14 pkt 41", "art. 14 pkt 42", "art. 14 pkt 43", "art. 14 pkt 44", "art. 51 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .art⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .art⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .art⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩]
  refs := [⟨1, 2⟩, ⟨9, 2⟩, ⟨94, 2⟩, ⟨102, 2⟩, ⟨175, 2⟩, ⟨194, 2⟩, ⟨21, 17⟩, ⟨40, 24⟩, ⟨44, 24⟩, ⟨50, 24⟩, ⟨38, 31⟩, ⟨97, 55⟩, ⟨110, 93⟩, ⟨175, 93⟩, ⟨181, 93⟩, ⟨188, 93⟩, ⟨189, 93⟩, ⟨102, 98⟩, ⟨110, 101⟩, ⟨175, 101⟩, ⟨181, 101⟩, ⟨188, 101⟩, ⟨189, 101⟩, ⟨188, 109⟩, ⟨189, 109⟩]
  repealed := [153]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨192, 240⟩]
-- usterka: art. 13ia pkt 1 -> art. 51 ust. 2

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

end PlLaw.Acts.DU_2001_906
