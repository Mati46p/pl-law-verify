import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/2754: Ustawa z dnia 16 listopada 2022 r. o systemie teleinformatycznym eUmowy do obsługi niektórych umów (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-07-31), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_2754
open PlLaw

def act : Act where
  eli := "DU/2022/2754"
  title := "Ustawa z dnia 16 listopada 2022 r. o systemie teleinformatycznym eUmowy do obsługi niektórych umów"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 1 lit. a", "art. 1 ust. 1 pkt 1 lit. b", "art. 1 ust. 1 pkt 1 lit. c", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 3 pkt 1", "art. 3 ust. 3 pkt 2", "art. 3 ust. 3 pkt 3", "art. 3 ust. 3 pkt 3 lit. a", "art. 3 ust. 3 pkt 3 lit. b", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 2 lit. a", "art. 4 ust. 1 pkt 2 lit. b", "art. 4 ust. 1 pkt 2 lit. c", "art. 4 ust. 1 pkt 5", "art. 4 ust. 1 pkt 6", "art. 4 ust. 1 pkt 6 lit. a", "art. 4 ust. 1 pkt 7", "art. 4 ust. 1 pkt 8", "art. 4 ust. 1 pkt 9", "art. 4 ust. 1 pkt 1", "art. 4 ust. 4", "art. 4 ust. 4 pkt 1", "art. 4 ust. 4 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 2 lit. a", "art. 5 ust. 1 pkt 2 lit. b", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5 ust. 8", "art. 5 ust. 9", "art. 5 ust. 9 pkt 1", "art. 5 ust. 9 pkt 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 2 lit. a", "art. 6 ust. 1 pkt 2 lit. b", "art. 6 ust. 1 pkt 2 lit. e", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1 pkt 6", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 2 lit. a", "art. 6 ust. 2 pkt 2 lit. b", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2 pkt 5", "art. 6 ust. 2 pkt 6", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 5 pkt 1", "art. 6 ust. 5 pkt 2", "art. 6 ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 5 pkt 1", "art. 7 ust. 5 pkt 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 11a ust. 3", "art. 11a ust. 4", "art. 11a ust. 4 pkt 1", "art. 11a ust. 4 pkt 2", "art. 11a ust. 4 pkt 3", "art. 11a ust. 5", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 13b", "art. 13b ust. 1", "art. 13b ust. 1 pkt 1", "art. 13b ust. 1 pkt 2", "art. 13b ust. 1 pkt 3", "art. 13b ust. 1 pkt 4", "art. 13b ust. 1 pkt 5", "art. 13b ust. 2", "art. 13b ust. 2 pkt 1", "art. 13b ust. 2 pkt 2", "art. 13b ust. 2 pkt 2 lit. a", "art. 13b ust. 2 pkt 2 lit. b", "art. 13b ust. 2 pkt 2 lit. c", "art. 13b ust. 2 pkt 3", "art. 13b ust. 2 pkt 4", "art. 13b ust. 2 pkt 4 lit. a", "art. 13b ust. 2 pkt 4 lit. b", "art. 13b ust. 2 pkt 5", "art. 13c", "art. 13c ust. 1", "art. 13c ust. 2", "art. 13c ust. 3", "art. 13c ust. 4", "art. 13c ust. 4 pkt 1", "art. 13c ust. 4 pkt 2", "art. 13c ust. 5", "art. 14", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 25 pkt 4", "art. 25 pkt 5", "art. 25 pkt 6", "art. 25 pkt 7", "art. 25 pkt 8", "art. 25 pkt 9", "art. 25 pkt 10", "art. 25 pkt 11", "art. 25 pkt 12", "art. 25 pkt 13", "art. 25 pkt 14", "art. 25 pkt 15", "art. 25 pkt 16", "art. 25 pkt 17", "art. 25 pkt 18", "art. 25 pkt 19", "art. 25 pkt 20", "art. 25 pkt 21", "art. 25 pkt 22", "art. 25 pkt 23", "art. 25 pkt 24", "art. 25 pkt 25", "art. 25 pkt 26", "art. 25 pkt 27", "art. 25 pkt 28", "art. 25 pkt 29", "art. 25 pkt 30", "art. 25 pkt 31", "art. 25 pkt 32", "art. 25 pkt 33", "art. 25 pkt 34", "art. 25 pkt 35", "art. 25 pkt 36", "art. 25 pkt 37", "art. 25 pkt 38", "art. 25 pkt 39", "art. 25 pkt 40", "art. 25 pkt 41", "art. 25 pkt 42", "art. 25 pkt 43", "art. 25 pkt 44", "art. 25 pkt 45", "art. 25 pkt 46", "art. 25 pkt 47", "art. 25 pkt 48", "art. 25 pkt 49", "art. 25 pkt 50", "art. 25 pkt 51", "art. 25 pkt 52", "art. 25 pkt 53"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩]
  refs := [⟨56, 10⟩, ⟨93, 10⟩, ⟨94, 10⟩, ⟨158, 48⟩, ⟨90, 53⟩, ⟨94, 53⟩, ⟨56, 62⟩, ⟨28, 63⟩, ⟨50, 63⟩, ⟨101, 63⟩, ⟨117, 63⟩, ⟨118, 63⟩, ⟨119, 63⟩, ⟨120, 63⟩, ⟨136, 64⟩, ⟨142, 64⟩, ⟨56, 86⟩, ⟨102, 86⟩, ⟨103, 86⟩, ⟨104, 86⟩, ⟨105, 86⟩, ⟨158, 86⟩, ⟨56, 96⟩, ⟨158, 96⟩, ⟨56, 100⟩, ⟨158, 100⟩, ⟨56, 106⟩, ⟨158, 106⟩, ⟨56, 110⟩, ⟨158, 110⟩, ⟨56, 125⟩, ⟨158, 125⟩, ⟨130, 127⟩, ⟨56, 128⟩, ⟨158, 128⟩, ⟨28, 141⟩, ⟨180, 161⟩, ⟨178, 166⟩, ⟨176, 167⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 20, 21, 22, 23, 24, 25]
  gaps := [(14, 20)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226]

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
-- luka: art. 14 -> art. 20

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2022_2754
