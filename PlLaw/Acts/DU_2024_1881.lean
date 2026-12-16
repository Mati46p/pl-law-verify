import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/1881: Ustawa z dnia 21 listopada 2024 r. o zmianie ustawy - Prawo energetyczne oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2024_1881
open PlLaw

def act : Act where
  eli := "DU/2024/1881"
  title := "Ustawa z dnia 21 listopada 2024 r. o zmianie ustawy - Prawo energetyczne oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 1 lit. e", "art. 1 pkt 1 lit. f", "art. 1 pkt 1 lit. g", "art. 1 pkt 1 lit. h", "art. 1 pkt 1 lit. i", "art. 1 pkt 1 lit. j", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 6 lit. e", "art. 1 pkt 6 lit. f", "art. 1 pkt 6 lit. g", "art. 1 pkt 6 lit. h", "art. 1 pkt 6 lit. i", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 7 lit. d", "art. 1 pkt 7 lit. e", "art. 1 pkt 7 lit. f", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 12 lit. c", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 13 lit. c", "art. 1 pkt 13 lit. d", "art. 1 pkt 13 lit. e", "art. 1 pkt 13 lit. f", "art. 1 pkt 13 lit. g", "art. 1 pkt 13 lit. h", "art. 1 pkt 13 lit. i", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 15 lit. c", "art. 1 pkt 15 lit. d", "art. 1 pkt 15 lit. e", "art. 1 pkt 15 lit. f", "art. 1 pkt 15 lit. g", "art. 1 pkt 15 lit. h", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 16 lit. c", "art. 1 pkt 16 lit. d", "art. 1 pkt 16 lit. e", "art. 1 pkt 16 lit. f", "art. 1 pkt 16 lit. g", "art. 1 pkt 16 lit. h", "art. 1 pkt 16 lit. i", "art. 1 pkt 16 lit. j", "art. 1 pkt 16 lit. k", "art. 1 pkt 16 lit. l", "art. 1 pkt 16 lit. m", "art. 1 pkt 16 lit. n", "art. 1 pkt 16 lit. o", "art. 1 pkt 16 lit. p", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 17 lit. c", "art. 1 pkt 17 lit. d", "art. 1 pkt 17 lit. e", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 18 lit. c", "art. 1 pkt 18 lit. d", "art. 1 pkt 18 lit. e", "art. 1 pkt 18 lit. f", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 20 lit. c", "art. 1 pkt 20 lit. d", "art. 1 pkt 20 lit. e", "art. 1 pkt 20 lit. f", "art. 1 pkt 20 lit. g", "art. 1 pkt 20 lit. h", "art. 1 pkt 20 lit. i", "art. 1 pkt 20 lit. j", "art. 1 pkt 20 lit. k", "art. 1 pkt 20 lit. l", "art. 1 pkt 20 lit. m", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 21 lit. c", "art. 1 pkt 21 lit. d", "art. 1 pkt 21 lit. e", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 23 lit. c", "art. 1 pkt 23 lit. d", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 27 lit. c", "art. 1 pkt 27 lit. d", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 29 lit. c", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2 pkt 3", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 4 lit. a", "art. 4 pkt 4 lit. b", "art. 4 pkt 5", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 7 pkt 2 lit. c", "art. 7 pkt 2 lit. d", "art. 8", "art. 8 pkt 1", "art. 8 pkt 1 lit. a", "art. 8 pkt 1 lit. b", "art. 8 pkt 1 lit. c", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 4 lit. a", "art. 8 pkt 4 lit. b", "art. 8 pkt 5", "art. 8 pkt 5 lit. a", "art. 8 pkt 5 lit. b", "art. 8 pkt 5 lit. c", "art. 8 pkt 6", "art. 8 pkt 6 lit. a", "art. 8 pkt 6 lit. b", "art. 8 pkt 6 lit. c", "art. 8 pkt 6 lit. d", "art. 9", "art. 9 pkt 1", "art. 9 pkt 1 lit. a", "art. 9 pkt 1 lit. b", "art. 9 pkt 1 lit. c", "art. 9 pkt 1 lit. d", "art. 9 pkt 2", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 3", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 1 pkt 4", "art. 18 ust. 1 pkt 5", "art. 18 ust. 1 pkt 6", "art. 18 ust. 1 pkt 7", "art. 18 ust. 1 pkt 8", "art. 18 ust. 1 pkt 9", "art. 18 ust. 1 pkt 10", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 3 pkt 1", "art. 18 ust. 3 pkt 2", "art. 18 ust. 3 pkt 3", "art. 18 ust. 4", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .pkt⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .art⟩, ⟨176, .pkt⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .pkt⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .lit⟩, ⟨194, .art⟩, ⟨195, .pkt⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .ust⟩, ⟨208, .art⟩, ⟨209, .art⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .art⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .art⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .pkt⟩, ⟨234, .pkt⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .pkt⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .ust⟩, ⟨241, .art⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩]
  refs := [⟨201, 0⟩, ⟨201, 0⟩, ⟨203, 0⟩, ⟨203, 0⟩, ⟨203, 0⟩, ⟨207, 0⟩, ⟨221, 0⟩, ⟨216, 144⟩, ⟨222, 175⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243]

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

end PlLaw.Acts.DU_2024_1881
