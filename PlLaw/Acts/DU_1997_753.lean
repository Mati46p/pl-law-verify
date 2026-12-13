import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/753: Ustawa z dnia 21 sierpnia 1997 r. - Prawo o ustroju sądów wojskowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-11-07), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1997_753
open PlLaw

def act : Act where
  eli := "DU/1997/753"
  title := "Ustawa z dnia 21 sierpnia 1997 r. - Prawo o ustroju sądów wojskowych."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 6a", "art. 6b", "art. 6c", "art. 6c pkt 1", "art. 6c pkt 2", "art. 7", "art. 7a", "art. 8", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 pkt 7", "art. 10 pkt 8", "art. 10 pkt 9", "art. 10a", "art. 10a pkt 1", "art. 10a pkt 2", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11a", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 20", "art. 21", "art. 21a", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 22 pkt 4", "art. 22 pkt 5", "art. 22 pkt 6", "art. 22 pkt 7", "art. 22a", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23a", "art. 23a pkt 1", "art. 23a pkt 2", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 24 pkt 4", "art. 25", "art. 26", "art. 26a", "art. 27", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 28 pkt 3", "art. 28 pkt 4", "art. 28 pkt 5", "art. 28 pkt 6", "art. 28 pkt 7", "art. 28 pkt 8", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32a", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36a", "art. 36a pkt 1", "art. 36a pkt 2", "art. 36a pkt 3", "art. 36a pkt 4", "art. 37", "art. 37 pkt 1", "art. 37 pkt 1a", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 37 pkt 5", "art. 37 pkt 6", "art. 38", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 39 pkt 2a", "art. 39 pkt 2b", "art. 39 pkt 3", "art. 39 pkt 4", "art. 39 pkt 5", "art. 39a", "art. 39a pkt 1", "art. 39a pkt 1 lit. a", "art. 39a pkt 1 lit. b", "art. 39a pkt 2", "art. 39b", "art. 39b pkt 1", "art. 39b pkt 2", "art. 39b pkt 3", "art. 39c", "art. 39c pkt 1", "art. 39c pkt 2", "art. 39c pkt 3", "art. 39d", "art. 40", "art. 40a", "art. 40b", "art. 41", "art. 41a", "art. 41aa", "art. 41b", "art. 41c", "art. 41d", "art. 42", "art. 42a", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 56", "art. 57", "art. 58", "art. 58 pkt 1", "art. 58 pkt 2", "art. 58 pkt 3", "art. 58 pkt 4", "art. 58 pkt 5", "art. 58 pkt 6", "art. 58 pkt 7", "art. 58 pkt 8", "art. 58 pkt 9", "art. 58 pkt 10", "art. 59", "art. 59 pkt 1", "art. 59 pkt 2", "art. 59 pkt 3", "art. 60", "art. 61", "art. 62", "art. 63", "art. 64", "art. 64a", "art. 64b", "art. 70", "art. 70 pkt 1", "art. 70 pkt 2", "art. 70 pkt 3", "art. 70 pkt 4", "art. 70 pkt 5", "art. 70 pkt 6", "art. 70 pkt 7", "art. 70 pkt 8", "art. 71", "art. 72", "art. 73", "art. 73 pkt 1", "art. 73 pkt 2", "art. 73 pkt 3", "art. 74", "art. 75", "art. 76", "art. 77", "art. 78", "art. 79", "art. 80", "art. 80 pkt 1", "art. 80 pkt 2", "art. 80 pkt 3", "art. 39 ust. 5", "art. 55 ust. 2", "art. 10 ust. 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .art⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩]
  refs := [⟨44, 42⟩, ⟨48, 42⟩, ⟨7, 43⟩, ⟨44, 43⟩, ⟨48, 43⟩, ⟨175, 43⟩, ⟨7, 44⟩, ⟨62, 54⟩, ⟨87, 78⟩, ⟨122, 88⟩, ⟨136, 88⟩, ⟨94, 91⟩, ⟨94, 91⟩, ⟨100, 91⟩, ⟨171, 91⟩, ⟨95, 93⟩, ⟨137, 111⟩, ⟨141, 111⟩, ⟨126, 112⟩, ⟨137, 113⟩, ⟨134, 135⟩, ⟨134, 137⟩, ⟨163, 146⟩, ⟨165, 151⟩, ⟨176, 165⟩]
  repealed := [17, 19, 20, 58, 72, 148, 180]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80]
  gaps := [(42, 54), (64, 70)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨141, 196⟩, ⟨141, 196⟩, ⟨153, 197⟩, ⟨186, 198⟩]
-- usterka: art. 42 -> art. 39 § 5
-- usterka: art. 42 -> art. 39 § 5
-- usterka: art. 58 pkt 4 -> art. 55 § 2
-- usterka: art. 74 -> art. 10 § 2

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
-- luka: art. 42 -> art. 54
-- luka: art. 64 -> art. 70

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1997_753
