import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/1347: Ustawa z dnia 4 września 2026 r. o zmianie ustawy o odnawialnych źródłach energii oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (ocr_uklad, wersja 2026-09-04), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2026_1347
open PlLaw

def act : Act where
  eli := "DU/2026/1347"
  title := "Ustawa z dnia 4 września 2026 r. o zmianie ustawy o odnawialnych źródłach energii oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 1 lit. e", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 15 lit. c", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 21 lit. a", "art. 1 pkt 21 lit. b", "art. 1 pkt 21 lit. c", "art. 1 pkt 21 lit. d", "art. 1 pkt 21 lit. e", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 28 lit. c", "art. 1 pkt 28 lit. d", "art. 1 pkt 28 lit. e", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 33 lit. a", "art. 1 pkt 33 lit. b", "art. 1 pkt 34", "art. 1 pkt 34 lit. a", "art. 1 pkt 34 lit. b", "art. 1 pkt 35", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 38 lit. a", "art. 1 pkt 38 lit. b", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 40 lit. a", "art. 1 pkt 40 lit. b", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 1 lit. c", "art. 4 pkt 1 lit. d", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 4", "art. 8", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 11", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 5", "art. 20 ust. 6", "art. 20 ust. 7", "art. 20 ust. 7 pkt 1", "art. 20 ust. 7 pkt 2", "art. 20 ust. 7 pkt 3", "art. 20 ust. 8", "art. 20 ust. 9", "art. 20 ust. 10", "art. 20 ust. 10 pkt 1", "art. 20 ust. 10 pkt 1 lit. a", "art. 20 ust. 10 pkt 1 lit. b", "art. 20 ust. 10 pkt 2", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 39 pkt 1", "art. 39 pkt 2", "art. 40", "art. 40 ust. 1", "art. 40 ust. 1 pkt 1", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 41 pkt 3", "art. 41 pkt 4", "art. 41 pkt 5"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .art⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .pkt⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩]
  refs := [⟨116, 0⟩, ⟨116, 0⟩, ⟨116, 0⟩, ⟨118, 0⟩, ⟨118, 0⟩, ⟨118, 0⟩, ⟨119, 0⟩, ⟨119, 0⟩, ⟨120, 0⟩, ⟨121, 0⟩, ⟨124, 0⟩, ⟨124, 0⟩, ⟨125, 0⟩, ⟨125, 0⟩, ⟨127, 0⟩, ⟨127, 0⟩, ⟨128, 0⟩, ⟨128, 0⟩, ⟨129, 0⟩, ⟨130, 0⟩, ⟨130, 0⟩, ⟨131, 0⟩, ⟨135, 0⟩, ⟨136, 0⟩, ⟨142, 0⟩, ⟨144, 0⟩, ⟨145, 0⟩, ⟨146, 0⟩, ⟨148, 0⟩, ⟨149, 0⟩, ⟨150, 0⟩, ⟨151, 0⟩, ⟨152, 0⟩, ⟨153, 0⟩, ⟨153, 0⟩, ⟨154, 0⟩, ⟨154, 0⟩, ⟨155, 0⟩, ⟨155, 0⟩, ⟨158, 0⟩, ⟨173, 0⟩, ⟨175, 0⟩, ⟨176, 0⟩, ⟨184, 37⟩, ⟨187, 82⟩, ⟨187, 84⟩, ⟨159, 88⟩, ⟨188, 88⟩, ⟨160, 89⟩, ⟨161, 89⟩, ⟨162, 89⟩, ⟨162, 89⟩, ⟨163, 89⟩, ⟨165, 89⟩, ⟨165, 89⟩, ⟨165, 89⟩, ⟨168, 89⟩, ⟨169, 89⟩, ⟨170, 89⟩, ⟨170, 89⟩, ⟨171, 89⟩, ⟨171, 89⟩, ⟨171, 89⟩, ⟨172, 89⟩, ⟨184, 103⟩, ⟨185, 105⟩, ⟨185, 106⟩, ⟨185, 113⟩, ⟨184, 118⟩, ⟨186, 152⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188]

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

end PlLaw.Acts.DU_2026_1347
