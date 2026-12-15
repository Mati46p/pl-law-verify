import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1997/770: Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1997_770
open PlLaw

def act : Act where
  eli := "DU/1997/770"
  title := "Ustawa z dnia 20 sierpnia 1997 r. - Przepisy wprowadzające ustawę o Krajowym Rejestrze Sądowym."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 3 ust. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 7 ust. 6", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 10 ust. 4", "art. 11", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 17", "art. 18", "art. 18 pkt 1", "art. 18 pkt 2", "art. 18 pkt 3", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 21", "art. 21 pkt 1", "art. 21 pkt 2", "art. 21 pkt 3", "art. 21 pkt 3 lit. a", "art. 21 pkt 3 lit. b", "art. 21 pkt 4", "art. 21 pkt 4 lit. a", "art. 21 pkt 4 lit. b", "art. 21 pkt 5", "art. 21 pkt 6", "art. 22", "art. 23", "art. 24", "art. 25", "art. 25 lit. a", "art. 25 lit. b", "art. 26", "art. 26 pkt 1", "art. 26 pkt 2", "art. 26 pkt 3", "art. 26 pkt 3 lit. a", "art. 26 pkt 3 lit. b", "art. 27", "art. 27 pkt 1", "art. 27 pkt 2", "art. 27 pkt 3", "art. 27 pkt 4", "art. 27 pkt 5", "art. 27 pkt 6", "art. 27 pkt 7", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 pkt 1", "art. 33 pkt 1 lit. a", "art. 33 pkt 1 lit. b", "art. 33 pkt 2", "art. 33 pkt 3", "art. 33 pkt 4", "art. 33 pkt 5", "art. 33 pkt 6", "art. 34", "art. 35", "art. 36", "art. 37", "art. 38", "art. 39", "art. 40", "art. 41", "art. 42", "art. 43", "art. 43 pkt 1", "art. 43 pkt 1 lit. a", "art. 43 pkt 1 lit. b", "art. 43 pkt 1 lit. c", "art. 43 pkt 2", "art. 43 pkt 3", "art. 43 pkt 3 lit. a", "art. 43 pkt 3 lit. b", "art. 43 pkt 4", "art. 43 pkt 5", "art. 43 pkt 6", "art. 44", "art. 45", "art. 45 pkt 1", "art. 45 pkt 2", "art. 46", "art. 47", "art. 48", "art. 49", "art. 50", "art. 51", "art. 52", "art. 53", "art. 54", "art. 55", "art. 55 pkt 1", "art. 55 pkt 2", "art. 55 pkt 3", "art. 55 pkt 4", "art. 55 pkt 5", "art. 56", "art. 57", "art. 58", "art. 59", "art. 60", "art. 60 pkt 1", "art. 60 pkt 2", "art. 60 pkt 2 lit. a", "art. 60 pkt 2 lit. b", "art. 61", "art. 62", "art. 63", "art. 63 pkt 1", "art. 63 pkt 1 lit. a", "art. 63 pkt 1 lit. b", "art. 63 pkt 2", "art. 64", "art. 65", "art. 66", "art. 67", "art. 68", "art. 69", "art. 70", "art. 71", "art. 72", "art. 73", "art. 74", "art. 74 lit. a", "art. 74 lit. b", "art. 75", "art. 75 pkt 1", "art. 75 pkt 2", "art. 75 pkt 2 lit. a", "art. 75 pkt 2 lit. b", "art. 75 pkt 3", "art. 75 pkt 4", "art. 75 pkt 4 lit. a", "art. 75 pkt 4 lit. b", "art. 75 pkt 5", "art. 75 pkt 6", "art. 76", "art. 76 pkt 1", "art. 76 pkt 2", "art. 76 pkt 3", "art. 77", "art. 77 pkt 1", "art. 77 pkt 2", "art. 77 pkt 3", "art. 78", "art. 79", "art. 80", "art. 80 pkt 1", "art. 80 pkt 2", "art. 81", "art. 81 pkt 1", "art. 81 pkt 2", "art. 82", "art. 83", "art. 83 pkt 1", "art. 83 pkt 1 lit. a", "art. 83 pkt 1 lit. b", "art. 83 pkt 1 lit. c", "art. 83 pkt 2", "art. 83 pkt 2 lit. a", "art. 83 pkt 2 lit. b", "art. 83 pkt 3", "art. 83 pkt 4", "art. 83 pkt 5", "art. 83 pkt 5 lit. a", "art. 83 pkt 5 lit. b", "art. 83 pkt 6", "art. 83 pkt 6 lit. a", "art. 83 pkt 6 lit. b", "art. 83 pkt 6 lit. c", "art. 83 pkt 7", "art. 84", "art. 85", "art. 86", "art. 86 pkt 1", "art. 86 pkt 2", "art. 87", "art. 88", "art. 89", "art. 90", "art. 91", "art. 92", "art. 93", "art. 94", "art. 94 lit. a", "art. 94 lit. b", "art. 95", "art. 96", "art. 97", "art. 98", "art. 99"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .art⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .art⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .art⟩, ⟨55, .art⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .art⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .art⟩, ⟨88, .art⟩, ⟨89, .art⟩, ⟨90, .art⟩, ⟨91, .art⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .art⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .art⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .art⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .art⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .art⟩, ⟨150, .art⟩, ⟨151, .art⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .art⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .lit⟩, ⟨177, .lit⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .art⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .art⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .art⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .lit⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .pkt⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .pkt⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .pkt⟩, ⟨215, .art⟩, ⟨216, .art⟩, ⟨217, .art⟩, ⟨218, .pkt⟩, ⟨219, .pkt⟩, ⟨220, .art⟩, ⟨221, .art⟩, ⟨222, .art⟩, ⟨223, .art⟩, ⟨224, .art⟩, ⟨225, .art⟩, ⟨226, .art⟩, ⟨227, .art⟩, ⟨228, .lit⟩, ⟨229, .lit⟩, ⟨230, .art⟩, ⟨231, .art⟩, ⟨232, .art⟩, ⟨233, .art⟩, ⟨234, .art⟩]
  refs := [⟨6, 0⟩, ⟨8, 0⟩, ⟨11, 0⟩, ⟨12, 0⟩, ⟨13, 0⟩, ⟨15, 0⟩, ⟨17, 0⟩, ⟨19, 0⟩, ⟨22, 0⟩, ⟨29, 0⟩, ⟨32, 0⟩, ⟨9, 2⟩, ⟨9, 6⟩, ⟨26, 19⟩, ⟨29, 26⟩, ⟨24, 27⟩, ⟨234, 37⟩, ⟨234, 38⟩, ⟨234, 39⟩, ⟨234, 40⟩, ⟨234, 41⟩, ⟨234, 46⟩, ⟨234, 47⟩, ⟨234, 51⟩, ⟨234, 54⟩, ⟨234, 55⟩, ⟨234, 66⟩, ⟨234, 67⟩, ⟨234, 68⟩, ⟨234, 69⟩, ⟨234, 72⟩, ⟨234, 78⟩, ⟨234, 86⟩, ⟨234, 87⟩, ⟨234, 88⟩, ⟨234, 89⟩, ⟨234, 90⟩, ⟨234, 91⟩, ⟨234, 100⟩, ⟨234, 101⟩, ⟨234, 102⟩, ⟨234, 103⟩, ⟨234, 104⟩, ⟨234, 105⟩, ⟨234, 106⟩, ⟨234, 107⟩, ⟨234, 108⟩, ⟨234, 109⟩, ⟨234, 121⟩, ⟨234, 122⟩, ⟨234, 125⟩, ⟨234, 126⟩, ⟨234, 127⟩, ⟨234, 128⟩, ⟨234, 129⟩, ⟨234, 130⟩, ⟨234, 131⟩, ⟨234, 132⟩, ⟨234, 133⟩, ⟨234, 134⟩, ⟨234, 140⟩, ⟨234, 141⟩, ⟨234, 142⟩, ⟨234, 143⟩, ⟨234, 144⟩, ⟨234, 149⟩, ⟨234, 150⟩, ⟨234, 151⟩, ⟨234, 156⟩, ⟨234, 157⟩, ⟨234, 158⟩, ⟨234, 159⟩, ⟨234, 160⟩, ⟨234, 161⟩, ⟨234, 162⟩, ⟨234, 163⟩, ⟨234, 164⟩, ⟨234, 165⟩, ⟨234, 166⟩, ⟨234, 169⟩, ⟨234, 180⟩, ⟨234, 184⟩, ⟨234, 188⟩, ⟨234, 189⟩, ⟨234, 190⟩, ⟨234, 193⟩, ⟨234, 196⟩, ⟨234, 197⟩, ⟨234, 215⟩, ⟨234, 216⟩, ⟨234, 217⟩, ⟨234, 220⟩, ⟨234, 221⟩, ⟨234, 222⟩, ⟨234, 223⟩, ⟨234, 224⟩, ⟨234, 225⟩, ⟨234, 226⟩, ⟨234, 227⟩, ⟨234, 230⟩, ⟨234, 231⟩, ⟨234, 232⟩, ⟨234, 233⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232, 233, 234]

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

end PlLaw.Acts.DU_1997_770
