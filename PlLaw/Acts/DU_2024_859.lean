import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/859: Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-12-29), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2024_859
open PlLaw

def act : Act where
  eli := "DU/2024/859"
  title := "Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego"
  addrs := #["art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 2 lit. a", "art. 26 pkt 2 lit. b", "art. 26 pkt 2 lit. c", "art. 26 pkt 2 lit. d", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 6", "art. 2 ust. 6 pkt 1", "art. 2 ust. 6 pkt 2", "art. 2 ust. 6 pkt 2 lit. a", "art. 2 ust. 6 pkt 2 lit. b", "art. 2 ust. 6 pkt 3", "art. 2 ust. 7", "art. 2 ust. 7 pkt 1", "art. 2 ust. 7 pkt 2", "art. 2 ust. 7 pkt 3", "art. 2 ust. 7 pkt 4", "art. 2 ust. 8", "art. 2 ust. 8 pkt 1", "art. 2 ust. 8 pkt 2", "art. 2 ust. 8 pkt 3", "art. 2 ust. 8 pkt 4", "art. 2 ust. 9", "art. 2 ust. 10", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 5 pkt 1", "art. 3 ust. 5 pkt 1 lit. a", "art. 3 ust. 5 pkt 1 lit. b", "art. 3 ust. 5 pkt 1 lit. c", "art. 3 ust. 5 pkt 1 lit. d", "art. 3 ust. 5 pkt 1 lit. e", "art. 3 ust. 5 pkt 1 lit. f", "art. 3 ust. 5 pkt 1 lit. g", "art. 3 ust. 5 pkt 2", "art. 3 ust. 5 pkt 3", "art. 3 ust. 5 pkt 4", "art. 3 ust. 5 pkt 5", "art. 3 ust. 5 pkt 6", "art. 3 ust. 5 pkt 7", "art. 3 ust. 6", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 9", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 2 lit. a", "art. 4 ust. 2 pkt 2 lit. b", "art. 4 ust. 2 pkt 2 lit. c", "art. 4 ust. 2 pkt 2 lit. d", "art. 4 ust. 2 pkt 2 lit. e", "art. 4 ust. 2 pkt 3", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 8", "art. 4 ust. 9", "art. 4 ust. 9 pkt 1", "art. 4 ust. 9 pkt 2", "art. 4 ust. 9 pkt 3", "art. 4 ust. 9 pkt 4", "art. 4 ust. 10", "art. 4 ust. 11", "art. 4 ust. 12", "art. 4 ust. 12 pkt 1", "art. 4 ust. 12 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 1 pkt 1", "art. 34 ust. 1 pkt 2", "art. 34 ust. 1 pkt 3", "art. 34 ust. 1 pkt 4", "art. 34 ust. 2", "art. 35", "art. 36", "art. 37", "art. 37 pkt 1", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 ust. 2", "art. 37 ust. 3", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 38 ust. 2 pkt 1", "art. 38 ust. 2 pkt 2", "art. 38 ust. 2 pkt 3", "art. 38 ust. 3", "art. 38 ust. 4", "art. 381", "art. 381 pkt 25", "art. 381 pkt 1", "art. 381 pkt 2", "art. 38a", "art. 38a pkt 26", "art. 38a pkt 1", "art. 38a pkt 1 lit. a", "art. 38a pkt 1 lit. b", "art. 38a pkt 1 lit. c", "art. 38a pkt 1 lit. d", "art. 38a pkt 1 lit. e", "art. 38a pkt 1 lit. f", "art. 38a pkt 1 lit. g", "art. 38a pkt 2", "art. 38a pkt 3", "art. 38a pkt 3 lit. a", "art. 38a pkt 3 lit. b", "art. 38a pkt 21", "art. 38a pkt 22", "art. 38a pkt 23", "art. 38a pkt 24", "art. 38a pkt 25", "art. 38a pkt 4", "art. 38a pkt 4 lit. a", "art. 38a pkt 4 lit. b", "art. 38a pkt 4 lit. c", "art. 38a ust. 2", "art. 38a ust. 3", "art. 38a ust. 4", "art. 38a ust. 4 pkt 1", "art. 38a ust. 4 pkt 2", "art. 38a ust. 5", "art. 38a ust. 7", "art. 38a ust. 8", "art. 38a ust. 8 pkt 1", "art. 38a ust. 8 pkt 2", "art. 39", "art. 40", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 1 pkt 1", "art. 42 ust. 1 pkt 2", "art. 42 ust. 1 pkt 3", "art. 42 ust. 1 pkt 4", "art. 42 ust. 1 pkt 5", "art. 42 ust. 1 pkt 6", "art. 42 ust. 1 pkt 7", "art. 42 ust. 1 pkt 8", "art. 42 ust. 1 pkt 9", "art. 42 ust. 1 pkt 10", "art. 42 ust. 1 pkt 11", "art. 42 ust. 2", "art. 42 ust. 3", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 43 pkt 3", "art. 43 pkt 4", "art. 43 pkt 5", "art. 43 pkt 6", "art. 43 pkt 7", "art. 43 pkt 8", "art. 43 pkt 9", "art. 43 pkt 10", "art. 43 pkt 11", "art. 43 pkt 12", "art. 43 pkt 13", "art. 43 pkt 14", "art. 43 pkt 15", "art. 43 pkt 16", "art. 43 pkt 17", "art. 43 pkt 18", "art. 43 pkt 19", "art. 43 pkt 20", "art. 43 pkt 27", "art. 43 pkt 28", "art. 37 ust. 1", "art. 37 ust. 6", "art. 38 ust. 5a"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .art⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩]
  refs := [⟨183, 13⟩, ⟨52, 30⟩, ⟨96, 90⟩, ⟨97, 90⟩, ⟨98, 90⟩, ⟨198, 105⟩, ⟨198, 119⟩, ⟨198, 126⟩, ⟨174, 134⟩, ⟨145, 135⟩, ⟨156, 135⟩, ⟨176, 135⟩, ⟨166, 137⟩, ⟨198, 179⟩, ⟨198, 180⟩, ⟨198, 181⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨144, 220⟩, ⟨156, 220⟩, ⟨176, 220⟩, ⟨144, 221⟩, ⟨174, 221⟩, ⟨145, 222⟩, ⟨174, 222⟩]
-- usterka: art. 381 pkt 1 -> art. 37 ust. 1
-- usterka: art. 38a pkt 2 -> art. 37 ust. 1
-- usterka: art. 38a ust. 8 -> art. 37 ust. 1
-- usterka: art. 381 pkt 1 -> art. 37 ust. 6
-- usterka: art. 38a ust. 5 -> art. 37 ust. 6
-- usterka: art. 381 pkt 2 -> art. 38 ust. 5a
-- usterka: art. 38a ust. 5 -> art. 38 ust. 5a

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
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

end PlLaw.Acts.DU_2024_859
