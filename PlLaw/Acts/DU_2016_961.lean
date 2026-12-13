import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/961: Ustawa z dnia 20 maja 2016 r. o inwestycjach w zakresie elektrowni wiatrowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2024-02-26), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2016_961
open PlLaw

def act : Act where
  eli := "DU/2016/961"
  title := "Ustawa z dnia 20 maja 2016 r. o inwestycjach w zakresie elektrowni wiatrowych"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 4", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 1", "art. 4 ust. 6", "art. 4 ust. 6 pkt 1", "art. 4 ust. 6 pkt 2", "art. 4 ust. 6 pkt 3", "art. 4 ust. 6 pkt 4", "art. 4 ust. 6 pkt 5", "art. 4 ust. 6 pkt 6", "art. 4 ust. 6 pkt 7", "art. 4 ust. 6 pkt 8", "art. 4 ust. 6 pkt 9", "art. 4 ust. 7", "art. 4 ust. 7 pkt 1", "art. 4 ust. 7 pkt 2", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 1 pkt 2a", "art. 5 ust. 1 pkt 3", "art. 5 ust. 1 pkt 3 lit. a", "art. 5 ust. 1 pkt 3 lit. b", "art. 5 ust. 1 pkt 3 lit. c", "art. 5 ust. 3", "art. 5 ust. 3 pkt 1", "art. 5 ust. 3 pkt 1 lit. a", "art. 5 ust. 3 pkt 1 lit. b", "art. 5 ust. 3 pkt 1 lit. c", "art. 5 ust. 3 pkt 1 lit. d", "art. 5 ust. 3 pkt 2", "art. 5 ust. 3 pkt 2 lit. a", "art. 5 ust. 3 pkt 2 lit. b", "art. 5 ust. 3 pkt 2 lit. c", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5 pkt 3", "art. 5 ust. 2", "art. 5 ust. 2 pkt 1", "art. 5 ust. 2 pkt 2", "art. 5 ust. 2 pkt 3", "art. 5 ust. 2 pkt 4", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5 ust. 8", "art. 5 ust. 9", "art. 5 ust. 10", "art. 5 ust. 11", "art. 5 ust. 12", "art. 5 ust. 13", "art. 5 ust. 13 pkt 1", "art. 5 ust. 13 pkt 2", "art. 7a", "art. 7a ust. 1", "art. 7a ust. 2", "art. 7c", "art. 8", "art. 8a", "art. 8b", "art. 8b ust. 1", "art. 8b ust. 2", "art. 8c", "art. 8c ust. 1", "art. 8c ust. 2", "art. 8c ust. 3", "art. 8c ust. 4", "art. 8c ust. 4 pkt 1", "art. 8c ust. 4 pkt 2", "art. 8c ust. 4 pkt 3", "art. 8c ust. 4 pkt 4", "art. 8c ust. 4 pkt 5", "art. 8d", "art. 8d ust. 1", "art. 8d ust. 2", "art. 8d ust. 2 pkt 1", "art. 8d ust. 2 pkt 2", "art. 8d ust. 2 pkt 3", "art. 8d ust. 2 pkt 4", "art. 8d ust. 3", "art. 8d ust. 3 pkt 1", "art. 8d ust. 3 pkt 2", "art. 8d ust. 3 pkt 3", "art. 8d ust. 3 pkt 4", "art. 8d ust. 3 pkt 5", "art. 8d ust. 3 pkt 6", "art. 8d ust. 4", "art. 8d ust. 5", "art. 8d ust. 5 pkt 1", "art. 8d ust. 5 pkt 2", "art. 8d ust. 5 pkt 3", "art. 8d ust. 5 pkt 4", "art. 8d ust. 5 pkt 5", "art. 8d ust. 5 pkt 6", "art. 8d ust. 6", "art. 8e", "art. 8e ust. 1", "art. 8e ust. 2", "art. 8e ust. 3", "art. 8e ust. 3 pkt 1", "art. 8e ust. 3 pkt 2", "art. 8e ust. 3 pkt 3", "art. 8e ust. 3 pkt 4", "art. 8e ust. 3 pkt 5", "art. 8e ust. 4", "art. 8e ust. 4 pkt 1", "art. 8e ust. 4 pkt 2", "art. 8e ust. 4 pkt 3", "art. 8e ust. 4 pkt 4", "art. 8e ust. 5", "art. 8f", "art. 8f ust. 1", "art. 8f ust. 2", "art. 8g", "art. 8g pkt 1", "art. 8g pkt 2", "art. 8h", "art. 8h ust. 1", "art. 8h ust. 2", "art. 8h ust. 3", "art. 8i", "art. 8i ust. 1", "art. 8i ust. 2", "art. 8i ust. 3", "art. 8i ust. 4", "art. 8j", "art. 8j ust. 1", "art. 8j ust. 2", "art. 8j ust. 3", "art. 8k", "art. 8l", "art. 8l ust. 1", "art. 8l ust. 2", "art. 8l ust. 3", "art. 8l ust. 4", "art. 8l ust. 4 pkt 1", "art. 8l ust. 4 pkt 2", "art. 8l ust. 4 pkt 3", "art. 8l ust. 4 pkt 4", "art. 8l ust. 4 pkt 5", "art. 8l ust. 5", "art. 8l ust. 6", "art. 8l ust. 7", "art. 8l ust. 7 pkt 1", "art. 8l ust. 7 pkt 2", "art. 8l ust. 7 pkt 3", "art. 8l ust. 8", "art. 8l ust. 9", "art. 8l ust. 10", "art. 8m", "art. 8m ust. 1", "art. 8m ust. 2", "art. 8m ust. 3", "art. 8m ust. 4", "art. 8m ust. 5", "art. 8n", "art. 8n ust. 1", "art. 8n ust. 1 pkt 1", "art. 8n ust. 1 pkt 2", "art. 8n ust. 2", "art. 8o", "art. 8o ust. 1", "art. 8o ust. 2", "art. 8o ust. 3", "art. 8p", "art. 8q", "art. 8q ust. 1", "art. 8q ust. 2", "art. 8q ust. 3", "art. 8q ust. 4", "art. 8q ust. 5", "art. 8q ust. 6", "art. 8q ust. 7", "art. 8q ust. 8", "art. 8q ust. 9", "art. 8q ust. 10", "art. 8q ust. 11", "art. 8q ust. 12", "art. 8q ust. 13", "art. 8q ust. 14", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 2a", "art. 13 ust. 3", "art. 13 ust. 3a", "art. 13 ust. 3b", "art. 13 ust. 4", "art. 13 ust. 5", "art. 13 ust. 6", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 4", "art. 14 ust. 5", "art. 14 ust. 6", "art. 14 ust. 7", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15 ust. 3", "art. 15 ust. 4", "art. 15 ust. 4a", "art. 15 ust. 5", "art. 15 ust. 6", "art. 15 ust. 7", "art. 15 ust. 7 pkt 1", "art. 15 ust. 7 pkt 2", "art. 15 ust. 8", "art. 15 ust. 9", "art. 15 ust. 10", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .art⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .ust⟩, ⟨29, .art⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .art⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .art⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .ust⟩, ⟨106, .art⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .ust⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .art⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .ust⟩, ⟨133, .ust⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .ust⟩, ⟨171, .art⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .ust⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .ust⟩, ⟨191, .art⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .ust⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .ust⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .ust⟩, ⟨209, .ust⟩, ⟨210, .ust⟩, ⟨211, .ust⟩, ⟨212, .art⟩, ⟨213, .ust⟩, ⟨214, .ust⟩, ⟨215, .ust⟩, ⟨216, .ust⟩, ⟨217, .ust⟩, ⟨218, .ust⟩, ⟨219, .ust⟩, ⟨220, .ust⟩, ⟨221, .pkt⟩, ⟨222, .pkt⟩, ⟨223, .ust⟩, ⟨224, .ust⟩, ⟨225, .ust⟩, ⟨226, .art⟩, ⟨227, .ust⟩, ⟨228, .ust⟩, ⟨229, .art⟩, ⟨230, .art⟩]
  refs := [⟨37, 11⟩, ⟨192, 11⟩, ⟨193, 11⟩, ⟨30, 14⟩, ⟨63, 14⟩, ⟨177, 71⟩, ⟨125, 85⟩, ⟨126, 85⟩, ⟨140, 85⟩, ⟨116, 90⟩, ⟨120, 90⟩, ⟨129, 90⟩, ⟨133, 90⟩, ⟨134, 90⟩, ⟨135, 90⟩, ⟨117, 98⟩, ⟨129, 98⟩, ⟨133, 98⟩, ⟨134, 98⟩, ⟨135, 98⟩, ⟨138, 106⟩, ⟨123, 109⟩, ⟨130, 109⟩, ⟨134, 115⟩, ⟨135, 115⟩, ⟨138, 124⟩, ⟨167, 161⟩, ⟨175, 172⟩]
  repealed := []
  artNums := [1, 2, 4, 5, 8, 12, 13, 14, 15, 16, 17, 18]
  gaps := [(2, 4), (5, 8), (8, 12)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230]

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
-- luka: art. 2 -> art. 4
-- luka: art. 5 -> art. 8
-- luka: art. 8 -> art. 12

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2016_961
