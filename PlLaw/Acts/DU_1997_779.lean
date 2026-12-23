import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/779: Ustawa z dnia 29 sierpnia 1997 r. o strażach gminnych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1997_779
open PlLaw

def act : Act where
  eli := "DU/1997/779"
  title := "Ustawa z dnia 29 sierpnia 1997 r. o strażach gminnych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 2 pkt 1", "art. 3 ust. 2 pkt 2", "art. 3 ust. 2 pkt 3", "art. 3 ust. 2 pkt 4", "art. 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8a", "art. 8a pkt 1", "art. 8a pkt 2", "art. 8a pkt 3", "art. 8a pkt 4", "art. 8a pkt 5", "art. 8a pkt 6", "art. 8a pkt 7", "art. 8a pkt 8", "art. 8a pkt 9", "art. 8a pkt 10", "art. 8a pkt 11", "art. 8a pkt 12", "art. 8a pkt 13", "art. 8a pkt 14", "art. 8a pkt 15", "art. 8a pkt 16", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 3", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 5 pkt 1", "art. 9 ust. 5 pkt 2", "art. 9 ust. 5 pkt 3", "art. 9 ust. 5 pkt 4", "art. 9 ust. 5 pkt 5", "art. 9 ust. 5 pkt 6", "art. 9 ust. 5a", "art. 9 ust. 5b", "art. 9 ust. 6", "art. 9 ust. 7", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 1 pkt 1", "art. 9a ust. 1 pkt 2", "art. 9a ust. 1 pkt 3", "art. 9a ust. 2", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 1 pkt 1", "art. 10a ust. 1 pkt 2", "art. 10a ust. 2", "art. 10b", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 11 pkt 2a", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 11 pkt 8", "art. 11 pkt 9", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 3a", "art. 12 ust. 1 pkt 3b", "art. 12 ust. 1 pkt 4", "art. 12 ust. 1 pkt 5", "art. 12 ust. 1 pkt 6", "art. 12 ust. 1 pkt 7", "art. 12 ust. 1 pkt 8", "art. 12 ust. 1 pkt 9", "art. 12 ust. 1 pkt 10", "art. 12 ust. 1a", "art. 12 ust. 1b", "art. 12 ust. 1c", "art. 12 ust. 1c pkt 1", "art. 12 ust. 1c pkt 2", "art. 12 ust. 1c pkt 3", "art. 12 ust. 1d", "art. 12 ust. 1e", "art. 12 ust. 1e pkt 1", "art. 12 ust. 1e pkt 2", "art. 12 ust. 1e pkt 3", "art. 12 ust. 1e pkt 4", "art. 12 ust. 1f", "art. 12 ust. 1g", "art. 12 ust. 1h", "art. 12 ust. 1i", "art. 12 ust. 1j", "art. 12 ust. 1k", "art. 12 ust. 1k pkt 1", "art. 12 ust. 1k pkt 2", "art. 12 ust. 1k pkt 3", "art. 12 ust. 1k pkt 4", "art. 12 ust. 1k pkt 5", "art. 12 ust. 1k pkt 6", "art. 12 ust. 1k pkt 7", "art. 12 ust. 1k pkt 8", "art. 12 ust. 1k pkt 9", "art. 12 ust. 1l", "art. 12 ust. 1m", "art. 12 ust. 1n", "art. 12 ust. 1o", "art. 12 ust. 1p", "art. 12 ust. 1q", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 12a ust. 3", "art. 12b", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14a", "art. 14b", "art. 14c", "art. 14d", "art. 14e", "art. 14f", "art. 14g", "art. 14h", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 2", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 23", "art. 24", "art. 24 pkt 1", "art. 24 pkt 2", "art. 24 pkt 3", "art. 24 pkt 4", "art. 24 pkt 5", "art. 24 pkt 6", "art. 24 pkt 7", "art. 24 pkt 8", "art. 24a", "art. 24a ust. 1", "art. 24a ust. 2", "art. 24a ust. 3", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 26", "art. 26a", "art. 26a ust. 1", "art. 26a ust. 2", "art. 26a ust. 3", "art. 26a ust. 4", "art. 26a ust. 5", "art. 26a ust. 6", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 6", "art. 27 pkt 7", "art. 28", "art. 29", "art. 29 ust. 1", "art. 29 ust. 1 pkt 1", "art. 29 ust. 1 pkt 2", "art. 29 ust. 1 pkt 3", "art. 29 ust. 1 pkt 4", "art. 29 ust. 2", "art. 29a", "art. 29a ust. 1", "art. 29a ust. 2", "art. 29a ust. 3", "art. 29a ust. 4", "art. 29a ust. 5", "art. 29a ust. 6", "art. 29b", "art. 29b ust. 1", "art. 29b ust. 2", "art. 29b ust. 3", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 32", "art. 33", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 39", "art. 39 ust. 1", "art. 39 ust. 2", "art. 39 ust. 3", "art. 39 ust. 4", "art. 40", "art. 41"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .art⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .art⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .art⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .art⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .pkt⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .ust⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .ust⟩, ⟨230, .ust⟩, ⟨231, .art⟩, ⟨232, .ust⟩, ⟨233, .ust⟩, ⟨234, .ust⟩, ⟨235, .art⟩, ⟨236, .ust⟩, ⟨237, .ust⟩, ⟨238, .art⟩, ⟨239, .art⟩, ⟨240, .art⟩, ⟨241, .art⟩, ⟨242, .art⟩, ⟨243, .art⟩, ⟨244, .art⟩, ⟨245, .art⟩, ⟨246, .ust⟩, ⟨247, .ust⟩, ⟨248, .art⟩, ⟨249, .ust⟩, ⟨250, .ust⟩, ⟨251, .ust⟩, ⟨252, .ust⟩, ⟨253, .art⟩, ⟨254, .art⟩]
  refs := [⟨47, 65⟩, ⟨71, 65⟩, ⟨72, 65⟩, ⟨92, 73⟩, ⟨94, 73⟩, ⟨94, 82⟩, ⟨60, 83⟩, ⟨162, 88⟩, ⟨168, 88⟩, ⟨99, 90⟩, ⟨139, 90⟩, ⟨45, 93⟩, ⟨179, 93⟩, ⟨175, 95⟩, ⟨175, 147⟩, ⟨168, 165⟩, ⟨75, 194⟩, ⟨234, 208⟩]
  repealed := [23, 106, 108, 146, 152, 153, 154, 155, 156, 157, 158, 170, 171, 172, 174, 216]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41]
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

end PlLaw.Acts.DU_1997_779
