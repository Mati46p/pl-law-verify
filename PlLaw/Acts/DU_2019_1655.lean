import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2019/1655: Ustawa z dnia 19 lipca 2019 r. o zmianie ustawy - Kodeks spółek handlowych oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2019_1655
open PlLaw

def act : Act where
  eli := "DU/2019/1655"
  title := "Ustawa z dnia 19 lipca 2019 r. o zmianie ustawy - Kodeks spółek handlowych oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 2", "art. 5 pkt 2 lit. a", "art. 5 pkt 2 lit. b", "art. 5 pkt 3", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 3", "art. 6 pkt 4", "art. 6 pkt 4 lit. a", "art. 6 pkt 4 lit. b", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 1 lit. a", "art. 8 pkt 1 lit. b", "art. 8 pkt 2", "art. 8 pkt 2 lit. a", "art. 8 pkt 2 lit. b", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 8 pkt 7", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 1 lit. a", "art. 23 pkt 1 lit. b", "art. 23 pkt 1 lit. c", "art. 23 pkt 2", "art. 23 pkt 2 lit. a", "art. 23 pkt 2 lit. b", "art. 23 pkt 3", "art. 23 pkt 4", "art. 23 pkt 4 lit. a", "art. 23 pkt 4 lit. b", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 25 pkt 4", "art. 25 pkt 5", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 27", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 30", "art. 30 pkt 1", "art. 30 pkt 1 lit. a", "art. 30 pkt 1 lit. b", "art. 30 pkt 1 lit. c", "art. 30 pkt 2", "art. 30 pkt 3", "art. 30 pkt 4", "art. 30 pkt 5", "art. 30 pkt 6", "art. 30 pkt 7", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 1 lit. a", "art. 32 pkt 1 lit. b", "art. 32 pkt 2", "art. 33", "art. 34", "art. 35", "art. 35 ust. 1", "art. 35 ust. 1 pkt 1", "art. 35 ust. 1 pkt 2", "art. 35 ust. 1 pkt 3", "art. 35 ust. 1 pkt 4", "art. 35 ust. 1 pkt 5", "art. 35 ust. 1 pkt 6", "art. 35 ust. 1 pkt 7", "art. 35 ust. 1 pkt 8", "art. 35 ust. 1 pkt 9", "art. 35 ust. 1 pkt 10", "art. 35 ust. 2", "art. 35 ust. 3", "art. 35 ust. 4", "art. 36", "art. 36 pkt 2", "art. 36 pkt 3", "art. 36 pkt 4", "art. 36 pkt 5", "art. 36 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .pkt⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .art⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .art⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .art⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩]
  refs := []
  repealed := [43, 99, 102, 108, 151, 153, 156]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187]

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

end PlLaw.Acts.DU_2019_1655
