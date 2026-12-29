import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2018/2227: Ustawa z dnia 4 października 2018 r. o produktach kosmetycznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2018_2227
open PlLaw

def act : Act where
  eli := "DU/2018/2227"
  title := "Ustawa z dnia 4 października 2018 r. o produktach kosmetycznych"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 2 pkt 9", "art. 2 pkt 10", "art. 2 pkt 11", "art. 2 pkt 12", "art. 2 pkt 13", "art. 2 pkt 14", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 5 pkt 1", "art. 6 ust. 5 pkt 2", "art. 6 ust. 5 pkt 3", "art. 6 ust. 6", "art. 6 ust. 7", "art. 6 ust. 8", "art. 6 ust. 8 pkt 1", "art. 6 ust. 8 pkt 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 8 ust. 3", "art. 8 ust. 4", "art. 8 ust. 5", "art. 8 ust. 5 pkt 1", "art. 8 ust. 5 pkt 2", "art. 8 ust. 5 pkt 3", "art. 8 ust. 5 pkt 4", "art. 8 ust. 5 pkt 5", "art. 8 ust. 6", "art. 8 ust. 7", "art. 8 ust. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 2 pkt 1", "art. 9 ust. 2 pkt 2", "art. 9 ust. 2 pkt 2 lit. a", "art. 9 ust. 2 pkt 2 lit. b", "art. 9 ust. 2 pkt 2 lit. c", "art. 9 ust. 2 pkt 2 lit. d", "art. 9 ust. 2 pkt 2 lit. e", "art. 9 ust. 2 pkt 3", "art. 9 ust. 2 pkt 4", "art. 9 ust. 3", "art. 9 ust. 4", "art. 9 ust. 4 pkt 1", "art. 9 ust. 4 pkt 2", "art. 9 ust. 4 pkt 3", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 10 ust. 5", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 11 ust. 5", "art. 11 ust. 6", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 17 pkt 4", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 2 pkt 1", "art. 18 ust. 2 pkt 2", "art. 18 ust. 2 pkt 3", "art. 18 ust. 2 pkt 4", "art. 18 ust. 3", "art. 18 ust. 4", "art. 19", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 22", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 3", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 32 ust. 1", "art. 32 ust. 2", "art. 33", "art. 34", "art. 35", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 ust. 1", "art. 43 ust. 2", "art. 44", "art. 45", "art. 46", "art. 46 ust. 1", "art. 46 ust. 1 pkt 1", "art. 46 ust. 1 pkt 2", "art. 46 ust. 2", "art. 47", "art. 47 pkt 1", "art. 47 pkt 2", "art. 47 pkt 2 lit. a", "art. 47 pkt 2 lit. b", "art. 47 pkt 3", "art. 47 pkt 4", "art. 47 pkt 5", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 54 pkt 1", "art. 54 pkt 2", "art. 54 pkt 3", "art. 55", "art. 56", "art. 57", "art. 58", "art. 58 pkt 1", "art. 58 pkt 2", "art. 59", "art. 60", "art. 61", "art. 62", "art. 62 ust. 1", "art. 62 ust. 2", "art. 63", "art. 64", "art. 65"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .art⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .art⟩, ⟨23, .art⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .art⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .art⟩, ⟨124, .art⟩, ⟨125, .art⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .art⟩, ⟨136, .art⟩, ⟨137, .art⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .ust⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .ust⟩, ⟨165, .art⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .art⟩, ⟨192, .art⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩]
  refs := [⟨159, 16⟩, ⟨189, 16⟩, ⟨148, 19⟩, ⟨156, 25⟩, ⟨156, 27⟩, ⟨38, 28⟩, ⟨41, 28⟩, ⟨157, 33⟩, ⟨85, 65⟩, ⟨92, 74⟩, ⟨51, 94⟩, ⟨129, 95⟩, ⟨190, 118⟩, ⟨162, 132⟩, ⟨164, 132⟩, ⟨162, 135⟩, ⟨164, 135⟩, ⟨163, 136⟩, ⟨164, 136⟩, ⟨162, 137⟩, ⟨164, 137⟩, ⟨162, 138⟩, ⟨164, 138⟩, ⟨162, 139⟩, ⟨164, 139⟩, ⟨162, 140⟩, ⟨164, 140⟩, ⟨162, 143⟩, ⟨164, 143⟩, ⟨162, 144⟩, ⟨164, 144⟩, ⟨162, 145⟩, ⟨164, 145⟩, ⟨163, 146⟩, ⟨164, 146⟩, ⟨163, 149⟩, ⟨164, 149⟩, ⟨162, 150⟩, ⟨164, 150⟩, ⟨162, 151⟩, ⟨164, 151⟩, ⟨162, 152⟩, ⟨164, 152⟩, ⟨163, 153⟩, ⟨164, 153⟩, ⟨162, 154⟩, ⟨164, 154⟩, ⟨162, 155⟩, ⟨164, 155⟩, ⟨163, 158⟩, ⟨164, 158⟩, ⟨162, 159⟩, ⟨164, 159⟩, ⟨193, 196⟩, ⟨194, 196⟩, ⟨195, 196⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197]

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

end PlLaw.Acts.DU_2018_2227
