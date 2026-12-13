import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2019/1820: Ustawa z dnia 30 sierpnia 2019 r. o Państwowej Komisji do spraw przeciwdziałania wykorzystaniu seksualnemu małoletnich poniżej lat 15 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-01-16), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2019_1820
open PlLaw

def act : Act where
  eli := "DU/2019/1820"
  title := "Ustawa z dnia 30 sierpnia 2019 r. o Państwowej Komisji do spraw przeciwdziałania wykorzystaniu seksualnemu małoletnich poniżej lat 15"
  addrs := #["art. 1", "art. 1 pkt 4", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 3 lit. a", "art. 1 ust. 2 pkt 3 lit. b", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 1 ust. 2 pkt 7", "art. 1 ust. 3", "art. 1 ust. 3 pkt 1", "art. 1 ust. 3 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2 pkt 5", "art. 6 ust. 3", "art. 6 ust. 3 pkt 1", "art. 6 ust. 3 pkt 2", "art. 6 ust. 4", "art. 6 ust. 4 pkt 1", "art. 6 ust. 4 pkt 2", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 6 pkt 1", "art. 6 ust. 6 pkt 2", "art. 6 ust. 6 pkt 4", "art. 6 ust. 6 pkt 4 lit. a", "art. 6 ust. 6 pkt 4 lit. b", "art. 6 ust. 6 pkt 4 lit. c", "art. 6 ust. 6 pkt 4 lit. d", "art. 6 ust. 6 pkt 5", "art. 6 ust. 6 pkt 6", "art. 6 ust. 7", "art. 6 ust. 8", "art. 6 ust. 9", "art. 6 ust. 9 pkt 1", "art. 6 ust. 9 pkt 2", "art. 6 ust. 10", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 2 pkt 4", "art. 10 ust. 2 pkt 5", "art. 10 ust. 3", "art. 10 ust. 3 pkt 1", "art. 10 ust. 3 pkt 2", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 3", "art. 14", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 17", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 17 ust. 6", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 18 ust. 3", "art. 18 ust. 4", "art. 20", "art. 21", "art. 21 ust. 2", "art. 21 ust. 4", "art. 22", "art. 22 ust. 2", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 2 pkt 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 4 pkt 1", "art. 24 ust. 4 pkt 2", "art. 24 ust. 5", "art. 24 ust. 6", "art. 24 ust. 7", "art. 24 ust. 7 pkt 1", "art. 24 ust. 7 pkt 2", "art. 24 ust. 7 pkt 3", "art. 24 ust. 7 pkt 4", "art. 24 ust. 7 pkt 5", "art. 24 ust. 7 pkt 6", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 28 pkt 3", "art. 28 pkt 4", "art. 28 ust. 3", "art. 28 ust. 4", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 2 pkt 1", "art. 29 ust. 2 pkt 2", "art. 29 ust. 2 pkt 3", "art. 29 ust. 2 pkt 4", "art. 29 ust. 4", "art. 29 ust. 3", "art. 29 ust. 5", "art. 29 ust. 6", "art. 29 ust. 7", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 32 ust. 3", "art. 32 ust. 4", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 34 ust. 2 pkt 1", "art. 34 ust. 2 pkt 2", "art. 34 ust. 3", "art. 34 ust. 4", "art. 34 ust. 4 pkt 1", "art. 34 ust. 4 pkt 2", "art. 34 ust. 4 pkt 3", "art. 34 ust. 4 pkt 4", "art. 34 ust. 5", "art. 34 ust. 6", "art. 34 ust. 7", "art. 34 ust. 7 pkt 1", "art. 34 ust. 7 pkt 2", "art. 34 ust. 7 pkt 3", "art. 34 ust. 7 pkt 4", "art. 34 ust. 7 pkt 5", "art. 34 ust. 7 pkt 6", "art. 34 ust. 7 pkt 7", "art. 34 ust. 7 pkt 8", "art. 39", "art. 39 ust. 2", "art. 39 ust. 3", "art. 39 ust. 3 pkt 1", "art. 39 ust. 3 pkt 2", "art. 39 ust. 3 pkt 3", "art. 39 ust. 3 pkt 4", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 41 ust. 2 pkt 1", "art. 41 ust. 2 pkt 2", "art. 41 ust. 2 pkt 3", "art. 41 ust. 2 pkt 4", "art. 41 ust. 2 pkt 5", "art. 41 ust. 2 pkt 6", "art. 41 ust. 2 pkt 7", "art. 41 ust. 2 pkt 8", "art. 41 ust. 3", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 25a", "art. 23a", "art. 25 pkt 2", "art. 28 ust. 1 pkt 2", "art. 27 ust. 3", "art. 28 ust. 4a", "art. 37 ust. 3 pkt 2", "art. 37a", "art. 27b", "art. 38", "art. 38c", "art. 37 pkt 2", "art. 36 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .art⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩]
  refs := [⟨70, 36⟩, ⟨87, 81⟩, ⟨99, 81⟩, ⟨100, 81⟩, ⟨134, 81⟩, ⟨148, 81⟩, ⟨151, 81⟩, ⟨152, 81⟩, ⟨153, 81⟩, ⟨100, 107⟩, ⟨97, 112⟩, ⟨188, 112⟩, ⟨145, 136⟩, ⟨19, 183⟩]
  repealed := []
  artNums := [1, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 16, 17, 18, 20, 21, 22, 23, 24, 28, 29, 32, 34, 39, 41, 48, 49, 50, 51, 52]
  gaps := [(1, 5), (14, 16), (18, 20), (24, 28), (29, 32), (32, 34), (34, 39), (39, 41), (41, 48)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨97, 200⟩, ⟨188, 200⟩, ⟨100, 201⟩, ⟨100, 202⟩, ⟨139, 203⟩, ⟨148, 203⟩, ⟨143, 204⟩, ⟨158, 204⟩, ⟨160, 204⟩, ⟨145, 205⟩, ⟨166, 206⟩, ⟨166, 207⟩, ⟨166, 207⟩, ⟨166, 208⟩, ⟨167, 209⟩, ⟨175, 209⟩, ⟨175, 209⟩, ⟨175, 210⟩, ⟨175, 211⟩, ⟨175, 211⟩, ⟨175, 212⟩, ⟨175, 212⟩]
