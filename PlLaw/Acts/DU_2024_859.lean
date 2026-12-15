import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/859: Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2026/21 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2024_859
open PlLaw

def act : Act where
  eli := "DU/2024/859"
  title := "Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego"
  addrs := #["art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 21 pkt 1", "art. 21 pkt 1 lit. a", "art. 21 pkt 1 lit. b", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 4", "art. 21 pkt 5", "art. 21 pkt 6", "art. 21 pkt 6 lit. a", "art. 21 pkt 6 lit. b", "art. 21 pkt 6 lit. c", "art. 21 pkt 6 lit. d", "art. 21 pkt 6 lit. e", "art. 21 pkt 6 lit. f", "art. 21 pkt 7", "art. 21 pkt 8", "art. 21 pkt 9", "art. 21 pkt 10", "art. 21 pkt 10 lit. a", "art. 21 pkt 10 lit. b", "art. 21 pkt 10 lit. c", "art. 21 pkt 11", "art. 21 pkt 11 lit. a", "art. 21 pkt 11 lit. b", "art. 21 pkt 11 lit. c", "art. 21 pkt 11 lit. d", "art. 21 pkt 11 lit. e", "art. 21 pkt 11 lit. f", "art. 21 pkt 11 lit. g", "art. 21 pkt 12", "art. 21 pkt 12 lit. a", "art. 21 pkt 12 lit. b", "art. 21 pkt 13", "art. 21 pkt 13 lit. a", "art. 21 pkt 13 lit. b", "art. 21 pkt 14", "art. 21 pkt 14 lit. a", "art. 21 pkt 14 lit. b", "art. 21 pkt 15", "art. 21 pkt 16", "art. 21 pkt 16 lit. a", "art. 21 pkt 16 lit. b", "art. 21 pkt 17", "art. 21 pkt 17 lit. a", "art. 21 pkt 17 lit. b", "art. 21 pkt 17 lit. c", "art. 21 pkt 17 lit. d", "art. 21 pkt 18", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 22 pkt 3", "art. 22 pkt 3 lit. a", "art. 22 pkt 3 lit. b", "art. 22 pkt 3 lit. c", "art. 22 pkt 3 lit. d", "art. 22 pkt 4", "art. 22 pkt 4 lit. a", "art. 22 pkt 4 lit. b", "art. 22 pkt 4 lit. c", "art. 22 pkt 4 lit. d", "art. 22 pkt 4 lit. e", "art. 22 pkt 4 lit. f", "art. 22 pkt 4 lit. g", "art. 22 pkt 5", "art. 22 pkt 6", "art. 22 pkt 7", "art. 22 pkt 8", "art. 22 pkt 9", "art. 22 pkt 10", "art. 22 pkt 10 lit. a", "art. 22 pkt 10 lit. b", "art. 23", "art. 23 pkt 1", "art. 23 pkt 1 lit. a", "art. 23 pkt 1 lit. b", "art. 23 pkt 1 lit. c", "art. 23 pkt 2", "art. 23 pkt 2 lit. a", "art. 23 pkt 2 lit. b", "art. 23 pkt 2 lit. c", "art. 23 pkt 3", "art. 23 pkt 3 lit. a", "art. 23 pkt 3 lit. b", "art. 23 pkt 4", "art. 23 pkt 4 lit. a", "art. 23 pkt 4 lit. b", "art. 23 pkt 4 lit. c", "art. 23 pkt 4 lit. d", "art. 23 pkt 4 lit. e", "art. 23 pkt 4 lit. f", "art. 23 pkt 4 lit. g", "art. 23 pkt 4 lit. h", "art. 23 pkt 5", "art. 23 pkt 6", "art. 23 pkt 6 lit. a", "art. 23 pkt 6 lit. b", "art. 23 pkt 7", "art. 23 pkt 7 lit. a", "art. 23 pkt 7 lit. b", "art. 23 pkt 7 lit. c", "art. 23 pkt 7 lit. d", "art. 23 pkt 7 lit. e", "art. 23 pkt 7 lit. f", "art. 23 pkt 8", "art. 23 pkt 9", "art. 23 pkt 10", "art. 23 pkt 10 lit. a", "art. 23 pkt 10 lit. b", "art. 23 pkt 10 lit. c", "art. 23 pkt 11", "art. 23 pkt 12", "art. 23 pkt 13", "art. 23 pkt 13 lit. a", "art. 23 pkt 13 lit. b", "art. 23 pkt 13 lit. c", "art. 23 pkt 13 lit. d", "art. 23 pkt 14", "art. 23 pkt 14 lit. a", "art. 23 pkt 14 lit. b", "art. 23 pkt 15", "art. 23 pkt 15 lit. a", "art. 23 pkt 15 lit. b", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 2 lit. a", "art. 24 pkt 2 lit. b", "art. 24 pkt 2 lit. c", "art. 24 pkt 2 lit. d", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 4 lit. a", "art. 24 pkt 4 lit. b", "art. 24 pkt 5", "art. 24 pkt 5 lit. a", "art. 24 pkt 5 lit. b", "art. 24 pkt 5 lit. c", "art. 24 pkt 5 lit. d", "art. 24 pkt 6", "art. 24 pkt 6 lit. a", "art. 24 pkt 6 lit. b", "art. 24 pkt 6 lit. c", "art. 24 pkt 6 lit. d", "art. 24 pkt 6 lit. e", "art. 24 pkt 7", "art. 24 pkt 7 lit. a", "art. 24 pkt 7 lit. b", "art. 24 pkt 8", "art. 24 pkt 9", "art. 24 pkt 9 lit. a", "art. 24 pkt 9 lit. b", "art. 24 pkt 9 lit. c", "art. 24 pkt 10", "art. 24 pkt 10 lit. a", "art. 24 pkt 10 lit. b", "art. 24 pkt 11", "art. 24 pkt 12", "art. 24 pkt 13", "art. 24 pkt 14", "art. 24 pkt 14 lit. a", "art. 24 pkt 14 lit. b", "art. 24 pkt 15", "art. 24 pkt 16", "art. 24 pkt 17", "art. 24 pkt 18", "art. 24 pkt 19", "art. 24 pkt 19 lit. a", "art. 24 pkt 19 lit. b", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 2 lit. a", "art. 26 pkt 2 lit. b", "art. 26 pkt 2 lit. c", "art. 26 pkt 2 lit. d", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 2", "ust. 2 pkt 1"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .art⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .art⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩]
  refs := []
  repealed := []
  artNums := [20, 21, 22, 23, 24, 25, 26, 27]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 183, 184]

/-- dubel: art. 27 pkt 2 -/
theorem dup_0 : own[183]! = own[185]! := by decide +kernel
/-- dubel: art. 27 pkt 3 -/
theorem dup_1 : own[184]! = own[186]! := by decide +kernel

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[183]! = own[185]! ∧ own[184]! = own[186]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1⟩

end PlLaw.Acts.DU_2024_859
