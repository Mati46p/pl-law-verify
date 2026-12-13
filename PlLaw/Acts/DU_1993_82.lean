import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1993/82: Ustawa z dnia 3 lutego 1993 r. o restrukturyzacji finansowej przedsiębiorstw i banków oraz o zmianie niektórych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2018-07-05), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1993_82
open PlLaw

def act : Act where
  eli := "DU/1993/82"
  title := "Ustawa z dnia 3 lutego 1993 r. o restrukturyzacji finansowej przedsiębiorstw i banków oraz o zmianie niektórych ustaw."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 2", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 1 pkt 6", "art. 9 ust. 1 pkt 7", "art. 9 ust. 1 pkt 8", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 14 ust. 3 pkt 3", "art. 14 ust. 4", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 1 pkt 3", "art. 16 ust. 1 pkt 4", "art. 16 ust. 1 pkt 5", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 16 ust. 2 pkt 3", "art. 16 ust. 2 pkt 4", "art. 16 ust. 2 pkt 5", "art. 16 ust. 2 pkt 6", "art. 16 ust. 2 pkt 7", "art. 16 ust. 2 pkt 8", "art. 16 ust. 3", "art. 16 ust. 3 pkt 1", "art. 16 ust. 3 pkt 2", "art. 16 ust. 3 pkt 3", "art. 16 ust. 4", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 2", "art. 17 ust. 2 pkt 1", "art. 17 ust. 2 pkt 2", "art. 17 ust. 3", "art. 17 ust. 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 19 ust. 1", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2 pkt 1", "art. 21 ust. 2 pkt 2", "art. 21 ust. 2 pkt 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 26 ust. 4", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 29", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 1 pkt 1", "art. 34 ust. 1 pkt 2", "art. 34 ust. 1 pkt 3", "art. 34 ust. 1 pkt 4", "art. 34 ust. 2", "art. 35", "art. 35 ust. 1", "art. 35 ust. 2", "art. 35 ust. 3", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 38", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 39 pkt 3", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 2 pkt 1", "art. 40 ust. 2 pkt 2", "art. 40 ust. 2 pkt 3", "art. 40 ust. 2 pkt 4", "art. 41", "art. 41 pkt 1", "art. 42", "art. 52", "art. 52 ust. 1", "art. 52 ust. 2", "art. 52 ust. 2 pkt 1", "art. 52 ust. 2 pkt 2", "art. 52 ust. 2 pkt 3", "art. 52 ust. 2 pkt 4", "art. 53", "art. 53 ust. 2", "art. 53 ust. 3", "art. 53 ust. 3 pkt 1", "art. 53 ust. 3 pkt 2", "art. 53 ust. 3 pkt 3", "art. 53 ust. 3 pkt 4", "art. 54", "art. 54 pkt 1", "art. 54 pkt 2", "art. 55", "art. 56", "art. 57", "art. 6 ust. 2", "art. 9 ust. 3"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .ust⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .art⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩]
  refs := [⟨12, 16⟩, ⟨12, 23⟩, ⟨61, 31⟩, ⟨110, 31⟩, ⟨25, 40⟩, ⟨102, 45⟩, ⟨53, 49⟩, ⟨45, 52⟩, ⟨102, 54⟩, ⟨35, 56⟩, ⟨108, 58⟩, ⟨127, 58⟩, ⟨138, 58⟩, ⟨156, 58⟩, ⟨159, 58⟩, ⟨167, 58⟩, ⟨115, 65⟩, ⟨89, 69⟩, ⟨105, 87⟩, ⟨106, 97⟩, ⟨114, 107⟩, ⟨126, 114⟩, ⟨136, 119⟩, ⟨136, 123⟩, ⟨55, 157⟩, ⟨12, 160⟩, ⟨173, 166⟩, ⟨184, 178⟩, ⟨183, 180⟩, ⟨183, 190⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 52, 53, 54, 55, 56, 57]
  gaps := [(27, 29), (42, 52)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨36, 196⟩, ⟨40, 197⟩]
-- usterka: art. 9 ust. 2 -> art. 6 ust. 2
-- usterka: art. 10 ust. 1 -> art. 9 ust. 3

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
-- luka: art. 27 -> art. 29
-- luka: art. 42 -> art. 52

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1993_82
