import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/226: Ustawa z dnia 12 lutego 2010 r. o rekapitalizacji niektórych instytucji oraz o rządowych instrumentach stabilizacji finansowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/505 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2010_226
open PlLaw

def act : Act where
  eli := "DU/2010/226"
  title := "Ustawa z dnia 12 lutego 2010 r. o rekapitalizacji niektórych instytucji oraz o rządowych instrumentach stabilizacji finansowej"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 3", "art. 1 ust. 3 pkt 1", "art. 1 ust. 3 pkt 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 13a", "art. 2 pkt 14", "art. 2 pkt 15", "art. 2 pkt 16", "art. 2 pkt 17", "art. 2 pkt 18", "art. 2 pkt 19", "art. 2 pkt 19a", "art. 2 pkt 20", "art. 2 pkt 21", "art. 2 pkt 22", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 1a", "art. 2a ust. 2", "art. 2a ust. 2 pkt 1", "art. 2a ust. 2 pkt 2", "art. 2a ust. 2 pkt 3", "art. 2a ust. 2 pkt 4", "art. 2a ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 6", "art. 3 ust. 6 pkt 1", "art. 3 ust. 6 pkt 2", "art. 3 ust. 7", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1a", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 2 pkt 4", "art. 6 ust. 2a", "art. 6 ust. 2a pkt 1", "art. 6 ust. 2a pkt 2", "art. 6 ust. 2a pkt 3", "art. 6 ust. 2a pkt 4", "art. 6 ust. 2a pkt 5", "art. 6 ust. 2a pkt 5 lit. a", "art. 6 ust. 2a pkt 5 lit. b", "art. 6 ust. 2a pkt 5 lit. c", "art. 6 ust. 2a pkt 5 lit. d", "art. 6 ust. 2a pkt 5 lit. e", "art. 6 ust. 2a pkt 5 lit. f", "art. 6 ust. 2a pkt 6", "art. 6 ust. 3", "art. 6 ust. 3a", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 5 pkt 1", "art. 6 ust. 5 pkt 2", "art. 6 ust. 5 pkt 3", "art. 6 ust. 5 pkt 4", "art. 6 ust. 5 pkt 5", "art. 6 ust. 5 pkt 6", "art. 6 ust. 5 pkt 7", "art. 6 ust. 5 pkt 8", "art. 6 ust. 5 pkt 9", "art. 6 ust. 6", "art. 6 ust. 7", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1a", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7a", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1a", "art. 9 ust. 2", "art. 9 ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 2 pkt 1", "art. 10 ust. 2 pkt 2", "art. 10 ust. 2 pkt 3", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 13", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 1 pkt 1", "art. 19a ust. 1 pkt 2", "art. 19a ust. 1 pkt 3", "art. 19a ust. 2", "art. 19a ust. 2 pkt 1", "art. 19a ust. 2 pkt 2", "art. 19a ust. 3", "art. 19a ust. 4", "art. 19a ust. 5", "art. 19a ust. 5 pkt 1", "art. 19a ust. 5 pkt 2", "art. 19a ust. 6", "art. 19a ust. 7", "art. 19a ust. 8", "art. 19a ust. 9", "art. 19b", "art. 19b ust. 1", "art. 19b ust. 2", "art. 19b ust. 3", "art. 19b ust. 3a", "art. 19b ust. 3b", "art. 19b ust. 4", "art. 19b ust. 5", "art. 19c", "art. 19c ust. 1", "art. 19c ust. 1 pkt 1", "art. 19c ust. 1 pkt 2", "art. 19c ust. 1 pkt 3", "art. 19c ust. 2", "art. 19c ust. 2 pkt 1", "art. 19c ust. 2 pkt 2", "art. 19c ust. 2 pkt 3", "art. 19c ust. 2 pkt 4", "art. 19c ust. 2 pkt 5", "art. 19c ust. 2 pkt 6", "art. 19c ust. 3", "art. 19c ust. 4", "art. 19d", "art. 19d ust. 1", "art. 19d ust. 1a", "art. 19d ust. 1a pkt 1", "art. 19d ust. 1a pkt 2", "art. 19d ust. 1a pkt 3", "art. 19d ust. 1a pkt 4", "art. 19d ust. 1a pkt 5", "art. 19d ust. 1a pkt 6", "art. 19d ust. 1a pkt 7", "art. 19d ust. 1a pkt 8", "art. 19d ust. 1b", "art. 19d ust. 1c", "art. 19d ust. 1d", "art. 19d ust. 1e", "art. 19d ust. 2", "art. 19d ust. 3", "art. 19d ust. 4", "art. 19d ust. 4a", "art. 19d ust. 4b", "art. 19d ust. 5", "art. 19d ust. 6", "art. 19d ust. 6 pkt 1", "art. 19d ust. 6 pkt 2", "art. 19e", "art. 19e ust. 1", "art. 19e ust. 1 pkt 1", "art. 19e ust. 1 pkt 2", "art. 19e ust. 1 pkt 3", "art. 19e ust. 2", "art. 19f", "art. 19f ust. 1", "art. 19f ust. 2", "art. 19f ust. 3", "art. 19f ust. 4", "art. 19f ust. 5", "art. 19f ust. 6", "art. 19f ust. 6a", "art. 19f ust. 6b", "art. 19f ust. 6c", "art. 19f ust. 7", "art. 19f ust. 8", "art. 19f ust. 9", "art. 19g", "art. 19g ust. 1", "art. 19g ust. 2", "art. 19g ust. 3", "art. 19h", "art. 19h ust. 1", "art. 19h ust. 2", "art. 19h ust. 3", "art. 19i", "art. 19i ust. 1", "art. 19i ust. 2", "art. 19i ust. 3", "art. 19i ust. 4", "art. 19i ust. 5", "art. 19i ust. 6", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2a", "art. 21 ust. 3", "art. 21 ust. 4", "art. 22", "art. 23", "art. 24", "art. 25"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .art⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .art⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .ust⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .ust⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .art⟩, ⟨197, .ust⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .art⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .art⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .art⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .art⟩, ⟨231, .ust⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .ust⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩]
  refs := [⟨38, 10⟩, ⟨136, 36⟩, ⟨137, 36⟩, ⟨139, 36⟩, ⟨140, 36⟩, ⟨159, 36⟩, ⟨173, 36⟩, ⟨174, 36⟩, ⟨184, 36⟩, ⟨185, 36⟩, ⟨186, 36⟩, ⟨187, 36⟩, ⟨104, 75⟩, ⟨107, 75⟩, ⟨121, 75⟩, ⟨104, 83⟩, ⟨107, 83⟩, ⟨61, 86⟩, ⟨109, 113⟩, ⟨156, 134⟩, ⟨217, 134⟩, ⟨220, 134⟩, ⟨221, 134⟩, ⟨154, 142⟩, ⟨155, 142⟩, ⟨221, 142⟩, ⟨156, 159⟩, ⟨229, 159⟩, ⟨238, 159⟩, ⟨197, 173⟩, ⟨204, 173⟩, ⟨209, 173⟩, ⟨227, 173⟩, ⟨228, 173⟩]
  repealed := [101, 105, 146, 152, 208, 231, 232, 233, 243]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 20, 21, 22, 23, 24, 25]
  gaps := [(13, 20)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244]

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
-- luka: art. 13 -> art. 20

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2010_226
