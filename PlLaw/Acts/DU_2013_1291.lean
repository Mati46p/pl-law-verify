import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2013/1291: Ustawa z dnia 11 października 2013 r. o szczególnych rozwiązaniach związanych z ochroną miejsc pracy (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2013_1291
open PlLaw

def act : Act where
  eli := "DU/2013/1291"
  title := "Ustawa z dnia 11 października 2013 r. o szczególnych rozwiązaniach związanych z ochroną miejsc pracy"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 2a", "art. 1 pkt 3", "art. 1 pkt 4", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 2 lit. a", "art. 3 ust. 1 pkt 2 lit. b", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1a", "art. 3 ust. 1a pkt 1", "art. 3 ust. 1a pkt 2", "art. 3 ust. 1a pkt 3", "art. 3 ust. 1a pkt 3 lit. a", "art. 3 ust. 1a pkt 3 lit. b", "art. 3 ust. 1a pkt 4", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 3 pkt 1", "art. 4 ust. 3 pkt 2", "art. 4 ust. 3 pkt 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 3", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2 pkt 1", "art. 8 ust. 2 pkt 2", "art. 8 ust. 2 pkt 3", "art. 8 ust. 2 pkt 4", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 3 pkt 3", "art. 8 ust. 3 pkt 4", "art. 8 ust. 3 pkt 5", "art. 8 ust. 3 pkt 6", "art. 8 ust. 3 pkt 7", "art. 8 ust. 3 pkt 8", "art. 8 ust. 3 pkt 9", "art. 8 ust. 3 pkt 10", "art. 8 ust. 4", "art. 8 ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 17 pkt 5", "art. 17 pkt 6", "art. 17 pkt 7", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 18 ust. 2 pkt 5", "art. 18 ust. 2 pkt 6", "art. 18 ust. 3", "art. 18 ust. 3 pkt 1", "art. 18 ust. 3 pkt 2", "art. 18 ust. 3 pkt 3", "art. 18 ust. 3 pkt 4", "art. 18 ust. 4", "art. 18 ust. 5", "art. 18 ust. 6", "art. 18 ust. 7", "art. 18 ust. 8", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2a", "art. 19 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 5", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2a", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 28 ust. 3", "art. 28 ust. 3 pkt 1", "art. 28 ust. 3 pkt 2", "art. 28 ust. 3 pkt 3", "art. 28 ust. 3 pkt 3 lit. a", "art. 28 ust. 3 pkt 3 lit. b", "art. 28 ust. 4", "art. 28 ust. 5", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 29 ust. 3", "art. 29a", "art. 30", "art. 30 ust. 1", "art. 30 ust. 1 pkt 1", "art. 30 ust. 1 pkt 1 lit. a", "art. 30 ust. 1 pkt 1 lit. b", "art. 30 ust. 1 pkt 1 lit. c", "art. 30 ust. 1 pkt 1 lit. d", "art. 30 ust. 1 pkt 1 lit. e", "art. 30 ust. 1 pkt 1 lit. f", "art. 30 ust. 1 pkt 1 lit. g", "art. 30 ust. 1 pkt 1 lit. h", "art. 30 ust. 1 pkt 1 lit. i", "art. 30 ust. 1 pkt 1 lit. j", "art. 30 ust. 1 pkt 2", "art. 30 ust. 1 pkt 2 lit. a", "art. 30 ust. 1 pkt 2 lit. b", "art. 30 ust. 1 pkt 2 lit. c", "art. 30 ust. 1 pkt 2 lit. d", "art. 30 ust. 1 pkt 2 lit. e", "art. 30 ust. 1 pkt 2 lit. f", "art. 30 ust. 1 pkt 2 lit. g", "art. 30 ust. 1 pkt 2 lit. h", "art. 30 ust. 1 pkt 2 lit. i", "art. 30 ust. 1 pkt 2 lit. j", "art. 30 ust. 2", "art. 30 ust. 3", "art. 30a", "art. 30a ust. 1", "art. 30a ust. 2", "art. 30a ust. 3", "art. 30a ust. 4", "art. 30a ust. 5", "art. 30a ust. 6", "art. 30a ust. 7", "art. 30a ust. 8", "art. 30a ust. 9", "art. 30a ust. 9 pkt 1", "art. 30a ust. 9 pkt 2", "art. 30b", "art. 31", "art. 32", "art. 33", "art. 34"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .pkt⟩, ⟨24, .ust⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .ust⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .art⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .art⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .lit⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .lit⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .lit⟩, ⟨189, .pkt⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .lit⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .art⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .art⟩]
  refs := [⟨2, 11⟩, ⟨44, 11⟩, ⟨67, 11⟩, ⟨68, 11⟩, ⟨118, 11⟩, ⟨140, 11⟩, ⟨145, 11⟩, ⟨55, 12⟩, ⟨57, 13⟩, ⟨49, 14⟩, ⟨50, 15⟩, ⟨3, 17⟩, ⟨118, 17⟩, ⟨140, 17⟩, ⟨145, 17⟩, ⟨175, 17⟩, ⟨203, 17⟩, ⟨204, 17⟩, ⟨205, 17⟩, ⟨55, 18⟩, ⟨58, 24⟩, ⟨45, 28⟩, ⟨51, 29⟩, ⟨77, 36⟩, ⟨44, 38⟩, ⟨45, 38⟩, ⟨58, 38⟩, ⟨67, 38⟩, ⟨69, 38⟩, ⟨70, 38⟩, ⟨72, 38⟩, ⟨73, 38⟩, ⟨74, 38⟩, ⟨76, 38⟩, ⟨79, 38⟩, ⟨80, 38⟩, ⟨81, 38⟩, ⟨83, 38⟩, ⟨84, 38⟩, ⟨89, 38⟩, ⟨96, 38⟩, ⟨97, 38⟩, ⟨76, 39⟩, ⟨58, 43⟩, ⟨67, 43⟩, ⟨69, 43⟩, ⟨70, 43⟩, ⟨74, 43⟩, ⟨79, 43⟩, ⟨84, 43⟩, ⟨89, 43⟩, ⟨96, 43⟩, ⟨97, 43⟩, ⟨129, 44⟩, ⟨149, 65⟩, ⟨149, 66⟩, ⟨200, 67⟩, ⟨71, 69⟩, ⟨74, 69⟩, ⟨94, 70⟩, ⟨88, 71⟩, ⟨97, 71⟩, ⟨78, 74⟩, ⟨149, 74⟩, ⟨87, 85⟩, ⟨149, 85⟩, ⟨150, 85⟩, ⟨149, 89⟩, ⟨135, 98⟩, ⟨129, 99⟩, ⟨137, 99⟩, ⟨139, 99⟩, ⟨140, 99⟩, ⟨151, 113⟩, ⟨151, 117⟩, ⟨200, 118⟩, ⟨144, 120⟩, ⟨136, 133⟩, ⟨151, 133⟩, ⟨152, 133⟩, ⟨151, 139⟩, ⟨149, 140⟩, ⟨175, 154⟩, ⟨175, 160⟩, ⟨172, 163⟩, ⟨172, 163⟩, ⟨173, 163⟩, ⟨174, 163⟩, ⟨175, 171⟩, ⟨153, 177⟩, ⟨203, 181⟩, ⟨95, 214⟩]
  repealed := [52]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218]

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

end PlLaw.Acts.DU_2013_1291
