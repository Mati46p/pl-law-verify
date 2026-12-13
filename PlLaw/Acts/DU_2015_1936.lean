import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2015/1936: Ustawa z dnia 9 października 2015 r. o zmianie ustawy o udostępnianiu informacji o środowisku i jego ochronie, udziale społeczeństwa w ochronie środowiska oraz o ocenach oddziaływania na środowisko oraz niektórych innych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2026-10-11), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2015_1936
open PlLaw

def act : Act where
  eli := "DU/2015/1936"
  title := "Ustawa z dnia 9 października 2015 r. o zmianie ustawy o udostępnianiu informacji o środowisku i jego ochronie, udziale społeczeństwa w ochronie środowiska oraz o ocenach oddziaływania na środowisko oraz niektórych innych ustaw"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 1 lit. a", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1 pkt 4", "art. 1 pkt 5", "art. 1 pkt 6", "art. 1 pkt 6 lit. b", "art. 1 pkt 6 lit. a", "art. 1 pkt 6 lit. c", "art. 1 pkt 6 lit. d", "art. 1 pkt 7", "art. 1 pkt 7 lit. a", "art. 1 pkt 7 lit. b", "art. 1 pkt 8", "art. 1 pkt 8 lit. a", "art. 1 pkt 8 lit. b", "art. 1 pkt 9", "art. 1 pkt 10", "art. 1 pkt 10 lit. a", "art. 1 pkt 10 lit. b", "art. 1 pkt 11", "art. 1 pkt 12", "art. 1 pkt 13", "art. 1 pkt 14", "art. 1 pkt 15", "art. 1 pkt 15 lit. a", "art. 1 pkt 15 lit. b", "art. 1 pkt 16", "art. 1 pkt 17", "art. 1 pkt 18", "art. 1 pkt 19", "art. 1 pkt 19 lit. a", "art. 1 pkt 19 lit. b", "art. 1 pkt 20", "art. 1 pkt 21", "art. 1 pkt 22", "art. 1 pkt 23", "art. 1 pkt 24", "art. 1 pkt 25", "art. 1 pkt 25 lit. a", "art. 1 pkt 25 lit. b", "art. 1 pkt 25 lit. c", "art. 1 pkt 26", "art. 1 pkt 26 lit. a", "art. 1 pkt 26 lit. b", "art. 1 pkt 27", "art. 1 pkt 28", "art. 1 pkt 28 lit. a", "art. 1 pkt 28 lit. b", "art. 1 pkt 28 lit. c", "art. 1 pkt 28 lit. d", "art. 1 pkt 29", "art. 1 pkt 29 lit. a", "art. 1 pkt 29 lit. b", "art. 1 pkt 29 lit. c", "art. 1 pkt 29 lit. d", "art. 1 pkt 30", "art. 1 pkt 30 lit. a", "art. 1 pkt 30 lit. b", "art. 1 pkt 30 lit. c", "art. 1 pkt 30 lit. d", "art. 1 pkt 30 lit. e", "art. 1 pkt 31", "art. 1 pkt 32", "art. 1 pkt 33", "art. 1 pkt 33 lit. a", "art. 1 pkt 33 lit. b", "art. 1 pkt 34", "art. 1 pkt 34 lit. a", "art. 1 pkt 34 lit. b", "art. 1 pkt 34 lit. c", "art. 1 pkt 34 lit. d", "art. 1 pkt 34 lit. e", "art. 1 pkt 34 lit. f", "art. 1 pkt 34 lit. g", "art. 1 pkt 35", "art. 1 pkt 35 lit. a", "art. 1 pkt 35 lit. b", "art. 1 pkt 35 lit. c", "art. 1 pkt 35 lit. d", "art. 1 pkt 35 lit. e", "art. 1 pkt 36", "art. 1 pkt 37", "art. 1 pkt 37 lit. a", "art. 1 pkt 37 lit. b", "art. 1 pkt 37 lit. c", "art. 1 pkt 37 lit. d", "art. 1 pkt 38", "art. 1 pkt 39", "art. 1 pkt 39 lit. a", "art. 1 pkt 39 lit. b", "art. 1 pkt 39 lit. c", "art. 1 pkt 39 lit. d", "art. 1 pkt 39 lit. e", "art. 1 pkt 39 lit. f", "art. 1 pkt 39 lit. g", "art. 1 pkt 39 lit. h", "art. 1 pkt 40", "art. 1 pkt 40 lit. a", "art. 1 pkt 40 lit. b", "art. 1 pkt 40 lit. c", "art. 1 pkt 40 lit. d", "art. 1 pkt 41", "art. 1 pkt 42", "art. 1 pkt 43", "art. 1 pkt 44", "art. 1 pkt 45", "art. 1 pkt 46", "art. 1 pkt 46 lit. a", "art. 1 pkt 46 lit. b", "art. 1 pkt 47", "art. 1 pkt 47 lit. a", "art. 1 pkt 47 lit. b", "art. 1 pkt 47 lit. c", "art. 1 pkt 48", "art. 1 pkt 49", "art. 1 pkt 49 lit. a", "art. 1 pkt 49 lit. b", "art. 1 pkt 49 lit. c", "art. 1 pkt 49 lit. d", "art. 1 pkt 50", "art. 1 pkt 51", "art. 1 pkt 52", "art. 1 pkt 52 lit. a", "art. 1 pkt 52 lit. b", "art. 1 pkt 52 lit. c", "art. 1 pkt 53", "art. 1 pkt 53 lit. a", "art. 1 pkt 53 lit. b", "art. 1 pkt 53 lit. c", "art. 1 pkt 53 lit. d", "art. 1 pkt 53 lit. e", "art. 1 pkt 54", "art. 1 pkt 55", "art. 1 pkt 55 lit. a", "art. 1 pkt 55 lit. b", "art. 1 pkt 55 lit. c", "art. 1 pkt 56", "art. 1 pkt 57", "art. 1 pkt 58", "art. 1 pkt 59", "art. 1 pkt 60", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3 lit. a", "art. 3 pkt 3 lit. b", "art. 3 pkt 4", "art. 3 pkt 5", "art. 3 pkt 5 lit. a", "art. 3 pkt 5 lit. b", "art. 3 pkt 5 lit. c", "art. 3 pkt 5 lit. d", "art. 3 pkt 5 lit. e", "art. 3 pkt 5 lit. f", "art. 3 pkt 5 lit. g", "art. 3 pkt 6", "art. 4", "art. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1 pkt 1", "art. 13 ust. 1 pkt 2", "art. 13 ust. 1 pkt 3", "art. 13 ust. 1 pkt 4", "art. 13 ust. 1 pkt 5", "art. 13 ust. 1 pkt 6", "art. 13 ust. 1 pkt 7", "art. 13 ust. 1 pkt 8", "art. 13 ust. 1 pkt 9", "art. 13 ust. 1 pkt 10", "art. 13 ust. 2", "art. 13 ust. 2 pkt 1", "art. 13 ust. 2 pkt 2", "art. 13 ust. 2 pkt 3", "art. 13 ust. 3", "art. 13 ust. 4", "art. 14", "art. 14 pkt 4", "art. 14 pkt 5", "art. 14 pkt 6", "art. 14 pkt 7", "art. 14 pkt 8", "art. 14 pkt 9", "art. 14 pkt 10", "art. 14 pkt 11", "art. 14 pkt 12", "art. 14 pkt 13"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .lit⟩, ⟨101, .lit⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .pkt⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .pkt⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .lit⟩, ⟨137, .lit⟩, ⟨138, .lit⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .pkt⟩, ⟨146, .pkt⟩, ⟨147, .art⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .lit⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .lit⟩, ⟨161, .lit⟩, ⟨162, .pkt⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .ust⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .art⟩, ⟨174, .art⟩, ⟨175, .ust⟩, ⟨176, .ust⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .ust⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .pkt⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .art⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩]
  refs := [⟨166, 0⟩, ⟨167, 0⟩, ⟨171, 0⟩, ⟨171, 0⟩, ⟨172, 0⟩, ⟨173, 0⟩, ⟨175, 0⟩, ⟨178, 0⟩, ⟨178, 0⟩, ⟨180, 0⟩, ⟨180, 0⟩, ⟨181, 0⟩, ⟨168, 147⟩, ⟨169, 147⟩, ⟨200, 171⟩]
  repealed := []
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210]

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

end PlLaw.Acts.DU_2015_1936
