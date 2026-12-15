import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/717: Ustawa z dnia 28 sierpnia 1998 r. o zmianie ustawy - Kodeks wykroczeń, ustawy - Kodeks postępowania w sprawach o wykroczenia, ustawy o ustroju kolegiów do spraw wykroczeń, ustawy - Kodeks pracy i niektórych innych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1998_717
open PlLaw

def act : Act where
  eli := "DU/1998/717"
  title := "Ustawa z dnia 28 sierpnia 1998 r. o zmianie ustawy - Kodeks wykroczeń, ustawy - Kodeks postępowania w sprawach o wykroczenia, ustawy o ustroju kolegiów do spraw wykroczeń, ustawy - Kodeks pracy i niektórych innych ustaw."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 19 lit. c", "art. 1 pkt 19 lit. d", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 35 lit. c", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 39 lit. a", "art. 1 pkt 39 lit. b", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 45 lit. a", "art. 1 pkt 45 lit. b", "art. 1 pkt 46", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 49", "art. 1 pkt 50", "art. 1 pkt 50 lit. a", "art. 1 pkt 50 lit. b", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 55 lit. a", "art. 1 pkt 55 lit. b", "art. 1 pkt 56", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 59", "art. 1 pkt 60", "art. 1 pkt 61", "art. 1 pkt 62", "art. 1 pkt 63", "art. 1 pkt 64", "art. 1 pkt 65", "art. 1 pkt 66", "art. 1 pkt 66 lit. a", "art. 1 pkt 66 lit. b", "art. 1 pkt 67", "art. 1 pkt 68", "art. 1 pkt 69", "art. 1 pkt 70", "art. 1 pkt 71", "art. 1 pkt 72", "art. 1 pkt 73", "art. 1 pkt 74", "art. 1 pkt 75", "art. 1 pkt 76", "art. 1 pkt 77", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 10 lit. a", "art. 2 pkt 10 lit. b", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 14", "art. 2 pkt 14 lit. a", "art. 2 pkt 14 lit. b", "art. 2 pkt 15", "art. 2 pkt 15 lit. a", "art. 2 pkt 15 lit. b", "art. 2 pkt 15 lit. c", "art. 2 pkt 15 lit. d", "art. 2 pkt 16", "art. 2 pkt 17", "art. 2 pkt 18", "art. 2 pkt 18 lit. a", "art. 2 pkt 18 lit. b", "art. 2 pkt 18 lit. c", "art. 2 pkt 19", "art. 2 pkt 19 lit. a", "art. 2 pkt 19 lit. b", "art. 2 pkt 20", "art. 2 pkt 20 lit. a", "art. 2 pkt 20 lit. b", "art. 2 pkt 21", "art. 2 pkt 21 lit. a", "art. 2 pkt 21 lit. b", "art. 2 pkt 22", "art. 2 pkt 23", "art. 2 pkt 23 lit. a", "art. 2 pkt 23 lit. b", "art. 2 pkt 24", "art. 2 pkt 25", "art. 2 pkt 26", "art. 2 pkt 27", "art. 2 pkt 28", "art. 2 pkt 29", "art. 2 pkt 30", "art. 2 pkt 31", "art. 2 pkt 32", "art. 2 pkt 33", "art. 2 pkt 34", "art. 2 pkt 35", "art. 2 pkt 35 lit. a", "art. 2 pkt 35 lit. b", "art. 2 pkt 35 lit. c", "art. 2 pkt 36", "art. 2 pkt 37", "art. 2 pkt 37 lit. a", "art. 2 pkt 37 lit. b", "art. 2 pkt 38", "art. 2 pkt 39", "art. 2 pkt 40", "art. 2 pkt 41", "art. 2 pkt 42", "art. 2 pkt 43", "art. 2 pkt 44", "art. 2 pkt 45", "art. 2 pkt 46", "art. 2 pkt 47", "art. 2 pkt 47 lit. a", "art. 2 pkt 47 lit. b", "art. 2 pkt 48", "art. 2 pkt 49", "art. 2 pkt 50", "art. 2 pkt 51", "art. 2 pkt 52", "art. 2 pkt 53", "art. 2 pkt 54", "art. 2 pkt 55", "art. 2 pkt 56", "art. 2 pkt 57", "art. 2 pkt 58", "art. 2 pkt 59", "art. 2 pkt 60", "art. 2 pkt 61", "art. 2 pkt 62", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 1 lit. a", "art. 4 pkt 1 lit. b", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 3 lit. a", "art. 4 pkt 3 lit. b", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 4 pkt 8", "art. 4 pkt 9", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 6 pkt 3", "art. 7", "art. 8", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 15", "art. 16"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .pkt⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .ust⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩]
  refs := []
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241]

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

end PlLaw.Acts.DU_1998_717
