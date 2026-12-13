import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/850: Ustawa z dnia 15 czerwca 2007 r. o licencji doradcy restrukturyzacyjnego (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2022/1007 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2007_850
open PlLaw

def act : Act where
  eli := "DU/2007/850"
  title := "Ustawa z dnia 15 czerwca 2007 r. o licencji doradcy restrukturyzacyjnego"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 5", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 3", "art. 3 ust. 1 pkt 4", "art. 3 ust. 1 pkt 5", "art. 3 ust. 1 pkt 6", "art. 3 ust. 1 pkt 7", "art. 3 ust. 1 pkt 8", "art. 3 ust. 1 pkt 9", "art. 3 ust. 1 pkt 10", "art. 3 ust. 1 pkt 11", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 4 ust. 5", "art. 4 ust. 6", "art. 4 ust. 7", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 2 pkt 3", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 3 pkt 1", "art. 8 ust. 3 pkt 2", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 11", "art. 11a", "art. 11a ust. 1", "art. 11a ust. 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1a", "art. 15 ust. 2", "art. 15 ust. 3", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 1 pkt 3", "art. 16 ust. 1 pkt 4", "art. 16 ust. 1 pkt 5", "art. 16 ust. 1 pkt 6", "art. 16 ust. 2", "art. 16 ust. 3", "art. 16a", "art. 16a ust. 1", "art. 16a ust. 1 pkt 1", "art. 16a ust. 1 pkt 1 lit. a", "art. 16a ust. 1 pkt 1 lit. b", "art. 16a ust. 1 pkt 2", "art. 16a ust. 1 pkt 3", "art. 16a ust. 2", "art. 16a ust. 3", "art. 16a ust. 3 pkt 1", "art. 16a ust. 3 pkt 2", "art. 16a ust. 4", "art. 16b", "art. 16b ust. 1", "art. 16b ust. 2", "art. 16b ust. 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 2 pkt 1", "art. 17 ust. 2 pkt 2", "art. 17 ust. 2 pkt 3", "art. 17 ust. 2 pkt 4", "art. 17 ust. 2 pkt 5", "art. 17 ust. 2 pkt 6", "art. 17 ust. 2 pkt 7", "art. 17 ust. 2a", "art. 17 ust. 3", "art. 17 ust. 3a", "art. 17 ust. 3b", "art. 17 ust. 3c", "art. 17 ust. 4", "art. 17 ust. 5", "art. 17a", "art. 17a ust. 1", "art. 17a ust. 2", "art. 17b", "art. 17b ust. 1", "art. 17b ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 1 pkt 3", "art. 18 ust. 1 pkt 4", "art. 18 ust. 1 pkt 5", "art. 18 ust. 1 pkt 6", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 3a", "art. 18 ust. 4", "art. 18a", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 20 ust. 2a", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 4 pkt 1", "art. 20 ust. 4 pkt 2", "art. 20a", "art. 20b", "art. 20b ust. 1", "art. 20b ust. 1a", "art. 20b ust. 2", "art. 20b ust. 3", "art. 20b ust. 3 pkt 1", "art. 20b ust. 3 pkt 2", "art. 20b ust. 3 pkt 3", "art. 20b ust. 3 pkt 3 lit. a", "art. 20b ust. 3 pkt 3 lit. b", "art. 20b ust. 3 pkt 4", "art. 20b ust. 3 pkt 4 lit. a", "art. 20b ust. 3 pkt 4 lit. b", "art. 20b ust. 3 pkt 4 lit. c", "art. 20b ust. 4", "art. 20b ust. 5", "art. 20c", "art. 20c ust. 1", "art. 20c ust. 2", "art. 20d", "art. 20d ust. 1", "art. 20d ust. 2", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .art⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .ust⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .pkt⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .art⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .art⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩]
  refs := [⟨116, 2⟩, ⟨136, 2⟩, ⟨73, 10⟩, ⟨39, 11⟩, ⟨67, 11⟩, ⟨131, 11⟩, ⟨185, 14⟩, ⟨41, 46⟩, ⟨73, 66⟩, ⟨105, 91⟩, ⟨105, 98⟩, ⟨92, 104⟩, ⟨95, 104⟩, ⟨96, 104⟩, ⟨99, 104⟩, ⟨100, 104⟩, ⟨76, 107⟩, ⟨149, 136⟩, ⟨136, 156⟩, ⟨139, 163⟩, ⟨150, 163⟩, ⟨176, 166⟩]
  repealed := [21, 22, 121, 133, 141]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187]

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

end PlLaw.Acts.DU_2007_850
