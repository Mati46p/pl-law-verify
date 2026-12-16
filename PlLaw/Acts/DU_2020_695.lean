import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2020/695: Ustawa z dnia 16 kwietnia 2020 r. o szczególnych instrumentach wsparcia w związku z rozprzestrzenianiem się wirusa SARS-CoV-2 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2025-03-24), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2020_695
open PlLaw

def act : Act where
  eli := "DU/2020/695"
  title := "Ustawa z dnia 16 kwietnia 2020 r. o szczególnych instrumentach wsparcia w związku z rozprzestrzenianiem się wirusa SARS-CoV-2"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 7", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1 pkt 1", "art. 10a ust. 1 pkt 2", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 4", "art. 10a ust. 5", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 8", "art. 11 ust. 8 pkt 1", "art. 11 ust. 8 pkt 2", "art. 11 ust. 8 pkt 3", "art. 11 ust. 8 pkt 4", "art. 11 ust. 8 pkt 5", "art. 11 ust. 8 pkt 6", "art. 11 ust. 8 pkt 7", "art. 11 ust. 8 pkt 8", "art. 11 ust. 8 pkt 9", "art. 11 ust. 9", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 12 ust. 7 pkt 1", "art. 12 ust. 7 pkt 2", "art. 12 ust. 7 pkt 3", "art. 76", "art. 76 ust. 1", "art. 76 ust. 2", "art. 77", "art. 78", "art. 78 ust. 1", "art. 78 ust. 1 pkt 1", "art. 78 ust. 1 pkt 2", "art. 78 ust. 2", "art. 79", "art. 79 ust. 1", "art. 79 ust. 1 pkt 1", "art. 79 ust. 1 pkt 2", "art. 79 ust. 1 pkt 3", "art. 79 ust. 1 pkt 4", "art. 79 ust. 1 pkt 5", "art. 79 ust. 2", "art. 79 ust. 2a", "art. 79 ust. 2b", "art. 79 ust. 3", "art. 79 ust. 4", "art. 79 ust. 5", "art. 79 ust. 5a", "art. 79 ust. 5aa", "art. 79 ust. 5b", "art. 79 ust. 5ba", "art. 79 ust. 5c", "art. 79 ust. 5d", "art. 79 ust. 6", "art. 79 ust. 7a", "art. 79 ust. 8", "art. 79 ust. 8a", "art. 79 ust. 8b", "art. 79 ust. 9", "art. 79 ust. 10", "art. 80", "art. 80 ust. 1", "art. 80 ust. 1a", "art. 80 ust. 1b", "art. 80 ust. 2", "art. 80 ust. 3", "art. 81", "art. 81 ust. 1", "art. 82", "art. 83", "art. 84", "art. 85", "art. 85 ust. 1", "art. 85 ust. 2", "art. 86", "art. 86 ust. 1", "art. 86 ust. 2", "art. 86 ust. 3", "art. 86 ust. 4", "art. 86 ust. 5", "art. 86 ust. 5 pkt 1", "art. 86 ust. 5 pkt 2", "art. 86 ust. 5 pkt 3", "art. 86 ust. 5 pkt 4", "art. 86 ust. 5 pkt 5", "art. 86 ust. 6", "art. 86 ust. 7", "art. 86 ust. 8", "art. 86 ust. 8 pkt 1", "art. 86 ust. 8 pkt 1 lit. a", "art. 86 ust. 8 pkt 1 lit. b", "art. 86 ust. 8 pkt 2", "art. 86 ust. 9", "art. 86 ust. 9 pkt 1", "art. 86 ust. 9 pkt 2", "art. 87", "art. 88", "art. 89", "art. 89 ust. 1", "art. 89 ust. 2", "art. 89 ust. 3", "art. 89 ust. 4", "art. 89 ust. 5", "art. 89 ust. 6", "art. 90", "art. 91", "art. 92", "art. 93", "art. 93 ust. 1", "art. 93 ust. 2", "art. 94", "art. 94 ust. 1", "art. 94 ust. 2", "art. 95", "art. 95 ust. 1", "art. 95 ust. 2", "art. 95 ust. 3", "art. 95 ust. 4", "art. 96", "art. 96a", "art. 97", "art. 97 ust. 1", "art. 97 ust. 2", "art. 98", "art. 98 ust. 1", "art. 98 ust. 2", "art. 98 ust. 2 pkt 1", "art. 98 ust. 2 pkt 2", "art. 98 ust. 2 pkt 3", "art. 98 ust. 2 pkt 4", "art. 98 ust. 2 pkt 4 lit. a", "art. 98 ust. 2 pkt 4 lit. b", "art. 98 ust. 2 pkt 4 lit. c", "art. 98 ust. 2 pkt 4 lit. d", "art. 99", "art. 100", "art. 101", "art. 102", "art. 102 pkt 1", "art. 102 pkt 2", "art. 102 pkt 3", "art. 102 pkt 4", "art. 102 pkt 5", "art. 102 pkt 6", "art. 103", "art. 103 ust. 1", "art. 104", "art. 105", "art. 105 ust. 1", "art. 105 ust. 2", "art. 106", "art. 107", "art. 107 ust. 1", "art. 107 ust. 2", "art. 107 ust. 3", "art. 107 ust. 4", "art. 108", "art. 108 ust. 1", "art. 108 ust. 1 pkt 1", "art. 108 ust. 1 pkt 2", "art. 108 ust. 1 pkt 3", "art. 108 ust. 1 pkt 4", "art. 108 ust. 1 pkt 5", "art. 108 ust. 1 pkt 6", "art. 108 ust. 1 pkt 7", "art. 108 ust. 1 pkt 8", "art. 108 ust. 1 pkt 9", "art. 108 ust. 1 pkt 10", "art. 108 ust. 2", "art. 108 ust. 3", "art. 108 ust. 4", "art. 109", "art. 110", "art. 111", "art. 112", "art. 113", "art. 114", "art. 115", "art. 116", "art. 117", "art. 117a", "art. 117a ust. 1", "art. 117a ust. 1 pkt 1", "art. 117a ust. 1 pkt 2", "art. 117a ust. 2", "art. 117a ust. 3", "art. 117b", "art. 117c", "art. 117c ust. 1", "art. 117c ust. 2", "art. 117c ust. 3", "art. 118", "art. 118 pkt 1", "art. 118 pkt 2", "art. 118 pkt 3", "art. 118 pkt 4", "art. 118 pkt 5", "art. 118 pkt 6", "art. 118 pkt 7", "art. 118 pkt 8", "art. 118 pkt 9", "art. 118 pkt 10", "art. 118 pkt 11", "art. 118 pkt 12", "art. 118 pkt 13", "art. 118 pkt 14", "art. 118 pkt 15", "art. 118 pkt 16", "art. 118 pkt 17"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .art⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .ust⟩, ⟨231, .pkt⟩, ⟨232, .pkt⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .pkt⟩, ⟨242, .pkt⟩, ⟨243, .pkt⟩, ⟨244, .pkt⟩, ⟨245, .pkt⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩, ⟨253, .pkt⟩, ⟨254, .pkt⟩, ⟨255, .pkt⟩, ⟨256, .pkt⟩, ⟨257, .pkt⟩]
  refs := [⟨3, 0⟩, ⟨69, 0⟩, ⟨69, 4⟩, ⟨227, 6⟩, ⟨227, 35⟩, ⟨26, 44⟩, ⟨227, 62⟩, ⟨237, 230⟩, ⟨239, 230⟩, ⟨237, 234⟩]
  repealed := [33, 34, 165, 187, 188, 191, 192, 199]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118]
  gaps := [(12, 76)]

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
-- luka: art. 12 -> art. 76

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2020_695
