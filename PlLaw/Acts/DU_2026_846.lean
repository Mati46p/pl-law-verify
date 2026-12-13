import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/846: Ustawa z dnia 29 maja 2026 r. o zmianie ustawy - Ordynacja podatkowa oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-05-29), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2026_846
open PlLaw

def act : Act where
  eli := "DU/2026/846"
  title := "Ustawa z dnia 29 maja 2026 r. o zmianie ustawy - Ordynacja podatkowa oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 16 lit. c", "art. 1 pkt 16 lit. d", "art. 1 pkt 16 lit. e", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 18 lit. c", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 19 lit. c", "art. 1 pkt 19 lit. d", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 22 lit. c", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 25 lit. c", "art. 1 pkt 25 lit. d", "art. 1 pkt 25 lit. e", "art. 1 pkt 25 lit. f", "art. 1 pkt 25 lit. g", "art. 1 pkt 25 lit. h", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 26 lit. c", "art. 1 pkt 26 lit. d", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 29 lit. c", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 30 lit. d", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 1 pkt 31 lit. c", "art. 1 pkt 32", "art. 1 pkt 32 lit. a", "art. 1 pkt 32 lit. b", "art. 1 pkt 32 lit. c", "art. 1 pkt 33", "art. 1 pkt 33 lit. a", "art. 1 pkt 33 lit. b", "art. 1 pkt 33 lit. c", "art. 1 pkt 33 lit. d", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 35 lit. c", "art. 1 pkt 35 lit. d", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 46 lit. a", "art. 1 pkt 46 lit. b", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 48 lit. a", "art. 1 pkt 48 lit. b", "art. 1 pkt 49", "art. 1 pkt 49 lit. a", "art. 1 pkt 49 lit. b", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 54 lit. a", "art. 1 pkt 54 lit. b", "art. 1 pkt 55", "art. 1 pkt 56", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 59", "art. 1 pkt 59 lit. a", "art. 1 pkt 59 lit. b", "art. 1 pkt 59 lit. c", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 61 lit. a", "art. 1 pkt 61 lit. b", "art. 1 pkt 61 lit. c", "art. 1 pkt 62", "art. 1 pkt 63", "art. 1 pkt 64", "art. 1 pkt 64 lit. a", "art. 1 pkt 64 lit. b", "art. 1 pkt 64 lit. c", "art. 1 pkt 64 lit. d", "art. 1 pkt 65", "art. 1 pkt 66", "art. 1 pkt 67", "art. 1 pkt 67 lit. a", "art. 1 pkt 67 lit. b", "art. 1 pkt 68", "art. 1 pkt 69", "art. 1 pkt 70", "art. 1 pkt 71", "art. 1 pkt 72", "art. 1 pkt 73", "art. 1 pkt 74", "art. 1 pkt 75", "art. 1 pkt 75 lit. a", "art. 1 pkt 75 lit. b", "art. 1 pkt 75 lit. c", "art. 1 pkt 76", "art. 1 pkt 77", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 3 lit. a", "art. 4 pkt 3 lit. b", "art. 4 pkt 3 lit. c", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 3 lit. a", "art. 5 pkt 3 lit. b", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 2 lit. a", "art. 8 pkt 2 lit. b", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 4 lit. a", "art. 8 pkt 4 lit. b", "art. 8 pkt 5", "art. 8 pkt 5 lit. a", "art. 8 pkt 5 lit. b", "art. 8 pkt 5 lit. c", "art. 8 pkt 5 lit. d", "art. 8 pkt 6", "art. 8 pkt 6 lit. a", "art. 8 pkt 6 lit. b", "art. 8 pkt 6 lit. c", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 1 lit. a", "art. 14 pkt 1 lit. b", "art. 14 pkt 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 2", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 2 lit. a", "art. 18 pkt 2 lit. b", "art. 18 pkt 2 lit. c", "art. 18 pkt 3", "art. 18 pkt 4", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19 pkt 3 lit. a", "art. 19 pkt 3 lit. b", "art. 19 pkt 3 lit. c", "art. 19 pkt 3 lit. d", "art. 19 pkt 4", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 28 pkt 3", "art. 28 pkt 4", "art. 28 pkt 5", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 34", "art. 35", "art. 35 pkt 1", "art. 35 pkt 2", "art. 35 pkt 3", "art. 35 pkt 4"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .art⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .pkt⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .pkt⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .pkt⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .pkt⟩, ⟨208, .art⟩, ⟨209, .pkt⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .lit⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .art⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .lit⟩, ⟨228, .lit⟩, ⟨229, .lit⟩, ⟨230, .lit⟩, ⟨231, .pkt⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .pkt⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩, ⟨258, .pkt⟩]
  refs := [⟨232, 0⟩, ⟨234, 0⟩, ⟨235, 0⟩, ⟨236, 0⟩, ⟨238, 0⟩, ⟨239, 0⟩, ⟨239, 0⟩, ⟨245, 0⟩, ⟨246, 0⟩, ⟨250, 0⟩, ⟨252, 0⟩, ⟨255, 11⟩, ⟨247, 178⟩, ⟨256, 184⟩, ⟨255, 197⟩, ⟨248, 203⟩, ⟨251, 203⟩, ⟨252, 208⟩, ⟨252, 208⟩, ⟨255, 216⟩, ⟨255, 253⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257, 258]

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

end PlLaw.Acts.DU_2026_846
