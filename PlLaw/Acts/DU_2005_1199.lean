import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/1199: Ustawa z dnia 30 czerwca 2005 r. o zmianie ustawy - Ordynacja podatkowa oraz o zmianie niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2005_1199
open PlLaw

def act : Act where
  eli := "DU/2005/1199"
  title := "Ustawa z dnia 30 czerwca 2005 r. o zmianie ustawy - Ordynacja podatkowa oraz o zmianie niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 53a", "art. 53a pkt 26", "art. 53a pkt 26 lit. a", "art. 53a pkt 26 lit. b", "art. 53a ust. 5", "art. 53a ust. 5 pkt 27", "art. 53a ust. 5 pkt 28", "art. 53a ust. 5 pkt 29", "art. 53a ust. 5 pkt 30", "art. 53a ust. 5 pkt 31", "art. 53a ust. 5 pkt 32", "art. 53a ust. 5 pkt 33", "art. 53a ust. 5 pkt 34", "art. 53a ust. 5 pkt 34 lit. a", "art. 53a ust. 5 pkt 34 lit. b", "art. 53a ust. 5 pkt 34 lit. c", "art. 53a ust. 5 pkt 34 lit. d", "art. 53a ust. 5 pkt 35", "art. 53a ust. 5 pkt 36", "art. 53a ust. 5 pkt 37", "art. 53a ust. 5 pkt 38", "art. 53a ust. 5 pkt 39", "art. 53a ust. 5 pkt 40", "art. 53a ust. 5 pkt 41", "art. 53a ust. 5 pkt 42", "art. 53a ust. 5 pkt 42 lit. a", "art. 53a ust. 5 pkt 42 lit. b", "art. 53a ust. 5 pkt 43", "art. 53a ust. 5 pkt 43 lit. a", "art. 53a ust. 5 pkt 43 lit. b", "art. 53a ust. 5 pkt 44", "art. 53a ust. 5 pkt 45", "art. 53a ust. 5 pkt 46", "art. 53a ust. 5 pkt 47", "art. 53a ust. 5 pkt 47 lit. a", "art. 53a ust. 5 pkt 47 lit. b", "art. 53a ust. 5 pkt 48", "art. 53a ust. 5 pkt 49", "art. 53a ust. 5 pkt 49 lit. a", "art. 53a ust. 5 pkt 49 lit. b", "art. 53a ust. 5 pkt 49 lit. c", "art. 53a ust. 5 pkt 49 lit. d", "art. 53a ust. 5 pkt 50", "art. 53a ust. 5 pkt 51", "art. 53a ust. 5 pkt 52", "art. 53a ust. 5 pkt 53", "art. 53a ust. 5 pkt 54", "art. 53a ust. 5 pkt 54 lit. a", "art. 53a ust. 5 pkt 54 lit. b", "art. 53a ust. 5 pkt 55", "art. 53a ust. 5 pkt 56", "art. 53a ust. 5 pkt 57", "art. 53a ust. 5 pkt 57 lit. a", "art. 53a ust. 5 pkt 57 lit. b", "art. 53a ust. 5 pkt 58", "art. 53a ust. 5 pkt 59", "art. 53a ust. 5 pkt 60", "art. 53a ust. 5 pkt 61", "art. 53a ust. 5 pkt 62", "art. 53a ust. 5 pkt 63", "art. 53a ust. 5 pkt 63 lit. a", "art. 53a ust. 5 pkt 63 lit. b", "art. 53a ust. 5 pkt 64", "art. 53a ust. 5 pkt 65", "art. 53a ust. 5 pkt 66", "art. 53a ust. 5 pkt 67", "art. 53a ust. 5 pkt 68", "art. 53a ust. 5 pkt 69", "art. 53a ust. 5 pkt 70", "art. 53a ust. 5 pkt 71", "art. 53a ust. 5 pkt 72", "art. 53a ust. 5 pkt 72 lit. a", "art. 53a ust. 5 pkt 72 lit. b", "art. 53a ust. 5 pkt 72 lit. c", "art. 53a ust. 5 pkt 73", "art. 53a ust. 5 pkt 73 lit. a", "art. 53a ust. 5 pkt 73 lit. b", "art. 53a ust. 5 pkt 74", "art. 53a ust. 5 pkt 75", "art. 53a ust. 5 pkt 76", "art. 53a ust. 5 pkt 77", "art. 53a ust. 5 pkt 78", "art. 53a ust. 5 pkt 79", "art. 53a ust. 5 pkt 80", "art. 53a ust. 5 pkt 81", "art. 53a ust. 5 pkt 82", "art. 53a ust. 5 pkt 83", "art. 53a ust. 5 pkt 84", "art. 53a ust. 5 pkt 85", "art. 53a ust. 5 pkt 85 lit. a", "art. 53a ust. 5 pkt 85 lit. b", "art. 53a ust. 5 pkt 86", "art. 53a ust. 5 pkt 87", "art. 53a ust. 5 pkt 88", "art. 53a ust. 5 pkt 89", "art. 53a ust. 5 pkt 90", "art. 53a ust. 5 pkt 91", "art. 53a ust. 5 pkt 92", "art. 53a ust. 5 pkt 93", "art. 53a ust. 5 pkt 94", "art. 53a ust. 5 pkt 94 lit. a", "art. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 6 pkt 1", "art. 6 pkt 1 lit. a", "art. 6 pkt 1 lit. b", "art. 6 pkt 2", "art. 6 pkt 2 lit. a", "art. 6 pkt 2 lit. b", "art. 6 pkt 3", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 2", "art. 7 pkt 2 lit. a", "art. 7 pkt 2 lit. b", "art. 7 pkt 2 lit. c", "art. 7 pkt 2 lit. d", "art. 7 pkt 3", "art. 7 pkt 3 lit. a", "art. 7 pkt 3 lit. b", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 5 lit. a", "art. 7 pkt 5 lit. b", "art. 7 pkt 6", "art. 7 pkt 6 lit. a", "art. 7 pkt 6 lit. b", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 14", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 3", "art. 19", "art. 20", "art. 21", "art. 22", "art. 23", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26", "art. 26 ust. 1", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 8", "art. 27 pkt 9", "art. 27 pkt 10", "art. 27 pkt 11", "art. 27 pkt 12", "art. 27 pkt 13", "art. 27 pkt 14", "art. 27 pkt 15"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .lit⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .pkt⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .art⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .art⟩, ⟨182, .art⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .art⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .ust⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .art⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩]
  refs := [⟨196, 0⟩, ⟨204, 0⟩, ⟨206, 0⟩, ⟨206, 0⟩, ⟨210, 1⟩, ⟨211, 2⟩, ⟨212, 5⟩, ⟨211, 132⟩, ⟨211, 136⟩, ⟨211, 137⟩, ⟨210, 140⟩, ⟨210, 149⟩, ⟨209, 161⟩, ⟨210, 171⟩, ⟨211, 173⟩, ⟨211, 176⟩, ⟨211, 181⟩, ⟨210, 186⟩, ⟨211, 187⟩, ⟨210, 190⟩, ⟨212, 191⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220]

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

end PlLaw.Acts.DU_2005_1199
