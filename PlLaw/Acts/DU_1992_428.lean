import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1992/428: Ustawa z dnia 7 października 1992 r. o regionalnych izbach obrachunkowych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1992_428
open PlLaw

def act : Act where
  eli := "DU/1992/428"
  title := "Ustawa z dnia 7 października 1992 r. o regionalnych izbach obrachunkowych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 1a", "art. 1 ust. 2 pkt 2", "art. 1 ust. 2 pkt 3", "art. 1 ust. 2 pkt 4", "art. 1 ust. 2 pkt 4a", "art. 1 ust. 2 pkt 5", "art. 1 ust. 2 pkt 6", "art. 1 ust. 2 pkt 7", "art. 1 ust. 3", "art. 1 ust. 4", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 3", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7a ust. 3", "art. 7a ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 1 pkt 4", "art. 8 ust. 1 pkt 5", "art. 8 ust. 1 pkt 6", "art. 8 ust. 1 pkt 7", "art. 8 ust. 1 pkt 8", "art. 8 ust. 1 pkt 9", "art. 8 ust. 2", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1a", "art. 9 ust. 1b", "art. 9 ust. 1c", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9a", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10a ust. 4", "art. 10a ust. 5", "art. 10a ust. 6", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1 pkt 1", "art. 11 ust. 1 pkt 2", "art. 11 ust. 1 pkt 3", "art. 11 ust. 1 pkt 4", "art. 11 ust. 1 pkt 5", "art. 11 ust. 1 pkt 6", "art. 11 ust. 1 pkt 7", "art. 11 ust. 2", "art. 11 ust. 2a", "art. 11 ust. 3", "art. 11 ust. 4", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 4", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 13 pkt 3", "art. 13 pkt 4", "art. 13 pkt 5", "art. 13 pkt 6", "art. 13 pkt 7", "art. 13 pkt 8", "art. 13 pkt 9", "art. 13 pkt 10", "art. 13 pkt 11", "art. 13 pkt 12", "art. 13 pkt 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15 ust. 8", "art. 15 ust. 8 pkt 1", "art. 15 ust. 8 pkt 2", "art. 15 ust. 8 pkt 3", "art. 15 ust. 8 pkt 4", "art. 15 ust. 8 pkt 5", "art. 15 ust. 9", "art. 15 ust. 9 pkt 1", "art. 15 ust. 9 pkt 2", "art. 15 ust. 9 pkt 3", "art. 15 ust. 10", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 2", "art. 15a ust. 3", "art. 15a ust. 4", "art. 15a ust. 5", "art. 15a ust. 6", "art. 15a ust. 7", "art. 15a ust. 8", "art. 15a ust. 9", "art. 15a ust. 10", "art. 15a ust. 11", "art. 15a ust. 12", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16 ust. 4", "art. 16 ust. 5", "art. 16 ust. 6", "art. 16 ust. 7", "art. 16 ust. 8", "art. 16 ust. 9", "art. 16 ust. 10", "art. 16 ust. 11", "art. 16 ust. 12", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 2", "art. 16a ust. 3", "art. 16a ust. 4", "art. 16a ust. 5", "art. 16a ust. 6", "art. 16a ust. 7", "art. 16b", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1 pkt 1", "art. 17 ust. 1 pkt 2", "art. 17 ust. 1 pkt 3", "art. 17 ust. 1 pkt 4", "art. 17 ust. 1 pkt 5", "art. 17 ust. 1 pkt 6", "art. 17 ust. 1 pkt 7", "art. 17 ust. 1 pkt 8", "art. 17 ust. 1 pkt 9", "art. 17 ust. 1 pkt 10", "art. 17 ust. 1 pkt 11", "art. 17 ust. 2", "art. 17 ust. 2a", "art. 17 ust. 3", "art. 17 ust. 3 pkt 1", "art. 17 ust. 3 pkt 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 1 pkt 4", "art. 18 ust. 1 pkt 5", "art. 18 ust. 1 pkt 5a", "art. 18 ust. 1 pkt 5b", "art. 18 ust. 1 pkt 5c", "art. 18 ust. 1 pkt 5d", "art. 18 ust. 1 pkt 6", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18a", "art. 18a ust. 1", "art. 18a ust. 2", "art. 18a ust. 3", "art. 18a ust. 4", "art. 18a ust. 5", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25a", "art. 25a ust. 1", "art. 25a ust. 1 pkt 1", "art. 25a ust. 1 pkt 2", "art. 25a ust. 1 pkt 3", "art. 25a ust. 1 pkt 4", "art. 25a ust. 1 pkt 5", "art. 25a ust. 1 pkt 6", "art. 25a ust. 1 pkt 7", "art. 25a ust. 1 pkt 8", "art. 25a ust. 2", "art. 25a ust. 3", "art. 25a ust. 4", "art. 25a ust. 5", "art. 25aa", "art. 25aa ust. 1", "art. 25aa ust. 2", "art. 25aa ust. 3", "art. 25aa ust. 4", "art. 25b", "art. 25b ust. 1", "art. 25b ust. 2", "art. 25b ust. 3", "art. 25b ust. 4", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26a", "art. 26a ust. 1", "art. 26a ust. 1 pkt 1", "art. 26a ust. 1 pkt 2", "art. 26a ust. 2", "art. 26a ust. 3", "art. 26a ust. 4", "art. 26a ust. 5", "art. 26a ust. 6", "art. 26a ust. 7", "art. 27", "art. 28", "art. 29"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .art⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .art⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .art⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .art⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩, ⟨225, .pkt⟩, ⟨226, .pkt⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .art⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .ust⟩, ⟨240, .ust⟩, ⟨241, .art⟩, ⟨242, .ust⟩, ⟨243, .ust⟩, ⟨244, .art⟩, ⟨245, .ust⟩, ⟨246, .pkt⟩, ⟨247, .pkt⟩, ⟨248, .ust⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .ust⟩, ⟨254, .art⟩, ⟨255, .art⟩, ⟨256, .art⟩]
  refs := [⟨22, 2⟩, ⟨98, 2⟩, ⟨187, 2⟩, ⟨209, 2⟩, ⟨29, 3⟩, ⟨19, 5⟩, ⟨28, 10⟩, ⟨32, 10⟩, ⟨154, 18⟩, ⟨2, 70⟩, ⟨176, 70⟩, ⟨200, 90⟩, ⟨203, 92⟩, ⟨197, 95⟩, ⟨167, 96⟩, ⟨136, 110⟩, ⟨148, 116⟩, ⟨152, 136⟩, ⟨120, 150⟩, ⟨177, 200⟩]
  repealed := [24, 30, 89, 91, 93, 94, 170, 205, 206, 213]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243, 244, 245, 246, 247, 248, 249, 250, 251, 252, 253, 254, 255, 256]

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

end PlLaw.Acts.DU_1992_428
