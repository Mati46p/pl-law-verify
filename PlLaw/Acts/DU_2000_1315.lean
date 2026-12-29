import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2000/1315: Ustawa z dnia 8 grudnia 2000 r. o zmianie ustawy o postępowaniu egzekucyjnym w administracji, ustawy o podatkach i opłatach lokalnych, ustawy o dopłatach do oprocentowania niektórych kredytów bankowych, ustawy - Prawo o publicznym obrocie papierami wartościowymi, ustawy - Ordynacja podatkowa, ustawy o finansach publicznych, ustawy o podatku dochodowym od osób prawnych oraz ustawy o komercjalizacji i prywatyzacji przedsiębiorstw państwowych - w związku z dostosowaniem do prawa Unii Europejskiej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2000_1315
open PlLaw

def act : Act where
  eli := "DU/2000/1315"
  title := "Ustawa z dnia 8 grudnia 2000 r. o zmianie ustawy o postępowaniu egzekucyjnym w administracji, ustawy o podatkach i opłatach lokalnych, ustawy o dopłatach do oprocentowania niektórych kredytów bankowych, ustawy - Prawo o publicznym obrocie papierami wartościowymi, ustawy - Ordynacja podatkowa, ustawy o finansach publicznych, ustawy o podatku dochodowym od osób prawnych oraz ustawy o komercjalizacji i prywatyzacji przedsiębiorstw państwowych - w związku z dostosowaniem do prawa Unii Europejskiej."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 2 lit. c", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 6", "art. 3 pkt 7", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 1 lit. c", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 3 lit. a", "art. 4 pkt 3 lit. b", "art. 4 pkt 3 lit. c", "art. 4 pkt 3 lit. d", "art. 4 pkt 4", "art. 4 pkt 4 lit. a", "art. 4 pkt 4 lit. b", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 4 pkt 10", "art. 4 pkt 11", "art. 4 pkt 12", "art. 4 pkt 13", "art. 4 pkt 13 lit. a", "art. 4 pkt 13 lit. b", "art. 4 pkt 13 lit. c", "art. 4 pkt 13 lit. d", "art. 4 pkt 13 lit. e", "art. 4 pkt 14", "art. 4 pkt 15", "art. 4 pkt 16", "art. 4 pkt 17", "art. 4 pkt 18", "art. 4 pkt 19", "art. 4 pkt 20", "art. 4 pkt 21", "art. 4 pkt 22", "art. 4 pkt 23", "art. 4 pkt 24", "art. 4 pkt 25", "art. 4 pkt 25 lit. a", "art. 4 pkt 26", "art. 4 pkt 26 lit. c", "art. 4 pkt 27", "art. 4 pkt 27 lit. a", "art. 4 pkt 27 lit. b", "art. 4 pkt 29", "art. 4 pkt 29 lit. a", "art. 4 pkt 29 lit. b", "art. 4 pkt 32", "art. 4 pkt 33", "art. 4 pkt 35", "art. 4 pkt 35 lit. a", "art. 4 pkt 35 lit. b", "art. 4 pkt 35 lit. c", "art. 4 pkt 36", "art. 4 pkt 37", "art. 4 pkt 38", "art. 4 pkt 38 lit. a", "art. 4 pkt 38 lit. b", "art. 4 pkt 38 lit. c", "art. 4 pkt 39", "art. 4 pkt 40", "art. 4 pkt 40 lit. a", "art. 4 pkt 40 lit. b", "art. 4 pkt 40 lit. c", "art. 4 pkt 40 lit. d", "art. 4 pkt 40 lit. e", "art. 4 pkt 59", "art. 4 pkt 60", "art. 4 pkt 61", "art. 4 pkt 61 lit. a", "art. 4 pkt 61 lit. b", "art. 4 pkt 62", "art. 4 pkt 62 lit. a", "art. 4 pkt 62 lit. b", "art. 4 pkt 62 lit. c", "art. 4 pkt 63", "art. 4 pkt 63 lit. a", "art. 4 pkt 63 lit. b", "art. 4 pkt 63 lit. c", "art. 4 pkt 64", "art. 4 pkt 65", "art. 4 pkt 65 lit. a", "art. 4 pkt 65 lit. b", "art. 4 pkt 66", "art. 4 pkt 67", "art. 4 pkt 68", "art. 4 pkt 68 lit. a", "art. 4 pkt 68 lit. b", "art. 4 pkt 69", "art. 4 pkt 69 lit. a", "art. 4 pkt 69 lit. b", "art. 4 pkt 70", "art. 4 pkt 71", "art. 4 pkt 71 lit. a", "art. 4 pkt 71 lit. b", "art. 4 pkt 72", "art. 4 pkt 73", "art. 4 pkt 73 lit. a", "art. 4 pkt 73 lit. b", "art. 4 pkt 74", "art. 4 pkt 75", "art. 4 pkt 75 lit. a", "art. 4 pkt 75 lit. b", "art. 4 pkt 76", "art. 4 pkt 77", "art. 4 pkt 78", "art. 4 pkt 78 lit. a", "art. 4 pkt 78 lit. b", "art. 4 pkt 80", "art. 4 pkt 81", "art. 4 pkt 82", "art. 4 pkt 82 lit. a", "art. 4 pkt 82 lit. b", "art. 4 pkt 82 lit. c", "art. 4 pkt 83", "art. 4 pkt 83 lit. a", "art. 4 pkt 83 lit. b", "art. 4 pkt 83 lit. c", "art. 4 pkt 86", "art. 4 pkt 87", "art. 4 pkt 88", "art. 4 pkt 89", "art. 4 pkt 92", "art. 4 pkt 93", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 5 pkt 3", "art. 5 pkt 4", "art. 5 pkt 5", "art. 5 pkt 6", "art. 6", "art. 6 pkt 1", "art. 6 pkt 1 lit. a", "art. 6 pkt 1 lit. b", "art. 6 pkt 1 lit. c", "art. 6 pkt 8", "art. 6 pkt 9", "art. 7", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 7", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 2", "art. 12 ust. 4 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .art⟩, ⟨159, .pkt⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .art⟩, ⟨169, .pkt⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩]
  refs := [⟨185, 21⟩, ⟨178, 32⟩, ⟨181, 32⟩, ⟨183, 32⟩, ⟨192, 32⟩, ⟨193, 32⟩, ⟨189, 159⟩, ⟨194, 168⟩, ⟨189, 169⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194]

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

end PlLaw.Acts.DU_2000_1315
