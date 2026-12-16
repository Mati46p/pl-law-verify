import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2011/1016: Ustawa z dnia 29 lipca 2011 r. o zmianie ustawy o zasadach ewidencji i identyfikacji podatników i płatników oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2011-07-29), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2011_1016
open PlLaw

def act : Act where
  eli := "DU/2011/1016"
  title := "Ustawa z dnia 29 lipca 2011 r. o zmianie ustawy o zasadach ewidencji i identyfikacji podatników i płatników oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 4 lit. d", "art. 1 pkt 4 lit. e", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 9 lit. e", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 14 lit. c", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 17 lit. c", "art. 1 pkt 17 lit. d", "art. 1 pkt 17 lit. e", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 15", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 3 lit. a", "art. 17 pkt 3 lit. b", "art. 17 pkt 4", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 25", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 32 pkt 3", "art. 32 pkt 4", "art. 32 pkt 5", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 37", "art. 38", "art. 38 pkt 1", "art. 38 pkt 2", "art. 38 pkt 3", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 40", "art. 40 pkt 1", "art. 40 pkt 1 lit. a", "art. 40 pkt 1 lit. b", "art. 40 pkt 2", "art. 40 pkt 3", "art. 40 pkt 3 lit. a", "art. 40 pkt 3 lit. b", "art. 40 pkt 4", "art. 40 pkt 4 lit. a", "art. 40 pkt 4 lit. b", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41 pkt 3", "art. 42", "art. 42 pkt 1", "art. 42 pkt 1 lit. a", "art. 42 pkt 1 lit. b", "art. 42 pkt 2", "art. 42 pkt 3", "art. 42 pkt 4", "art. 42 pkt 4 lit. a", "art. 42 pkt 4 lit. b", "art. 42 pkt 4 lit. c", "art. 42 pkt 5", "art. 42 pkt 5 lit. a", "art. 42 pkt 5 lit. b", "art. 42 pkt 6", "art. 42 pkt 6 lit. a", "art. 42 pkt 6 lit. b", "art. 43", "art. 44", "art. 45", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 46 pkt 3", "art. 46 pkt 4", "art. 46 pkt 5", "art. 47", "art. 48", "art. 48 pkt 1", "art. 48 pkt 2", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 54 pkt 1", "art. 54 pkt 2", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 56", "art. 56 pkt 1", "art. 56 pkt 1 lit. a", "art. 56 pkt 1 lit. b", "art. 56 pkt 2", "art. 57", "art. 58", "art. 59", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 61", "art. 62", "art. 62 pkt 1", "art. 62 pkt 2", "art. 62 pkt 3", "art. 63", "art. 64", "art. 65", "art. 66", "art. 66 pkt 1", "art. 66 pkt 2", "art. 67", "art. 67 ust. 1", "art. 67 ust. 2", "art. 68", "art. 69", "art. 70", "art. 71", "art. 71 ust. 1", "art. 71 ust. 2", "art. 71 ust. 2 pkt 1", "art. 71 ust. 2 pkt 2", "art. 71 ust. 3", "art. 72", "art. 72 ust. 1", "art. 72 ust. 2", "art. 72 ust. 2 pkt 1", "art. 72 ust. 2 pkt 2", "art. 72 ust. 3", "art. 72 ust. 4", "art. 73", "art. 74", "art. 74 ust. 1", "art. 74 ust. 2", "art. 74 ust. 3", "art. 75", "art. 75 ust. 1", "art. 75 ust. 1 pkt 1", "art. 75 ust. 1 pkt 2", "art. 75 ust. 1 pkt 3", "art. 75 ust. 2", "art. 75 ust. 2 pkt 1", "art. 75 ust. 2 pkt 2", "art. 75 ust. 2 pkt 3", "art. 75 ust. 2 pkt 4", "art. 75 ust. 2 pkt 5", "art. 75 ust. 2 pkt 6", "art. 75 ust. 2 pkt 7", "art. 75 ust. 2 pkt 8", "art. 75 ust. 2 pkt 9", "art. 75 ust. 2 pkt 10", "art. 76", "art. 76 pkt 1", "art. 76 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .art⟩, ⟨63, .art⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .art⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .art⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .ust⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .art⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩]
  refs := [⟨195, 0⟩, ⟨199, 0⟩, ⟨199, 0⟩, ⟨201, 0⟩, ⟨204, 0⟩, ⟨214, 0⟩, ⟨230, 5⟩, ⟨218, 41⟩, ⟨215, 43⟩, ⟨216, 48⟩, ⟨219, 54⟩, ⟨220, 76⟩, ⟨221, 81⟩, ⟨222, 88⟩, ⟨223, 89⟩, ⟨224, 126⟩, ⟨225, 143⟩, ⟨226, 158⟩, ⟨227, 166⟩, ⟨229, 199⟩, ⟨207, 201⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230]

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

end PlLaw.Acts.DU_2011_1016
