import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/91: Ustawa z dnia 17 grudnia 2021 r. o zmianie ustawy o cudzoziemcach oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2021-12-17), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_91
open PlLaw

def act : Act where
  eli := "DU/2022/91"
  title := "Ustawa z dnia 17 grudnia 2021 r. o zmianie ustawy o cudzoziemcach oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 14 lit. c", "art. 1 pkt 14 lit. d", "art. 1 pkt 14 lit. e", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 3 pkt 4 lit. c", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 6 lit. a", "art. 3 pkt 6 lit. b", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 8 lit. a", "art. 3 pkt 8 lit. b", "art. 3 pkt 8 lit. c", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 10 lit. a", "art. 3 pkt 10 lit. b", "art. 3 pkt 10 lit. c", "art. 3 pkt 10 lit. d", "art. 3 pkt 11", "art. 3 pkt 11 lit. a", "art. 3 pkt 11 lit. b", "art. 3 pkt 12", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 2 lit. c", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 3 lit. c", "art. 6 pkt 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 8 ust. 9", "art. 8 ust. 10", "art. 8 ust. 11", "art. 8 ust. 12", "art. 8 ust. 13", "art. 8 ust. 14", "art. 8 ust. 15", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 1 lit. a", "art. 9 ust. 2 pkt 1 lit. b", "art. 9 ust. 2 pkt 1 lit. c", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 3 lit. a", "art. 9 ust. 2 pkt 3 lit. b", "art. 9 ust. 2 pkt 3 lit. c", "art. 9 ust. 2 pkt 3 lit. d", "art. 9 ust. 2 pkt 3 lit. e", "art. 9 ust. 2 pkt 4", "art. 9 ust. 2 pkt 4 lit. a", "art. 9 ust. 2 pkt 4 lit. b", "art. 9 ust. 2 pkt 4 lit. c", "art. 9 ust. 2 pkt 4 lit. d", "art. 9 ust. 2 pkt 4 lit. e", "art. 9 ust. 2 pkt 4 lit. f", "art. 9 ust. 2 pkt 4 lit. g", "art. 9 ust. 2 pkt 5", "art. 9 ust. 2 pkt 6", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 7", "art. 9 ust. 8", "art. 9 ust. 9", "art. 9 ust. 10", "art. 9 ust. 10 pkt 1", "art. 9 ust. 10 pkt 2", "art. 9 ust. 11", "art. 9 ust. 12", "art. 9 ust. 13", "art. 9 ust. 14", "art. 9 ust. 15", "art. 9 ust. 16", "art. 9 ust. 16 pkt 1", "art. 9 ust. 16 pkt 2", "art. 9 ust. 16 pkt 3", "art. 9 ust. 16 pkt 4", "art. 9 ust. 17", "art. 9 ust. 18", "art. 9 ust. 19", "art. 9 ust. 20", "art. 9 ust. 21", "art. 9 ust. 22", "art. 9 ust. 23", "art. 9 ust. 24", "art. 9 ust. 25", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 5 pkt 1", "art. 11 ust. 5 pkt 2", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 8", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 1 pkt 3", "art. 16 ust. 1 pkt 4", "art. 16 ust. 1 pkt 5", "art. 16 ust. 1 pkt 6", "art. 16 ust. 1 pkt 7", "art. 16 ust. 1 pkt 8", "art. 16 ust. 1 pkt 9", "art. 16 ust. 1 pkt 10", "art. 16 ust. 2", "art. 16 ust. 3", "art. 17"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .art⟩, ⟨199, .ust⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩]
  refs := [⟨90, 0⟩, ⟨94, 0⟩, ⟨96, 0⟩, ⟨97, 0⟩, ⟨98, 0⟩, ⟨100, 0⟩, ⟨101, 0⟩, ⟨101, 0⟩, ⟨102, 0⟩, ⟨103, 0⟩, ⟨104, 0⟩, ⟨105, 0⟩, ⟨105, 0⟩, ⟨105, 0⟩, ⟨107, 0⟩, ⟨109, 0⟩, ⟨111, 0⟩, ⟨114, 0⟩, ⟨116, 0⟩, ⟨120, 0⟩, ⟨138, 0⟩, ⟨144, 0⟩, ⟨147, 0⟩, ⟨148, 0⟩, ⟨149, 0⟩, ⟨149, 0⟩, ⟨150, 0⟩, ⟨150, 0⟩, ⟨156, 0⟩, ⟨156, 0⟩, ⟨159, 0⟩, ⟨161, 0⟩, ⟨162, 0⟩, ⟨164, 0⟩, ⟨165, 0⟩, ⟨167, 0⟩, ⟨167, 0⟩, ⟨176, 0⟩, ⟨177, 0⟩, ⟨178, 0⟩, ⟨179, 0⟩, ⟨183, 0⟩, ⟨184, 0⟩, ⟨188, 0⟩, ⟨189, 0⟩, ⟨189, 0⟩, ⟨189, 0⟩, ⟨195, 0⟩, ⟨196, 0⟩, ⟨196, 0⟩, ⟨87, 40⟩, ⟨114, 40⟩, ⟨192, 40⟩, ⟨197, 40⟩, ⟨172, 71⟩, ⟨182, 71⟩, ⟨88, 75⟩, ⟨111, 90⟩, ⟨116, 90⟩, ⟨120, 90⟩, ⟨138, 90⟩, ⟨144, 90⟩, ⟨148, 90⟩, ⟨149, 90⟩, ⟨150, 90⟩, ⟨159, 90⟩, ⟨161, 90⟩, ⟨164, 90⟩, ⟨167, 90⟩, ⟨176, 90⟩, ⟨177, 90⟩, ⟨184, 90⟩, ⟨104, 110⟩, ⟨181, 111⟩, ⟨170, 112⟩, ⟨173, 113⟩, ⟨171, 152⟩, ⟨179, 161⟩, ⟨185, 167⟩, ⟨104, 176⟩, ⟨162, 176⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212]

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

end PlLaw.Acts.DU_2022_91
