import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1990/206: Ustawa z dnia 24 maja 1990 r. o zmianie niektórych przepisów o zaopatrzeniu emerytalnym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 1990-05-24), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1990_206
open PlLaw

def act : Act where
  eli := "DU/1990/206"
  title := "Ustawa z dnia 24 maja 1990 r. o zmianie niektórych przepisów o zaopatrzeniu emerytalnym."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 4 lit. d", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 24", "art. 1 pkt 24 lit. a", "art. 1 pkt 24 lit. b", "art. 1 pkt 24 lit. c", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 3 lit. c", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 6 pkt 3 lit. a", "art. 6 pkt 3 lit. b", "art. 6 pkt 4", "art. 6 pkt 5", "art. 6 pkt 6", "art. 6 pkt 7", "art. 6 pkt 8", "art. 6 pkt 9", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 1 lit. c", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 8", "art. 8 pkt 1", "art. 8 pkt 1 lit. a", "art. 8 pkt 1 lit. b", "art. 8 pkt 2", "art. 8 pkt 2 lit. a", "art. 8 pkt 2 lit. b", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 8 pkt 7", "art. 8 pkt 8", "art. 8 pkt 8 lit. a", "art. 8 pkt 8 lit. b", "art. 8 pkt 9", "art. 9", "art. 9 pkt 1", "art. 9 pkt 1 lit. a", "art. 9 pkt 1 lit. b", "art. 9 pkt 1 lit. c", "art. 9 pkt 2", "art. 9 pkt 2 lit. a", "art. 9 pkt 2 lit. b", "art. 9 pkt 3", "art. 9 pkt 3 lit. a", "art. 9 pkt 3 lit. b", "art. 9 pkt 3 lit. c", "art. 9 pkt 4", "art. 9 pkt 5", "art. 9 pkt 6", "art. 9 pkt 7", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 3 lit. a", "art. 11 pkt 3 lit. b", "art. 11 pkt 3 lit. c", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 11 pkt 8", "art. 11 pkt 9", "art. 11 pkt 10", "art. 12", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 4 lit. a", "art. 13 pkt 4 lit. b", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 14", "art. 14 lit. a", "art. 14 lit. b", "art. 15", "art. 15 lit. a", "art. 15 lit. b", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 3", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 1 pkt 1", "art. 19a ust. 1 pkt 2", "art. 19a ust. 2", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 1 pkt 2 lit. a", "art. 22 ust. 1 pkt 2 lit. b", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 2 pkt 1", "art. 23 ust. 2 pkt 2", "art. 23 ust. 3", "art. 23 ust. 4", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 25 pkt 3 lit. a", "art. 25 pkt 3 lit. b", "art. 25 pkt 4", "art. 25 pkt 5", "art. 26", "art. 26 pkt 1", "art. 26 pkt 1 lit. a", "art. 26 pkt 1 lit. b", "art. 26 pkt 2", "art. 27", "art. 28", "art. 28 ust. 1", "art. 28 ust. 1 pkt 1", "art. 28 ust. 1 pkt 2", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 3 pkt 1", "art. 28 ust. 3 pkt 2", "art. 29", "art. 29a", "art. 30", "art. 31"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .art⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .art⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .art⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .art⟩, ⟨169, .ust⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .art⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .art⟩, ⟨207, .pkt⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .pkt⟩, ⟨211, .art⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩]
  refs := [⟨169, 0⟩, ⟨170, 0⟩, ⟨172, 0⟩, ⟨179, 0⟩, ⟨189, 0⟩, ⟨194, 0⟩, ⟨197, 0⟩, ⟨213, 0⟩, ⟨170, 46⟩, ⟨179, 46⟩, ⟨194, 46⟩, ⟨197, 46⟩, ⟨213, 46⟩, ⟨179, 51⟩, ⟨194, 51⟩, ⟨213, 51⟩, ⟨179, 62⟩, ⟨194, 62⟩, ⟨213, 62⟩, ⟨170, 66⟩, ⟨179, 66⟩, ⟨194, 66⟩, ⟨197, 66⟩, ⟨213, 66⟩, ⟨170, 73⟩, ⟨179, 73⟩, ⟨194, 73⟩, ⟨197, 73⟩, ⟨213, 73⟩, ⟨170, 85⟩, ⟨179, 85⟩, ⟨194, 85⟩, ⟨197, 85⟩, ⟨213, 85⟩, ⟨170, 94⟩, ⟨179, 94⟩, ⟨194, 94⟩, ⟨197, 94⟩, ⟨213, 94⟩, ⟨170, 110⟩, ⟨179, 110⟩, ⟨194, 110⟩, ⟨197, 110⟩, ⟨213, 110⟩, ⟨170, 126⟩, ⟨179, 126⟩, ⟨194, 126⟩, ⟨197, 126⟩, ⟨213, 126⟩, ⟨170, 130⟩, ⟨198, 130⟩, ⟨220, 130⟩, ⟨170, 145⟩, ⟨206, 145⟩, ⟨220, 145⟩, ⟨223, 162⟩, ⟨167, 168⟩, ⟨167, 173⟩, ⟨167, 174⟩, ⟨167, 178⟩, ⟨167, 188⟩, ⟨167, 195⟩, ⟨167, 198⟩, ⟨167, 206⟩, ⟨221, 212⟩, ⟨221, 220⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223]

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

end PlLaw.Acts.DU_1990_206
