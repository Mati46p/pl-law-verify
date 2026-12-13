import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1996/32: Ustawa z dnia 30 listopada 1995 r. o pomocy państwa w spłacie niektórych kredytów mieszkaniowych, udzielaniu premii gwarancyjnych oraz refundacji bankom wypłaconych premii gwarancyjnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1774 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_1996_32
open PlLaw

def act : Act where
  eli := "DU/1996/32"
  title := "Ustawa z dnia 30 listopada 1995 r. o pomocy państwa w spłacie niektórych kredytów mieszkaniowych, udzielaniu premii gwarancyjnych oraz refundacji bankom wypłaconych premii gwarancyjnych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 5", "art. 3 ust. 1 pkt 6", "art. 3 ust. 1 pkt 7", "art. 3 ust. 1 pkt 8", "art. 3 ust. 1 pkt 8a", "art. 3 ust. 1 pkt 9", "art. 3 ust. 1 pkt 10", "art. 3 ust. 1 pkt 11", "art. 3 ust. 1 pkt 11a", "art. 3 ust. 1 pkt 12", "art. 3 ust. 1 pkt 13", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3a", "art. 3a ust. 1", "art. 3a ust. 1 pkt 1", "art. 3a ust. 1 pkt 1 lit. a", "art. 3a ust. 1 pkt 1 lit. b", "art. 3a ust. 1 pkt 2", "art. 3a ust. 1 pkt 2 lit. a", "art. 3a ust. 1 pkt 2 lit. b", "art. 3a ust. 1 pkt 2 lit. c", "art. 3a ust. 1 pkt 3", "art. 3a ust. 1 pkt 3 lit. a", "art. 3a ust. 1 pkt 3 lit. b", "art. 3a ust. 1 pkt 3 lit. c", "art. 3a ust. 2", "art. 3a ust. 3", "art. 3a ust. 3 pkt 1", "art. 3a ust. 3 pkt 2", "art. 3a ust. 3a", "art. 3a ust. 3a pkt 1", "art. 3a ust. 3a pkt 1 lit. a", "art. 3a ust. 3a pkt 1 lit. b", "art. 3a ust. 3a pkt 1 lit. c", "art. 3a ust. 3a pkt 2", "art. 3a ust. 3a pkt 3", "art. 3a ust. 4", "art. 3a ust. 4a", "art. 3a ust. 5", "art. 3a ust. 5 pkt 1", "art. 3a ust. 5 pkt 1 lit. a", "art. 3a ust. 5 pkt 1 lit. b", "art. 3a ust. 5 pkt 1 lit. c", "art. 3a ust. 5 pkt 1 lit. d", "art. 3a ust. 5 pkt 2", "art. 3a ust. 5a", "art. 3a ust. 5a pkt 1", "art. 3a ust. 5a pkt 2", "art. 3a ust. 6", "art. 3a ust. 7", "art. 3b", "art. 3b ust. 1", "art. 3b ust. 2", "art. 3b ust. 2 pkt 1", "art. 3b ust. 2 pkt 2", "art. 3b ust. 3", "art. 3b ust. 4", "art. 3c", "art. 3c ust. 1", "art. 3c ust. 2", "art. 3d", "art. 3d ust. 1", "art. 3d ust. 2", "art. 3d ust. 2 pkt 1", "art. 3d ust. 2 pkt 2", "art. 3d ust. 2 pkt 3", "art. 3d ust. 2 pkt 4", "art. 3d ust. 2 pkt 5", "art. 3d ust. 2 pkt 6", "art. 3d ust. 2 pkt 7", "art. 3d ust. 2 pkt 8", "art. 3d ust. 2 pkt 9", "art. 3d ust. 3", "art. 3e", "art. 3e ust. 1", "art. 3e ust. 2", "art. 3e ust. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 1 pkt 1", "art. 4 ust. 1 pkt 2", "art. 4 ust. 1 pkt 3", "art. 4 ust. 1 pkt 4", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 5 pkt 1", "art. 4 ust. 5 pkt 1 lit. a", "art. 4 ust. 5 pkt 1 lit. b", "art. 4 ust. 5 pkt 1 lit. c", "art. 4 ust. 5 pkt 1 lit. d", "art. 4 ust. 5 pkt 2", "art. 4 ust. 5 pkt 3", "art. 4 ust. 5 pkt 4", "art. 4 ust. 5 pkt 5", "art. 4 ust. 5 pkt 6", "art. 5", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 1a", "art. 6 ust. 2", "art. 6 ust. 2a", "art. 6 ust. 2b", "art. 6 ust. 3", "art. 6 ust. 3a", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2a", "art. 7 ust. 2b", "art. 7 ust. 2c", "art. 7 ust. 2d", "art. 7 ust. 3", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 2a", "art. 8 ust. 2b", "art. 8 ust. 3", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 8a ust. 4", "art. 8a ust. 5", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 3 pkt 1", "art. 9 ust. 3 pkt 2", "art. 9 ust. 3 pkt 3", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 2", "art. 9a ust. 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1 pkt 1", "art. 10 ust. 1 pkt 2", "art. 10 ust. 1 pkt 3", "art. 10 ust. 1 pkt 4", "art. 10 ust. 1 pkt 5", "art. 10 ust. 1a", "art. 10 ust. 1b", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10a", "art. 10a ust. 1", "art. 10a ust. 2", "art. 10a ust. 3", "art. 10b", "art. 10b ust. 1", "art. 10b ust. 2", "art. 10b ust. 2 pkt 1", "art. 10b ust. 2 pkt 2", "art. 10b ust. 2 pkt 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 11a", "art. 11b", "art. 11c", "art. 11d", "art. 11e", "art. 11e ust. 1", "art. 11e ust. 2", "art. 12", "art. 12a", "art. 12b", "art. 12b ust. 1", "art. 12b ust. 2", "art. 13", "art. 14", "art. 15", "art. 16"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .art⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .ust⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .art⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .art⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .art⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .art⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩]
  refs := [⟨21, 2⟩, ⟨96, 2⟩, ⟨103, 2⟩, ⟨115, 2⟩, ⟨69, 8⟩, ⟨31, 10⟩, ⟨57, 10⟩, ⟨64, 10⟩, ⟨40, 11⟩, ⟨37, 15⟩, ⟨46, 15⟩, ⟨54, 15⟩, ⟨60, 15⟩, ⟨38, 20⟩, ⟨44, 20⟩, ⟨46, 20⟩, ⟨54, 20⟩, ⟨61, 20⟩, ⟨79, 22⟩, ⟨90, 22⟩, ⟨45, 27⟩, ⟨46, 27⟩, ⟨52, 27⟩, ⟨53, 27⟩, ⟨56, 27⟩, ⟨63, 27⟩, ⟨67, 27⟩, ⟨73, 27⟩, ⟨76, 27⟩, ⟨77, 27⟩, ⟨92, 27⟩, ⟨94, 27⟩, ⟨69, 28⟩, ⟨93, 28⟩, ⟨62, 29⟩, ⟨65, 29⟩, ⟨94, 80⟩, ⟨28, 90⟩, ⟨151, 102⟩, ⟨118, 116⟩, ⟨124, 116⟩, ⟨142, 118⟩, ⟨102, 122⟩, ⟨173, 123⟩, ⟨118, 125⟩, ⟨119, 125⟩, ⟨146, 125⟩, ⟨150, 125⟩, ⟨153, 125⟩, ⟨161, 125⟩, ⟨166, 125⟩, ⟨169, 125⟩, ⟨181, 125⟩, ⟨192, 125⟩, ⟨196, 125⟩, ⟨114, 126⟩, ⟨185, 126⟩, ⟨118, 133⟩, ⟨146, 133⟩, ⟨150, 133⟩, ⟨155, 133⟩, ⟨161, 133⟩, ⟨166, 133⟩, ⟨169, 133⟩, ⟨150, 139⟩, ⟨171, 139⟩, ⟨118, 142⟩, ⟨119, 142⟩, ⟨138, 144⟩, ⟨171, 146⟩, ⟨161, 154⟩, ⟨173, 157⟩, ⟨180, 158⟩, ⟨188, 160⟩, ⟨190, 160⟩, ⟨154, 161⟩, ⟨184, 162⟩, ⟨186, 162⟩, ⟨181, 165⟩, ⟨101, 166⟩, ⟨124, 166⟩, ⟨142, 166⟩, ⟨142, 168⟩, ⟨173, 168⟩, ⟨173, 168⟩, ⟨153, 178⟩, ⟨161, 178⟩, ⟨166, 178⟩, ⟨196, 178⟩, ⟨114, 179⟩, ⟨150, 179⟩, ⟨173, 181⟩, ⟨173, 181⟩, ⟨186, 184⟩, ⟨188, 184⟩, ⟨190, 184⟩, ⟨127, 185⟩, ⟨173, 186⟩, ⟨187, 186⟩, ⟨195, 186⟩, ⟨196, 186⟩]
  repealed := [97, 121, 136, 167]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]
  gaps := []
  held := [29]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200]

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

/-- Jednostki uznane przez TK za niezgodne z Konstytucją (nadal w tekście, nieuchylone). -/
def heldUnits : List Nat := [29]

/-- Odesłania do takich jednostek. -/
def heldRefs : List Ref := [⟨62, 29⟩, ⟨65, 29⟩]
-- wyrok TK: art. 3 ust. 5 (K. 16/2001 )

/-- Wyroki TK: każda jednostka z `heldUnits` istnieje, nie jest uchylona i jest w `act.held`;
każde odesłanie z `heldRefs` wskazuje taką jednostkę. Poza `Act.sound` (fakt zewnętrzny). -/
theorem held_faults : (∀ n ∈ heldUnits, act.heldFault n) ∧ (∀ r ∈ heldRefs, act.heldRef r) :=
  ⟨by decide +kernel, by decide +kernel⟩

end PlLaw.Acts.DU_1996_32
