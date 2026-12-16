import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2023/1088: Ustawa z dnia 14 kwietnia 2023 r. o zmianie nazw uczelni służb państwowych nadzorowanych przez ministra właściwego do spraw wewnętrznych, o zmianie ustawy o Policji, ustawy o Straży Granicznej, ustawy o Państwowej Straży Pożarnej oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2023-04-14), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2023_1088
open PlLaw

def act : Act where
  eli := "DU/2023/1088"
  title := "Ustawa z dnia 14 kwietnia 2023 r. o zmianie nazw uczelni służb państwowych nadzorowanych przez ministra właściwego do spraw wewnętrznych, o zmianie ustawy o Policji, ustawy o Straży Granicznej, ustawy o Państwowej Straży Pożarnej oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 3 lit. a", "art. 2 pkt 3 lit. b", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 6 lit. a", "art. 2 pkt 6 lit. b", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 8 lit. a", "art. 2 pkt 8 lit. b", "art. 2 pkt 8 lit. c", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 10 lit. a", "art. 2 pkt 10 lit. b", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 12 lit. a", "art. 2 pkt 12 lit. b", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 15 lit. a", "art. 2 pkt 15 lit. b", "art. 2 pkt 16", "art. 2 pkt 17", "art. 2 pkt 17 lit. a", "art. 2 pkt 17 lit. b", "art. 2 pkt 18", "art. 2 pkt 19", "art. 2 pkt 20", "art. 2 pkt 21", "art. 2 pkt 21 lit. a", "art. 2 pkt 21 lit. b", "art. 2 pkt 21 lit. c", "art. 2 pkt 22", "art. 2 pkt 23", "art. 2 pkt 23 lit. a", "art. 2 pkt 23 lit. b", "art. 2 pkt 24", "art. 2 pkt 25", "art. 2 pkt 26", "art. 2 pkt 27", "art. 2 pkt 28", "art. 2 pkt 28 lit. a", "art. 2 pkt 28 lit. b", "art. 2 pkt 29", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 3 lit. c", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 10 lit. a", "art. 3 pkt 10 lit. b", "art. 3 pkt 10 lit. c", "art. 3 pkt 10 lit. d", "art. 3 pkt 11", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 13 lit. a", "art. 3 pkt 13 lit. b", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 16", "art. 3 pkt 17", "art. 3 pkt 18", "art. 3 pkt 19", "art. 3 pkt 19 lit. a", "art. 3 pkt 19 lit. b", "art. 3 pkt 20", "art. 3 pkt 20 lit. a", "art. 3 pkt 20 lit. b", "art. 3 pkt 21", "art. 3 pkt 21 lit. a", "art. 3 pkt 21 lit. b", "art. 3 pkt 22", "art. 3 pkt 22 lit. a", "art. 3 pkt 22 lit. b", "art. 3 pkt 22 lit. c", "art. 3 pkt 23", "art. 3 pkt 23 lit. a", "art. 3 pkt 23 lit. b", "art. 3 pkt 24", "art. 3 pkt 25", "art. 3 pkt 25 lit. a", "art. 3 pkt 25 lit. b", "art. 3 pkt 26", "art. 3 pkt 27", "art. 3 pkt 28", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 4 lit. a", "art. 4 pkt 4 lit. b", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 6 lit. a", "art. 4 pkt 6 lit. b", "art. 4 pkt 6 lit. c", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 4 pkt 10", "art. 4 pkt 11", "art. 4 pkt 12", "art. 4 pkt 13", "art. 4 pkt 14", "art. 4 pkt 14 lit. a", "art. 4 pkt 14 lit. b", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 5 lit. a", "art. 5 pkt 5 lit. b", "art. 5 pkt 6", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 9", "art. 10", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 1 lit. a", "art. 12 pkt 1 lit. b", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 12 pkt 6", "art. 12 pkt 6 lit. a", "art. 12 pkt 6 lit. b", "art. 12 pkt 6 lit. c", "art. 12 pkt 6 lit. d", "art. 12 pkt 7", "art. 12 pkt 8", "art. 12 pkt 8 lit. a", "art. 12 pkt 8 lit. b", "art. 12 pkt 8 lit. c", "art. 12 pkt 9", "art. 12 pkt 10", "art. 12 pkt 10 lit. a", "art. 12 pkt 10 lit. b", "art. 12 pkt 11", "art. 12 pkt 12", "art. 12 pkt 13", "art. 12 pkt 14", "art. 12 pkt 15", "art. 12 pkt 16", "art. 12 pkt 16 lit. a", "art. 12 pkt 16 lit. b", "art. 12 pkt 17", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 16 ust. 6", "art. 16 ust. 7", "art. 16 ust. 8", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 17 ust. 5", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 20", "art. 21", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .art⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩]
  refs := [⟨187, 3⟩, ⟨188, 3⟩, ⟨232, 3⟩, ⟨235, 41⟩, ⟨236, 57⟩, ⟨236, 142⟩, ⟨236, 146⟩, ⟨236, 148⟩, ⟨237, 149⟩, ⟨233, 151⟩, ⟨237, 151⟩, ⟨236, 184⟩, ⟨236, 189⟩, ⟨236, 200⟩, ⟨236, 206⟩, ⟨236, 209⟩, ⟨236, 213⟩, ⟨236, 214⟩, ⟨236, 215⟩, ⟨236, 221⟩, ⟨236, 225⟩, ⟨236, 230⟩, ⟨236, 231⟩, ⟨237, 233⟩, ⟨190, 236⟩, ⟨192, 236⟩, ⟨193, 236⟩, ⟨197, 236⟩, ⟨202, 236⟩, ⟨203, 236⟩, ⟨210, 236⟩, ⟨211, 236⟩, ⟨213, 236⟩, ⟨214, 236⟩, ⟨216, 236⟩, ⟨219, 236⟩, ⟨220, 236⟩, ⟨222, 236⟩, ⟨224, 236⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237]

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

end PlLaw.Acts.DU_2023_1088
