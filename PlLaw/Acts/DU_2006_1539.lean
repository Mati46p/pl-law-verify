import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1539: Ustawa z dnia 18 października 2006 r. o wyrobie napojów spirytusowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2025/1756 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2006_1539
open PlLaw

def act : Act where
  eli := "DU/2006/1539"
  title := "Ustawa z dnia 18 października 2006 r. o wyrobie napojów spirytusowych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 2", "art. 1 ust. 3", "art. 1a", "art. 1a pkt 1", "art. 1a pkt 2", "art. 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 1 lit. a", "art. 4 ust. 1 pkt 1 lit. b", "art. 4 ust. 1 pkt 1 lit. c", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 2 lit. a", "art. 4 ust. 1 pkt 2 lit. b", "art. 4 ust. 1 pkt 2 lit. c", "art. 4 ust. 1 pkt 3", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 2 lit. a", "art. 4 ust. 3 pkt 2 lit. b", "art. 4 ust. 3 pkt 2 lit. c", "art. 4 ust. 3 pkt 2 lit. d", "art. 4 ust. 3 pkt 3", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2 pkt 4 lit. a", "art. 6 ust. 2 pkt 4 lit. b", "art. 6 ust. 2 pkt 5", "art. 6 ust. 2 pkt 6", "art. 6 ust. 2 pkt 6 lit. a", "art. 6 ust. 2 pkt 6 lit. b", "art. 6 ust. 3", "art. 6 ust. 3a", "art. 6 ust. 3a pkt 1", "art. 6 ust. 3a pkt 2", "art. 6 ust. 3a pkt 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 4 lit. a", "art. 8 ust. 1 pkt 4 lit. b", "art. 8 ust. 1 pkt 4 lit. c", "art. 8 ust. 1 pkt 4 lit. d", "art. 8 ust. 1a", "art. 8 ust. 1b", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 1 pkt 1", "art. 8b ust. 1 pkt 2", "art. 8b ust. 2", "art. 8b ust. 3", "art. 8b ust. 4", "art. 8b ust. 5", "art. 8b ust. 6", "art. 8b ust. 7", "art. 8b ust. 8", "art. 9", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 1 pkt 1", "art. 9a ust. 1 pkt 2", "art. 9a ust. 1 pkt 2 lit. a", "art. 9a ust. 1 pkt 2 lit. b", "art. 9a ust. 1 pkt 2 lit. c", "art. 9a ust. 2", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 3", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 1 pkt 1", "art. 12a ust. 1 pkt 2", "art. 12a ust. 2", "art. 12a ust. 2 pkt 1", "art. 12a ust. 2 pkt 2", "art. 12a ust. 2 pkt 2 lit. a", "art. 12a ust. 2 pkt 2 lit. b", "art. 12a ust. 2 pkt 2 lit. c", "art. 12a ust. 2 pkt 2 lit. d", "art. 12a ust. 2 pkt 2 lit. e", "art. 12a ust. 2 pkt 2 lit. f", "art. 12a ust. 2 pkt 2 lit. g", "art. 12a ust. 2 pkt 3", "art. 12a ust. 2 pkt 3 lit. a", "art. 12a ust. 2 pkt 3 lit. b", "art. 12a ust. 2 pkt 3 lit. c", "art. 12a ust. 2 pkt 4", "art. 12a ust. 2 pkt 5", "art. 12a ust. 2 pkt 5 lit. a", "art. 12a ust. 2 pkt 5 lit. b", "art. 12a ust. 2 pkt 5 lit. c", "art. 12a ust. 2 pkt 5 lit. d", "art. 12a ust. 2 pkt 5 lit. e", "art. 12a ust. 3", "art. 12a ust. 4", "art. 12a ust. 4 pkt 1", "art. 12a ust. 4 pkt 1 lit. a", "art. 12a ust. 4 pkt 1 lit. b", "art. 12a ust. 4 pkt 2", "art. 12a ust. 4 pkt 2 lit. a", "art. 12a ust. 4 pkt 2 lit. b", "art. 12a ust. 5", "art. 12a ust. 6", "art. 12a ust. 6 pkt 1", "art. 12a ust. 6 pkt 2", "art. 12a ust. 6 pkt 3", "art. 12a ust. 6 pkt 3 lit. a", "art. 12a ust. 6 pkt 3 lit. b", "art. 12a ust. 6 pkt 4", "art. 12a ust. 6 pkt 4 lit. a", "art. 12a ust. 6 pkt 4 lit. b", "art. 12a ust. 7", "art. 12b", "art. 12b ust. 1", "art. 12b ust. 1 pkt 1", "art. 12b ust. 1 pkt 2", "art. 12b ust. 2", "art. 12b ust. 3", "art. 12b ust. 4", "art. 12b ust. 4 pkt 1", "art. 12b ust. 4 pkt 2", "art. 12b ust. 4 pkt 3", "art. 12b ust. 4 pkt 4", "art. 12b ust. 4 pkt 5", "art. 12b ust. 4 pkt 6", "art. 12b ust. 4 pkt 7", "art. 12b ust. 4 pkt 8", "art. 12b ust. 5", "art. 12b ust. 5 pkt 1", "art. 12b ust. 5 pkt 2", "art. 12b ust. 5 pkt 2 lit. a", "art. 12b ust. 5 pkt 2 lit. b", "art. 12b ust. 6", "art. 12b ust. 7", "art. 12b ust. 7 pkt 1", "art. 12b ust. 7 pkt 2", "art. 12b ust. 8", "art. 12b ust. 8 pkt 1", "art. 12b ust. 8 pkt 2", "art. 12c", "art. 41", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42 ust. 3", "art. 43", "art. 43a", "art. 43a pkt 1", "art. 43a pkt 1 lit. a", "art. 43a pkt 1 lit. b", "art. 43a pkt 2", "art. 43a pkt 3", "art. 43a pkt 4", "art. 43a pkt 5", "art. 43a pkt 6", "art. 43a pkt 7", "art. 43a pkt 8", "art. 43a pkt 9", "art. 44", "art. 44 ust. 1", "art. 44 ust. 2", "art. 44a", "art. 44a pkt 1", "art. 44a pkt 1 lit. a", "art. 44a pkt 1 lit. b", "art. 44a pkt 2", "art. 44a pkt 3", "art. 44b", "art. 44b ust. 1", "art. 44b ust. 2", "art. 45", "art. 46", "art. 47", "art. 48", "art. 48 ust. 1", "art. 48 ust. 1 pkt 1", "art. 48 ust. 1 pkt 2", "art. 48 ust. 2", "art. 48 ust. 3", "art. 49", "art. 50"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .ust⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .lit⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .pkt⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .pkt⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .pkt⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .ust⟩, ⟨164, .art⟩, ⟨165, .ust⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .ust⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .pkt⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .pkt⟩, ⟨215, .lit⟩, ⟨216, .lit⟩, ⟨217, .pkt⟩, ⟨218, .pkt⟩, ⟨219, .art⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .art⟩, ⟨232, .art⟩]
  refs := [⟨78, 12⟩, ⟨79, 12⟩, ⟨214, 19⟩, ⟨53, 24⟩, ⟨99, 44⟩, ⟨65, 45⟩, ⟨77, 52⟩, ⟨95, 52⟩, ⟨100, 52⟩, ⟨227, 53⟩, ⟨217, 70⟩, ⟨91, 73⟩, ⟨90, 76⟩, ⟨109, 76⟩, ⟨110, 94⟩, ⟨110, 97⟩, ⟨218, 103⟩, ⟨165, 121⟩, ⟨180, 121⟩, ⟨185, 121⟩, ⟨188, 121⟩, ⟨199, 121⟩, ⟨202, 124⟩, ⟨203, 146⟩, ⟨204, 153⟩, ⟨205, 154⟩, ⟨206, 165⟩, ⟨206, 168⟩, ⟨207, 186⟩, ⟨208, 187⟩, ⟨209, 188⟩, ⟨220, 193⟩, ⟨222, 193⟩, ⟨221, 198⟩, ⟨220, 210⟩, ⟨222, 210⟩, ⟨221, 213⟩, ⟨224, 231⟩, ⟨226, 231⟩]
  repealed := [3, 11, 60, 66, 87, 116, 119, 192, 197]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50]
  gaps := [(12, 41)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232]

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
-- luka: art. 12 -> art. 41

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2006_1539
