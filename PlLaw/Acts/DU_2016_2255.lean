import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/2255: Ustawa z dnia 16 grudnia 2016 r. o zmianie niektórych ustaw w celu poprawy otoczenia prawnego przedsiębiorców (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_2255
open PlLaw

def act : Act where
  eli := "DU/2016/2255"
  title := "Ustawa z dnia 16 grudnia 2016 r. o zmianie niektórych ustaw w celu poprawy otoczenia prawnego przedsiębiorców"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 3", "art. 2 pkt 3 lit. a", "art. 2 pkt 3 lit. b", "art. 2 pkt 3 lit. c", "art. 2 pkt 4", "art. 2 pkt 5", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 1 lit. c", "art. 4 pkt 1 lit. d", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 2 lit. a", "art. 5 pkt 2 lit. b", "art. 5 pkt 2 lit. c", "art. 5 pkt 2 lit. d", "art. 5 pkt 2 lit. e", "art. 5 pkt 2 lit. f", "art. 5 pkt 2 lit. g", "art. 5 pkt 2 lit. h", "art. 5 pkt 2 lit. i", "art. 5 pkt 2 lit. j", "art. 5 pkt 2 lit. k", "art. 5 pkt 2 lit. l", "art. 5 pkt 2 lit. m", "art. 5 pkt 2 lit. n", "art. 5 pkt 2 lit. o", "art. 5 pkt 2 lit. p", "art. 5 pkt 2 lit. q", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 5 lit. a", "art. 5 pkt 5 lit. b", "art. 5 pkt 6", "art. 5 pkt 6 lit. a", "art. 5 pkt 6 lit. b", "art. 5 pkt 6 lit. c", "art. 5 pkt 7", "art. 5 pkt 8", "art. 5 pkt 8 lit. a", "art. 5 pkt 8 lit. b", "art. 5 pkt 8 lit. c", "art. 5 pkt 8 lit. d", "art. 5 pkt 9", "art. 5 pkt 10", "art. 5 pkt 10 lit. a", "art. 5 pkt 10 lit. b", "art. 5 pkt 10 lit. c", "art. 5 pkt 10 lit. d", "art. 5 pkt 10 lit. e", "art. 5 pkt 10 lit. f", "art. 5 pkt 10 lit. g", "art. 5 pkt 10 lit. h", "art. 5 pkt 10 lit. i", "art. 5 pkt 10 lit. j", "art. 5 pkt 10 lit. k", "art. 5 pkt 10 lit. l", "art. 5 pkt 10 lit. m", "art. 5 pkt 10 lit. n", "art. 5 pkt 10 lit. o", "art. 5 pkt 10 lit. p", "art. 5 pkt 10 lit. q", "art. 5 pkt 10 lit. r", "art. 5 pkt 10 lit. s", "art. 5 pkt 10 lit. t", "art. 5 pkt 10 lit. u", "art. 5 pkt 10 lit. v", "art. 5 pkt 10 lit. w", "art. 5 pkt 10 lit. x", "art. 5 pkt 10 lit. y", "art. 5 pkt 10 lit. z", "art. 5 pkt 11", "art. 5 pkt 12", "art. 5 pkt 12 lit. a", "art. 5 pkt 12 lit. b", "art. 5 pkt 12 lit. c", "art. 5 pkt 12 lit. d", "art. 5 pkt 13", "art. 5 pkt 14", "art. 5 pkt 15", "art. 5 pkt 16", "art. 5 pkt 17", "art. 5 pkt 18", "art. 5 pkt 18 lit. a", "art. 5 pkt 18 lit. b", "art. 6", "art. 6 pkt 1", "art. 6 pkt 1 lit. a", "art. 6 pkt 1 lit. b", "art. 6 pkt 1 lit. c", "art. 6 pkt 2", "art. 6 pkt 3", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 8", "art. 8 pkt 1", "art. 8 pkt 1 lit. a", "art. 8 pkt 1 lit. b", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 1 lit. a", "art. 10 pkt 1 lit. b", "art. 10 pkt 2", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 3 lit. a", "art. 11 pkt 3 lit. b", "art. 11 pkt 3 lit. c", "art. 11 pkt 4", "art. 11 pkt 4 lit. a", "art. 11 pkt 4 lit. b", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 11 pkt 8", "art. 11 pkt 9", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 3 lit. a", "art. 13 pkt 3 lit. b", "art. 13 pkt 3 lit. c", "art. 13 pkt 4", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 4", "art. 15 pkt 4 lit. a", "art. 15 pkt 4 lit. b", "art. 15 pkt 5", "art. 15 pkt 6", "art. 15 pkt 6 lit. a", "art. 15 pkt 6 lit. b", "art. 15 pkt 7", "art. 15 pkt 8", "art. 15 pkt 8 lit. a", "art. 15 pkt 8 lit. b", "art. 15 pkt 9", "art. 15 pkt 10", "art. 15 pkt 11", "art. 15 pkt 12", "art. 15 pkt 13", "art. 15 pkt 14", "art. 15 pkt 15", "art. 15 pkt 16", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 17 pkt 1", "art. 17 pkt 1 lit. a", "art. 17 pkt 1 lit. b", "art. 17 pkt 1 lit. c", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 1 lit. a", "art. 20 pkt 1 lit. b", "art. 20 pkt 1 lit. c", "art. 20 pkt 1 lit. d", "art. 20 pkt 2", "art. 20 pkt 3", "art. 20 pkt 4", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 35", "art. 35 pkt 1", "art. 35 pkt 2", "art. 35 pkt 3", "art. 35 pkt 4", "art. 35 pkt 5", "art. 35 pkt 6", "art. 35 pkt 7", "art. 35 pkt 8", "art. 35 pkt 9"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .art⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .art⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .art⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .art⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .art⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .art⟩, ⟨199, .pkt⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .art⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .pkt⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .art⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩]
  refs := [⟨221, 6⟩, ⟨224, 6⟩, ⟨225, 6⟩, ⟨226, 20⟩, ⟨228, 33⟩, ⟨228, 33⟩, ⟨229, 33⟩, ⟨230, 33⟩, ⟨230, 33⟩, ⟨241, 117⟩, ⟨242, 117⟩, ⟨232, 124⟩, ⟨232, 124⟩, ⟨232, 124⟩, ⟨233, 124⟩, ⟨245, 166⟩, ⟨235, 169⟩, ⟨244, 169⟩, ⟨237, 172⟩, ⟨238, 172⟩, ⟨239, 172⟩, ⟨244, 177⟩, ⟨245, 198⟩, ⟨246, 209⟩, ⟨246, 210⟩]
  repealed := [163]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252]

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

end PlLaw.Acts.DU_2016_2255
