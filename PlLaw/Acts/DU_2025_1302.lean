import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2025/1302: Ustawa z dnia 12 września 2025 r. o bonie ciepłowniczym oraz o zmianie niektórych ustaw w celu ograniczenia wysokości cen energii elektrycznej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2025_1302
open PlLaw

def act : Act where
  eli := "DU/2025/1302"
  title := "Ustawa z dnia 12 września 2025 r. o bonie ciepłowniczym oraz o zmianie niektórych ustaw w celu ograniczenia wysokości cen energii elektrycznej"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 3 pkt 1", "art. 2 ust. 3 pkt 2", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 6", "art. 2 ust. 7", "art. 2 ust. 8", "art. 2 ust. 9", "art. 2 ust. 9 pkt 1", "art. 2 ust. 9 pkt 2", "art. 2 ust. 9 pkt 2 lit. a", "art. 2 ust. 9 pkt 2 lit. b", "art. 2 ust. 9 pkt 3", "art. 2 ust. 10", "art. 2 ust. 10 pkt 1", "art. 2 ust. 10 pkt 1 lit. a", "art. 2 ust. 10 pkt 1 lit. b", "art. 2 ust. 10 pkt 1 lit. c", "art. 2 ust. 10 pkt 2", "art. 2 ust. 10 pkt 2 lit. a", "art. 2 ust. 10 pkt 2 lit. b", "art. 2 ust. 10 pkt 2 lit. c", "art. 2 ust. 11", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 2", "art. 3 ust. 2a", "art. 3 ust. 2a pkt 1", "art. 3 ust. 2a pkt 2", "art. 3 ust. 2b", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 6 pkt 1", "art. 3 ust. 6 pkt 1 lit. a", "art. 3 ust. 6 pkt 1 lit. b", "art. 3 ust. 6 pkt 1 lit. c", "art. 3 ust. 6 pkt 1 lit. d", "art. 3 ust. 6 pkt 1 lit. e", "art. 3 ust. 6 pkt 1 lit. f", "art. 3 ust. 6 pkt 1 lit. g", "art. 3 ust. 6 pkt 2", "art. 3 ust. 6 pkt 3", "art. 3 ust. 6 pkt 4", "art. 3 ust. 6 pkt 5", "art. 3 ust. 6 pkt 6", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 9", "art. 3 ust. 10", "art. 3 ust. 10 pkt 1", "art. 3 ust. 10 pkt 2", "art. 3 ust. 11", "art. 3 ust. 12", "art. 3 ust. 13", "art. 3 ust. 14", "art. 3 ust. 14 pkt 1", "art. 3 ust. 14 pkt 2", "art. 3 ust. 15", "art. 3 ust. 16", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 1 lit. a", "art. 4 ust. 2 pkt 1 lit. b", "art. 4 ust. 2 pkt 1 lit. c", "art. 4 ust. 2 pkt 1 lit. d", "art. 4 ust. 2 pkt 1 lit. e", "art. 4 ust. 2 pkt 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 8", "art. 4 ust. 9", "art. 4 ust. 9 pkt 1", "art. 4 ust. 9 pkt 2", "art. 4 ust. 9 pkt 3", "art. 4 ust. 9 pkt 4", "art. 4 ust. 10", "art. 4 ust. 11", "art. 4 ust. 12", "art. 4 ust. 12 pkt 1", "art. 4 ust. 12 pkt 2", "art. 4 ust. 13", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 4 pkt 1", "art. 5 ust. 4 pkt 2", "art. 5 ust. 4a", "art. 5 ust. 5", "art. 5 ust. 5 pkt 1", "art. 5 ust. 5 pkt 2", "art. 5 ust. 5a", "art. 5 ust. 6", "art. 5 ust. 7", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 3 pkt 1", "art. 6 ust. 3 pkt 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 1 lit. a", "art. 12 pkt 1 lit. b", "art. 12 pkt 1 lit. c", "art. 12 pkt 1 lit. d", "art. 12 pkt 2", "art. 12 pkt 2 lit. a", "art. 12 pkt 2 lit. b", "art. 13", "art. 14", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 3 lit. a", "art. 15 pkt 3 lit. b", "art. 15 pkt 3 lit. c", "art. 15 pkt 3 lit. d", "art. 15 pkt 4", "art. 15 pkt 5", "art. 15 pkt 6", "art. 15 pkt 6 lit. a", "art. 15 pkt 6 lit. b", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 3 pkt 1", "art. 16 ust. 3 pkt 2", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 1 pkt 3", "art. 19 ust. 1 pkt 4", "art. 19 ust. 1 pkt 5", "art. 19 ust. 1 pkt 6", "art. 19 ust. 1 pkt 7", "art. 19 ust. 1 pkt 8", "art. 19 ust. 1 pkt 9", "art. 19 ust. 1 pkt 10", "art. 19 ust. 2", "art. 19 ust. 3", "art. 20"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩]
  refs := [⟨166, 1⟩, ⟨50, 18⟩, ⟨102, 18⟩, ⟨60, 19⟩, ⟨112, 19⟩, ⟨115, 19⟩, ⟨113, 23⟩, ⟨116, 23⟩, ⟨69, 50⟩, ⟨110, 97⟩, ⟨111, 97⟩, ⟨114, 97⟩, ⟨153, 128⟩, ⟨154, 128⟩, ⟨155, 128⟩, ⟨156, 128⟩, ⟨156, 128⟩, ⟨156, 128⟩, ⟨156, 128⟩, ⟨156, 128⟩, ⟨160, 139⟩, ⟨160, 139⟩, ⟨162, 139⟩, ⟨162, 139⟩, ⟨163, 139⟩, ⟨164, 139⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179]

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

end PlLaw.Acts.DU_2025_1302
