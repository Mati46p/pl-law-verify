import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2002/1661: Ustawa z dnia 28 października 2002 r. o odpowiedzialności podmiotów zbiorowych za czyny zabronione pod groźbą kary. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2024/1822 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2002_1661
open PlLaw

def act : Act where
  eli := "DU/2002/1661"
  title := "Ustawa z dnia 28 października 2002 r. o odpowiedzialności podmiotów zbiorowych za czyny zabronione pod groźbą kary."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 3", "art. 3 pkt 1", "art. 3 pkt 2", "art. 3 pkt 3", "art. 3 pkt 3a", "art. 3 pkt 4", "art. 4", "art. 4a", "art. 5", "art. 5 pkt 1", "art. 5 pkt 2", "art. 6", "art. 7", "art. 7a", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1 pkt 1", "art. 8 ust. 1 pkt 2", "art. 8 ust. 1 pkt 3", "art. 8 ust. 2", "art. 9", "art. 9 ust. 1", "art. 9 ust. 1 pkt 1", "art. 9 ust. 1 pkt 2", "art. 9 ust. 1 pkt 2a", "art. 9 ust. 1 pkt 3", "art. 9 ust. 1 pkt 4", "art. 9 ust. 1 pkt 5", "art. 9 ust. 1 pkt 6", "art. 9 ust. 2", "art. 9 ust. 2a", "art. 9 ust. 3", "art. 10", "art. 11", "art. 11 ust. 1", "art. 11 ust. 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 15a", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 1 lit. a", "art. 16 ust. 1 pkt 1 lit. b", "art. 16 ust. 1 pkt 1 lit. c", "art. 16 ust. 1 pkt 1 lit. d", "art. 16 ust. 1 pkt 1 lit. e", "art. 16 ust. 1 pkt 1 lit. f", "art. 16 ust. 1 pkt 1 lit. g", "art. 16 ust. 1 pkt 1 lit. h", "art. 16 ust. 1 pkt 1 lit. i", "art. 16 ust. 1 pkt 1 lit. j", "art. 16 ust. 1 pkt 2", "art. 16 ust. 1 pkt 2 lit. a", "art. 16 ust. 1 pkt 2 lit. b", "art. 16 ust. 1 pkt 2 lit. c", "art. 16 ust. 1 pkt 2 lit. d", "art. 16 ust. 1 pkt 2 lit. e", "art. 16 ust. 1 pkt 3", "art. 16 ust. 1 pkt 3 lit. a", "art. 16 ust. 1 pkt 3 lit. b", "art. 16 ust. 1 pkt 3 lit. c", "art. 16 ust. 1 pkt 4", "art. 16 ust. 1 pkt 5", "art. 16 ust. 1 pkt 6", "art. 16 ust. 1 pkt 7", "art. 16 ust. 1 pkt 8", "art. 16 ust. 1 pkt 8 lit. a", "art. 16 ust. 1 pkt 8 lit. b", "art. 16 ust. 1 pkt 8 lit. c", "art. 16 ust. 1 pkt 8 lit. d", "art. 16 ust. 1 pkt 8 lit. e", "art. 16 ust. 1 pkt 8 lit. f", "art. 16 ust. 1 pkt 8 lit. g", "art. 16 ust. 1 pkt 8 lit. h", "art. 16 ust. 1 pkt 9", "art. 16 ust. 1 pkt 9a", "art. 16 ust. 1 pkt 9b", "art. 16 ust. 1 pkt 10", "art. 16 ust. 1 pkt 11", "art. 16 ust. 1 pkt 12", "art. 16 ust. 1 pkt 13", "art. 16 ust. 1 pkt 14", "art. 16 ust. 1 pkt 15", "art. 16 ust. 1 pkt 16", "art. 16 ust. 1 pkt 17", "art. 16 ust. 1 pkt 18", "art. 16 ust. 1 pkt 19", "art. 16 ust. 1 pkt 20", "art. 16 ust. 1 pkt 21", "art. 16 ust. 2", "art. 16 ust. 2 pkt 1", "art. 16 ust. 2 pkt 2", "art. 16 ust. 2 pkt 3", "art. 16 ust. 2 pkt 4", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 21 ust. 4", "art. 21 ust. 5", "art. 21a", "art. 21a ust. 1", "art. 21a ust. 2", "art. 21a ust. 3", "art. 22", "art. 23", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 25", "art. 26", "art. 26a", "art. 26a ust. 1", "art. 26a ust. 2", "art. 26a ust. 3", "art. 26a ust. 4", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 28", "art. 29", "art. 29 pkt 1", "art. 29 pkt 2", "art. 29 pkt 3", "art. 29 pkt 4", "art. 29 pkt 5", "art. 29 pkt 6", "art. 29 pkt 7", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 ust. 1", "art. 33 ust. 2", "art. 33 ust. 3", "art. 33 ust. 4", "art. 33 ust. 5", "art. 33 ust. 6", "art. 34", "art. 34 ust. 1", "art. 34 ust. 2", "art. 35", "art. 36", "art. 36 ust. 1", "art. 36 ust. 2", "art. 37", "art. 37 ust. 1", "art. 37 ust. 2", "art. 37 ust. 3", "art. 38", "art. 38 ust. 1", "art. 38 ust. 2", "art. 39", "art. 40", "art. 41", "art. 41 ust. 1", "art. 41 ust. 2", "art. 42", "art. 43", "art. 44", "art. 47", "art. 48"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .art⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .ust⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .ust⟩, ⟨24, .art⟩, ⟨25, .ust⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .art⟩, ⟨37, .art⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .art⟩, ⟨41, .art⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .art⟩, ⟨102, .art⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .art⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .art⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .art⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .art⟩, ⟨153, .art⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .art⟩, ⟨157, .ust⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .art⟩, ⟨161, .ust⟩, ⟨162, .ust⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .ust⟩, ⟨167, .ust⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩]
  refs := [⟨10, 4⟩, ⟨11, 4⟩, ⟨34, 4⟩, ⟨38, 4⟩, ⟨39, 4⟩, ⟨46, 4⟩, ⟨96, 4⟩, ⟨106, 4⟩, ⟨107, 4⟩, ⟨123, 4⟩, ⟨134, 4⟩, ⟨146, 4⟩, ⟨147, 4⟩, ⟨14, 5⟩, ⟨13, 6⟩, ⟨11, 10⟩, ⟨34, 10⟩, ⟨42, 10⟩, ⟨135, 10⟩, ⟨139, 10⟩, ⟨154, 10⟩, ⟨17, 11⟩, ⟨36, 12⟩, ⟨134, 12⟩, ⟨40, 23⟩, ⟨125, 30⟩, ⟨126, 30⟩, ⟨44, 34⟩, ⟨44, 34⟩, ⟨40, 37⟩, ⟨126, 42⟩, ⟨10, 45⟩, ⟨106, 45⟩, ⟨123, 45⟩, ⟨11, 72⟩, ⟨109, 111⟩, ⟨120, 119⟩]
  repealed := [9, 31, 35, 56, 75, 101, 102, 103, 104]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 47, 48]
  gaps := [(44, 47)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172]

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
-- luka: art. 44 -> art. 47

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2002_1661