-- usterka: art. 18 ust. 2 pkt 3 -> art. 25a (z: art. 24-25a)
-- usterka: art. 41 ust. 2 pkt 3 -> art. 25a (z: art. 24-25a)
-- usterka: art. 18 ust. 4 -> art. 23a
-- usterka: art. 18 ust. 4 -> art. 25 ust. 1 pkt 2
-- usterka: art. 29 ust. 2 -> art. 28 ust. 1 pkt 2
-- usterka: art. 29 ust. 7 -> art. 28 ust. 1 pkt 2
-- usterka: art. 29 ust. 2 pkt 4 -> art. 27 ust. 3
-- usterka: art. 34 ust. 2 pkt 2 -> art. 27 ust. 3
-- usterka: art. 34 ust. 4 -> art. 27 ust. 3
-- usterka: art. 29 ust. 3 -> art. 28 ust. 4a
-- usterka: art. 34 ust. 6 -> art. 37 ust. 3 pkt 2
-- usterka: art. 34 ust. 6 -> art. 37a
-- usterka: art. 34 ust. 6 -> art. 37a
-- usterka: art. 34 ust. 6 -> art. 27b
-- usterka: art. 34 ust. 7 -> art. 38 ust. 1
-- usterka: art. 34 ust. 7 pkt 8 -> art. 38 ust. 1
-- usterka: art. 34 ust. 7 pkt 8 -> art. 38 ust. 1
-- usterka: art. 34 ust. 7 pkt 8 -> art. 38c ust. 1
-- usterka: art. 34 ust. 7 pkt 8 -> art. 37 ust. 1 pkt 2
-- usterka: art. 34 ust. 7 pkt 8 -> art. 37 ust. 1 pkt 2
-- usterka: art. 34 ust. 7 pkt 8 -> art. 36 ust. 1 pkt 2
-- usterka: art. 34 ust. 7 pkt 8 -> art. 36 ust. 1 pkt 2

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
-- luka: art. 1 -> art. 5
-- luka: art. 14 -> art. 16
-- luka: art. 18 -> art. 20
-- luka: art. 24 -> art. 28
-- luka: art. 29 -> art. 32
-- luka: art. 32 -> art. 34
-- luka: art. 34 -> art. 39
-- luka: art. 39 -> art. 41
-- luka: art. 41 -> art. 48

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2019_1820
