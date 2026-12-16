import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/2703: Ustawa z dnia 25 listopada 2004 r. o zmianie ustawy o finansach publicznych oraz o zmianie niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2004-11-25), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2004_2703
open PlLaw

def act : Act where
  eli := "DU/2004/2703"
  title := "Ustawa z dnia 25 listopada 2004 r. o zmianie ustawy o finansach publicznych oraz o zmianie niektórych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 5 lit. a", "art. 1 pkt 5 lit. b", "art. 1 pkt 5 lit. c", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 4", "art. 5", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 1 lit. c", "art. 7 pkt 1 lit. d", "art. 7 pkt 2", "art. 8", "art. 9", "art. 10", "art. 11", "art. 12", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 1 lit. a", "art. 14 pkt 1 lit. b", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 2", "art. 15 pkt 3", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 1 lit. a", "art. 20 pkt 1 lit. b", "art. 20 pkt 2", "art. 20 pkt 3", "art. 21", "art. 22", "art. 23", "art. 23 pkt 1", "art. 23 pkt 2", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 2 lit. a", "art. 25 pkt 2 lit. b", "art. 25 pkt 3", "art. 25 pkt 4", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 33", "art. 33 pkt 1", "art. 33 pkt 2", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 35", "art. 35 pkt 1", "art. 35 pkt 2", "art. 36", "art. 37", "art. 37 pkt 1", "art. 37 pkt 2", "art. 37 pkt 3", "art. 37 pkt 4", "art. 37 pkt 4 lit. a", "art. 37 pkt 4 lit. b", "art. 38", "art. 39", "art. 40", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 2", "art. 44", "art. 44 pkt 1", "art. 44 pkt 1 lit. a", "art. 44 pkt 1 lit. b", "art. 44 pkt 2", "art. 44 pkt 2 lit. a", "art. 44 pkt 2 lit. b", "art. 44 pkt 3", "art. 44 pkt 4", "art. 45", "art. 45 pkt 1", "art. 45 pkt 2", "art. 45 pkt 3", "art. 46", "art. 46 pkt 1", "art. 46 pkt 2", "art. 46 pkt 3", "art. 47", "art. 48", "art. 49", "art. 50", "art. 50 pkt 1", "art. 50 pkt 2", "art. 51", "art. 51 pkt 1", "art. 51 pkt 2", "art. 52", "art. 53", "art. 53 pkt 1", "art. 53 pkt 1 lit. a", "art. 53 pkt 1 lit. b", "art. 53 pkt 1 lit. c", "art. 53 pkt 2", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 55 pkt 3", "art. 55 pkt 4", "art. 55 pkt 4 lit. a", "art. 55 pkt 4 lit. b", "art. 55 pkt 5", "art. 55 pkt 6", "art. 55 pkt 7", "art. 56", "art. 57", "art. 58", "art. 59", "art. 59 pkt 1", "art. 59 pkt 2", "art. 59 pkt 3", "art. 60", "art. 61", "art. 62", "art. 62 pkt 1", "art. 62 pkt 2", "art. 63", "art. 64", "art. 64 pkt 1", "art. 64 pkt 1 lit. a", "art. 64 pkt 1 lit. b", "art. 64 pkt 1 lit. c", "art. 64 pkt 2", "art. 64 pkt 3", "art. 65", "art. 66", "art. 66 pkt 1", "art. 66 pkt 2", "art. 66 pkt 3", "art. 67", "art. 67 pkt 1", "art. 67 pkt 2", "art. 68", "art. 68 pkt 1", "art. 68 pkt 2", "art. 69", "art. 69 pkt 1", "art. 69 pkt 2", "art. 70", "art. 70 pkt 1", "art. 70 pkt 2", "art. 71", "art. 72", "art. 72 ust. 1", "art. 72 ust. 1 pkt 1", "art. 72 ust. 1 pkt 2", "art. 72 ust. 2", "art. 72 ust. 2 pkt 1", "art. 72 ust. 2 pkt 2", "art. 73", "art. 73 ust. 1", "art. 73 ust. 1 pkt 1", "art. 73 ust. 1 pkt 2", "art. 73 ust. 2", "art. 73 ust. 3", "art. 74", "art. 75", "art. 76", "art. 77", "art. 77 ust. 1", "art. 77 ust. 2", "art. 78", "art. 79", "art. 79 ust. 1", "art. 79 ust. 1 pkt 1", "art. 79 ust. 1 pkt 2", "art. 79 ust. 2", "art. 79 ust. 3", "art. 79 ust. 3 pkt 1", "art. 79 ust. 3 pkt 2", "art. 79 ust. 3 pkt 3", "art. 79 ust. 4", "art. 79 ust. 5", "art. 79 ust. 5 pkt 1", "art. 79 ust. 5 pkt 2", "art. 79 ust. 5 pkt 3", "art. 80"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .art⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .art⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .art⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .art⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .art⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .art⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .art⟩, ⟨135, .art⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .art⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .art⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .pkt⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .art⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .art⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .art⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .art⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .art⟩, ⟨220, .art⟩, ⟨221, .ust⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .ust⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .art⟩, ⟨228, .ust⟩, ⟨229, .pkt⟩, ⟨230, .pkt⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .ust⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .ust⟩, ⟨245, .ust⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩, ⟨253, .pkt⟩, ⟨254, .art⟩]
  refs := [⟨224, 0⟩, ⟨224, 0⟩, ⟨228, 224⟩, ⟨226, 228⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254]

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

end PlLaw.Acts.DU_2004_2703
