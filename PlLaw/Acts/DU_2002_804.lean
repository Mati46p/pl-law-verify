import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/804: Ustawa z dnia 7 czerwca 2002 r. o zniesieniu Generalnego Inspektora Celnego, o zmianie ustawy o kontroli skarbowej oraz o zmianie niektórych innych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2002_804
open PlLaw

def act : Act where
  eli := "DU/2002/804"
  title := "Ustawa z dnia 7 czerwca 2002 r. o zniesieniu Generalnego Inspektora Celnego, o zmianie ustawy o kontroli skarbowej oraz o zmianie niektórych innych ustaw."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 2", "art. 2 ust. 2 pkt 1", "art. 2 ust. 2 pkt 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 2 lit. a", "art. 3 pkt 2 lit. b", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 6", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 8 lit. a", "art. 3 pkt 8 lit. b", "art. 3 pkt 8 lit. c", "art. 3 pkt 9", "art. 3 pkt 10", "art. 3 pkt 11", "art. 3 pkt 11 lit. a", "art. 3 pkt 11 lit. b", "art. 3 pkt 11 lit. c", "art. 3 pkt 12", "art. 3 pkt 12 lit. a", "art. 3 pkt 12 lit. b", "art. 3 pkt 13", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 16", "art. 3 pkt 16 lit. a", "art. 3 pkt 16 lit. b", "art. 3 pkt 16 lit. c", "art. 3 pkt 17", "art. 3 pkt 18", "art. 3 pkt 19", "art. 3 pkt 19 lit. a", "art. 3 pkt 19 lit. b", "art. 3 pkt 19 lit. c", "art. 3 pkt 20", "art. 3 pkt 20 lit. a", "art. 3 pkt 20 lit. b", "art. 3 pkt 21", "art. 3 pkt 22", "art. 3 pkt 23", "art. 3 pkt 23 lit. a", "art. 3 pkt 23 lit. b", "art. 3 pkt 24", "art. 3 pkt 25", "art. 3 pkt 26", "art. 3 pkt 27", "art. 3 pkt 27 lit. a", "art. 3 pkt 27 lit. b", "art. 3 pkt 27 lit. c", "art. 3 pkt 27 lit. d", "art. 3 pkt 28", "art. 3 pkt 29", "art. 3 pkt 29 lit. a", "art. 3 pkt 29 lit. b", "art. 3 pkt 30", "art. 3 pkt 30 lit. a", "art. 3 pkt 30 lit. b", "art. 3 pkt 30 lit. c", "art. 3 pkt 31", "art. 3 pkt 31 lit. a", "art. 3 pkt 31 lit. b", "art. 3 pkt 31 lit. c", "art. 3 pkt 32", "art. 3 pkt 32 lit. a", "art. 3 pkt 32 lit. b", "art. 3 pkt 32 lit. c", "art. 3 pkt 32 lit. d", "art. 3 pkt 32 lit. e", "art. 3 pkt 33", "art. 3 pkt 33 lit. a", "art. 3 pkt 33 lit. b", "art. 3 pkt 33 lit. c", "art. 3 pkt 34", "art. 3 pkt 35", "art. 3 pkt 36", "art. 3 pkt 37", "art. 3 pkt 37 lit. a", "art. 3 pkt 37 lit. b", "art. 3 pkt 37 lit. c", "art. 3 pkt 38", "art. 3 pkt 39", "art. 3 pkt 40", "art. 3 pkt 40 lit. a", "art. 3 pkt 40 lit. b", "art. 3 pkt 40 lit. c", "art. 3 pkt 41", "art. 3 pkt 42", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 6", "art. 7", "art. 8", "art. 8 lit. a", "art. 8 lit. b", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 9 pkt 3", "art. 9 pkt 4", "art. 9 pkt 5", "art. 9 pkt 5 lit. a", "art. 9 pkt 5 lit. b", "art. 9 pkt 6", "art. 9 pkt 7", "art. 9 pkt 8", "art. 9 pkt 8 lit. a", "art. 9 pkt 8 lit. b", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 10 pkt 3", "art. 10 pkt 4", "art. 10 pkt 5", "art. 10 pkt 6", "art. 10 pkt 7", "art. 10 pkt 8", "art. 10 pkt 9", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 1 lit. a", "art. 12 pkt 1 lit. b", "art. 12 pkt 2", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 lit. a", "art. 16 lit. b", "art. 17", "art. 17 lit. a", "art. 17 lit. b", "art. 18", "art. 18 pkt 1", "art. 18 pkt 1 lit. a", "art. 18 pkt 1 lit. b", "art. 18 pkt 2", "art. 18 pkt 2 lit. a", "art. 18 pkt 2 lit. b", "art. 18 pkt 3", "art. 18 pkt 3 lit. a", "art. 18 pkt 3 lit. b", "art. 18 pkt 3 lit. c", "art. 18 pkt 4", "art. 18 pkt 4 lit. a", "art. 18 pkt 4 lit. b", "art. 18 pkt 5", "art. 18 pkt 5 lit. a", "art. 18 pkt 5 lit. b", "art. 18 pkt 5 lit. c", "art. 19", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 21", "art. 22", "art. 22 lit. a", "art. 22 lit. b", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 6", "art. 24 ust. 7", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 2", "art. 25 ust. 3", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 26 ust. 3", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 27 ust. 6", "art. 27 ust. 7", "art. 27 ust. 8", "art. 27 ust. 9", "art. 27 ust. 10", "art. 27 ust. 11", "art. 28", "art. 28 ust. 1", "art. 28 ust. 2", "art. 29", "art. 29 ust. 1", "art. 29 ust. 2", "art. 30", "art. 30 ust. 1", "art. 30 ust. 2", "art. 31", "art. 32", "art. 32 pkt 1", "art. 32 pkt 2", "art. 32 pkt 3"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .pkt⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .art⟩, ⟨112, .art⟩, ⟨113, .art⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .art⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .art⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .pkt⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .art⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .art⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .pkt⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .pkt⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .pkt⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .lit⟩, ⟨179, .lit⟩, ⟨180, .art⟩, ⟨181, .art⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .ust⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .art⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .ust⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .art⟩, ⟨212, .ust⟩, ⟨213, .ust⟩, ⟨214, .art⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .art⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .pkt⟩]
  refs := [⟨223, 1⟩, ⟨190, 6⟩, ⟨200, 6⟩, ⟨201, 6⟩, ⟨207, 11⟩, ⟨209, 11⟩, ⟨224, 125⟩, ⟨224, 176⟩, ⟨222, 201⟩, ⟨182, 220⟩, ⟨215, 220⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224]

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

end PlLaw.Acts.DU_2002_804
