import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/1013: Ustawa z dnia 22 lipca 2010 r. o zmianie ustawy o podatku akcyzowym oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2010-07-22), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2010_1013
open PlLaw

def act : Act where
  eli := "DU/2010/1013"
  title := "Ustawa z dnia 22 lipca 2010 r. o zmianie ustawy o podatku akcyzowym oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 9 lit. e", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 12 lit. c", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 17 lit. c", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 18 lit. c", "art. 1 pkt 18 lit. d", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 19 lit. c", "art. 1 pkt 19 lit. d", "art. 1 pkt 19 lit. e", "art. 1 pkt 19 lit. f", "art. 1 pkt 19 lit. g", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 21 lit. c", "art. 1 pkt 21 lit. d", "art. 1 pkt 21 lit. e", "art. 1 pkt 21 lit. f", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 22 lit. c", "art. 1 pkt 22 lit. d", "art. 1 pkt 22 lit. e", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 24 lit. a", "art. 1 pkt 24 lit. b", "art. 1 pkt 24 lit. c", "art. 1 pkt 24 lit. d", "art. 1 pkt 24 lit. e", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 1 pkt 32", "art. 1 pkt 32 lit. a", "art. 1 pkt 32 lit. b", "art. 1 pkt 32 lit. c", "art. 1 pkt 32 lit. d", "art. 1 pkt 32 lit. e", "art. 1 pkt 32 lit. f", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 35 lit. c", "art. 1 pkt 35 lit. d", "art. 1 pkt 35 lit. e", "art. 1 pkt 35 lit. f", "art. 1 pkt 35 lit. g", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 41 lit. c", "art. 1 pkt 41 lit. d", "art. 1 pkt 42", "art. 1 pkt 42 lit. a", "art. 1 pkt 42 lit. b", "art. 1 pkt 42 lit. c", "art. 1 pkt 42 lit. d", "art. 1 pkt 42 lit. e", "art. 1 pkt 42 lit. f", "art. 1 pkt 42 lit. g", "art. 1 pkt 42 lit. h", "art. 1 pkt 42 lit. i", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 44", "art. 1 pkt 44 lit. a", "art. 1 pkt 44 lit. b", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 46 lit. a", "art. 1 pkt 46 lit. b", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 49", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 51 lit. a", "art. 1 pkt 51 lit. b", "art. 1 pkt 51 lit. c", "art. 1 pkt 51 lit. d", "art. 1 pkt 51 lit. e", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 54 lit. a", "art. 1 pkt 54 lit. b", "art. 1 pkt 54 lit. c", "art. 1 pkt 54 lit. d", "art. 1 pkt 55", "art. 1 pkt 55 lit. a", "art. 1 pkt 55 lit. b", "art. 1 pkt 56", "art. 1 pkt 56 lit. a", "art. 1 pkt 56 lit. b", "art. 1 pkt 56 lit. c", "art. 1 pkt 57", "art. 1 pkt 57 lit. a", "art. 1 pkt 57 lit. b", "art. 1 pkt 57 lit. c", "art. 1 pkt 57 lit. d", "art. 1 pkt 57 lit. e", "art. 1 pkt 57 lit. f", "art. 1 pkt 57 lit. g", "art. 1 pkt 58", "art. 1 pkt 58 lit. a", "art. 1 pkt 58 lit. b", "art. 1 pkt 59", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 61 lit. a", "art. 1 pkt 61 lit. b", "art. 1 pkt 62", "art. 1 pkt 63", "art. 1 pkt 64", "art. 1 pkt 65", "art. 1 pkt 65 lit. a", "art. 1 pkt 65 lit. b", "art. 1 pkt 65 lit. c", "art. 1 pkt 66", "art. 1 pkt 67", "art. 1 pkt 68", "art. 1 pkt 68 lit. a", "art. 1 pkt 68 lit. b", "art. 1 pkt 69", "art. 1 pkt 70", "art. 1 pkt 70 lit. a", "art. 1 pkt 70 lit. b", "art. 1 pkt 70 lit. c", "art. 1 pkt 70 lit. d", "art. 1 pkt 71", "art. 1 pkt 71 lit. a", "art. 1 pkt 71 lit. b", "art. 1 pkt 72", "art. 1 pkt 73", "art. 1 pkt 74", "art. 1 pkt 75", "art. 1 pkt 76", "art. 1 pkt 76 lit. a", "art. 1 pkt 76 lit. b", "art. 1 pkt 77", "art. 1 pkt 78", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 18"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .pkt⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .pkt⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .art⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩]
  refs := [⟨221, 0⟩, ⟨232, 0⟩, ⟨234, 0⟩, ⟨237, 0⟩, ⟨241, 0⟩, ⟨242, 0⟩, ⟨247, 0⟩, ⟨248, 0⟩, ⟨249, 0⟩, ⟨243, 235⟩, ⟨243, 238⟩, ⟨243, 239⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250]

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

end PlLaw.Acts.DU_2010_1013
