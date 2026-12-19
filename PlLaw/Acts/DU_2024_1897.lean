import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/1897: Ustawa z dnia 27 listopada 2024 r. o zmianie ustawy o Centrum Medycznym Kształcenia Podyplomowego oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-11-27), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2024_1897
open PlLaw

def act : Act where
  eli := "DU/2024/1897"
  title := "Ustawa z dnia 27 listopada 2024 r. o zmianie ustawy o Centrum Medycznym Kształcenia Podyplomowego oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 5 lit. a", "art. 2 pkt 5 lit. b", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 8 lit. a", "art. 2 pkt 8 lit. b", "art. 2 pkt 8 lit. c", "art. 2 pkt 8 lit. d", "art. 2 pkt 8 lit. e", "art. 2 pkt 8 lit. f", "art. 2 pkt 8 lit. g", "art. 2 pkt 8 lit. h", "art. 2 pkt 8 lit. i", "art. 2 pkt 8 lit. j", "art. 2 pkt 8 lit. k", "art. 2 pkt 8 lit. l", "art. 2 pkt 8 lit. m", "art. 2 pkt 8 lit. n", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 6", "art. 7 pkt 7", "art. 7 pkt 8", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 pkt 1", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 1 lit. a", "art. 12 pkt 1 lit. b", "art. 12 pkt 1 lit. c", "art. 12 pkt 1 lit. d", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 13 pkt 8", "art. 13 pkt 8 lit. a", "art. 13 pkt 8 lit. b", "art. 13 pkt 9", "art. 13 pkt 10", "art. 13 pkt 11", "art. 13 pkt 12", "art. 13 pkt 13", "art. 13 pkt 13 lit. a", "art. 13 pkt 13 lit. b", "art. 13 pkt 14", "art. 13 pkt 15", "art. 13 pkt 16", "art. 13 pkt 17", "art. 13 pkt 18", "art. 13 pkt 19", "art. 13 pkt 19 lit. a", "art. 13 pkt 19 lit. b", "art. 13 pkt 19 lit. c", "art. 13 pkt 20", "art. 13 pkt 21", "art. 13 pkt 22", "art. 13 pkt 22 lit. a", "art. 13 pkt 22 lit. b", "art. 13 pkt 23", "art. 13 pkt 24", "art. 13 pkt 24 lit. a", "art. 13 pkt 24 lit. b", "art. 13 pkt 25", "art. 13 pkt 25 lit. a", "art. 13 pkt 25 lit. b", "art. 13 pkt 26", "art. 13 pkt 26 lit. a", "art. 13 pkt 26 lit. b", "art. 13 pkt 27", "art. 13 pkt 28", "art. 13 pkt 29", "art. 13 pkt 30", "art. 13 pkt 30 lit. a", "art. 13 pkt 30 lit. b", "art. 13 pkt 30 lit. c", "art. 13 pkt 31", "art. 13 pkt 32", "art. 13 pkt 33", "art. 13 pkt 34", "art. 13 pkt 35", "art. 13 pkt 36", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 3 lit. a", "art. 19 pkt 3 lit. b", "art. 19 pkt 4", "art. 19 pkt 5", "art. 19 pkt 6", "art. 19 pkt 7", "art. 19 pkt 8", "art. 19 pkt 9", "art. 20", "art. 21", "art. 22", "art. 22 pkt 1", "art. 22 pkt 1 lit. a", "art. 22 pkt 1 lit. b", "art. 22 pkt 2", "art. 22 pkt 3", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 4", "art. 28 ust. 5", "art. 28 ust. 6", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 32", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 1 pkt 1", "art. 35 ust. 1 pkt 2", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 35 ust. 5", "art. 35 ust. 6", "art. 35 ust. 7", "art. 35 ust. 8", "art. 36", "art. 37", "art. 38", "art. 39", "art. 39 ust. 1", "art. 39 ust. 2", "art. 39 ust. 3", "art. 40", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41 pkt 3", "art. 41 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .art⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .pkt⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .art⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .art⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .art⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩]
  refs := [⟨173, 0⟩, ⟨175, 0⟩, ⟨197, 0⟩, ⟨200, 0⟩, ⟨224, 24⟩, ⟨217, 54⟩, ⟨218, 54⟩, ⟨219, 54⟩, ⟨204, 63⟩, ⟨180, 66⟩, ⟨182, 66⟩, ⟨186, 66⟩, ⟨187, 66⟩, ⟨187, 66⟩, ⟨188, 66⟩, ⟨188, 66⟩, ⟨189, 66⟩, ⟨192, 66⟩, ⟨194, 66⟩, ⟨195, 66⟩, ⟨201, 66⟩, ⟨222, 72⟩, ⟨199, 82⟩, ⟨220, 138⟩, ⟨222, 138⟩, ⟨215, 140⟩, ⟨222, 144⟩, ⟨177, 171⟩, ⟨198, 171⟩, ⟨223, 190⟩, ⟨224, 202⟩, ⟨222, 220⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225]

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

end PlLaw.Acts.DU_2024_1897
