import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/1095: Ustawa z dnia 12 maja 2022 r. o Zespole Pomocy Humanitarno-Medycznej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/345 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2022_1095
open PlLaw

def act : Act where
  eli := "DU/2022/1095"
  title := "Ustawa z dnia 12 maja 2022 r. o Zespole Pomocy Humanitarno-Medycznej"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1 pkt 1", "art. 3 ust. 1 pkt 1 lit. a", "art. 3 ust. 1 pkt 1 lit. b", "art. 3 ust. 1 pkt 2", "art. 3 ust. 1 pkt 2 lit. a", "art. 3 ust. 1 pkt 2 lit. b", "art. 3 ust. 1 pkt 3", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 2 pkt 1", "art. 4 ust. 2 pkt 2", "art. 4 ust. 2 pkt 3", "art. 4 ust. 2 pkt 4", "art. 4 ust. 2 pkt 5", "art. 4 ust. 2 pkt 6", "art. 4 ust. 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 3 pkt 1", "art. 7 ust. 3 pkt 2", "art. 7 ust. 3 pkt 3", "art. 7 ust. 3 pkt 4", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 5 pkt 3", "art. 8 ust. 5 pkt 4", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 7 pkt 1", "art. 8 ust. 7 pkt 2", "art. 8 ust. 8", "art. 8 ust. 8 pkt 1", "art. 8 ust. 8 pkt 2", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 3", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9 ust. 4", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 12 ust. 1", "art. 12 ust. 1 pkt 1", "art. 12 ust. 1 pkt 2", "art. 12 ust. 1 pkt 3", "art. 12 ust. 1 pkt 4", "art. 12 ust. 2", "art. 12 ust. 3", "art. 12 ust. 3 pkt 1", "art. 12 ust. 3 pkt 2", "art. 12 ust. 4", "art. 12 ust. 4 pkt 1", "art. 12 ust. 4 pkt 2", "art. 12 ust. 5", "art. 12 ust. 6", "art. 12 ust. 7", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 12a ust. 3", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 13 ust. 4", "art. 13 ust. 5", "art. 13 ust. 6", "art. 13 ust. 6 pkt 1", "art. 13 ust. 6 pkt 1 lit. a", "art. 13 ust. 6 pkt 1 lit. b", "art. 13 ust. 6 pkt 1 lit. c", "art. 13 ust. 6 pkt 2", "art. 13 ust. 6 pkt 3", "art. 13 ust. 6 pkt 4", "art. 13 ust. 7", "art. 13 ust. 8", "art. 13 ust. 9", "art. 13 ust. 10", "art. 13 ust. 11", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 1 pkt 3", "art. 14 ust. 1 pkt 4", "art. 14 ust. 1 pkt 5", "art. 14 ust. 1 pkt 5 lit. a", "art. 14 ust. 1 pkt 5 lit. b", "art. 14 ust. 1 pkt 5 lit. c", "art. 14 ust. 1 pkt 5 lit. d", "art. 14 ust. 1 pkt 6", "art. 14 ust. 1 pkt 7", "art. 14 ust. 2", "art. 14 ust. 2 pkt 1", "art. 14 ust. 2 pkt 2", "art. 14 ust. 2 pkt 3", "art. 14 ust. 2 pkt 3 lit. a", "art. 14 ust. 2 pkt 3 lit. b", "art. 14 ust. 2 pkt 4", "art. 14 ust. 2 pkt 5", "art. 14 ust. 2 pkt 6", "art. 14 ust. 2 pkt 7", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 3 pkt 1", "art. 15 ust. 3 pkt 1 lit. a", "art. 15 ust. 3 pkt 1 lit. b", "art. 15 ust. 3 pkt 1 lit. c", "art. 15 ust. 3 pkt 2", "art. 15 ust. 3 pkt 3", "art. 15 ust. 3 pkt 4", "art. 15 ust. 3 pkt 5", "art. 15 ust. 4", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15 ust. 8", "art. 15 ust. 9", "art. 15 ust. 10", "art. 15 ust. 11", "art. 15 ust. 11 pkt 1", "art. 15 ust. 11 pkt 2", "art. 15 ust. 11 pkt 3", "art. 15 ust. 11 pkt 4", "art. 15 ust. 12", "art. 15 ust. 13", "art. 15 ust. 14", "art. 15 ust. 14 pkt 1", "art. 15 ust. 14 pkt 2", "art. 15 ust. 15", "art. 15 ust. 15 pkt 1", "art. 15 ust. 15 pkt 2", "art. 15 ust. 15 pkt 3", "art. 15 ust. 15 pkt 4", "art. 15 ust. 15 pkt 5", "art. 15 ust. 16", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 17", "art. 18", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 1 pkt 5", "art. 20 ust. 1 pkt 6", "art. 20 ust. 1 pkt 7", "art. 20 ust. 1 pkt 8", "art. 20 ust. 1 pkt 9", "art. 20 ust. 1 pkt 10", "art. 20 ust. 2", "art. 20 ust. 3", "art. 21", "art. 22", "pkt 1", "pkt 2"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .art⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .ust⟩, ⟨52, .art⟩, ⟨53, .ust⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .ust⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .art⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .lit⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .ust⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .art⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .ust⟩, ⟨190, .art⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .art⟩, ⟨199, .ust⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .art⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩]
  refs := [⟨40, 8⟩, ⟨87, 8⟩, ⟨90, 8⟩, ⟨102, 8⟩, ⟨155, 8⟩, ⟨156, 8⟩, ⟨166, 8⟩, ⟨167, 8⟩, ⟨168, 8⟩, ⟨169, 8⟩, ⟨170, 8⟩, ⟨171, 8⟩, ⟨171, 8⟩, ⟨172, 8⟩, ⟨173, 8⟩, ⟨183, 8⟩, ⟨187, 8⟩, ⟨188, 8⟩, ⟨16, 18⟩, ⟨38, 28⟩, ⟨39, 28⟩, ⟨117, 40⟩, ⟨21, 53⟩, ⟨80, 53⟩, ⟨70, 61⟩, ⟨108, 78⟩, ⟨21, 79⟩, ⟨3, 90⟩, ⟨111, 90⟩, ⟨112, 90⟩, ⟨113, 90⟩, ⟨122, 90⟩, ⟨123, 90⟩, ⟨22, 95⟩, ⟨68, 106⟩, ⟨192, 180⟩]
  repealed := [41, 114]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213]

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

end PlLaw.Acts.DU_2022_1095
