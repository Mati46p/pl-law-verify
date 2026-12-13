import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1271: Ustawa z dnia 30 sierpnia 2002 r. Przepisy wprowadzające ustawę - Prawo o ustroju sądów administracyjnych i ustawę - Prawo o postępowaniu przed sądami administracyjnymi. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2002_1271
open PlLaw

def act : Act where
  eli := "DU/2002/1271"
  title := "Ustawa z dnia 30 sierpnia 2002 r. Przepisy wprowadzające ustawę - Prawo o ustroju sądów administracyjnych i ustawę - Prawo o postępowaniu przed sądami administracyjnymi."
  addrs := #["art. 1", "art. 2", "art. 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 8 pkt 3", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 14", "art. 15", "art. 15 pkt 1", "art. 15 pkt 2", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 22", "art. 22 pkt 1", "art. 22 pkt 2", "art. 23", "art. 24", "art. 25", "art. 25 pkt 1", "art. 25 pkt 2", "art. 25 pkt 3", "art. 25 pkt 4", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 30 pkt 1", "art. 30 pkt 2", "art. 31", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 32 pkt 3", "art. 33", "art. 34", "art. 34 pkt 1", "art. 34 pkt 2", "art. 34 pkt 2 lit. a", "art. 34 pkt 2 lit. b", "art. 34 pkt 3", "art. 34 pkt 4", "art. 35", "art. 36", "art. 36 pkt 1", "art. 36 pkt 2", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 41 pkt 1", "art. 41 pkt 2", "art. 42", "art. 43", "art. 44", "art. 45", "art. 46", "art. 47", "art. 48", "art. 48 pkt 1", "art. 48 pkt 1 lit. a", "art. 48 pkt 1 lit. b", "art. 48 pkt 2", "art. 49", "art. 49 pkt 1", "art. 49 pkt 2", "art. 49 pkt 3", "art. 50", "art. 51", "art. 51 pkt 1", "art. 51 pkt 2", "art. 52", "art. 53", "art. 53 pkt 1", "art. 53 pkt 1 lit. a", "art. 53 pkt 1 lit. b", "art. 53 pkt 2", "art. 53 pkt 3", "art. 53 pkt 3 lit. a", "art. 53 pkt 3 lit. b", "art. 53 pkt 3 lit. c", "art. 54", "art. 54 pkt 1", "art. 54 pkt 2", "art. 54 pkt 3", "art. 54 pkt 4", "art. 54 pkt 5", "art. 55", "art. 56", "art. 57", "art. 58", "art. 58 pkt 1", "art. 58 pkt 2", "art. 59", "art. 60", "art. 61", "art. 62", "art. 62 pkt 1", "art. 62 pkt 2", "art. 62 pkt 2 lit. a", "art. 62 pkt 2 lit. b", "art. 62 pkt 3", "art. 62 pkt 4", "art. 62 pkt 5", "art. 62 pkt 6", "art. 62 pkt 6 lit. a", "art. 62 pkt 6 lit. b", "art. 62 pkt 7", "art. 62 pkt 8", "art. 63", "art. 64", "art. 64 pkt 1", "art. 64 pkt 2", "art. 65", "art. 66", "art. 67", "art. 67 pkt 1", "art. 67 pkt 2", "art. 67 pkt 3", "art. 67 pkt 3 lit. a", "art. 67 pkt 3 lit. b", "art. 67 pkt 4", "art. 67 pkt 5", "art. 67 pkt 6", "art. 67 pkt 7", "art. 68", "art. 68 pkt 1", "art. 68 pkt 2", "art. 68 pkt 2 lit. a", "art. 68 pkt 2 lit. b", "art. 68 pkt 3", "art. 68 pkt 4", "art. 68 pkt 4 lit. a", "art. 68 pkt 4 lit. b", "art. 68 pkt 5", "art. 68 pkt 5 lit. a", "art. 68 pkt 5 lit. b", "art. 68 pkt 5 lit. c", "art. 68 pkt 6", "art. 69", "art. 69 pkt 1", "art. 69 pkt 2", "art. 69 pkt 3", "art. 69 pkt 4", "art. 69 pkt 5", "art. 69 pkt 6", "art. 69 pkt 7", "art. 70", "art. 71", "art. 71 pkt 1", "art. 71 pkt 2", "art. 72", "art. 72 pkt 1", "art. 72 pkt 2", "art. 72 pkt 3", "art. 72 pkt 4", "art. 72 pkt 4 lit. a", "art. 72 pkt 4 lit. b", "art. 72 pkt 5", "art. 72 pkt 6", "art. 72 pkt 7", "art. 72 pkt 8", "art. 73", "art. 74", "art. 74 pkt 1", "art. 74 pkt 2", "art. 75", "art. 76", "art. 77", "art. 77 pkt 1", "art. 77 pkt 1 lit. a", "art. 77 pkt 1 lit. b", "art. 77 pkt 2", "art. 78", "art. 78 pkt 1", "art. 78 pkt 1 lit. a", "art. 78 pkt 1 lit. b", "art. 78 pkt 2", "art. 78 pkt 2 lit. a", "art. 78 pkt 2 lit. b", "art. 79", "art. 80", "art. 80 pkt 1", "art. 80 pkt 2", "art. 80 pkt 3", "art. 81", "art. 81 pkt 1", "art. 81 pkt 2", "art. 82", "art. 83", "art. 84", "art. 84 pkt 1", "art. 84 pkt 2", "art. 84 pkt 3", "art. 84a", "art. 84a pkt 1", "art. 84a pkt 2", "art. 84b", "art. 84c", "art. 85", "art. 86", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99", "art. 100", "art. 101", "art. 102", "art. 102a", "art. 103", "art. 104", "art. 105", "art. 106"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .art⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .art⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .art⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .art⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .art⟩, ⟨93, .art⟩, ⟨94, .art⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .art⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .art⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .art⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .art⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .lit⟩, ⟨193, .lit⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .art⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .pkt⟩, ⟨206, .lit⟩, ⟨207, .lit⟩, ⟨208, .pkt⟩, ⟨209, .art⟩, ⟨210, .pkt⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .pkt⟩, ⟨214, .lit⟩, ⟨215, .lit⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .pkt⟩, ⟨230, .art⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .art⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .art⟩, ⟨247, .art⟩, ⟨248, .art⟩, ⟨249, .art⟩, ⟨250, .art⟩, ⟨251, .art⟩, ⟨252, .art⟩, ⟨253, .art⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩, ⟨257, .art⟩]
  refs := [⟨235, 0⟩, ⟨236, 0⟩, ⟨244, 0⟩, ⟨245, 0⟩, ⟨248, 1⟩, ⟨248, 1⟩, ⟨248, 1⟩, ⟨251, 1⟩, ⟨252, 1⟩, ⟨254, 1⟩, ⟨255, 2⟩, ⟨257, 17⟩, ⟨257, 23⟩, ⟨103, 57⟩, ⟨257, 227⟩, ⟨257, 236⟩, ⟨257, 238⟩, ⟨241, 240⟩, ⟨242, 240⟩, ⟨257, 240⟩, ⟨242, 241⟩, ⟨257, 241⟩, ⟨240, 242⟩, ⟨257, 242⟩, ⟨250, 247⟩, ⟨249, 250⟩]
  repealed := [34, 43, 46, 60, 88, 90, 93, 106, 150, 179, 181, 216]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256, 257]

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

end PlLaw.Acts.DU_2002_1271
