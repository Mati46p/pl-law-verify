import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/178: Ustawa z dnia 28 stycznia 2016 r. Przepisy wprowadzające ustawę - Prawo o prokuraturze (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_178
open PlLaw

def act : Act where
  eli := "DU/2016/178"
  title := "Ustawa z dnia 28 stycznia 2016 r. Przepisy wprowadzające ustawę - Prawo o prokuraturze"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 5 lit. a", "art. 4 pkt 5 lit. b", "art. 4 pkt 6", "art. 4 pkt 6 lit. a", "art. 4 pkt 6 lit. b", "art. 4 pkt 7", "art. 4 pkt 7 lit. a", "art. 4 pkt 7 lit. b", "art. 4 pkt 8", "art. 4 pkt 9", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 2 lit. c", "art. 6 pkt 2 lit. d", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 3 lit. c", "art. 6 pkt 4", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 7 pkt 3", "art. 7 pkt 3 lit. a", "art. 7 pkt 3 lit. b", "art. 7 pkt 4", "art. 7 pkt 5", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 2 lit. a", "art. 9 pkt 2 lit. b", "art. 9 pkt 3", "art. 9 pkt 4", "art. 9 pkt 5", "art. 9 pkt 6", "art. 10", "art. 11", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 14", "art. 14 pkt 1", "art. 14 pkt 1 lit. a", "art. 14 pkt 1 lit. b", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 7 lit. a", "art. 14 pkt 7 lit. b", "art. 14 pkt 7 lit. c", "art. 14 pkt 7 lit. d", "art. 14 pkt 7 lit. e", "art. 14 pkt 7 lit. f", "art. 14 pkt 7 lit. g", "art. 14 pkt 7 lit. h", "art. 14 pkt 7 lit. i", "art. 14 pkt 8", "art. 14 pkt 8 lit. a", "art. 14 pkt 8 lit. b", "art. 14 pkt 8 lit. c", "art. 14 pkt 9", "art. 14 pkt 9 lit. a", "art. 14 pkt 9 lit. b", "art. 14 pkt 10", "art. 14 pkt 11", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 2 lit. a", "art. 16 pkt 2 lit. b", "art. 16 pkt 2 lit. c", "art. 16 pkt 2 lit. d", "art. 16 pkt 2 lit. e", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16 pkt 5", "art. 16 pkt 6", "art. 16 pkt 7", "art. 16 pkt 8", "art. 16 pkt 9", "art. 16 pkt 10", "art. 16 pkt 11", "art. 16 pkt 12", "art. 16 pkt 13", "art. 16 pkt 14", "art. 16 pkt 14 lit. a", "art. 16 pkt 14 lit. b", "art. 16 pkt 15", "art. 16 pkt 16", "art. 16 pkt 17", "art. 16 pkt 17 lit. a", "art. 16 pkt 17 lit. b", "art. 16 pkt 17 lit. c", "art. 16 pkt 18", "art. 17", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 20", "art. 20 pkt 1", "art. 20 pkt 1 lit. a", "art. 20 pkt 1 lit. b", "art. 20 pkt 2", "art. 20 pkt 2 lit. a", "art. 20 pkt 2 lit. b", "art. 20 pkt 2 lit. c", "art. 20 pkt 3", "art. 20 pkt 4", "art. 20 pkt 5", "art. 20 pkt 5 lit. a", "art. 20 pkt 5 lit. b", "art. 20 pkt 6", "art. 20 pkt 7", "art. 20 pkt 8", "art. 20 pkt 8 lit. a", "art. 20 pkt 8 lit. b", "art. 20 pkt 9", "art. 20 pkt 9 lit. a", "art. 20 pkt 9 lit. b", "art. 20 pkt 10", "art. 20 pkt 10 lit. a", "art. 20 pkt 10 lit. b", "art. 20 pkt 10 lit. c", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 2 lit. a", "art. 21 pkt 2 lit. b", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 5", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 23 pkt 3", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 31 pkt 3", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 55", "art. 56", "art. 57", "art. 58", "art. 59", "art. 60", "art. 61", "art. 62", "art. 63", "art. 64", "art. 64a", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 73 pkt 1", "art. 73 pkt 2", "art. 73 pkt 3", "art. 73 pkt 4", "art. 73 pkt 5", "art. 74", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 3", "art. 75 pkt 4", "art. 75 pkt 5", "art. 75 pkt 6", "art. 75 pkt 7", "art. 75 pkt 8", "art. 75 pkt 9", "art. 75 pkt 10", "art. 75 pkt 11", "art. 75 pkt 12", "art. 75 pkt 13", "art. 75 pkt 14", "art. 75 pkt 15", "art. 75 pkt 16", "art. 75 pkt 17"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .art⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .pkt⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .pkt⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .art⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .pkt⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .pkt⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩]
  refs := [⟨196, 0⟩, ⟨196, 0⟩, ⟨197, 0⟩, ⟨200, 0⟩, ⟨200, 0⟩, ⟨207, 0⟩, ⟨208, 0⟩, ⟨210, 0⟩, ⟨211, 0⟩, ⟨212, 0⟩, ⟨212, 0⟩, ⟨213, 0⟩, ⟨214, 0⟩, ⟨214, 0⟩, ⟨214, 0⟩, ⟨216, 0⟩, ⟨217, 0⟩, ⟨219, 0⟩, ⟨223, 0⟩, ⟨230, 1⟩, ⟨231, 2⟩, ⟨231, 8⟩, ⟨224, 22⟩, ⟨230, 23⟩, ⟨231, 26⟩, ⟨230, 39⟩, ⟨231, 45⟩, ⟨231, 54⟩, ⟨231, 57⟩, ⟨225, 64⟩, ⟨231, 64⟩, ⟨231, 92⟩, ⟨226, 93⟩, ⟨231, 93⟩, ⟨36, 124⟩, ⟨230, 125⟩, ⟨231, 127⟩, ⟨231, 151⟩, ⟨227, 153⟩, ⟨227, 153⟩, ⟨231, 153⟩, ⟨39, 170⟩, ⟨193, 172⟩, ⟨231, 176⟩, ⟨231, 180⟩, ⟨231, 181⟩, ⟨191, 184⟩, ⟨191, 189⟩, ⟨231, 194⟩, ⟨231, 198⟩, ⟨199, 201⟩, ⟨231, 215⟩, ⟨220, 228⟩, ⟨223, 228⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246]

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

end PlLaw.Acts.DU_2016_178
