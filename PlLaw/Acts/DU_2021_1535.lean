import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2021/1535: Ustawa z dnia 11 sierpnia 2021 r. o zmianie ustawy o finansach publicznych oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2021_1535
open PlLaw

def act : Act where
  eli := "DU/2021/1535"
  title := "Ustawa z dnia 11 sierpnia 2021 r. o zmianie ustawy o finansach publicznych oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 7 lit. c", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 8 lit. d", "art. 1 pkt 9", "art. 1 pkt 9 lit. a", "art. 1 pkt 9 lit. b", "art. 1 pkt 9 lit. c", "art. 1 pkt 9 lit. d", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 13 lit. a", "art. 1 pkt 13 lit. b", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 16 lit. a", "art. 1 pkt 16 lit. b", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 pkt 2 lit. a", "art. 4 pkt 2 lit. b", "art. 4 pkt 2 lit. c", "art. 4 pkt 3", "art. 4 pkt 4", "art. 4 pkt 5", "art. 4 pkt 6", "art. 4 pkt 7", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 8", "art. 8 pkt 1", "art. 8 pkt 2", "art. 9", "art. 10", "art. 11", "art. 12", "art. 12 pkt 1", "art. 12 pkt 2", "art. 12 pkt 3", "art. 12 pkt 3 lit. a", "art. 12 pkt 3 lit. b", "art. 12 pkt 4", "art. 12 pkt 4 lit. a", "art. 12 pkt 4 lit. b", "art. 12 pkt 5", "art. 13", "art. 13 pkt 1", "art. 13 pkt 2", "art. 14", "art. 14 pkt 1", "art. 14 pkt 2", "art. 14 pkt 3", "art. 11b", "art. 11b pkt 1", "art. 11b pkt 2", "art. 11b pkt 3", "art. 11c", "art. 11c ust. 1", "art. 11c ust. 2", "art. 11c ust. 2 pkt 1", "art. 11c ust. 2 pkt 2", "art. 11d", "art. 11e", "art. 11f", "art. 11f ust. 1", "art. 11f ust. 2", "art. 11g", "art. 11g ust. 1", "art. 11g ust. 2", "art. 11g ust. 2 pkt 4", "art. 11g ust. 2 pkt 5", "art. 15", "art. 15 pkt 1", "art. 15 pkt 1 lit. a", "art. 15 pkt 1 lit. b", "art. 15 pkt 1 lit. c", "art. 15 pkt 2", "art. 16", "art. 16 pkt 1", "art. 16 pkt 1 lit. a", "art. 16 pkt 1 lit. b", "art. 16 pkt 2", "art. 16 pkt 3", "art. 17", "art. 17 pkt 1", "art. 17 pkt 2", "art. 17 pkt 3", "art. 18", "art. 19", "art. 19 ust. 1", "art. 19 ust. 1 pkt 1", "art. 19 ust. 1 pkt 2", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 4 pkt 1", "art. 19 ust. 4 pkt 2", "art. 19 ust. 4 pkt 3", "art. 19 ust. 4 pkt 4", "art. 19 ust. 4 pkt 5", "art. 19 ust. 4 pkt 6", "art. 19 ust. 4 pkt 7", "art. 19 ust. 5", "art. 19 ust. 6", "art. 19 ust. 7", "art. 19 ust. 7a", "art. 19 ust. 8", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 2", "art. 20 ust. 2 pkt 1", "art. 20 ust. 2 pkt 2", "art. 20a", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 4 pkt 1", "art. 21 ust. 4 pkt 2", "art. 21 ust. 5", "art. 21 ust. 6", "art. 21 ust. 8", "art. 21 ust. 9", "art. 21 ust. 10", "art. 21 ust. 11", "art. 22", "art. 22 ust. 1", "art. 22 ust. 2", "art. 22 ust. 3", "art. 22 ust. 4", "art. 22 ust. 5", "art. 23", "art. 24", "art. 25", "art. 26", "art. 26 ust. 1", "art. 26 ust. 2", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 27 ust. 6", "art. 27 ust. 7", "art. 27 ust. 8", "art. 27 ust. 9", "art. 27 ust. 9 pkt 1", "art. 27 ust. 9 pkt 2", "art. 27 ust. 9 pkt 3", "art. 27 ust. 9 pkt 4", "art. 27 ust. 9 pkt 5", "art. 27 ust. 9 pkt 6", "art. 27 ust. 9 pkt 7", "art. 27 ust. 9 pkt 8", "art. 27 ust. 10", "art. 27 ust. 11", "art. 28", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 31 pkt 3", "art. 31 pkt 4", "art. 31 pkt 5", "art. 31 pkt 6"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .art⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .art⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .art⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .art⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .art⟩, ⟨66, .art⟩, ⟨67, .art⟩, ⟨68, .art⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .art⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .art⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .art⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .art⟩, ⟨95, .art⟩, ⟨96, .art⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .art⟩, ⟨105, .pkt⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .art⟩, ⟨111, .pkt⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .pkt⟩, ⟨115, .pkt⟩, ⟨116, .art⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .pkt⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .pkt⟩, ⟨129, .pkt⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .art⟩, ⟨141, .ust⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .ust⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .art⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .ust⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .art⟩, ⟨162, .ust⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .ust⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .ust⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .ust⟩, ⟨192, .ust⟩, ⟨193, .art⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩]
  refs := [⟨136, 0⟩, ⟨141, 0⟩, ⟨143, 0⟩, ⟨144, 0⟩, ⟨145, 0⟩, ⟨145, 0⟩, ⟨149, 0⟩, ⟨150, 0⟩, ⟨150, 0⟩, ⟨151, 0⟩, ⟨159, 0⟩, ⟨160, 0⟩, ⟨167, 0⟩, ⟨172, 0⟩, ⟨172, 0⟩, ⟨176, 0⟩, ⟨177, 0⟩, ⟨180, 0⟩, ⟨195, 0⟩, ⟨193, 46⟩, ⟨194, 46⟩, ⟨169, 81⟩, ⟨101, 97⟩, ⟨153, 104⟩, ⟨154, 104⟩, ⟨143, 110⟩, ⟨175, 110⟩, ⟨175, 110⟩, ⟨149, 147⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202]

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

end PlLaw.Acts.DU_2021_1535
