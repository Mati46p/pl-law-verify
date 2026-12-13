import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1994/547: Ustawa z dnia 29 września 1994 r. o zmianie ustawy - Kodeks pracy oraz o zmianie niektórych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1994_547
open PlLaw

def act : Act where
  eli := "DU/1994/547"
  title := "Ustawa z dnia 29 września 1994 r. o zmianie ustawy - Kodeks pracy oraz o zmianie niektórych ustaw."
  addrs := #["art. 1", "art. 238", "art. 238 ust. 1", "art. 238 ust. 2", "art. 238 ust. 2 pkt 1", "art. 238 ust. 2 pkt 2", "art. 239", "art. 239 ust. 1", "art. 239 ust. 2", "art. 239 ust. 3", "art. 240", "art. 240 ust. 1", "art. 240 ust. 1 pkt 1", "art. 240 ust. 1 pkt 2", "art. 240 ust. 2", "art. 240 ust. 3", "art. 240 ust. 3 pkt 1", "art. 240 ust. 3 pkt 2", "art. 240 ust. 3 pkt 3", "art. 240 ust. 3 pkt 4", "art. 240 ust. 3 pkt 5", "art. 241", "art. 2411", "art. 2411 pkt 1", "art. 2411 pkt 2", "art. 2411 pkt 3", "art. 2411 pkt 4", "art. 2412", "art. 2412 ust. 1", "art. 2412 ust. 2", "art. 2412 ust. 3", "art. 2412 ust. 3 pkt 1", "art. 2412 ust. 3 pkt 2", "art. 2412 ust. 3 pkt 3", "art. 2413", "art. 2413 ust. 1", "art. 2413 ust. 1 pkt 1", "art. 2413 ust. 1 pkt 2", "art. 2413 ust. 1 pkt 3", "art. 2413 ust. 2", "art. 2413 ust. 3", "art. 2413 ust. 4", "art. 2415", "art. 2415 ust. 1", "art. 2415 ust. 2", "art. 2415 ust. 3", "art. 2416", "art. 2416 ust. 1", "art. 2416 ust. 2", "art. 2417", "art. 2417 ust. 1", "art. 2417 ust. 1 pkt 1", "art. 2417 ust. 1 pkt 2", "art. 2417 ust. 1 pkt 3", "art. 2417 ust. 2", "art. 2417 ust. 3", "art. 2417 ust. 4", "art. 2417 ust. 5", "art. 2418", "art. 2418 ust. 1", "art. 2418 ust. 2", "art. 2418 ust. 3", "art. 2418 ust. 4", "art. 2419", "art. 2419 ust. 1", "art. 2419 ust. 2", "art. 2419 ust. 3", "art. 2419 ust. 4", "art. 2419 ust. 5", "art. 24110", "art. 24110 ust. 1", "art. 24110 ust. 2", "art. 24110 ust. 3", "art. 24110 ust. 3 pkt 1", "art. 24110 ust. 3 pkt 2", "art. 24110 ust. 4", "art. 24110 ust. 5", "art. 24110 ust. 5 pkt 1", "art. 24110 ust. 5 pkt 2", "art. 24110 ust. 6", "art. 24112", "art. 24112 ust. 1", "art. 24112 ust. 2", "art. 24112 ust. 2 pkt 1", "art. 24112 ust. 2 pkt 2", "art. 24112 ust. 2 pkt 3", "art. 24113", "art. 24113 ust. 1", "art. 24113 ust. 2", "art. 24114", "art. 24114 ust. 1", "art. 24114 ust. 1 pkt 1", "art. 24114 ust. 1 pkt 2", "art. 24114 ust. 1 pkt 2 lit. a", "art. 24114 ust. 1 pkt 2 lit. b", "art. 24114 ust. 1 pkt 2 lit. c", "art. 24114 ust. 2", "art. 24115", "art. 24115 pkt 1", "art. 24115 pkt 2", "art. 24116", "art. 24116 ust. 1", "art. 24116 ust. 2", "art. 24116 ust. 3", "art. 24116 ust. 4", "art. 24116 ust. 5", "art. 24116 ust. 6", "art. 24117", "art. 24117 ust. 1", "art. 24117 ust. 1 pkt 1", "art. 24117 ust. 1 pkt 2", "art. 24117 ust. 1 pkt 3", "art. 24117 ust. 2", "art. 24117 ust. 3", "art. 24118", "art. 24118 ust. 1", "art. 24118 ust. 2", "art. 24119", "art. 24119 ust. 1", "art. 24119 ust. 2", "art. 24119 ust. 3", "art. 24120", "art. 24120 ust. 1", "art. 24120 ust. 2", "art. 24120 ust. 3", "art. 24120 ust. 4", "art. 24121", "art. 24122", "art. 24123", "art. 24124", "art. 24124 pkt 1", "art. 24124 pkt 2", "art. 24125", "art. 24125 ust. 1", "art. 24125 ust. 2", "art. 24125 ust. 2 pkt 1", "art. 24125 ust. 2 pkt 2", "art. 24125 ust. 3", "art. 24125 ust. 4", "art. 24125 ust. 5", "art. 24125 ust. 6", "art. 24126", "art. 24126 ust. 1", "art. 24126 ust. 2", "art. 24127", "art. 24127 ust. 1", "art. 24127 ust. 2", "art. 24127 ust. 3", "art. 24128", "art. 24128 ust. 1", "art. 24128 ust. 2", "art. 24129", "art. 24129 ust. 1", "art. 24129 ust. 2", "art. 24129 ust. 3", "art. 24129 ust. 4", "art. 24129 ust. 5", "art. 24130", "art. 2", "art. 3", "art. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 1", "art. 5 ust. 1 pkt 2", "art. 5 ust. 1 pkt 3", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 7", "art. 8", "art. 8 ust. 1", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 4", "art. 9 ust. 5", "art. 9 ust. 6", "art. 9 ust. 7", "art. 10", "art. 11", "art. 12", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 4 lit. a", "art. 14 pkt 4 lit. b", "art. 14 pkt 4 lit. c", "art. 14 pkt 4 lit. d", "art. 14 pkt 5", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 1 lit. c", "art. 15 pkt 1 lit. d", "art. 15 pkt 2", "art. 15 pkt 2 lit. a", "art. 15 pkt 2 lit. b", "art. 15 pkt 2 lit. c", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 17 ust. 3", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 2", "art. 18 ust. 3", "art. 20"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .art⟩, ⟨50, .ust⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .ust⟩, ⟨80, .art⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .ust⟩, ⟨97, .art⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .art⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .art⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .art⟩, ⟨170, .ust⟩, ⟨171, .ust⟩, ⟨172, .art⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .art⟩, ⟨186, .art⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .art⟩, ⟨190, .art⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .lit⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .pkt⟩, ⟨200, .art⟩, ⟨201, .pkt⟩, ⟨202, .lit⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .pkt⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .art⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .art⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .art⟩, ⟨219, .ust⟩, ⟨220, .pkt⟩, ⟨221, .pkt⟩, ⟨222, .ust⟩, ⟨223, .ust⟩, ⟨224, .art⟩]
  refs := [⟨116, 21⟩, ⟨119, 21⟩, ⟨124, 21⟩, ⟨154, 21⟩, ⟨155, 21⟩, ⟨172, 21⟩, ⟨102, 107⟩, ⟨122, 132⟩, ⟨125, 132⟩, ⟨155, 132⟩, ⟨156, 132⟩, ⟨145, 142⟩, ⟨160, 161⟩, ⟨184, 161⟩, ⟨170, 164⟩, ⟨170, 166⟩, ⟨160, 169⟩, ⟨160, 172⟩, ⟨160, 173⟩, ⟨180, 173⟩, ⟨184, 174⟩, ⟨160, 176⟩, ⟨183, 177⟩, ⟨184, 177⟩, ⟨160, 183⟩, ⟨165, 190⟩, ⟨217, 214⟩, ⟨174, 218⟩, ⟨164, 220⟩]
  repealed := []
  artNums := []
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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1994_547
