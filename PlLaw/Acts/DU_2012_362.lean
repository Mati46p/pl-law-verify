import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2012/362: Ustawa z dnia 2 marca 2012 r. o podatku od wydobycia niektórych kopalin (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-03-27), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2012_362
open PlLaw

def act : Act where
  eli := "DU/2012/362"
  title := "Ustawa z dnia 2 marca 2012 r. o podatku od wydobycia niektórych kopalin"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2a", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 1 pkt 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 7a ust. 4", "art. 7a ust. 5", "art. 7a ust. 6", "art. 7a ust. 6 pkt 1", "art. 7a ust. 6 pkt 2", "art. 7a ust. 7", "art. 7a ust. 7 pkt 1", "art. 7a ust. 7 pkt 2", "art. 7a ust. 8", "art. 7a ust. 9", "art. 7a ust. 10", "art. 7b", "art. 7b ust. 1", "art. 7b ust. 2", "art. 8", "art. 8 pkt 3", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 4", "art. 8 ust. 2", "art. 8a", "art. 9", "art. 9 ust. 1", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 1 lit. a", "art. 10 ust. 1 pkt 1 lit. b", "art. 10 ust. 1a", "art. 10 ust. 2", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 4", "art. 10b", "art. 10b pkt 8", "art. 10b ust. 2", "art. 10b ust. 2 pkt 1", "art. 10b ust. 2 pkt 2", "art. 10b ust. 2 pkt 3", "art. 10b ust. 3", "art. 10b ust. 3 pkt 1", "art. 10b ust. 3 pkt 2", "art. 10b ust. 3 pkt 3", "art. 10b ust. 3 pkt 4", "art. 10b ust. 3 pkt 5", "art. 10b ust. 4", "art. 10b ust. 5", "art. 10b ust. 6", "art. 10b ust. 7", "art. 10b ust. 8", "art. 10b ust. 8 pkt 1", "art. 10b ust. 8 pkt 2", "art. 10b ust. 9", "art. 10b ust. 10", "art. 10b ust. 11", "art. 10b ust. 11 pkt 1", "art. 10b ust. 11 pkt 2", "art. 10b ust. 11 pkt 3", "art. 10b ust. 11 pkt 4", "art. 10b ust. 12", "art. 10c", "art. 10c pkt 8", "art. 10c ust. 2", "art. 10c ust. 3", "art. 10c ust. 4", "art. 10c ust. 5", "art. 10c ust. 6", "art. 10c ust. 7", "art. 10c ust. 8", "art. 10c ust. 8 pkt 1", "art. 10c ust. 8 pkt 2", "art. 10c ust. 8 pkt 3", "art. 10c ust. 8 pkt 4", "art. 10c ust. 9", "art. 10c ust. 10", "art. 10c ust. 11", "art. 10c ust. 12", "art. 10c ust. 13", "art. 10c ust. 14", "art. 10c ust. 15", "art. 10c ust. 15 pkt 1", "art. 10c ust. 15 pkt 2", "art. 10c ust. 15 pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 3 pkt 2", "art. 12", "art. 12 pkt 2", "art. 12 pkt 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1a", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 2", "art. 15 ust. 1 pkt 3", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 5 pkt 1", "art. 15 ust. 5 pkt 2", "art. 15 ust. 5 pkt 3", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 1 pkt 1", "art. 15a ust. 1 pkt 2", "art. 15a ust. 1 pkt 3", "art. 15a ust. 1 pkt 4", "art. 15a ust. 1 pkt 5", "art. 15a ust. 1 pkt 6", "art. 15a ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 3", "art. 16 ust. 4", "art. 22a", "art. 22a ust. 1", "art. 22a ust. 2", "art. 22b", "art. 22b pkt 19", "art. 22b ust. 2", "art. 22b ust. 3", "art. 22b ust. 4", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 25", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 6", "art. 27 pkt 7", "art. 27 pkt 8", "art. 27 pkt 9", "art. 27 pkt 10", "art. 27 pkt 11", "art. 27 pkt 12", "art. 27 pkt 13", "art. 27 pkt 14", "art. 27 pkt 15", "art. 27 pkt 16", "art. 27 pkt 17", "art. 27 pkt 18", "art. 27 pkt 19", "art. 27 pkt 20", "art. 27 pkt 21", "art. 27 pkt 22", "art. 8 ust. 1", "art. 8 ust. 1 pkt 2", "art. 10b ust. 1", "art. 10c ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .art⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩]
  refs := [⟨118, 34⟩, ⟨119, 34⟩, ⟨120, 34⟩, ⟨120, 34⟩, ⟨121, 34⟩, ⟨123, 34⟩, ⟨124, 34⟩, ⟨130, 34⟩, ⟨104, 43⟩, ⟨77, 45⟩, ⟨77, 45⟩, ⟨187, 45⟩, ⟨190, 45⟩, ⟨191, 45⟩, ⟨188, 47⟩, ⟨192, 47⟩, ⟨193, 47⟩, ⟨179, 67⟩, ⟨180, 68⟩, ⟨82, 69⟩, ⟨105, 86⟩, ⟨105, 86⟩, ⟨135, 92⟩, ⟨124, 110⟩, ⟨123, 116⟩, ⟨151, 146⟩, ⟨183, 159⟩, ⟨183, 174⟩]
  repealed := [55]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 23, 24, 25, 26, 27]
  gaps := [(16, 23)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨80, 223⟩, ⟨83, 224⟩, ⟨119, 225⟩, ⟨120, 225⟩, ⟨127, 225⟩, ⟨140, 226⟩, ⟨144, 226⟩, ⟨145, 226⟩]
-- usterka: art. 10 ust. 1 pkt 1 -> art. 8 ust. 1
-- usterka: art. 10 ust. 1a -> art. 8 ust. 1 pkt 2
-- usterka: art. 10c ust. 2 -> art. 10b ust. 1
-- usterka: art. 10c ust. 3 -> art. 10b ust. 1
-- usterka: art. 10c ust. 8 pkt 2 -> art. 10b ust. 1
-- usterka: art. 11 -> art. 10c ust. 1
-- usterka: art. 11 ust. 3 -> art. 10c ust. 1
-- usterka: art. 11 ust. 3 pkt 2 -> art. 10c ust. 1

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
-- luka: art. 16 -> art. 23

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2012_362
