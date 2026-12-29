import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/1265: Ustawa z dnia 9 czerwca 2022 r. o zmianie ustawy o podatku dochodowym od osób fizycznych oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_1265
open PlLaw

def act : Act where
  eli := "DU/2022/1265"
  title := "Ustawa z dnia 9 czerwca 2022 r. o zmianie ustawy o podatku dochodowym od osób fizycznych oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 1 lit. e", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 10 lit. c", "art. 1 pkt 10 lit. d", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 12 lit. c", "art. 1 pkt 12 lit. d", "art. 1 pkt 12 lit. e", "art. 1 pkt 12 lit. f", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 3 lit. a", "art. 4 pkt 3 lit. b", "art. 4 pkt 3 lit. c", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 5 lit. a", "art. 4 pkt 5 lit. b", "art. 4 pkt 5 lit. c", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 pkt 6 lit. a", "art. 10 pkt 6 lit. b", "art. 10 pkt 6 lit. c", "art. 10 pkt 6 lit. d", "art. 10 pkt 6 lit. e", "art. 10 pkt 6 lit. f", "art. 10 pkt 6 lit. g", "art. 10 pkt 6 lit. h", "art. 10 pkt 6 lit. i", "art. 10 pkt 6 lit. j", "art. 10 pkt 6 lit. k", "art. 10 pkt 6 lit. l", "art. 10 pkt 6 lit. m", "art. 10 pkt 6 lit. n", "art. 10 pkt 6 lit. o", "art. 10 pkt 6 lit. p", "art. 10 pkt 6 lit. q", "art. 10 pkt 6 lit. r", "art. 10 pkt 7", "art. 10 pkt 7 lit. a", "art. 10 pkt 7 lit. b", "art. 10 pkt 7 lit. c", "art. 10 pkt 7 lit. d", "art. 10 pkt 7 lit. e", "art. 10 pkt 8", "art. 10 pkt 8 lit. a", "art. 10 pkt 8 lit. b", "art. 10 pkt 9", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 5 lit. a", "art. 13 pkt 5 lit. b", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 3 pkt 1", "art. 15 ust. 3 pkt 2", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15 ust. 8", "art. 15 ust. 8 pkt 1", "art. 15 ust. 8 pkt 2", "art. 15 ust. 9", "art. 15 ust. 10", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 18a", "art. 18a pkt 1", "art. 18a pkt 2", "art. 18a pkt 3", "art. 18a pkt 4", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 23 ust. 5", "art. 23 ust. 6", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 25 ust. 6", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 2 pkt 1", "art. 26 ust. 2 pkt 2", "art. 26 ust. 3", "art. 26 ust. 3 pkt 1", "art. 26 ust. 3 pkt 2", "art. 26 ust. 4", "art. 26 ust. 5", "art. 26 ust. 6", "art. 26 ust. 7", "art. 26 ust. 8", "art. 26 ust. 9", "art. 27", "art. 28", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 30 ust. 3", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 36 ust. 3", "art. 36 ust. 3 pkt 1", "art. 36 ust. 3 pkt 2", "art. 37", "art. 38", "art. 39", "art. 39 ust. 1", "art. 39 ust. 2", "art. 40", "art. 40 pkt 1", "art. 40 pkt 2", "art. 40 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .art⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .ust⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩]
  refs := [⟨115, 0⟩, ⟨115, 0⟩, ⟨116, 0⟩, ⟨117, 0⟩, ⟨117, 0⟩, ⟨119, 0⟩, ⟨121, 0⟩, ⟨123, 0⟩, ⟨125, 0⟩, ⟨126, 0⟩, ⟨128, 0⟩, ⟨128, 0⟩, ⟨138, 0⟩, ⟨143, 0⟩, ⟨148, 0⟩, ⟨149, 0⟩, ⟨159, 0⟩, ⟨159, 0⟩, ⟨160, 0⟩, ⟨163, 0⟩, ⟨164, 0⟩, ⟨167, 0⟩, ⟨168, 0⟩, ⟨169, 0⟩, ⟨169, 0⟩, ⟨170, 0⟩, ⟨173, 0⟩, ⟨174, 0⟩, ⟨174, 0⟩, ⟨175, 0⟩, ⟨175, 0⟩, ⟨175, 0⟩, ⟨176, 0⟩, ⟨176, 0⟩, ⟨176, 0⟩, ⟨180, 0⟩, ⟨181, 0⟩, ⟨182, 0⟩, ⟨183, 0⟩, ⟨185, 0⟩, ⟨185, 0⟩, ⟨186, 0⟩, ⟨193, 0⟩, ⟨193, 0⟩, ⟨193, 0⟩, ⟨194, 0⟩, ⟨194, 0⟩, ⟨208, 0⟩, ⟨208, 0⟩, ⟨214, 0⟩, ⟨221, 8⟩, ⟨219, 10⟩, ⟨152, 37⟩, ⟨219, 37⟩, ⟨120, 38⟩, ⟨135, 38⟩, ⟨189, 38⟩, ⟨189, 38⟩, ⟨190, 38⟩, ⟨191, 38⟩, ⟨221, 40⟩, ⟨213, 41⟩, ⟨221, 41⟩, ⟨123, 53⟩, ⟨127, 53⟩, ⟨130, 53⟩, ⟨133, 53⟩, ⟨136, 53⟩, ⟨138, 53⟩, ⟨139, 53⟩, ⟨141, 53⟩, ⟨141, 53⟩, ⟨144, 53⟩, ⟨145, 53⟩, ⟨159, 53⟩, ⟨177, 53⟩, ⟨197, 53⟩, ⟨221, 60⟩, ⟨202, 61⟩, ⟨220, 61⟩, ⟨208, 65⟩, ⟨209, 65⟩, ⟨211, 65⟩, ⟨212, 65⟩, ⟨221, 93⟩, ⟨220, 100⟩, ⟨138, 107⟩, ⟨210, 114⟩, ⟨198, 122⟩, ⟨210, 122⟩, ⟨198, 137⟩, ⟨134, 141⟩, ⟨220, 202⟩, ⟨220, 203⟩, ⟨220, 204⟩]
  repealed := [200, 201]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2022_1265
