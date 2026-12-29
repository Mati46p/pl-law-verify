import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2010/44: Ustawa z dnia 17 grudnia 2009 r. o dochodzeniu roszczeń w postępowaniu grupowym (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1485 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2010_44
open PlLaw

def act : Act where
  eli := "DU/2010/44"
  title := "Ustawa z dnia 17 grudnia 2009 r. o dochodzeniu roszczeń w postępowaniu grupowym"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2a", "art. 1 ust. 2b", "art. 1 ust. 2c", "art. 1 ust. 2d", "art. 1 ust. 2e", "art. 1 ust. 3", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 1a ust. 4", "art. 1a ust. 5", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 2a", "art. 2 ust. 3", "art. 2 ust. 4", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2a", "art. 4 ust. 2a pkt 1", "art. 4 ust. 2a pkt 2", "art. 4 ust. 3", "art. 4 ust. 3a", "art. 4 ust. 3b", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4a", "art. 4a ust. 1", "art. 4a ust. 2", "art. 4b", "art. 4c", "art. 5", "art. 5a", "art. 5a ust. 1", "art. 5a ust. 2", "art. 5a ust. 3", "art. 5a ust. 3 pkt 1", "art. 5a ust. 3 pkt 2", "art. 5a ust. 4", "art. 5a ust. 4 pkt 1", "art. 5a ust. 4 pkt 2", "art. 5a ust. 5", "art. 5a ust. 6", "art. 5b", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1 pkt 1", "art. 6 ust. 1 pkt 2", "art. 6 ust. 1 pkt 3", "art. 6 ust. 1 pkt 4", "art. 6 ust. 1a", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 7 pkt 1", "art. 6 ust. 7 pkt 2", "art. 6 ust. 7 pkt 3", "art. 6 ust. 8", "art. 6a", "art. 6a pkt 1", "art. 6a pkt 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7a", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 9", "art. 9a", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1a", "art. 10 ust. 2", "art. 10 ust. 2a", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 4 pkt 1", "art. 10 ust. 4 pkt 2", "art. 10 ust. 5", "art. 10a", "art. 10aa", "art. 10aa ust. 1", "art. 10aa ust. 2", "art. 10aa ust. 2 pkt 1", "art. 10aa ust. 2 pkt 1 lit. a", "art. 10aa ust. 2 pkt 1 lit. b", "art. 10aa ust. 2 pkt 2", "art. 10aa ust. 3", "art. 10aa ust. 4", "art. 10aa ust. 4 pkt 1", "art. 10aa ust. 4 pkt 2", "art. 10aa ust. 5", "art. 10aa ust. 6", "art. 10aa ust. 7", "art. 10aa ust. 7 pkt 1", "art. 10aa ust. 7 pkt 2", "art. 10ab", "art. 10ab ust. 1", "art. 10ab ust. 2", "art. 10b", "art. 10c", "art. 10c ust. 1", "art. 10c ust. 2", "art. 10c ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 2 pkt 1", "art. 11 ust. 2 pkt 2", "art. 11 ust. 2 pkt 3", "art. 11 ust. 2 pkt 4", "art. 11 ust. 2 pkt 5", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 11a ust. 2 lit. a", "art. 11a ust. 2 lit. b", "art. 11a ust. 2 lit. c", "art. 11a ust. 3", "art. 11a ust. 4", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 14", "art. 15", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 2", "art. 16a ust. 3", "art. 16b", "art. 16b ust. 1", "art. 16b ust. 2", "art. 16b ust. 3", "art. 16c", "art. 16c ust. 1", "art. 16c ust. 1 pkt 1", "art. 16c ust. 1 pkt 2", "art. 16c ust. 2", "art. 16c ust. 2 pkt 1", "art. 16c ust. 2 pkt 2", "art. 16c ust. 2 pkt 3", "art. 16c ust. 2 pkt 4", "art. 16c ust. 3", "art. 16c ust. 3 pkt 1", "art. 16c ust. 3 pkt 2", "art. 16c ust. 3 pkt 3", "art. 16d", "art. 16e", "art. 16e ust. 1", "art. 16e ust. 2", "art. 16e ust. 3", "art. 16f", "art. 16g", "art. 16g ust. 1", "art. 16g ust. 1 pkt 1", "art. 16g ust. 1 pkt 2", "art. 16g ust. 2", "art. 16g ust. 3", "art. 16g ust. 4", "art. 16g ust. 5", "art. 16g ust. 6", "art. 16g ust. 7", "art. 16g ust. 8", "art. 16h", "art. 16h ust. 1", "art. 16h ust. 1 pkt 1", "art. 16h ust. 1 pkt 2", "art. 16h ust. 1 pkt 3", "art. 16h ust. 2", "art. 16h ust. 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 2a", "art. 17 ust. 3", "art. 17 ust. 3a", "art. 17 ust. 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18a", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19a", "art. 19a ust. 1", "art. 19a ust. 2", "art. 20", "art. 20a", "art. 20a ust. 1", "art. 20a ust. 2", "art. 20a ust. 3", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 2a", "art. 21 ust. 2b", "art. 21 ust. 3", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23a", "art. 23a ust. 1", "art. 23a ust. 1 pkt 1", "art. 23a ust. 1 pkt 2", "art. 23a ust. 2", "art. 23b", "art. 23b ust. 1", "art. 23b ust. 2", "art. 23c", "art. 23c ust. 1", "art. 23c ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 26"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .art⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .ust⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .ust⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .art⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .art⟩, ⟨207, .art⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .art⟩, ⟨211, .ust⟩, ⟨212, .ust⟩, ⟨213, .art⟩, ⟨214, .art⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .ust⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .ust⟩, ⟨227, .ust⟩, ⟨228, .art⟩, ⟨229, .ust⟩, ⟨230, .pkt⟩, ⟨231, .pkt⟩, ⟨232, .ust⟩, ⟨233, .art⟩, ⟨234, .ust⟩, ⟨235, .ust⟩, ⟨236, .art⟩, ⟨237, .ust⟩, ⟨238, .ust⟩, ⟨239, .art⟩, ⟨240, .ust⟩, ⟨241, .ust⟩, ⟨242, .art⟩, ⟨243, .art⟩]
  refs := [⟨215, 2⟩, ⟨64, 14⟩, ⟨69, 14⟩, ⟨121, 14⟩, ⟨4, 19⟩, ⟨59, 19⟩, ⟨69, 36⟩, ⟨52, 42⟩, ⟨86, 77⟩, ⟨86, 85⟩, ⟨201, 92⟩, ⟨46, 109⟩, ⟨46, 115⟩, ⟨137, 123⟩, ⟨136, 125⟩, ⟨196, 146⟩, ⟨160, 150⟩, ⟨157, 161⟩, ⟨191, 173⟩, ⟨206, 204⟩, ⟨200, 211⟩, ⟨237, 234⟩]
  repealed := [89]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234, 235, 236, 237, 238, 239, 240, 241, 242, 243]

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

end PlLaw.Acts.DU_2010_44
