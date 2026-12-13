import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1387: Ustawa z dnia 8 listopada 2013 r. o zmianie ustawy o podatku dochodowym od osób prawnych, ustawy o podatku dochodowym od osób fizycznych oraz ustawy o podatku tonażowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2013-11-08), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2013_1387
open PlLaw

def act : Act where
  eli := "DU/2013/1387"
  title := "Ustawa z dnia 8 listopada 2013 r. o zmianie ustawy o podatku dochodowym od osób prawnych, ustawy o podatku dochodowym od osób fizycznych oraz ustawy o podatku tonażowym"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 6 lit. e", "art. 1 pkt 6 lit. f", "art. 1 pkt 6 lit. g", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 7 lit. d", "art. 1 pkt 7 lit. e", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 2", "art. 2 pkt 1", "art. 2 pkt 1 lit. a", "art. 2 pkt 1 lit. b", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 6 lit. a", "art. 2 pkt 6 lit. b", "art. 2 pkt 6 lit. c", "art. 2 pkt 7", "art. 2 pkt 7 lit. a", "art. 2 pkt 7 lit. b", "art. 2 pkt 8", "art. 2 pkt 8 lit. a", "art. 2 pkt 8 lit. b", "art. 2 pkt 8 lit. c", "art. 2 pkt 9", "art. 2 pkt 9 lit. a", "art. 2 pkt 9 lit. b", "art. 2 pkt 9 lit. c", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 11 lit. a", "art. 2 pkt 11 lit. b", "art. 2 pkt 12", "art. 2 pkt 12 lit. a", "art. 2 pkt 12 lit. b", "art. 2 pkt 12 lit. c", "art. 2 pkt 12 lit. d", "art. 2 pkt 12 lit. e", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 14 lit. a", "art. 2 pkt 14 lit. b", "art. 2 pkt 14 lit. c", "art. 2 pkt 14 lit. d", "art. 2 pkt 14 lit. e", "art. 2 pkt 14 lit. f", "art. 2 pkt 15", "art. 2 pkt 15 lit. a", "art. 2 pkt 15 lit. b", "art. 2 pkt 15 lit. c", "art. 2 pkt 16", "art. 2 pkt 16 lit. a", "art. 2 pkt 16 lit. b", "art. 2 pkt 16 lit. c", "art. 2 pkt 16 lit. d", "art. 2 pkt 17", "art. 2 pkt 17 lit. a", "art. 2 pkt 17 lit. b", "art. 2 pkt 18", "art. 2 pkt 18 lit. a", "art. 2 pkt 18 lit. b", "art. 2 pkt 18 lit. c", "art. 2 pkt 19", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1 pkt 5", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 10", "art. 11"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .art⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩]
  refs := [⟨129, 0⟩, ⟨144, 0⟩, ⟨152, 0⟩, ⟨130, 58⟩, ⟨130, 58⟩, ⟨131, 58⟩, ⟨132, 58⟩, ⟨140, 58⟩, ⟨150, 58⟩, ⟨151, 58⟩, ⟨124, 134⟩, ⟨147, 141⟩, ⟨147, 146⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153]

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

end PlLaw.Acts.DU_2013_1387
