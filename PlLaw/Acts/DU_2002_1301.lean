import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1301: Ustawa z dnia 29 sierpnia 2002 r. o stanie wojennym oraz o kompetencjach Naczelnego Dowódcy Sił Zbrojnych i zasadach jego podległości konstytucyjnym organom Rzeczypospolitej Polskiej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-04-10), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2002_1301
open PlLaw

def act : Act where
  eli := "DU/2002/1301"
  title := "Ustawa z dnia 29 sierpnia 2002 r. o stanie wojennym oraz o kompetencjach Naczelnego Dowódcy Sił Zbrojnych i zasadach jego podległości konstytucyjnym organom Rzeczypospolitej Polskiej."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1a", "art. 2 ust. 1b", "art. 2 ust. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 2 pkt 4", "art. 10 ust. 2 pkt 5", "art. 10 ust. 2 pkt 6", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 1 pkt 4", "art. 11 ust. 1 pkt 5", "art. 11 ust. 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 12 pkt 6", "art. 12 pkt 7", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 3", "art. 13 ust. 2 pkt 4", "art. 13 ust. 2 pkt 5", "art. 13 ust. 2 pkt 6", "art. 13 ust. 3", "art. 13a", "art. 13a pkt 2", "art. 13b", "art. 13b pkt 2", "art. 13c", "art. 13c pkt 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 3 pkt 1", "art. 16 ust. 3 pkt 2", "art. 16 ust. 3 pkt 3", "art. 16 ust. 3 pkt 4", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 2", "art. 21 ust. 1 pkt 3", "art. 21 ust. 1 pkt 4", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 21 ust. 6", "art. 21 ust. 7", "art. 21 ust. 8", "art. 21 ust. 8 pkt 1", "art. 21 ust. 8 pkt 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 1 pkt 3", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 23 ust. 2 pkt 3", "art. 23 ust. 2 pkt 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 1 pkt 1", "art. 24 ust. 1 pkt 1a", "art. 24 ust. 1 pkt 2", "art. 24 ust. 1 pkt 3", "art. 24 ust. 1 pkt 4", "art. 24 ust. 1 pkt 5", "art. 24 ust. 1 pkt 6", "art. 24 ust. 1 pkt 7", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 2 pkt 2", "art. 24 ust. 2 pkt 3", "art. 24 ust. 2 pkt 4", "art. 24 ust. 2 pkt 5", "art. 24 ust. 2 pkt 6", "art. 24 ust. 3", "art. 25", "art. 25 ust. 1", "art. 25 ust. 1 pkt 1", "art. 25 ust. 1 pkt 2", "art. 25 ust. 1 pkt 3", "art. 25 ust. 1 pkt 4", "art. 25 ust. 1 pkt 5", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 2", "art. 25 ust. 3", "art. 25a", "art. 25a ust. 1", "art. 25a ust. 2", "art. 25a ust. 2 pkt 1", "art. 25a ust. 2 pkt 2", "art. 25a ust. 2 pkt 3", "art. 25a ust. 2 pkt 4", "art. 25a ust. 3", "art. 25a ust. 4", "art. 25a ust. 5", "art. 25a ust. 6", "art. 25a ust. 7", "art. 25a ust. 8", "art. 25a ust. 9", "art. 26", "art. 26 ust. 1", "art. 26 ust. 1 pkt 1", "art. 26 ust. 1 pkt 2", "art. 26 ust. 1 pkt 3", "art. 26 ust. 1 pkt 4", "art. 26 ust. 1 pkt 5", "art. 26 ust. 2", "art. 26 ust. 2 pkt 1", "art. 26 ust. 2 pkt 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 1 pkt 1", "art. 28 ust. 1 pkt 2", "art. 28 ust. 1 pkt 3", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 33", "art. 33 ust. 1", "art. 33 ust. 1 pkt 1", "art. 33 ust. 1 pkt 2", "art. 33 ust. 1 pkt 3", "art. 33 ust. 1 pkt 4", "art. 33 ust. 1 pkt 5", "art. 33 ust. 1 pkt 6", "art. 33 ust. 1 pkt 7", "art. 33 ust. 1 pkt 8", "art. 33 ust. 1 pkt 8a", "art. 33 ust. 1 pkt 9", "art. 33 ust. 1 pkt 10", "art. 33 ust. 1 pkt 11", "art. 33 ust. 1 pkt 12", "art. 33 ust. 1 pkt 13", "art. 33 ust. 1 pkt 14", "art. 33 ust. 1 pkt 15", "art. 33 ust. 1 pkt 16", "art. 33 ust. 1 pkt 17", "art. 33 ust. 1 pkt 18", "art. 33 ust. 1 pkt 19", "art. 33 ust. 1 pkt 20", "art. 33 ust. 1 pkt 21", "art. 33 ust. 1 pkt 22", "art. 33 ust. 1 pkt 23", "art. 33 ust. 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 3", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 39 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .ust⟩, ⟨39, .art⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .art⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .ust⟩, ⟨181, .art⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .art⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩]
  refs := [⟨7, 2⟩, ⟨10, 7⟩, ⟨11, 7⟩, ⟨80, 7⟩, ⟨180, 7⟩, ⟨20, 10⟩, ⟨76, 37⟩, ⟨77, 71⟩, ⟨187, 82⟩, ⟨192, 106⟩, ⟨193, 107⟩, ⟨194, 112⟩, ⟨195, 114⟩, ⟨196, 115⟩, ⟨197, 116⟩, ⟨198, 117⟩, ⟨199, 120⟩, ⟨200, 121⟩, ⟨201, 122⟩, ⟨202, 123⟩, ⟨203, 124⟩, ⟨204, 125⟩, ⟨205, 126⟩, ⟨206, 127⟩, ⟨207, 138⟩, ⟨208, 140⟩, ⟨209, 141⟩, ⟨145, 149⟩, ⟨210, 163⟩, ⟨211, 164⟩, ⟨212, 165⟩, ⟨213, 166⟩, ⟨214, 167⟩, ⟨215, 182⟩, ⟨219, 185⟩, ⟨219, 186⟩, ⟨219, 190⟩]
  repealed := [23, 153]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 38, 39]
  gaps := [(34, 38)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228]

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
-- luka: art. 34 -> art. 38

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2002_1301
