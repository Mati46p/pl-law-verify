import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1982/84: Ustawa z dnia 26 marca 1982 r. o Trybunale Stanu. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2022-03-23), aktualnosc: tj_nieaktualny.

namespace PlLaw.Acts.DU_1982_84
open PlLaw

def act : Act where
  eli := "DU/1982/84"
  title := "Ustawa z dnia 26 marca 1982 r. o Trybunale Stanu."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 1 pkt 1", "art. 1 ust. 1 pkt 2", "art. 1 ust. 1 pkt 3", "art. 1 ust. 1 pkt 4", "art. 1 ust. 1 pkt 5", "art. 1 ust. 1 pkt 6", "art. 1 ust. 1 pkt 7", "art. 1 ust. 2", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 2 ust. 3", "art. 2 ust. 4", "art. 2 ust. 4a", "art. 2 ust. 5", "art. 3", "art. 4", "art. 5", "art. 5a", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 6 ust. 6", "art. 6 ust. 6a", "art. 6 ust. 7", "art. 7", "art. 8", "art. 8a", "art. 8a ust. 1", "art. 8a ust. 2", "art. 8a ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 9a", "art. 9a ust. 1", "art. 9a ust. 2", "art. 9a ust. 3", "art. 9b", "art. 9b ust. 1", "art. 9b ust. 2", "art. 9b ust. 3", "art. 9b ust. 4", "art. 9b ust. 5", "art. 9b ust. 6", "art. 9c", "art. 9c ust. 1", "art. 9c ust. 2", "art. 9c ust. 3", "art. 9c ust. 3 pkt 1", "art. 9c ust. 3 pkt 2", "art. 9c ust. 3 pkt 3", "art. 9c ust. 3 pkt 4", "art. 9c ust. 4", "art. 9d", "art. 9d ust. 1", "art. 9d ust. 2", "art. 9d ust. 2 pkt 1", "art. 9d ust. 2 pkt 2", "art. 9d ust. 2 pkt 3", "art. 9d ust. 2 pkt 4", "art. 9d ust. 2 pkt 5", "art. 9e", "art. 9e ust. 1", "art. 9e ust. 2", "art. 9e ust. 2 pkt 1", "art. 9e ust. 2 pkt 2", "art. 9e ust. 2 pkt 3", "art. 9e ust. 2 pkt 4", "art. 9e ust. 2 pkt 5", "art. 9e ust. 2 pkt 6", "art. 9e ust. 2 pkt 7", "art. 9e ust. 3", "art. 9f", "art. 9f ust. 1", "art. 9f ust. 2", "art. 9f ust. 3", "art. 9f ust. 4", "art. 9f ust. 5", "art. 9f ust. 6", "art. 9f ust. 7", "art. 9f ust. 8", "art. 9f ust. 9", "art. 9f ust. 10", "art. 9g", "art. 9g ust. 1", "art. 9g ust. 2", "art. 9g ust. 3", "art. 9g ust. 4", "art. 9g ust. 5", "art. 9g ust. 6", "art. 9g ust. 7", "art. 10", "art. 10 ust. 1", "art. 10 ust. 1a", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 11 ust. 1", "art. 11 ust. 1a", "art. 11 ust. 2", "art. 11 ust. 3", "art. 11 ust. 4", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 13 ust. 1", "art. 13 ust. 1a", "art. 13 ust. 1b", "art. 13 ust. 2", "art. 13 ust. 2a", "art. 13 ust. 2b", "art. 13 ust. 2c", "art. 13 ust. 3", "art. 13 ust. 3a", "art. 13 ust. 3b", "art. 13 ust. 4", "art. 13a", "art. 13a ust. 1", "art. 13a ust. 2", "art. 13a ust. 3", "art. 13a ust. 4", "art. 13b", "art. 14", "art. 15", "art. 15 ust. 1", "art. 15 ust. 2", "art. 15a", "art. 15a ust. 1", "art. 15a ust. 2", "art. 15a ust. 3", "art. 15a ust. 4", "art. 15a ust. 5", "art. 16", "art. 16 ust. 1", "art. 16 ust. 1 pkt 1", "art. 16 ust. 1 pkt 2", "art. 16 ust. 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 1a", "art. 17 ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 18 ust. 4", "art. 18 ust. 5", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20a", "art. 20a ust. 1", "art. 20a ust. 2", "art. 20b", "art. 20c", "art. 20c ust. 1", "art. 20c ust. 2", "art. 20c ust. 3", "art. 20d", "art. 20e", "art. 20e ust. 1", "art. 20e ust. 2", "art. 20f", "art. 20g", "art. 20g ust. 1", "art. 20g ust. 2", "art. 21", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 25", "art. 25 ust. 1", "art. 25 ust. 1 pkt 1", "art. 25 ust. 1 pkt 2", "art. 25 ust. 1 pkt 3", "art. 25 ust. 1a", "art. 25 ust. 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 26", "art. 26a", "art. 26b", "art. 26b ust. 1", "art. 26b ust. 2", "art. 28", "art. 28a", "art. 28a ust. 1", "art. 28a ust. 2", "art. 28a ust. 3", "art. 29"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .art⟩, ⟨33, .art⟩, ⟨34, .art⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .ust⟩, ⟨46, .art⟩, ⟨47, .ust⟩, ⟨48, .ust⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩, ⟨53, .art⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .ust⟩, ⟨62, .art⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .art⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .ust⟩, ⟨107, .ust⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .art⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .art⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .art⟩, ⟨127, .ust⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .art⟩, ⟨133, .art⟩, ⟨134, .ust⟩, ⟨135, .ust⟩, ⟨136, .art⟩, ⟨137, .ust⟩, ⟨138, .ust⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .art⟩, ⟨152, .ust⟩, ⟨153, .ust⟩, ⟨154, .ust⟩, ⟨155, .ust⟩, ⟨156, .ust⟩, ⟨157, .art⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .art⟩, ⟨163, .ust⟩, ⟨164, .ust⟩, ⟨165, .ust⟩, ⟨166, .art⟩, ⟨167, .ust⟩, ⟨168, .ust⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .ust⟩, ⟨172, .ust⟩, ⟨173, .ust⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .ust⟩, ⟨177, .ust⟩, ⟨178, .art⟩, ⟨179, .art⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .art⟩, ⟨183, .art⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .art⟩, ⟨189, .art⟩, ⟨190, .ust⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .pkt⟩, ⟨194, .ust⟩, ⟨195, .ust⟩, ⟨196, .ust⟩, ⟨197, .ust⟩, ⟨198, .art⟩, ⟨199, .art⟩, ⟨200, .art⟩, ⟨201, .ust⟩, ⟨202, .ust⟩, ⟨203, .art⟩, ⟨204, .art⟩, ⟨205, .ust⟩, ⟨206, .ust⟩, ⟨207, .ust⟩, ⟨208, .art⟩]
  refs := [⟨17, 1⟩, ⟨19, 3⟩, ⟨23, 3⟩, ⟨94, 3⟩, ⟨117, 3⟩, ⟨122, 3⟩, ⟨123, 3⟩, ⟨124, 3⟩, ⟨125, 3⟩, ⟨26, 4⟩, ⟨116, 4⟩, ⟨155, 10⟩, ⟨196, 11⟩, ⟨190, 17⟩, ⟨196, 17⟩, ⟨187, 23⟩, ⟨45, 49⟩, ⟨101, 93⟩, ⟨119, 93⟩, ⟨123, 94⟩, ⟨112, 101⟩, ⟨112, 106⟩, ⟨104, 120⟩, ⟨109, 124⟩]
  repealed := [154, 182, 183, 186, 188]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 28, 29]
  gaps := [(26, 28)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208]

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
-- luka: art. 26 -> art. 28

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_1982_84
