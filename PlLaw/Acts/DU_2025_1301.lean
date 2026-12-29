import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/1301: Ustawa z dnia 12 września 2025 r. o zmianie niektórych ustaw w celu weryfikacji prawa do świadczeń na rzecz rodziny dla cudzoziemców oraz o warunkach pomocy obywatelom Ukrainy w związku z konfliktem zbrojnym na terytorium tego państwa (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-09-12), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2025_1301
open PlLaw

def act : Act where
  eli := "DU/2025/1301"
  title := "Ustawa z dnia 12 września 2025 r. o zmianie niektórych ustaw w celu weryfikacji prawa do świadczeń na rzecz rodziny dla cudzoziemców oraz o warunkach pomocy obywatelom Ukrainy w związku z konfliktem zbrojnym na terytorium tego państwa"
  addrs := #["art. 1", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 2 lit. a", "art. 9 pkt 2 lit. b", "art. 9 pkt 3", "art. 9 pkt 3 lit. a", "art. 9 pkt 3 lit. b", "art. 9 pkt 4", "art. 9 pkt 5", "art. 9 pkt 6", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 2 lit. a", "art. 10 pkt 2 lit. b", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 10 pkt 3 lit. c", "art. 10 pkt 4", "art. 10 pkt 4 lit. a", "art. 10 pkt 4 lit. b", "art. 10 pkt 4 lit. c", "art. 10 pkt 4 lit. d", "art. 10 pkt 4 lit. e", "art. 10 pkt 4 lit. f", "art. 10 pkt 4 lit. g", "art. 10 pkt 4 lit. h", "art. 10 pkt 4 lit. i", "art. 10 pkt 4 lit. j", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 pkt 7", "art. 10 pkt 7 lit. a", "art. 10 pkt 7 lit. b", "art. 10 pkt 7 lit. c", "art. 10 pkt 7 lit. d", "art. 10 pkt 7 lit. e", "art. 10 pkt 7 lit. f", "art. 10 pkt 7 lit. g", "art. 10 pkt 7 lit. h", "art. 10 pkt 7 lit. i", "art. 10 pkt 7 lit. j", "art. 10 pkt 7 lit. k", "art. 10 pkt 8", "art. 10 pkt 9", "art. 10 pkt 9 lit. a", "art. 10 pkt 9 lit. b", "art. 10 pkt 9 lit. c", "art. 10 pkt 9 lit. d", "art. 10 pkt 9 lit. e", "art. 10 pkt 9 lit. f", "art. 10 pkt 9 lit. g", "art. 10 pkt 9 lit. h", "art. 10 pkt 9 lit. i", "art. 10 pkt 9 lit. j", "art. 10 pkt 10", "art. 10 pkt 10 lit. a", "art. 10 pkt 10 lit. b", "art. 10 pkt 10 lit. c", "art. 10 pkt 11", "art. 10 pkt 12", "art. 10 pkt 12 lit. a", "art. 10 pkt 12 lit. b", "art. 10 pkt 13", "art. 10 pkt 13 lit. a", "art. 10 pkt 13 lit. b", "art. 10 pkt 13 lit. c", "art. 10 pkt 14", "art. 10 pkt 15", "art. 10 pkt 16", "art. 10 pkt 16 lit. a", "art. 10 pkt 16 lit. b", "art. 10 pkt 16 lit. c", "art. 10 pkt 17", "art. 10 pkt 17 lit. a", "art. 10 pkt 17 lit. b", "art. 10 pkt 18", "art. 10 pkt 19", "art. 10 pkt 20", "art. 10 pkt 20 lit. a", "art. 10 pkt 20 lit. b", "art. 10 pkt 20 lit. c", "art. 10 pkt 21", "art. 10 pkt 22", "art. 10 pkt 23", "art. 10 pkt 23 lit. a", "art. 10 pkt 23 lit. b", "art. 10 pkt 24", "art. 10 pkt 25", "art. 10 pkt 26", "art. 10 pkt 27", "art. 10 pkt 28", "art. 11", "art. 11 pkt 1", "art. 11 pkt 1 lit. a", "art. 11 pkt 1 lit. b", "art. 11 pkt 1 lit. c", "art. 11 pkt 2", "art. 11 pkt 2 lit. a", "art. 11 pkt 2 lit. b", "art. 11 pkt 3", "art. 11 pkt 3 lit. a", "art. 11 pkt 3 lit. b", "art. 11 pkt 4", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 2 pkt 1", "art. 15 ust. 2 pkt 2", "art. 15 ust. 2 pkt 3", "art. 15 ust. 2 pkt 4", "art. 15 ust. 2 pkt 5", "art. 15 ust. 2 pkt 6", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 24", "art. 24 ust. 1", "art. 24 ust. 1 pkt 1", "art. 24 ust. 2", "art. 24 ust. 2 pkt 1", "art. 24 ust. 3", "art. 25", "art. 26", "art. 27", "art. 28", "art. 28 ust. 1", "art. 28 ust. 1 pkt 1", "art. 28 ust. 1 pkt 2", "art. 28 ust. 1 pkt 3", "art. 28 ust. 1 pkt 4", "art. 28 ust. 1 pkt 5", "art. 28 ust. 1 pkt 6", "art. 28 ust. 1 pkt 7", "art. 28 ust. 1 pkt 8", "art. 28 ust. 1 pkt 9", "art. 28 ust. 1 pkt 10", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 4", "art. 28 ust. 4 pkt 1", "art. 28 ust. 4 pkt 2", "art. 28 ust. 4 pkt 3", "art. 28 ust. 4 pkt 4", "art. 28 ust. 4 pkt 5", "art. 28 ust. 4 pkt 6", "art. 28 ust. 4 pkt 7", "art. 28 ust. 4 pkt 8", "art. 28 ust. 4 pkt 9", "art. 28 ust. 4 pkt 10", "art. 28 ust. 5", "art. 28 ust. 6", "art. 28 ust. 7", "art. 28 ust. 7 pkt 1", "art. 28 ust. 7 pkt 2", "art. 28 ust. 7 pkt 3", "art. 28 ust. 7 pkt 4", "art. 28 ust. 7 pkt 5", "art. 28 ust. 7 pkt 6", "art. 28 ust. 7 pkt 7", "art. 28 ust. 7 pkt 8", "art. 28 ust. 7 pkt 9", "art. 28 ust. 7 pkt 10", "art. 28 ust. 8", "art. 28 ust. 9", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3", "art. 29 pkt 4", "art. 29 pkt 5", "art. 29 pkt 6", "art. 29 pkt 7", "art. 29 pkt 8"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .art⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .art⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .pkt⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .art⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩]
  refs := [⟨132, 2⟩, ⟨133, 2⟩, ⟨133, 2⟩, ⟨133, 2⟩, ⟨206, 12⟩, ⟨205, 13⟩, ⟨205, 14⟩, ⟨135, 21⟩, ⟨138, 21⟩, ⟨206, 21⟩, ⟨206, 26⟩, ⟨146, 36⟩, ⟨147, 36⟩, ⟨149, 36⟩, ⟨149, 36⟩, ⟨150, 36⟩, ⟨151, 36⟩, ⟨154, 36⟩, ⟨156, 36⟩, ⟨158, 36⟩, ⟨162, 36⟩, ⟨207, 44⟩, ⟨208, 59⟩, ⟨205, 86⟩, ⟨206, 92⟩, ⟨209, 103⟩, ⟨206, 119⟩, ⟨205, 149⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212]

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

end PlLaw.Acts.DU_2025_1301
