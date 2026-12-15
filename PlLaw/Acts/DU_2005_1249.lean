import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2005/1249: Ustawa z dnia 7 lipca 2005 r. o ubezpieczeniach upraw rolnych i zwierząt gospodarskich (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2025/251 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2005_1249
open PlLaw

def act : Act where
  eli := "DU/2005/1249"
  title := "Ustawa z dnia 7 lipca 2005 r. o ubezpieczeniach upraw rolnych i zwierząt gospodarskich"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1a", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 3 ust. 2 pkt 3 lit. a", "art. 3 ust. 2 pkt 3 lit. b", "art. 3 ust. 2 pkt 3 lit. c", "art. 3 ust. 2 pkt 4", "art. 3 ust. 2 pkt 5", "art. 3 ust. 2 pkt 6", "art. 3 ust. 2 pkt 7", "art. 3 ust. 2 pkt 8", "art. 3 ust. 2 pkt 8 lit. a", "art. 3 ust. 2 pkt 8 lit. b", "art. 3 ust. 2 pkt 9", "art. 3 ust. 2 pkt 10", "art. 3 ust. 2 pkt 11", "art. 3 ust. 2 pkt 11a", "art. 3 ust. 2 pkt 12", "art. 3 ust. 3", "art. 3 ust. 3 pkt 1", "art. 3 ust. 3 pkt 2", "art. 3 ust. 3 pkt 3", "art. 3 ust. 3 pkt 4", "art. 3 ust. 3 pkt 5", "art. 3 ust. 3 pkt 6", "art. 3 ust. 3 pkt 7", "art. 3 ust. 3 pkt 8", "art. 3 ust. 3 pkt 9", "art. 3 ust. 3 pkt 10", "art. 3 ust. 4", "art. 3 ust. 5", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 1 lit. a", "art. 5 ust. 2 pkt 1 lit. b", "art. 5 ust. 2 pkt 1a", "art. 5 ust. 2 pkt 1a lit. a", "art. 5 ust. 2 pkt 1a lit. b", "art. 5 ust. 2 pkt 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5 pkt 1", "art. 5 ust. 5 pkt 1 lit. a", "art. 5 ust. 5 pkt 1 lit. b", "art. 5 ust. 5 pkt 1a", "art. 5 ust. 5 pkt 2", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5 ust. 7a", "art. 5 ust. 7a pkt 1", "art. 5 ust. 7a pkt 2", "art. 5 ust. 7b", "art. 5 ust. 7c", "art. 5 ust. 8", "art. 5 ust. 9", "art. 5 ust. 10", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 3 pkt 1", "art. 6 ust. 3 pkt 1 lit. a", "art. 6 ust. 3 pkt 1 lit. b", "art. 6 ust. 3 pkt 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2a", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 1 lit. a", "art. 7 ust. 3 pkt 1 lit. b", "art. 7 ust. 3 pkt 2", "art. 7 ust. 3 pkt 3", "art. 7 ust. 3 pkt 4", "art. 7 ust. 3a", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 4 pkt 1", "art. 8 ust. 4 pkt 2", "art. 8 ust. 4 pkt 3", "art. 8 ust. 4 pkt 4", "art. 8 ust. 4 pkt 5", "art. 8 ust. 4 pkt 6", "art. 8 ust. 4 pkt 7", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2a", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 4 pkt 1", "art. 9 ust. 4 pkt 2", "art. 9 ust. 4 pkt 3", "art. 9 ust. 4 pkt 4", "art. 9 ust. 4 pkt 5", "art. 9 ust. 4 pkt 6", "art. 9 ust. 4 pkt 7", "art. 9 ust. 4 pkt 8", "art. 9 ust. 4 pkt 9", "art. 9 ust. 4 pkt 10", "art. 9 ust. 4a", "art. 9 ust. 4b", "art. 9 ust. 4b pkt 1", "art. 9 ust. 4b pkt 2", "art. 9 ust. 4b pkt 2 lit. a", "art. 9 ust. 4b pkt 2 lit. b", "art. 9 ust. 4b pkt 3", "art. 9 ust. 4b pkt 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 6 pkt 1", "art. 9 ust. 6 pkt 2", "art. 9 ust. 6 pkt 3", "art. 9 ust. 6 pkt 4", "art. 9 ust. 6 pkt 5", "art. 9 ust. 6 pkt 6", "art. 9 ust. 6 pkt 7", "art. 9 ust. 6 pkt 8", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 3 pkt 1", "art. 10 ust. 3 pkt 2", "art. 10 ust. 3 pkt 3", "art. 10 ust. 3 pkt 4", "art. 10 ust. 3 pkt 5", "art. 10 ust. 3 pkt 6", "art. 10 ust. 3 pkt 7", "art. 10 ust. 3 pkt 8", "art. 10 ust. 3 pkt 9", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10 ust. 6", "art. 10 ust. 6 pkt 1", "art. 10 ust. 6 pkt 2", "art. 10 ust. 7", "art. 10 ust. 8", "art. 10 ust. 9", "art. 10 ust. 10", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1 pkt 1", "art. 10a ust. 1 pkt 2", "art. 10a ust. 1 pkt 3", "art. 10a ust. 2", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 10b ust. 2 pkt 1", "art. 10b ust. 2 pkt 2", "art. 10b ust. 2 pkt 3", "art. 10b ust. 3", "art. 10b ust. 3 pkt 1", "art. 10b ust. 3 pkt 2", "art. 10b ust. 3 pkt 3", "art. 10b ust. 3 pkt 4", "art. 10b ust. 3 pkt 5", "art. 10b ust. 3 pkt 6", "art. 10b ust. 3 pkt 7", "art. 10b ust. 3 pkt 8", "art. 10b ust. 3 pkt 9", "art. 10b ust. 3 pkt 10", "art. 10b ust. 3a", "art. 10b ust. 3b", "art. 10b ust. 3c", "art. 10b ust. 3d", "art. 10b ust. 3e", "art. 10b ust. 3f", "art. 10b ust. 4", "art. 10b ust. 4a", "art. 10b ust. 4b", "art. 10b ust. 5", "art. 10c", "art. 10c ust. 1", "art. 10c ust. 2", "art. 10c ust. 3", "art. 10c ust. 3 pkt 1", "art. 10c ust. 3 pkt 2", "art. 10c ust. 4", "art. 10c ust. 4 pkt 1", "art. 10c ust. 4 pkt 2", "art. 10c ust. 4 pkt 3", "art. 10c ust. 5", "art. 10c ust. 6", "art. 10c ust. 7", "art. 10c ust. 8", "art. 10c ust. 9", "art. 10c ust. 10", "art. 10c ust. 11", "art. 10c ust. 12", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 12"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .art⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .pkt⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .ust⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .ust⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .art⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .art⟩]
  refs := [⟨53, 11⟩, ⟨54, 11⟩, ⟨57, 11⟩, ⟨62, 11⟩, ⟨64, 11⟩, ⟨66, 11⟩, ⟨67, 11⟩, ⟨69, 11⟩, ⟨70, 11⟩, ⟨71, 11⟩, ⟨73, 11⟩, ⟨76, 11⟩, ⟨81, 11⟩, ⟨176, 11⟩, ⟨176, 11⟩, ⟨205, 11⟩, ⟨206, 11⟩, ⟨210, 11⟩, ⟨60, 12⟩, ⟨68, 12⟩, ⟨70, 12⟩, ⟨217, 53⟩, ⟨217, 115⟩, ⟨47, 116⟩, ⟨48, 116⟩, ⟨190, 176⟩, ⟨195, 176⟩]
  repealed := [13, 15, 24, 162, 211]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228]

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

end PlLaw.Acts.DU_2005_1249
