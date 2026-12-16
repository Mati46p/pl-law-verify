import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/1264: Ustawa z dnia 20 kwietnia 2004 r. o zmianie ustawy o emeryturach i rentach z Funduszu Ubezpieczeń Społecznych oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2004-04-20), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_2004_1264
open PlLaw

def act : Act where
  eli := "DU/2004/1264"
  title := "Ustawa z dnia 20 kwietnia 2004 r. o zmianie ustawy o emeryturach i rentach z Funduszu Ubezpieczeń Społecznych oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 19", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 36", "art. 1 pkt 36 lit. a", "art. 1 pkt 36 lit. b", "art. 1 pkt 37", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 40", "art. 1 pkt 41", "art. 1 pkt 41 lit. a", "art. 1 pkt 41 lit. b", "art. 1 pkt 41 lit. c", "art. 1 pkt 42", "art. 1 pkt 42 lit. a", "art. 1 pkt 42 lit. b", "art. 1 pkt 42 lit. c", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 4 lit. a", "art. 2 pkt 4 lit. b", "art. 2 pkt 5", "art. 2 pkt 6", "art. 3", "art. 4", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 9", "art. 10", "art. 10 pkt 1", "art. 10 pkt 1 lit. a", "art. 10 pkt 1 lit. b", "art. 10 pkt 1 lit. c", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 3 lit. a", "art. 10 pkt 3 lit. b", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 5 lit. a", "art. 10 pkt 5 lit. b", "art. 10 pkt 5 lit. c", "art. 10 pkt 6", "art. 10 pkt 7", "art. 10 pkt 7 lit. a", "art. 10 pkt 7 lit. b", "art. 10 pkt 7 lit. c", "art. 10 pkt 8", "art. 10 pkt 9", "art. 10 pkt 10", "art. 10 pkt 10 lit. a", "art. 10 pkt 10 lit. b", "art. 10 pkt 10 lit. c", "art. 10 pkt 10 lit. d", "art. 10 pkt 11", "art. 10 pkt 12", "art. 10 pkt 12 lit. a", "art. 10 pkt 12 lit. b", "art. 10 pkt 13", "art. 10 pkt 14", "art. 10 pkt 14 lit. a", "art. 10 pkt 14 lit. b", "art. 10 pkt 15", "art. 10 pkt 16", "art. 10 pkt 17", "art. 10 pkt 17 lit. a", "art. 10 pkt 17 lit. b", "art. 10 pkt 18", "art. 10 pkt 19", "art. 10 pkt 20", "art. 10 pkt 21", "art. 10 pkt 21 lit. a", "art. 10 pkt 21 lit. b", "art. 10 pkt 22", "art. 10 pkt 22 lit. a", "art. 10 pkt 22 lit. b", "art. 10 pkt 23", "art. 10 pkt 24", "art. 10 pkt 24 lit. a", "art. 10 pkt 24 lit. b", "art. 10 pkt 24 lit. c", "art. 10 pkt 25", "art. 10 pkt 26", "art. 10 pkt 26 lit. a", "art. 10 pkt 26 lit. b", "art. 10 pkt 27", "art. 10 pkt 27 lit. a", "art. 10 pkt 27 lit. b", "art. 10 pkt 27 lit. c", "art. 10 pkt 28", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 4", "art. 12 pkt 5", "art. 12 pkt 6", "art. 12 pkt 7", "art. 12 pkt 8", "art. 12 pkt 9", "art. 12 pkt 10", "art. 12 pkt 11", "art. 12 pkt 12", "art. 12 pkt 13", "art. 12 pkt 14", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 3 lit. a", "art. 14 pkt 3 lit. b", "art. 14 pkt 3 lit. c", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 5 lit. a", "art. 14 pkt 5 lit. b", "art. 14 pkt 5 lit. c", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 14 pkt 8 lit. a", "art. 14 pkt 8 lit. b", "art. 14 pkt 9", "art. 14 pkt 10", "art. 14 pkt 11", "art. 14 pkt 12", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 17 pkt 1", "art. 17 pkt 1 lit. a", "art. 17 pkt 1 lit. b", "art. 17 pkt 2", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 22 ust. 1", "art. 22 ust. 1 pkt 1", "art. 22 ust. 1 pkt 2", "art. 22 ust. 1 pkt 3", "art. 22 ust. 2", "art. 23", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 26"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .art⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .art⟩, ⟨85, .art⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .pkt⟩, ⟨134, .lit⟩, ⟨135, .lit⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .pkt⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .lit⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .art⟩, ⟨193, .pkt⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .pkt⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .ust⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .ust⟩, ⟨209, .art⟩, ⟨210, .art⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩]
  refs := [⟨199, 0⟩, ⟨210, 0⟩, ⟨210, 0⟩, ⟨212, 0⟩, ⟨212, 19⟩, ⟨201, 70⟩, ⟨202, 70⟩, ⟨199, 151⟩, ⟨214, 153⟩, ⟨199, 167⟩, ⟨204, 167⟩, ⟨214, 168⟩, ⟨214, 188⟩, ⟨214, 198⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214]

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

end PlLaw.Acts.DU_2004_1264
