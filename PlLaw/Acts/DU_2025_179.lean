import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/179: Ustawa z dnia 24 stycznia 2025 r. o zmianie ustawy - Prawo lotnicze oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-01-24), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2025_179
open PlLaw

def act : Act where
  eli := "DU/2025/179"
  title := "Ustawa z dnia 24 stycznia 2025 r. o zmianie ustawy - Prawo lotnicze oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 2 lit. d", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 7 lit. d", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 16 lit. c", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 ust. 11", "art. 1 ust. 12", "art. 1 ust. 13", "art. 1 ust. 14", "art. 1 ust. 15", "art. 1 ust. 16", "art. 1 ust. 17", "art. 1 ust. 18", "art. 1 ust. 19", "art. 1 ust. 20", "art. 1 ust. 21", "art. 1 ust. 1", "art. 1 ust. 44", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1 ust. 4", "art. 1 ust. 5", "art. 1 ust. 6", "art. 1 ust. 45", "art. 1 ust. 46", "art. 1 ust. 47", "art. 1 ust. 48", "art. 1 ust. 49", "art. 1 ust. 50", "art. 1 ust. 7", "art. 1 ust. 7 pkt 30", "art. 2", "art. 3", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 10 pkt 4", "art. 11", "art. 12", "art. 12 pkt 1", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 1 pkt 1", "art. 3b ust. 1 pkt 2", "art. 3b ust. 2", "art. 3b ust. 3", "art. 3b ust. 3 pkt 1", "art. 3b ust. 3 pkt 2", "art. 3b ust. 3 pkt 3", "art. 3b ust. 3 pkt 4", "art. 3b ust. 3 pkt 5", "art. 3b ust. 3 pkt 6", "art. 3b ust. 4", "art. 3c", "art. 3c ust. 1", "art. 3c ust. 2", "art. 3c ust. 3", "art. 3c ust. 3 pkt 1", "art. 3c ust. 3 pkt 2", "art. 3c ust. 3 pkt 3", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 1 lit. a", "art. 14 pkt 1 lit. b", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 5 lit. a", "art. 14 pkt 5 lit. b", "art. 14 pkt 6", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 2 lit. a", "art. 15 pkt 2 lit. b", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 1 pkt 1", "art. 21 ust. 1 pkt 1 lit. a", "art. 21 ust. 1 pkt 1 lit. b", "art. 21 ust. 1 pkt 1 lit. c", "art. 21 ust. 1 pkt 2", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 26 ust. 3 pkt 1", "art. 26 ust. 3 pkt 1 lit. a", "art. 26 ust. 3 pkt 1 lit. b", "art. 26 ust. 3 pkt 1 lit. c", "art. 26 ust. 3 pkt 2", "art. 27", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 2 pkt 1", "art. 33 ust. 2 pkt 2", "art. 33 ust. 2 pkt 3", "art. 33 ust. 3", "art. 33 ust. 3 pkt 1", "art. 33 ust. 3 pkt 2", "art. 33 ust. 3 pkt 3", "art. 33 ust. 4", "art. 33 ust. 4 pkt 1", "art. 33 ust. 4 pkt 2", "art. 33 ust. 4 pkt 3", "art. 33 ust. 4 pkt 4", "art. 33 ust. 4 pkt 5", "art. 33 ust. 4 pkt 6", "art. 33 ust. 4 pkt 7", "art. 33 ust. 4 pkt 8", "art. 33 ust. 4 pkt 9", "art. 33 ust. 4 pkt 10", "art. 33 ust. 4 pkt 11", "art. 33 ust. 4 pkt 12", "art. 33 ust. 4 pkt 13", "art. 33 ust. 4 pkt 14"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .art⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .art⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .pkt⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩]
  refs := [⟨146, 0⟩, ⟨150, 0⟩, ⟨151, 0⟩, ⟨152, 0⟩, ⟨153, 0⟩, ⟨154, 0⟩, ⟨154, 0⟩, ⟨156, 0⟩, ⟨157, 0⟩, ⟨158, 0⟩, ⟨161, 0⟩, ⟨162, 0⟩, ⟨162, 0⟩, ⟨169, 0⟩, ⟨171, 0⟩, ⟨171, 0⟩, ⟨172, 0⟩, ⟨173, 0⟩, ⟨177, 0⟩, ⟨178, 0⟩, ⟨180, 12⟩, ⟨181, 46⟩, ⟨180, 88⟩, ⟨180, 146⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205]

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

end PlLaw.Acts.DU_2025_179
