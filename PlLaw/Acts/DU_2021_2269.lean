import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2021/2269: Ustawa z dnia 2 grudnia 2021 r. o zmianie ustawy o elektromobilności i paliwach alternatywnych oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2021_2269
open PlLaw

def act : Act where
  eli := "DU/2021/2269"
  title := "Ustawa z dnia 2 grudnia 2021 r. o zmianie ustawy o elektromobilności i paliwach alternatywnych oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 2 lit. d", "art. 1 pkt 2 lit. e", "art. 1 pkt 2 lit. f", "art. 1 pkt 2 lit. g", "art. 1 pkt 2 lit. h", "art. 1 pkt 2 lit. i", "art. 1 pkt 2 lit. j", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 14 lit. a", "art. 1 pkt 14 lit. b", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 20 lit. c", "art. 1 pkt 20 lit. d", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 23 lit. c", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 28 lit. c", "art. 1 pkt 28 lit. d", "art. 1 pkt 28 lit. e", "art. 1 pkt 28 lit. f", "art. 1 pkt 28 lit. g", "art. 1 pkt 28 lit. h", "art. 1 pkt 28 lit. i", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 30 lit. d", "art. 1 pkt 30 lit. e", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 33 lit. a", "art. 1 pkt 33 lit. b", "art. 1 pkt 33 lit. c", "art. 1 pkt 33 lit. d", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 36", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 2 lit. a", "art. 5 pkt 2 lit. b", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 2 lit. a", "art. 8 pkt 2 lit. b", "art. 8 pkt 9a", "art. 8 pkt 9a lit. c", "art. 8 pkt 3", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 1 lit. a", "art. 13 pkt 1 lit. b", "art. 13 pkt 1 lit. c", "art. 13 pkt 1 lit. d", "art. 13 pkt 1 lit. e", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 26", "art. 26 ust. 1", "art. 26 ust. 1 pkt 1", "art. 26 ust. 1 pkt 2", "art. 26 ust. 2", "art. 26 ust. 2 pkt 1", "art. 26 ust. 2 pkt 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 1 pkt 1", "art. 27 ust. 1 pkt 2", "art. 27 ust. 1 pkt 3", "art. 27 ust. 2", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30", "art. 31", "art. 32", "art. 33", "art. 34", "art. 34 ust. 1", "art. 35", "art. 36", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 38", "art. 39", "art. 40", "art. 40 ust. 1", "art. 40 ust. 1 pkt 1", "art. 40 ust. 1 pkt 2", "art. 40 ust. 1 pkt 3", "art. 40 ust. 1 pkt 4", "art. 40 ust. 1 pkt 5", "art. 40 ust. 1 pkt 6", "art. 40 ust. 1 pkt 7", "art. 40 ust. 1 pkt 8", "art. 40 ust. 1 pkt 9", "art. 40 ust. 1 pkt 10", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41 pkt 2 lit. a", "art. 41 pkt 2 lit. b", "art. 41 pkt 3", "art. 41 pkt 3a", "art. 41 pkt 4", "art. 41 pkt 5", "art. 41 pkt 6", "art. 41 pkt 7", "art. 41 pkt 8", "art. 41 pkt 9", "art. 41 pkt 10", "art. 41 pkt 11", "art. 41 pkt 12"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .art⟩, ⟨97, .pkt⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .ust⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .lit⟩, ⟨216, .lit⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩]
  refs := [⟨140, 0⟩, ⟨141, 0⟩, ⟨142, 0⟩, ⟨143, 0⟩, ⟨145, 0⟩, ⟨146, 0⟩, ⟨150, 0⟩, ⟨151, 0⟩, ⟨151, 0⟩, ⟨153, 0⟩, ⟨153, 0⟩, ⟨156, 0⟩, ⟨158, 0⟩, ⟨159, 0⟩, ⟨160, 0⟩, ⟨160, 0⟩, ⟨161, 0⟩, ⟨161, 0⟩, ⟨162, 0⟩, ⟨165, 0⟩, ⟨165, 0⟩, ⟨165, 0⟩, ⟨173, 0⟩, ⟨175, 0⟩, ⟨182, 0⟩, ⟨183, 0⟩, ⟨186, 0⟩, ⟨187, 0⟩, ⟨189, 0⟩, ⟨190, 0⟩, ⟨193, 0⟩, ⟨194, 0⟩, ⟨194, 0⟩, ⟨194, 0⟩, ⟨195, 0⟩, ⟨217, 41⟩, ⟨218, 44⟩, ⟨220, 49⟩, ⟨213, 88⟩, ⟨184, 91⟩, ⟨219, 93⟩, ⟨219, 98⟩, ⟨196, 124⟩, ⟨191, 125⟩, ⟨191, 125⟩, ⟨213, 129⟩, ⟨214, 130⟩, ⟨198, 166⟩, ⟨209, 166⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227]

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

end PlLaw.Acts.DU_2021_2269
