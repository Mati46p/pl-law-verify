import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/644: Ustawa z dnia 17 kwietnia 2026 r. o zmianie niektórych ustaw w związku z przekazywaniem informacji do europejskiego pojedynczego punktu dostępu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-04-17), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2026_644
open PlLaw

def act : Act where
  eli := "DU/2026/644"
  title := "Ustawa z dnia 17 kwietnia 2026 r. o zmianie niektórych ustaw w związku z przekazywaniem informacji do europejskiego pojedynczego punktu dostępu"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 6", "art. 3 pkt 7", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 5", "art. 5 pkt 1", "art. 5 pkt 1 lit. a", "art. 5 pkt 1 lit. b", "art. 5 pkt 1 lit. c", "art. 5 pkt 2", "art. 5 pkt 3", "art. 5 pkt 4", "art. 6", "art. 6 pkt 1", "art. 6 pkt 2", "art. 7", "art. 7 pkt 1", "art. 7 pkt 1 lit. a", "art. 7 pkt 1 lit. b", "art. 7 pkt 2", "art. 7 pkt 3", "art. 7 pkt 4", "art. 7 pkt 5", "art. 7 pkt 6", "art. 7 pkt 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 pkt 1", "art. 10 pkt 2", "art. 11", "art. 11 pkt 1", "art. 11 pkt 1 lit. a", "art. 11 pkt 1 lit. b", "art. 11 pkt 1 lit. c", "art. 11 pkt 1 lit. d", "art. 11 pkt 1 lit. e", "art. 11 pkt 1 lit. f", "art. 11 pkt 2", "art. 11 pkt 3", "art. 11 pkt 4", "art. 11 pkt 4 lit. a", "art. 11 pkt 4 lit. b", "art. 11 pkt 4 lit. c", "art. 11 pkt 4 lit. d", "art. 11 pkt 5", "art. 11 pkt 6", "art. 11 pkt 7", "art. 11 pkt 7 lit. a", "art. 11 pkt 7 lit. b", "art. 11 pkt 8", "art. 11 pkt 9", "art. 11 pkt 9 lit. a", "art. 11 pkt 9 lit. b", "art. 11 pkt 9 lit. c", "art. 11 pkt 9 lit. d", "art. 11 pkt 9 lit. e", "art. 11 pkt 9 lit. f", "art. 11 pkt 10", "art. 11 pkt 11", "art. 11 pkt 11 lit. a", "art. 11 pkt 11 lit. b", "art. 11 pkt 11 lit. c", "art. 11 pkt 12", "art. 11 pkt 13", "art. 11 pkt 14", "art. 11 pkt 14 lit. a", "art. 11 pkt 14 lit. b", "art. 11 pkt 14 lit. c", "art. 11 pkt 15", "art. 11 pkt 15 lit. a", "art. 11 pkt 15 lit. b", "art. 11 pkt 16", "art. 11 pkt 17", "art. 11 pkt 18", "art. 11 pkt 19", "art. 11 pkt 20", "art. 11 pkt 21", "art. 11 pkt 22", "art. 11 pkt 23", "art. 11 pkt 24", "art. 11 pkt 25", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 14 pkt 1", "art. 14 pkt 1 lit. a", "art. 14 pkt 1 lit. b", "art. 14 pkt 1 lit. c", "art. 14 pkt 2", "art. 14 pkt 3", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 1 lit. c", "art. 15 pkt 1 lit. d", "art. 15 pkt 2", "art. 15 pkt 3", "art. 15 pkt 4", "art. 15 pkt 5", "art. 15 pkt 6", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 16 pkt 3", "art. 16 pkt 4", "art. 16 pkt 5", "art. 16 pkt 6", "art. 16 pkt 7", "art. 16 pkt 8", "art. 16 pkt 9", "art. 16 pkt 10", "art. 16 pkt 11", "art. 16 pkt 12", "art. 16 pkt 13", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 18", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 19 pkt 2 lit. a", "art. 19 pkt 2 lit. b", "art. 19 pkt 2 lit. c", "art. 19 pkt 2 lit. d", "art. 19 pkt 2 lit. e", "art. 19 pkt 3", "art. 19 pkt 3 lit. a", "art. 19 pkt 3 lit. b", "art. 19 pkt 3 lit. c", "art. 19 pkt 3 lit. d", "art. 19 pkt 3 lit. e", "art. 19 pkt 3 lit. f", "art. 19 pkt 3 lit. g", "art. 19 pkt 3 lit. h", "art. 19 pkt 4", "art. 19 pkt 5", "art. 19 pkt 6", "art. 19 pkt 7", "art. 19 pkt 8", "art. 19 pkt 9", "art. 19 pkt 10", "art. 19 pkt 11", "art. 19 pkt 12", "art. 19 pkt 13", "art. 19 pkt 14", "art. 19 pkt 15", "art. 19 pkt 16", "art. 19 pkt 17", "art. 19 pkt 18", "art. 19 pkt 19", "art. 19 pkt 20", "art. 19 pkt 21", "art. 19 pkt 22", "art. 19 pkt 23", "art. 19 pkt 24", "art. 19 pkt 25", "art. 19 pkt 26", "art. 19 pkt 27", "art. 19 pkt 28", "art. 19 pkt 29", "art. 19 pkt 30", "art. 19 pkt 31", "art. 19 pkt 32", "art. 19 pkt 33", "art. 19 pkt 34", "art. 19 pkt 35", "art. 19 pkt 36", "art. 19 pkt 37", "art. 19 pkt 38", "art. 19 pkt 39", "art. 19 pkt 40", "art. 19 pkt 41", "art. 19 pkt 42"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .art⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .art⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .art⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .art⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .art⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .art⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .art⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .art⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .art⟩, ⟨149, .art⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .pkt⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .lit⟩, ⟨163, .lit⟩, ⟨164, .lit⟩, ⟨165, .lit⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .pkt⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩]
  refs := [⟨152, 3⟩, ⟨148, 4⟩, ⟨153, 4⟩, ⟨158, 7⟩, ⟨158, 15⟩, ⟨158, 21⟩, ⟨158, 29⟩, ⟨154, 32⟩, ⟨159, 32⟩, ⟨160, 42⟩, ⟨150, 46⟩, ⟨161, 47⟩, ⟨162, 48⟩, ⟨163, 51⟩, ⟨155, 103⟩, ⟨164, 104⟩, ⟨165, 106⟩, ⟨165, 109⟩, ⟨165, 120⟩, ⟨165, 131⟩, ⟨165, 145⟩, ⟨156, 148⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204]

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

end PlLaw.Acts.DU_2026_644
