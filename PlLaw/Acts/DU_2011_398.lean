import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2011/398: Ustawa z dnia 25 marca 2011 r. o zmianie niektórych ustaw związanych z funkcjonowaniem systemu ubezpieczeń społecznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2011_398
open PlLaw

def act : Act where
  eli := "DU/2011/398"
  title := "Ustawa z dnia 25 marca 2011 r. o zmianie niektórych ustaw związanych z funkcjonowaniem systemu ubezpieczeń społecznych"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 3 pkt 4 lit. c", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 6", "art. 3 pkt 6 lit. a", "art. 3 pkt 6 lit. b", "art. 3 pkt 6 lit. c", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 4 pkt 2 lit. a", "art. 4 pkt 2 lit. b", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 4 pkt 10", "art. 4 pkt 11", "art. 4 pkt 12", "art. 4 pkt 13", "art. 4 pkt 13 lit. a", "art. 4 pkt 13 lit. b", "art. 4 pkt 13 lit. c", "art. 4 pkt 14", "art. 4 pkt 15", "art. 4 pkt 16", "art. 4 pkt 17", "art. 4 pkt 18", "art. 4 pkt 18 lit. a", "art. 4 pkt 18 lit. b", "art. 4 pkt 18 lit. c", "art. 4 pkt 19", "art. 4 pkt 20", "art. 4 pkt 21", "art. 4 pkt 22", "art. 4 pkt 23", "art. 4 pkt 24", "art. 4 pkt 25", "art. 4 pkt 26", "art. 4 pkt 26 lit. a", "art. 4 pkt 26 lit. b", "art. 4 pkt 27", "art. 4 pkt 28", "art. 4 pkt 29", "art. 4 pkt 29 lit. a", "art. 4 pkt 29 lit. b", "art. 4 pkt 30", "art. 4 pkt 31", "art. 4 pkt 32", "art. 4 pkt 33", "art. 4 pkt 34", "art. 4 pkt 34 lit. a", "art. 4 pkt 34 lit. b", "art. 4 pkt 34 lit. c", "art. 4 pkt 35", "art. 4 pkt 36", "art. 4 pkt 37", "art. 4 pkt 38", "art. 4 pkt 39", "art. 4 pkt 40", "art. 4 pkt 41", "art. 4 pkt 41 lit. a", "art. 4 pkt 41 lit. b", "art. 4 pkt 42", "art. 4 pkt 43", "art. 4 pkt 44", "art. 4 pkt 45", "art. 4 pkt 46", "art. 4 pkt 47", "art. 4 pkt 48", "art. 4 pkt 49", "art. 4 pkt 50", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 7 pkt 2 lit. c", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 5 lit. a", "art. 7 pkt 5 lit. b", "art. 7 pkt 5 lit. c", "art. 7 pkt 5 lit. d", "art. 7 pkt 6", "art. 7 pkt 7", "art. 7 pkt 7 lit. a", "art. 7 pkt 7 lit. b", "art. 7 pkt 7 lit. c", "art. 7 pkt 8", "art. 7 pkt 9", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 8 pkt 4", "art. 8 pkt 5", "art. 8 pkt 6", "art. 8 pkt 7", "art. 8 pkt 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 3 lit. a", "art. 12 pkt 3 lit. b", "art. 12 pkt 3 lit. c", "art. 12 pkt 3 lit. d", "art. 12 pkt 3 lit. e", "art. 12 pkt 3 lit. f", "art. 12 pkt 4", "art. 12 pkt 5", "art. 12 pkt 6", "art. 12 pkt 7", "art. 12 pkt 8", "art. 12 pkt 9", "art. 12 pkt 10", "art. 12 pkt 11", "art. 12 pkt 12", "art. 12 pkt 13", "art. 12 pkt 14", "art. 12 pkt 15", "art. 12 pkt 16", "art. 12 pkt 17", "art. 12 pkt 18", "art. 12 pkt 18 lit. a", "art. 12 pkt 18 lit. b", "art. 12 pkt 19", "art. 12 pkt 20", "art. 12 pkt 21", "art. 12 pkt 22", "art. 12 pkt 22 lit. a", "art. 12 pkt 22 lit. b", "art. 12 pkt 22 lit. c", "art. 12 pkt 22 lit. d", "art. 12 pkt 23", "art. 12 pkt 24", "art. 13", "art. 13 pkt 1", "art. 13 pkt 1 lit. a", "art. 13 pkt 1 lit. b", "art. 13 pkt 1 lit. c", "art. 13 pkt 2", "art. 13 pkt 2 lit. a", "art. 13 pkt 2 lit. b", "art. 14", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 17 pkt 4 lit. a", "art. 17 pkt 4 lit. b", "art. 17 pkt 5", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 18 pkt 3 lit. a", "art. 18 pkt 3 lit. b", "art. 18 pkt 4", "art. 18 pkt 5", "art. 18 pkt 5 lit. a", "art. 18 pkt 5 lit. b", "art. 18 pkt 6", "art. 18 pkt 7", "art. 18 pkt 8", "art. 18 pkt 9", "art. 18 pkt 9 lit. a", "art. 18 pkt 9 lit. b", "art. 18 pkt 10", "art. 18 pkt 11", "art. 18 pkt 12", "art. 18 pkt 13", "art. 18 pkt 14", "art. 18 pkt 15", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 27", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29 ust. 4", "art. 29 ust. 5", "art. 30", "art. 30 pkt 1", "art. 30 pkt 2", "art. 31", "art. 31 ust. 1", "art. 31 ust. 2", "art. 31 ust. 3", "art. 31 ust. 4", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .art⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .art⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .art⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .pkt⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .art⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .art⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .art⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .ust⟩, ⟨237, .art⟩, ⟨238, .pkt⟩, ⟨239, .pkt⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .art⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .art⟩]
  refs := [⟨242, 4⟩, ⟨244, 4⟩, ⟨234, 24⟩, ⟨248, 25⟩, ⟨248, 94⟩, ⟨248, 95⟩, ⟨221, 98⟩, ⟨222, 98⟩, ⟨222, 98⟩, ⟨225, 98⟩, ⟨226, 98⟩, ⟨227, 98⟩, ⟨228, 98⟩, ⟨229, 98⟩, ⟨238, 127⟩, ⟨248, 132⟩, ⟨248, 169⟩, ⟨248, 178⟩, ⟨248, 181⟩, ⟨229, 190⟩, ⟨239, 190⟩, ⟨248, 240⟩]
  repealed := [218, 219]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248]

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

end PlLaw.Acts.DU_2011_398
