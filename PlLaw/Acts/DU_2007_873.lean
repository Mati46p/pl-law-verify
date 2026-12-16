import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/873: Ustawa z dnia 14 czerwca 2007 r. o zmianie ustawy o spółdzielniach mieszkaniowych oraz o zmianie niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2007_873
open PlLaw

def act : Act where
  eli := "DU/2007/873"
  title := "Ustawa z dnia 14 czerwca 2007 r. o zmianie ustawy o spółdzielniach mieszkaniowych oraz o zmianie niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 ust. 4", "art. 1 ust. 4 pkt 4", "art. 1 ust. 4 pkt 4 lit. a", "art. 1 ust. 4 pkt 4 lit. b", "art. 1 ust. 4 pkt 4 lit. c", "art. 1 ust. 4 pkt 4 lit. d", "art. 1 ust. 4 pkt 4 lit. e", "art. 1 ust. 4 pkt 4 lit. f", "art. 1 ust. 4 pkt 5", "art. 1 ust. 4 pkt 5 lit. a", "art. 1 ust. 4 pkt 5 lit. b", "art. 1 ust. 4 pkt 6", "art. 1 ust. 4 pkt 6 lit. a", "art. 1 ust. 4 pkt 6 lit. b", "art. 1 ust. 4 pkt 6 lit. c", "art. 1 ust. 4 pkt 7", "art. 1 ust. 4 pkt 7 lit. a", "art. 1 ust. 4 pkt 7 lit. b", "art. 1 ust. 4 pkt 7 lit. c", "art. 1 ust. 4 pkt 8", "art. 1 ust. 4 pkt 9", "art. 81", "art. 81 ust. 1", "art. 81 ust. 2", "art. 81 ust. 3", "art. 82", "art. 82 ust. 1", "art. 82 ust. 2", "art. 82 ust. 3", "art. 82 ust. 4", "art. 83", "art. 83 ust. 1", "art. 83 ust. 2", "art. 83 ust. 3", "art. 83 ust. 3 pkt 1", "art. 83 ust. 3 pkt 2", "art. 83 ust. 4", "art. 83 ust. 5", "art. 83 ust. 6", "art. 83 ust. 7", "art. 83 ust. 8", "art. 83 ust. 9", "art. 83 ust. 10", "art. 83 ust. 11", "art. 83 ust. 12", "art. 83 ust. 13", "art. 83 ust. 13 pkt 10", "art. 83 ust. 13 pkt 10 lit. a", "art. 83 ust. 13 pkt 10 lit. b", "art. 83 ust. 13 pkt 10 lit. c", "art. 83 ust. 13 pkt 11", "art. 83 ust. 13 pkt 11 lit. a", "art. 83 ust. 13 pkt 11 lit. b", "art. 83 ust. 13 pkt 1", "art. 83 ust. 13 pkt 2", "art. 83 ust. 14", "art. 83 ust. 14 pkt 12", "art. 83 ust. 14 pkt 13", "art. 83 ust. 14 pkt 13 lit. a", "art. 83 ust. 14 pkt 1", "art. 83 ust. 14 pkt 2", "art. 83 ust. 14 pkt 3", "art. 83 ust. 14 pkt 3 lit. b", "art. 83 ust. 14 pkt 3 lit. c", "art. 83 ust. 14 pkt 3 lit. d", "art. 83 ust. 14 pkt 14", "art. 83 ust. 14 pkt 15", "art. 83 ust. 14 pkt 15 lit. a", "art. 83 ust. 14 pkt 15 lit. b", "art. 83 ust. 14 pkt 15 lit. c", "art. 83 ust. 14 pkt 16", "art. 83 ust. 14 pkt 16 lit. a", "art. 83 ust. 14 pkt 16 lit. b", "art. 83 ust. 14 pkt 17", "art. 83 ust. 14 pkt 18", "art. 83 ust. 14 pkt 19", "art. 83 ust. 14 pkt 20", "art. 83 ust. 14 pkt 21", "art. 83 ust. 14 pkt 22", "art. 83 ust. 14 pkt 22 lit. a", "art. 83 ust. 14 pkt 22 lit. b", "art. 83 ust. 14 pkt 22 lit. c", "art. 83 ust. 14 pkt 23", "art. 83 ust. 14 pkt 24", "art. 83 ust. 14 pkt 24 lit. a", "art. 83 ust. 14 pkt 24 lit. b", "art. 83 ust. 14 pkt 25", "art. 83 ust. 14 pkt 26", "art. 83 ust. 14 pkt 27", "art. 83 ust. 14 pkt 28", "art. 83 ust. 14 pkt 29", "art. 83 ust. 14 pkt 29 lit. a", "art. 83 ust. 14 pkt 29 lit. b", "art. 83 ust. 14 pkt 30", "art. 83 ust. 14 pkt 31", "art. 83 ust. 14 pkt 32", "art. 83 ust. 14 pkt 32 lit. a", "art. 83 ust. 14 pkt 32 lit. b", "art. 83 ust. 14 pkt 33", "art. 83 ust. 14 pkt 33 lit. a", "art. 83 ust. 14 pkt 33 lit. b", "art. 83 ust. 14 pkt 33 lit. c", "art. 83 ust. 14 pkt 34", "art. 83 ust. 14 pkt 34 lit. a", "art. 83 ust. 14 pkt 34 lit. b", "art. 83 ust. 14 pkt 34 lit. c", "art. 83 ust. 14 pkt 35", "art. 83 ust. 14 pkt 36", "art. 83 ust. 14 pkt 37", "art. 83 ust. 14 pkt 38", "art. 83 ust. 14 pkt 39", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .art⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .art⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩]
  refs := [⟨127, 0⟩, ⟨142, 0⟩, ⟨144, 0⟩, ⟨59, 124⟩, ⟨51, 142⟩, ⟨55, 144⟩]
  repealed := [138]
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149]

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

end PlLaw.Acts.DU_2007_873
