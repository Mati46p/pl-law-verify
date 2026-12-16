import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2001/1194: Ustawa z dnia 23 sierpnia 2001 r. o zmianie ustawy o systemie oświaty, ustawy - Przepisy wprowadzające reformę ustroju szkolnego, ustawy - Karta Nauczyciela oraz niektórych innych ustaw. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2001_1194
open PlLaw

def act : Act where
  eli := "DU/2001/1194"
  title := "Ustawa z dnia 23 sierpnia 2001 r. o zmianie ustawy o systemie oświaty, ustawy - Przepisy wprowadzające reformę ustroju szkolnego, ustawy - Karta Nauczyciela oraz niektórych innych ustaw."
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 1 lit. b", "art. 1 pkt 1 lit. c", "art. 1 pkt 1 lit. d", "art. 1 pkt 2", "art. 1 pkt 2 lit. a", "art. 1 pkt 2 lit. b", "art. 1 pkt 2 lit. c", "art. 1 pkt 2 lit. d", "art. 1 pkt 2 lit. e", "art. 1 pkt 2 lit. f", "art. 1 pkt 3", "art. 1 pkt 3 lit. a", "art. 1 pkt 3 lit. b", "art. 1 pkt 3 lit. c", "art. 1 pkt 11a", "art. 1 pkt 4", "art. 1 pkt 4 lit. a", "art. 1 pkt 4 lit. b", "art. 1 pkt 4 lit. c", "art. 1 pkt 4 lit. d", "art. 1 pkt 4 lit. e", "art. 1 pkt 4 lit. f", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 7", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 8 lit. c", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 11", "art. 1 pkt 11 lit. a", "art. 1 pkt 11 lit. b", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 17 lit. a", "art. 1 pkt 17 lit. b", "art. 1 pkt 18", "art. 1 pkt 18 lit. a", "art. 1 pkt 18 lit. b", "art. 1 pkt 18 lit. c", "art. 1 pkt 18 lit. d", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 19 lit. c", "art. 1 pkt 20", "art. 1 pkt 20 lit. a", "art. 1 pkt 20 lit. b", "art. 1 pkt 20 lit. c", "art. 1 pkt 20 lit. d", "art. 1 pkt 20 lit. e", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 22 lit. a", "art. 1 pkt 22 lit. b", "art. 1 pkt 22 lit. c", "art. 1 pkt 23", "art. 1 pkt 23 lit. a", "art. 1 pkt 23 lit. b", "art. 1 pkt 23 lit. c", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 26", "art. 1 pkt 27", "art. 1 pkt 27 lit. a", "art. 1 pkt 27 lit. b", "art. 1 pkt 28", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 29 lit. c", "art. 1 pkt 30", "art. 1 pkt 31", "art. 1 pkt 31 lit. a", "art. 1 pkt 31 lit. b", "art. 1 pkt 31 lit. c", "art. 1 pkt 31 lit. d", "art. 1 pkt 31 lit. e", "art. 1 pkt 31 lit. f", "art. 1 pkt 31 lit. g", "art. 1 pkt 31 lit. h", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 34", "art. 1 pkt 34 lit. a", "art. 1 pkt 34 lit. b", "art. 1 pkt 34 lit. c", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 35 lit. c", "art. 1 pkt 36", "art. 1 pkt 36 lit. a", "art. 1 pkt 36 lit. b", "art. 1 pkt 36 lit. c", "art. 1 pkt 36 lit. d", "art. 1 pkt 36 lit. e", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 39 lit. a", "art. 1 pkt 39 lit. b", "art. 1 pkt 39 lit. c", "art. 1 pkt 39 lit. d", "art. 1 pkt 40", "art. 1 pkt 40 lit. a", "art. 1 pkt 40 lit. b", "art. 1 pkt 40 lit. c", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 43 lit. a", "art. 1 pkt 43 lit. b", "art. 1 pkt 43 lit. c", "art. 1 pkt 44", "art. 1 pkt 44 lit. a", "art. 1 pkt 44 lit. b", "art. 1 pkt 44 lit. c", "art. 1 pkt 44 lit. d", "art. 1 pkt 44 lit. e", "art. 1 pkt 44 lit. f", "art. 1 pkt 44 lit. g", "art. 1 pkt 44 lit. h", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 47", "art. 1 pkt 48", "art. 1 pkt 48 lit. a", "art. 1 pkt 48 lit. b", "art. 1 pkt 49", "art. 1 pkt 49 lit. a", "art. 1 pkt 49 lit. b", "art. 1 pkt 49 lit. c", "art. 1 pkt 50", "art. 1 pkt 50 lit. a", "art. 1 pkt 50 lit. b", "art. 1 pkt 50 lit. c", "art. 1 pkt 50 lit. d", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 53", "art. 1 pkt 54", "art. 1 pkt 54 lit. a", "art. 1 pkt 54 lit. b", "art. 1 pkt 54 lit. c", "art. 1 pkt 54 lit. d", "art. 1 pkt 54 lit. e", "art. 1 pkt 54 lit. f", "art. 1 pkt 54 lit. g", "art. 1 pkt 54 lit. h", "art. 1 pkt 57", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 2 lit. a", "art. 2 pkt 2 lit. b", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 2 pkt 7", "art. 2 pkt 8", "art. 3", "art. 3 pkt 1", "art. 3 pkt 1 lit. a", "art. 3 pkt 1 lit. b", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 4", "art. 3 pkt 4 lit. a", "art. 3 pkt 4 lit. b", "art. 3 pkt 4 lit. c", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 6", "art. 3 pkt 6 lit. a", "art. 3 pkt 6 lit. b", "art. 3 pkt 7", "art. 3 pkt 8", "art. 3 pkt 8 lit. a", "art. 3 pkt 8 lit. b", "art. 3 pkt 8 lit. c", "art. 3 pkt 8 lit. d", "art. 3 pkt 8 lit. e", "art. 3 pkt 8 lit. f", "art. 3 pkt 9", "art. 3 pkt 9 lit. a", "art. 3 pkt 9 lit. b", "art. 3 pkt 9 lit. c", "art. 3 pkt 10", "art. 3 pkt 11", "art. 3 pkt 11 lit. a", "art. 3 pkt 11 lit. b", "art. 3 pkt 11 lit. c", "art. 3 pkt 11 lit. d", "art. 3 pkt 11 lit. e", "art. 3 pkt 11 lit. f", "art. 3 pkt 11 lit. g", "art. 3 pkt 11 lit. h", "art. 3 pkt 11 lit. i", "art. 3 pkt 12", "art. 3 pkt 13", "art. 3 pkt 13 lit. a", "art. 3 pkt 13 lit. b", "art. 3 pkt 13 lit. c", "art. 3 pkt 13 lit. d", "art. 3 pkt 13 lit. e", "art. 3 pkt 13 lit. f", "art. 3 pkt 14", "art. 3 pkt 15", "art. 3 pkt 15 lit. a", "art. 3 pkt 15 lit. b", "art. 3 pkt 16", "art. 3 pkt 17", "art. 3 pkt 18", "art. 3 pkt 18 lit. a", "art. 3 pkt 18 lit. b", "art. 3 pkt 19", "art. 3 pkt 19 lit. a"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .pkt⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .pkt⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .pkt⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .lit⟩, ⟨125, .pkt⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .pkt⟩, ⟨141, .lit⟩, ⟨142, .lit⟩, ⟨143, .lit⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .pkt⟩, ⟨162, .art⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .pkt⟩, ⟨168, .pkt⟩, ⟨169, .pkt⟩, ⟨170, .pkt⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .art⟩, ⟨174, .pkt⟩, ⟨175, .lit⟩, ⟨176, .lit⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .lit⟩, ⟨180, .lit⟩, ⟨181, .pkt⟩, ⟨182, .lit⟩, ⟨183, .lit⟩, ⟨184, .lit⟩, ⟨185, .pkt⟩, ⟨186, .lit⟩, ⟨187, .lit⟩, ⟨188, .pkt⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .lit⟩, ⟨194, .lit⟩, ⟨195, .lit⟩, ⟨196, .lit⟩, ⟨197, .lit⟩, ⟨198, .lit⟩, ⟨199, .pkt⟩, ⟨200, .lit⟩, ⟨201, .lit⟩, ⟨202, .lit⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .lit⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .lit⟩, ⟨212, .lit⟩, ⟨213, .lit⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩, ⟨216, .lit⟩, ⟨217, .lit⟩, ⟨218, .lit⟩, ⟨219, .lit⟩, ⟨220, .lit⟩, ⟨221, .lit⟩, ⟨222, .pkt⟩, ⟨223, .pkt⟩, ⟨224, .lit⟩, ⟨225, .lit⟩, ⟨226, .pkt⟩, ⟨227, .pkt⟩, ⟨228, .pkt⟩, ⟨229, .lit⟩, ⟨230, .lit⟩, ⟨231, .pkt⟩, ⟨232, .lit⟩]
  refs := []
  repealed := []
  artNums := [1, 2, 3]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211, 212, 213, 214, 215, 216, 217, 218, 219, 220, 221, 222, 223, 224, 225, 226, 227, 228, 229, 230, 231, 232]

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

end PlLaw.Acts.DU_2001_1194
