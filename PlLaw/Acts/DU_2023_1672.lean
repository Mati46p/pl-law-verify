import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/1672: Ustawa z dnia 28 lipca 2023 r. o zmianie ustawy - Karta Nauczyciela oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_1672
open PlLaw

def act : Act where
  eli := "DU/2023/1672"
  title := "Ustawa z dnia 28 lipca 2023 r. o zmianie ustawy - Karta Nauczyciela oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 11", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 1 lit. c", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 5 pkt 2", "art. 5 pkt 3", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 3 lit. a", "art. 8 pkt 3 lit. b", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 8 pkt 7", "art. 8 pkt 8", "art. 8 pkt 9", "art. 8 pkt 9 lit. a", "art. 8 pkt 9 lit. b", "art. 8 pkt 10", "art. 8 pkt 10 lit. a", "art. 8 pkt 10 lit. b", "art. 8 pkt 10 lit. c", "art. 8 pkt 11", "art. 8 pkt 11 lit. a", "art. 8 pkt 11 lit. b", "art. 8 pkt 12", "art. 8 pkt 12 lit. a", "art. 8 pkt 12 lit. b", "art. 8 pkt 12 lit. c", "art. 8 pkt 13", "art. 8 pkt 14", "art. 8 pkt 14 lit. a", "art. 8 pkt 14 lit. b", "art. 8 pkt 14 lit. c", "art. 8 pkt 15", "art. 8 pkt 16", "art. 8 pkt 17", "art. 8 pkt 18", "art. 8 pkt 19", "art. 8 pkt 19 lit. a", "art. 8 pkt 19 lit. b", "art. 8 pkt 20", "art. 8 pkt 21", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 10 pkt 4", "art. 10 pkt 4 lit. a", "art. 10 pkt 4 lit. b", "art. 10 pkt 5", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 2 lit. a", "art. 12 pkt 2 lit. b", "art. 12 pkt 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 2 lit. a", "art. 13 pkt 2 lit. b", "art. 13 pkt 3", "art. 13 pkt 3 lit. a", "art. 13 pkt 3 lit. b", "art. 13 pkt 3 lit. c", "art. 13 pkt 3 lit. d", "art. 13 pkt 3 lit. e", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 13 pkt 8", "art. 13 pkt 9", "art. 13 pkt 10", "art. 13 pkt 11", "art. 13 pkt 12", "art. 13 pkt 13", "art. 13 pkt 13 lit. a", "art. 13 pkt 13 lit. b", "art. 13 pkt 14", "art. 13 pkt 15", "art. 13 pkt 15 lit. a", "art. 13 pkt 15 lit. b", "art. 13 pkt 16", "art. 13 pkt 17", "art. 13 pkt 17 lit. a", "art. 13 pkt 17 lit. b", "art. 13 pkt 18", "art. 13 pkt 19", "art. 13 pkt 20", "art. 13 pkt 21", "art. 13 pkt 22", "art. 13 pkt 23", "art. 13 pkt 24", "art. 13 pkt 25", "art. 13 pkt 25 lit. a", "art. 13 pkt 25 lit. b", "art. 13 pkt 26", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 3 lit. a", "art. 14 pkt 3 lit. b", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 3 lit. a", "art. 18 pkt 3 lit. b", "art. 18 pkt 3 lit. c", "art. 18 pkt 4", "art. 18 pkt 4 lit. a", "art. 18 pkt 4 lit. b", "art. 18 pkt 4 lit. c", "art. 18 pkt 5", "art. 18 pkt 5 lit. a", "art. 18 pkt 5 lit. b", "art. 18 pkt 6", "art. 18 pkt 6 lit. a", "art. 18 pkt 6 lit. b", "art. 18 pkt 6 lit. c", "art. 18 pkt 7", "art. 18 pkt 8", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 22", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 39 pkt 1", "art. 39 pkt 1 lit. a", "art. 39 pkt 1 lit. b", "art. 39 pkt 2", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 3 pkt 1", "art. 40 ust. 3 pkt 2", "art. 40 ust. 3 pkt 3", "art. 40 ust. 3 pkt 4", "art. 40 ust. 4", "art. 40 ust. 5", "art. 40 ust. 6", "art. 40 ust. 6 pkt 1", "art. 40 ust. 6 pkt 2", "art. 40 ust. 6 pkt 3", "art. 40 ust. 6 pkt 4", "art. 40 ust. 6 pkt 5", "art. 40 ust. 6 pkt 6", "art. 40 ust. 6 pkt 7", "art. 40 ust. 7", "art. 40 ust. 8", "art. 40 ust. 9", "art. 40 ust. 10", "art. 40 ust. 10 pkt 1", "art. 40 ust. 10 pkt 2", "art. 40 ust. 10 pkt 2 lit. a", "art. 40 ust. 10 pkt 2 lit. b", "art. 40 ust. 11", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41 pkt 3", "art. 41 pkt 4", "art. 41 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .pkt⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .art⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .pkt⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .pkt⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .lit⟩, ⟨242, .lit⟩, ⟨243, .ust⟩, ⟨244, .art⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩]
  refs := [⟨189, 0⟩, ⟨190, 0⟩, ⟨209, 0⟩, ⟨209, 0⟩, ⟨248, 6⟩, ⟨247, 11⟩, ⟨191, 34⟩, ⟨210, 34⟩, ⟨247, 34⟩, ⟨192, 43⟩, ⟨194, 44⟩, ⟨199, 44⟩, ⟨192, 86⟩, ⟨202, 103⟩, ⟨204, 103⟩, ⟨211, 103⟩, ⟨245, 111⟩, ⟨249, 118⟩, ⟨246, 122⟩, ⟨206, 163⟩, ⟨206, 163⟩, ⟨207, 163⟩, ⟨208, 163⟩, ⟨247, 187⟩, ⟨247, 190⟩, ⟨247, 191⟩, ⟨247, 210⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249]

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

end PlLaw.Acts.DU_2023_1672
