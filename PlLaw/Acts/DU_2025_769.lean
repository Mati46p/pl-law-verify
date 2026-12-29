import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/769: Ustawa z dnia 21 maja 2025 r. o zmianie niektórych ustaw w celu deregulacji prawa gospodarczego i administracyjnego oraz doskonalenia zasad opracowywania prawa gospodarczego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-05-21), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2025_769
open PlLaw

def act : Act where
  eli := "DU/2025/769"
  title := "Ustawa z dnia 21 maja 2025 r. o zmianie niektórych ustaw w celu deregulacji prawa gospodarczego i administracyjnego oraz doskonalenia zasad opracowywania prawa gospodarczego"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 12 lit. a", "art. 1 pkt 12 lit. b", "art. 1 pkt 13", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 1 lit. d", "art. 5 pkt 2", "art. 6", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 4", "art. 15 pkt 5", "art. 15 pkt 6", "art. 15 pkt 7", "art. 15 pkt 8", "art. 15 pkt 9", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 20 pkt 3", "art. 20 pkt 4", "art. 20 pkt 5", "art. 20 pkt 6", "art. 21", "art. 22", "art. 23", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 4 lit. a", "art. 24 pkt 4 lit. b", "art. 24 pkt 4 lit. c", "art. 24 pkt 4 lit. d", "art. 24 pkt 5", "art. 24 pkt 5 lit. a", "art. 24 pkt 5 lit. b", "art. 24 pkt 6", "art. 24 pkt 6 lit. a", "art. 24 pkt 6 lit. b", "art. 24 pkt 7", "art. 24 pkt 8", "art. 24 pkt 8 lit. a", "art. 24 pkt 8 lit. b", "art. 24 pkt 8 lit. c", "art. 24 pkt 9", "art. 24 pkt 10", "art. 24 pkt 10 lit. a", "art. 24 pkt 10 lit. b", "art. 24 pkt 11", "art. 24 pkt 12", "art. 24 pkt 13", "art. 25", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 28", "art. 28 pkt 1", "art. 28 pkt 2", "art. 28 pkt 3", "art. 28 pkt 4", "art. 28 pkt 5", "art. 28 pkt 6", "art. 28 pkt 7", "art. 28 pkt 8", "art. 28 pkt 9", "art. 28 pkt 10", "art. 28 pkt 11", "art. 28 pkt 12", "art. 28 pkt 12 lit. a", "art. 28 pkt 12 lit. b", "art. 28 pkt 12 lit. c", "art. 28 pkt 13", "art. 28 pkt 14", "art. 28 pkt 15", "art. 28 pkt 16", "art. 28 pkt 16 lit. a", "art. 28 pkt 16 lit. b", "art. 28 pkt 17", "art. 29", "art. 30", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 2 pkt 1", "art. 31 ust. 2 pkt 2", "art. 31 ust. 2 pkt 3", "art. 31 ust. 2 pkt 4", "art. 31 ust. 2 pkt 5", "art. 31 ust. 2 pkt 6", "art. 31 ust. 2 pkt 7", "art. 31 ust. 2 pkt 8", "art. 31 ust. 2 pkt 9", "art. 31 ust. 2 pkt 10", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 38", "art. 39", "art. 40", "art. 40 ust. 1", "art. 40 ust. 2", "art. 40 ust. 3", "art. 40 ust. 4", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 42", "art. 43", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44 ust. 2 pkt 1", "art. 44 ust. 2 pkt 2", "art. 44 ust. 3", "art. 45", "art. 46", "art. 47", "art. 47 ust. 1", "art. 47 ust. 1 pkt 1", "art. 47 ust. 1 pkt 2", "art. 47 ust. 1 pkt 3", "art. 47 ust. 1 pkt 4", "art. 47 ust. 1 pkt 5", "art. 47 ust. 1 pkt 6", "art. 47 ust. 1 pkt 7", "art. 47 ust. 1 pkt 8", "art. 47 ust. 1 pkt 9", "art. 47 ust. 1 pkt 10", "art. 47 ust. 1 pkt 11", "art. 47 ust. 2", "art. 47 ust. 3", "art. 47 ust. 4", "art. 48", "art. 48 pkt 1", "art. 48 pkt 2", "art. 48 pkt 3", "art. 48 pkt 4", "art. 48 pkt 5", "art. 48 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .art⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩]
  refs := [⟨144, 0⟩, ⟨144, 0⟩, ⟨156, 23⟩, ⟨146, 27⟩, ⟨157, 30⟩, ⟨201, 38⟩, ⟨159, 39⟩, ⟨147, 44⟩, ⟨148, 45⟩, ⟨161, 45⟩, ⟨162, 45⟩, ⟨163, 45⟩, ⟨163, 45⟩, ⟨164, 50⟩, ⟨164, 50⟩, ⟨201, 50⟩, ⟨149, 53⟩, ⟨150, 54⟩, ⟨151, 55⟩, ⟨152, 60⟩, ⟨153, 71⟩, ⟨201, 72⟩, ⟨154, 74⟩, ⟨201, 82⟩, ⟨159, 84⟩, ⟨167, 84⟩, ⟨168, 84⟩, ⟨169, 84⟩, ⟨170, 84⟩, ⟨172, 84⟩, ⟨173, 84⟩, ⟨174, 84⟩, ⟨183, 84⟩, ⟨201, 88⟩, ⟨175, 112⟩, ⟨177, 118⟩, ⟨178, 118⟩, ⟨179, 118⟩, ⟨180, 118⟩, ⟨180, 118⟩, ⟨181, 118⟩, ⟨185, 118⟩, ⟨202, 118⟩, ⟨182, 141⟩, ⟨155, 142⟩, ⟨201, 164⟩, ⟨152, 165⟩, ⟨201, 167⟩, ⟨202, 176⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206]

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

end PlLaw.Acts.DU_2025_769
