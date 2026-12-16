import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1991/371: Ustawa z dnia 24 sierpnia 1991 r. o zmianie ustawy o Rzeczniku Praw Obywatelskich oraz ustaw - Kodeks postępowania karnego, o Sądzie Najwyższym i o Trybunale Konstytucyjnym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1991_371
open PlLaw

def act : Act where
  eli := "DU/1991/371"
  title := "Ustawa z dnia 24 sierpnia 1991 r. o zmianie ustawy o Rzeczniku Praw Obywatelskich oraz ustaw - Kodeks postępowania karnego, o Sądzie Najwyższym i o Trybunale Konstytucyjnym."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 1 ust. 2 pkt 7", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 31", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 1 lit. a", "art. 4 ust. 1 pkt 1 lit. b", "art. 4 ust. 1 pkt 1 lit. c", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 3 lit. a", "art. 4 ust. 1 pkt 3 lit. b", "art. 4 ust. 1 pkt 4", "art. 4 ust. 2", "art. 5", "art. 6", "art. 61", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 71", "art. 72", "art. 72 ust. 1", "art. 72 ust. 2", "art. 72 ust. 3", "art. 72 ust. 4", "art. 73", "art. 73 ust. 1", "art. 73 ust. 1 pkt 1", "art. 73 ust. 1 pkt 2", "art. 73 ust. 1 pkt 3", "art. 73 ust. 1 pkt 4", "art. 73 ust. 2", "art. 73 ust. 2 pkt 1", "art. 73 ust. 2 pkt 2", "art. 73 ust. 2 pkt 3", "art. 73 ust. 3", "art. 73 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 2 lit. a", "art. 8 ust. 2 pkt 2 lit. b", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1a", "art. 12 ust. 2", "art. 12 ust. 2 pkt 1", "art. 12 ust. 2 pkt 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 31", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 16 ust. 6", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1a", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2a", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 4a", "art. 19 ust. 5", "art. 19 ust. 6", "art. 19 ust. 7", "art. 19 ust. 8", "art. 19 ust. 9", "art. 19 ust. 10", "art. 19 ust. 11", "art. 19 ust. 12", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 1 lit. a", "art. 20 ust. 2 pkt 1 lit. b", "art. 20 ust. 2 pkt 2", "art. 20 ust. 2 pkt 3", "art. 20 ust. 2 pkt 4", "art. 20 ust. 2a", "art. 20 ust. 3", "art. 20 ust. 3a", "art. 20 ust. 3b", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 5a", "art. 20 ust. 6", "art. 201", "art. 201 ust. 1", "art. 201 ust. 1 pkt 1", "art. 201 ust. 1 pkt 2", "art. 201 ust. 1 pkt 3", "art. 201 ust. 2", "art. 201 ust. 3", "art. 202", "art. 202 ust. 1", "art. 202 ust. 2", "art. 202 ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2 pkt 1", "art. 21 ust. 2 pkt 2", "art. 21 ust. 2 pkt 21", "art. 21 ust. 2 pkt 3", "art. 21 ust. 2 pkt 4", "art. 21 ust. 2 pkt 4 lit. a", "art. 21 ust. 2 pkt 4 lit. b", "art. 21 ust. 2 pkt 4 lit. c", "art. 21 ust. 2 pkt 4 lit. d", "art. 21 ust. 2 pkt 5", "art. 21 ust. 2 pkt 6", "art. 21 ust. 2 pkt 7", "art. 21 ust. 3", "art. 21 ust. 3 pkt 1", "art. 21 ust. 3 pkt 2", "art. 21 ust. 4", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 4", "art. 23", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 1 pkt 1", "art. 23a ust. 1 pkt 2", "art. 23a ust. 1 pkt 3", "art. 23a ust. 2", "art. 23a ust. 3", "art. 23a ust. 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 1 lit. a", "art. 25 ust. 2 pkt 1 lit. b", "art. 25 ust. 2 pkt 2", "art. 25 ust. 4", "art. 25 ust. 5", "art. 25 ust. 6", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 27", "art. 28", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 1 pkt 1", "art. 30 ust. 1 pkt 2", "art. 30 ust. 2", "art. 30 ust. 3", "art. 31", "art. 32", "art. 33", "art. 34", "art. 34 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .pkt⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .pkt⟩]
  refs := [⟨114, 0⟩, ⟨181, 0⟩, ⟨213, 0⟩, ⟨20, 2⟩, ⟨21, 2⟩, ⟨34, 2⟩, ⟨70, 2⟩, ⟨87, 2⟩, ⟨161, 2⟩, ⟨201, 2⟩, ⟨62, 7⟩, ⟨182, 9⟩, ⟨21, 10⟩, ⟨34, 10⟩, ⟨70, 10⟩, ⟨72, 10⟩, ⟨87, 10⟩, ⟨161, 10⟩, ⟨173, 10⟩, ⟨181, 10⟩, ⟨201, 10⟩, ⟨214, 10⟩, ⟨62, 11⟩, ⟨182, 18⟩, ⟨34, 19⟩, ⟨70, 19⟩, ⟨80, 19⟩, ⟨82, 19⟩, ⟨83, 19⟩, ⟨87, 19⟩, ⟨181, 19⟩, ⟨63, 21⟩, ⟨34, 22⟩, ⟨72, 22⟩, ⟨87, 22⟩, ⟨161, 22⟩, ⟨173, 22⟩, ⟨181, 22⟩, ⟨201, 22⟩, ⟨214, 22⟩, ⟨80, 23⟩, ⟨82, 23⟩, ⟨83, 23⟩, ⟨63, 26⟩, ⟨65, 32⟩, ⟨67, 32⟩, ⟨68, 33⟩, ⟨78, 69⟩, ⟨93, 76⟩, ⟨93, 76⟩, ⟨205, 76⟩, ⟨93, 87⟩, ⟨74, 88⟩, ⟨111, 92⟩, ⟨138, 92⟩, ⟨153, 93⟩, ⟨111, 100⟩, ⟨124, 117⟩, ⟨186, 117⟩, ⟨154, 134⟩, ⟨193, 138⟩, ⟨193, 139⟩, ⟨181, 142⟩, ⟨180, 160⟩, ⟨198, 160⟩, ⟨199, 175⟩, ⟨181, 179⟩, ⟨204, 195⟩, ⟨205, 195⟩]
  repealed := [55, 145, 146, 177, 178, 183]
  artNums := []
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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1991_371
