import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2024/859: Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2024_859
open PlLaw

def act : Act where
  eli := "DU/2024/859"
  title := "Ustawa z dnia 23 maja 2024 r. o bonie energetycznym oraz o zmianie niektórych ustaw w celu ograniczenia cen energii elektrycznej, gazu ziemnego i ciepła systemowego"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 6", "art. 2 ust. 6 pkt 1", "art. 2 ust. 6 pkt 2", "art. 2 ust. 6 pkt 2 lit. a", "art. 2 ust. 6 pkt 2 lit. b", "art. 2 ust. 6 pkt 3", "art. 2 ust. 7", "art. 2 ust. 7 pkt 1", "art. 2 ust. 7 pkt 2", "art. 2 ust. 7 pkt 3", "art. 2 ust. 7 pkt 4", "art. 2 ust. 8", "art. 2 ust. 8 pkt 1", "art. 2 ust. 8 pkt 2", "art. 2 ust. 8 pkt 3", "art. 2 ust. 8 pkt 4", "art. 2 ust. 9", "art. 2 ust. 10", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 5 pkt 1", "art. 3 ust. 5 pkt 1 lit. a", "art. 3 ust. 5 pkt 1 lit. b", "art. 3 ust. 5 pkt 1 lit. c", "art. 3 ust. 5 pkt 1 lit. d", "art. 3 ust. 5 pkt 1 lit. e", "art. 3 ust. 5 pkt 1 lit. f", "art. 3 ust. 5 pkt 1 lit. g", "art. 3 ust. 5 pkt 2", "art. 3 ust. 5 pkt 3", "art. 3 ust. 5 pkt 4", "art. 3 ust. 5 pkt 5", "art. 3 ust. 5 pkt 6", "art. 3 ust. 5 pkt 7", "art. 3 ust. 6", "art. 3 ust. 7", "art. 3 ust. 8", "art. 3 ust. 9", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 2 lit. a", "art. 4 ust. 2 pkt 2 lit. b", "art. 4 ust. 2 pkt 2 lit. c", "art. 4 ust. 2 pkt 2 lit. d", "art. 4 ust. 2 pkt 2 lit. e", "art. 4 ust. 2 pkt 3", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 4 ust. 8", "art. 4 ust. 9", "art. 4 ust. 9 pkt 1", "art. 4 ust. 9 pkt 2", "art. 4 ust. 9 pkt 3", "art. 4 ust. 9 pkt 4", "art. 4 ust. 10", "art. 4 ust. 11", "art. 4 ust. 12", "art. 4 ust. 12 pkt 1", "art. 4 ust. 12 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 6", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 33", "art. 34", "art. 34 ust. 1", "art. 34 ust. 1 pkt 1", "art. 34 ust. 1 pkt 2", "art. 34 ust. 1 pkt 3", "art. 34 ust. 1 pkt 4", "art. 34 ust. 2", "art. 35", "art. 36", "art. 37", "art. 37 ust. 1", "art. 37 ust. 1 pkt 1", "art. 37 ust. 1 pkt 2", "art. 37 ust. 1 pkt 3", "art. 37 ust. 2", "art. 37 ust. 3", "art. 37 ust. 4", "art. 37 ust. 5", "art. 37 ust. 6", "art. 37 ust. 7", "art. 37 ust. 8", "art. 37 ust. 8a", "art. 37 ust. 9", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 38 ust. 2 pkt 1", "art. 38 ust. 2 pkt 2", "art. 38 ust. 2 pkt 3", "art. 38 ust. 3", "art. 38 ust. 4", "art. 38 ust. 5", "art. 38 ust. 5a", "art. 38 ust. 6", "art. 38 ust. 7", "art. 38 ust. 7a", "art. 38 ust. 8", "art. 38^1", "art. 38^1 pkt 1", "art. 38^1 pkt 2", "art. 38a", "art. 38a ust. 1", "art. 38a ust. 1 pkt 1", "art. 38a ust. 1 pkt 1 lit. a", "art. 38a ust. 1 pkt 1 lit. b", "art. 38a ust. 1 pkt 1 lit. c", "art. 38a ust. 1 pkt 1 lit. d", "art. 38a ust. 1 pkt 1 lit. e", "art. 38a ust. 1 pkt 1 lit. f", "art. 38a ust. 1 pkt 1 lit. g", "art. 38a ust. 1 pkt 2", "art. 38a ust. 1 pkt 3", "art. 38a ust. 1 pkt 3 lit. a", "art. 38a ust. 1 pkt 3 lit. b", "art. 38a ust. 1 pkt 4", "art. 38a ust. 1 pkt 4 lit. a", "art. 38a ust. 1 pkt 4 lit. b", "art. 38a ust. 1 pkt 4 lit. c", "art. 38a ust. 2", "art. 38a ust. 3", "art. 38a ust. 4", "art. 38a ust. 4 pkt 1", "art. 38a ust. 4 pkt 2", "art. 38a ust. 5", "art. 38a ust. 6", "art. 38a ust. 7", "art. 38a ust. 8", "art. 38a ust. 8 pkt 1", "art. 38a ust. 8 pkt 2", "art. 39", "art. 40", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 1 pkt 1", "art. 42 ust. 1 pkt 2", "art. 42 ust. 1 pkt 3", "art. 42 ust. 1 pkt 4", "art. 42 ust. 1 pkt 5", "art. 42 ust. 1 pkt 6", "art. 42 ust. 1 pkt 7", "art. 42 ust. 1 pkt 8", "art. 42 ust. 1 pkt 9", "art. 42 ust. 1 pkt 10", "art. 42 ust. 1 pkt 11", "art. 42 ust. 2", "art. 42 ust. 3", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .art⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .art⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .art⟩, ⟨168, .ust⟩, ⟨169, .pkt⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩]
  refs := [⟨200, 1⟩, ⟨40, 18⟩, ⟨84, 78⟩, ⟨85, 78⟩, ⟨86, 78⟩, ⟨215, 93⟩, ⟨216, 93⟩, ⟨120, 96⟩, ⟨128, 99⟩, ⟨114, 103⟩, ⟨114, 103⟩, ⟨115, 103⟩, ⟨116, 103⟩, ⟨198, 103⟩, ⟨198, 103⟩, ⟨215, 103⟩, ⟨118, 104⟩, ⟨118, 104⟩, ⟨134, 104⟩, ⟨119, 105⟩, ⟨119, 105⟩, ⟨134, 105⟩, ⟨134, 105⟩, ⟨135, 105⟩, ⟨135, 105⟩, ⟨141, 105⟩, ⟨144, 105⟩, ⟨145, 105⟩, ⟨149, 105⟩, ⟨149, 105⟩, ⟨158, 105⟩, ⟨163, 105⟩, ⟨196, 105⟩, ⟨196, 105⟩, ⟨196, 105⟩, ⟨126, 106⟩, ⟨126, 106⟩, ⟨197, 106⟩, ⟨197, 106⟩, ⟨197, 106⟩, ⟨215, 113⟩, ⟨215, 127⟩, ⟨215, 134⟩, ⟨165, 137⟩, ⟨177, 137⟩, ⟨193, 137⟩, ⟨165, 145⟩, ⟨191, 145⟩, ⟨166, 151⟩, ⟨177, 151⟩, ⟨193, 151⟩, ⟨182, 153⟩, ⟨166, 159⟩, ⟨191, 159⟩, ⟨191, 164⟩, ⟨215, 196⟩, ⟨215, 197⟩, ⟨215, 198⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216]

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

end PlLaw.Acts.DU_2024_859
