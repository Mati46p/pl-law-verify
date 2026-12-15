import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2020/695: Ustawa z dnia 16 kwietnia 2020 r. o szczególnych instrumentach wsparcia w związku z rozprzestrzenianiem się wirusa SARS-CoV-2 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2025/517 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2020_695
open PlLaw

def act : Act where
  eli := "DU/2020/695"
  title := "Ustawa z dnia 16 kwietnia 2020 r. o szczególnych instrumentach wsparcia w związku z rozprzestrzenianiem się wirusa SARS-CoV-2"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 7", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1 pkt 1", "art. 10a ust. 1 pkt 2", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 4", "art. 10a ust. 5", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11 ust. 7", "art. 11 ust. 8", "art. 11 ust. 8 pkt 1", "art. 11 ust. 8 pkt 2", "art. 11 ust. 8 pkt 3", "art. 11 ust. 8 pkt 4", "art. 11 ust. 8 pkt 5", "art. 11 ust. 8 pkt 6", "art. 11 ust. 8 pkt 7", "art. 11 ust. 8 pkt 8", "art. 11 ust. 8 pkt 9", "art. 11 ust. 9", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 12 ust. 7 pkt 1", "art. 12 ust. 7 pkt 2", "art. 12 ust. 7 pkt 3", "art. 13–75", "art. 76", "art. 76 ust. 1", "art. 76 ust. 2", "art. 77", "art. 78", "art. 78 ust. 1", "art. 78 ust. 1 pkt 1", "art. 78 ust. 1 pkt 2", "art. 78 ust. 2", "art. 79", "art. 79 ust. 1", "art. 79 ust. 1 pkt 1", "art. 79 ust. 1 pkt 2", "art. 79 ust. 1 pkt 3", "art. 79 ust. 1 pkt 4", "art. 79 ust. 1 pkt 5", "art. 79 ust. 2", "art. 79 ust. 2a", "art. 79 ust. 2b", "art. 79 ust. 3", "art. 79 ust. 4", "art. 79 ust. 5", "art. 79 ust. 5a", "art. 79 ust. 5aa", "art. 79 ust. 5b", "art. 79 ust. 5ba", "art. 79 ust. 5c", "art. 79 ust. 5d", "art. 79 ust. 6", "art. 79 ust. 6a", "art. 79 ust. 7", "art. 79 ust. 7a", "art. 79 ust. 8", "art. 79 ust. 8a", "art. 79 ust. 8b", "art. 79 ust. 9", "art. 79 ust. 10", "art. 80", "art. 80 ust. 1", "art. 80 ust. 1a", "art. 80 ust. 1b", "art. 80 ust. 2", "art. 80 ust. 3", "art. 81", "art. 81 ust. 1", "art. 81 ust. 2", "art. 82", "art. 83", "art. 84", "art. 85", "art. 85 ust. 1", "art. 85 ust. 2", "art. 86", "art. 86 ust. 1", "art. 86 ust. 2", "art. 86 ust. 3", "art. 86 ust. 4", "art. 86 ust. 5", "art. 86 ust. 5 pkt 1", "art. 86 ust. 5 pkt 2", "art. 86 ust. 5 pkt 3", "art. 86 ust. 5 pkt 4", "art. 86 ust. 5 pkt 5", "art. 86 ust. 6", "art. 86 ust. 7", "art. 86 ust. 8", "art. 86 ust. 8 pkt 1", "art. 86 ust. 8 pkt 1 lit. a", "art. 86 ust. 8 pkt 1 lit. b", "art. 86 ust. 8 pkt 2", "art. 86 ust. 9", "art. 86 ust. 9 pkt 1", "art. 86 ust. 9 pkt 2", "art. 87", "art. 88", "art. 89", "art. 89 ust. 1", "art. 89 ust. 2", "art. 89 ust. 3", "art. 89 ust. 4", "art. 89 ust. 5", "art. 89 ust. 6", "art. 90", "art. 91", "art. 92", "art. 93", "art. 93 ust. 1", "art. 93 ust. 2", "art. 94", "art. 94 ust. 1", "art. 94 ust. 2", "art. 95", "art. 95 ust. 1", "art. 95 ust. 2", "art. 95 ust. 3", "art. 95 ust. 4", "art. 96", "art. 96a", "art. 97", "art. 97 ust. 1", "art. 97 ust. 2", "art. 98", "art. 98 ust. 1", "art. 98 ust. 2", "art. 98 ust. 2 pkt 1", "art. 98 ust. 2 pkt 2", "art. 98 ust. 2 pkt 3", "art. 98 ust. 2 pkt 4", "art. 98 ust. 2 pkt 4 lit. a", "art. 98 ust. 2 pkt 4 lit. b", "art. 98 ust. 2 pkt 4 lit. c", "art. 98 ust. 2 pkt 4 lit. d", "art. 99", "art. 100", "art. 101", "art. 102", "art. 102 pkt 1", "art. 102 pkt 2", "art. 102 pkt 3", "art. 102 pkt 4", "art. 102 pkt 5", "art. 102 pkt 6", "art. 103", "art. 103 ust. 1", "art. 103 ust. 2", "art. 104", "art. 105", "art. 105 ust. 1", "art. 105 ust. 2", "art. 106", "art. 107", "art. 107 ust. 1", "art. 107 ust. 2", "art. 107 ust. 3", "art. 107 ust. 4", "art. 108", "art. 108 ust. 1", "art. 108 ust. 1 pkt 1", "art. 108 ust. 1 pkt 2", "art. 108 ust. 1 pkt 3", "art. 108 ust. 1 pkt 4", "art. 108 ust. 1 pkt 5", "art. 108 ust. 1 pkt 6", "art. 108 ust. 1 pkt 7", "art. 108 ust. 1 pkt 8", "art. 108 ust. 1 pkt 9", "art. 108 ust. 1 pkt 10", "art. 108 ust. 2", "art. 108 ust. 3", "art. 108 ust. 4", "art. 109", "art. 110", "art. 111", "art. 112", "art. 113", "art. 114", "art. 115", "art. 116", "art. 117", "art. 117a", "art. 117a ust. 1", "art. 117a ust. 1 pkt 1", "art. 117a ust. 1 pkt 2", "art. 117a ust. 2", "art. 117a ust. 3", "art. 117b", "art. 117c", "art. 117c ust. 1", "art. 117c ust. 2", "art. 117c ust. 3", "art. 118", "art. 118 pkt 1", "art. 118 pkt 2", "art. 118 pkt 3", "art. 118 pkt 4", "art. 118 pkt 5", "art. 118 pkt 6", "art. 118 pkt 7"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .art⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .ust⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .art⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .art⟩, ⟨205, .art⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .pkt⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .art⟩, ⟨229, .art⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩, ⟨235, .ust⟩, ⟨236, .pkt⟩, ⟨237, .pkt⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .ust⟩, ⟨245, .art⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .pkt⟩, ⟨249, .pkt⟩, ⟨250, .pkt⟩, ⟨251, .pkt⟩, ⟨252, .pkt⟩]
  refs := [⟨3, 0⟩, ⟨69, 0⟩, ⟨69, 4⟩, ⟨232, 6⟩, ⟨232, 35⟩, ⟨26, 44⟩, ⟨232, 62⟩, ⟨242, 235⟩, ⟨244, 235⟩, ⟨242, 239⟩]
  repealed := [33, 34, 123, 169, 191, 192, 195, 196, 204]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118]
  gaps := [(12, 76)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252]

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
