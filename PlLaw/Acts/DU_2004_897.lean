import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/897: Ustawa z dnia 20 kwietnia 2004 r. o organizacji rynku mleka i przetworów mlecznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2023-05-25), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2004_897
open PlLaw

def act : Act where
  eli := "DU/2004/897"
  title := "Ustawa z dnia 20 kwietnia 2004 r. o organizacji rynku mleka i przetworów mlecznych"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 1a ust. 4", "art. 2", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 2a ust. 4", "art. 2a ust. 4 pkt 1", "art. 2a ust. 4 pkt 2", "art. 2a ust. 4 pkt 3", "art. 2a ust. 5", "art. 2a ust. 6", "art. 2a ust. 7", "art. 3", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42a", "art. 42b", "art. 43", "art. 43 ust. 1", "art. 43 ust. 1 pkt 1", "art. 43 ust. 1 pkt 2", "art. 43 ust. 1 pkt 3", "art. 43 ust. 2", "art. 43 ust. 3", "art. 43 ust. 3 pkt 1", "art. 43 ust. 3 pkt 2", "art. 43 ust. 3 pkt 3", "art. 43 ust. 3 pkt 4", "art. 43 ust. 3 pkt 5", "art. 43 ust. 3 pkt 6", "art. 43 ust. 3 pkt 7", "art. 43 ust. 3 pkt 8", "art. 44", "art. 45", "art. 45a", "art. 45b", "art. 46", "art. 46a", "art. 46b", "art. 47", "art. 48", "art. 48a", "art. 48a ust. 1", "art. 48a ust. 2", "art. 48a ust. 2 pkt 1", "art. 48a ust. 2 pkt 1 lit. a", "art. 48a ust. 2 pkt 1 lit. b", "art. 48a ust. 2 pkt 1 lit. c", "art. 48a ust. 2 pkt 1 lit. d", "art. 48a ust. 2 pkt 1 lit. e", "art. 48a ust. 2 pkt 1 lit. f", "art. 48a ust. 2 pkt 2", "art. 48a ust. 2 pkt 2 lit. a", "art. 48a ust. 2 pkt 2 lit. b", "art. 48a ust. 2 pkt 2 lit. c", "art. 48a ust. 2 pkt 2 lit. d", "art. 48a ust. 2 pkt 3", "art. 48a ust. 3", "art. 48a ust. 3a", "art. 48a ust. 3b", "art. 48a ust. 3c", "art. 48a ust. 3c pkt 1", "art. 48a ust. 3c pkt 2", "art. 48a ust. 3d", "art. 48a ust. 3d pkt 1", "art. 48a ust. 3d pkt 2", "art. 48a ust. 3e", "art. 48a ust. 4", "art. 48a ust. 5", "art. 48a ust. 6", "art. 48a ust. 7", "art. 48a ust. 7 pkt 1", "art. 48a ust. 7 pkt 2", "art. 48a ust. 7 pkt 3", "art. 48b", "art. 48b ust. 1", "art. 48b ust. 1 pkt 1", "art. 48b ust. 1 pkt 2", "art. 48b ust. 2", "art. 48b ust. 2 pkt 1", "art. 48b ust. 2 pkt 2", "art. 48b ust. 2 pkt 3", "art. 48c", "art. 48c ust. 1", "art. 48c ust. 1 pkt 1", "art. 48c ust. 1 pkt 2", "art. 48c ust. 1 pkt 3", "art. 48c ust. 2", "art. 48d", "art. 48d ust. 1", "art. 48d ust. 2", "art. 48d ust. 2 pkt 1", "art. 48d ust. 2 pkt 2", "art. 48d ust. 2 pkt 3", "art. 48d ust. 2 pkt 4", "art. 48d ust. 2 pkt 5", "art. 48d ust. 2 pkt 6", "art. 48d ust. 2 pkt 7", "art. 48d ust. 2 pkt 7 lit. a", "art. 48d ust. 2 pkt 7 lit. b", "art. 48d ust. 2 pkt 8", "art. 48d ust. 2 pkt 9", "art. 48d ust. 2 pkt 10", "art. 48d ust. 3", "art. 48d ust. 4", "art. 48d ust. 5", "art. 48d ust. 6", "art. 48d ust. 7", "art. 48e", "art. 48e ust. 1", "art. 48e ust. 2", "art. 48e ust. 3", "art. 48e ust. 4", "art. 48e ust. 4 pkt 1", "art. 48e ust. 4 pkt 1 lit. a", "art. 48e ust. 4 pkt 1 lit. b", "art. 48e ust. 4 pkt 2", "art. 48e ust. 4 pkt 3", "art. 48e ust. 5", "art. 48e ust. 6", "art. 48e ust. 7", "art. 48f", "art. 48f pkt 1", "art. 48f pkt 2", "art. 48g", "art. 48g ust. 1", "art. 48g ust. 2", "art. 48g ust. 2 pkt 1", "art. 48g ust. 2 pkt 2", "art. 48g ust. 3", "art. 48g ust. 4", "art. 48h", "art. 48h ust. 1", "art. 48h ust. 2", "art. 48h ust. 3", "art. 48i", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 2a", "art. 49 ust. 3", "art. 49 ust. 3 pkt 1", "art. 49 ust. 3 pkt 2", "art. 53", "art. 54", "art. 54a", "art. 54b", "art. 54c", "art. 54d", "art. 54e", "art. 54f", "art. 54g", "art. 54h", "art. 54ha", "art. 54i", "art. 54j", "art. 54k", "art. 54l", "art. 54m", "art. 54n", "art. 54na", "art. 54nb", "art. 54nb pkt 1", "art. 54nb pkt 2", "art. 54nc", "art. 54nd", "art. 54ne", "art. 54o", "art. 54o ust. 1", "art. 54o ust. 1a", "art. 54o ust. 2", "art. 54o ust. 3", "art. 54o ust. 4", "art. 54o ust. 5", "art. 55", "art. 55 ust. 1", "art. 55 ust. 2", "art. 55 ust. 3", "art. 55 ust. 4", "art. 55 ust. 4 pkt 1", "art. 55 ust. 4 pkt 2", "art. 55 ust. 4 pkt 3", "art. 55 ust. 5", "art. 55 ust. 6", "art. 64", "art. 65", "art. 65 pkt 1", "art. 65 pkt 2", "art. 65 pkt 3", "art. 65 pkt 4", "art. 65 pkt 5", "art. 65 pkt 6", "art. 65 pkt 7", "art. 65 pkt 8", "art. 65 pkt 9", "art. 65 pkt 10", "art. 65 pkt 11", "art. 65 pkt 12", "art. 65 pkt 13", "art. 65 pkt 14", "art. 65 pkt 15", "art. 65 pkt 16", "art. 48a ust. 2 pkt 1 lit. aa"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .ust⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .art⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .art⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .pkt⟩, ⟨124, .lit⟩, ⟨125, .lit⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .ust⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .art⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .art⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .ust⟩, ⟨140, .ust⟩, ⟨141, .art⟩, ⟨142, .ust⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .art⟩, ⟨146, .art⟩, ⟨147, .ust⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .art⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .art⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .ust⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .art⟩, ⟨185, .ust⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .pkt⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .ust⟩, ⟨193, .ust⟩, ⟨194, .art⟩, ⟨195, .art⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩]
  refs := [⟨149, 10⟩, ⟨176, 10⟩, ⟨149, 27⟩, ⟨149, 27⟩, ⟨196, 27⟩, ⟨89, 55⟩, ⟨125, 55⟩, ⟨126, 61⟩, ⟨90, 62⟩, ⟨119, 80⟩, ⟨147, 80⟩, ⟨99, 93⟩, ⟨100, 93⟩, ⟨113, 93⟩, ⟨114, 93⟩, ⟨117, 93⟩, ⟨128, 93⟩, ⟨178, 171⟩, ⟨178, 175⟩, ⟨179, 176⟩]
  repealed := [2, 3, 25, 26, 42, 43, 45, 46, 47, 48, 49, 77, 78, 116, 121, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 180, 181, 182, 199, 200, 201, 202, 208]
  artNums := [1, 2, 3, 42, 43, 44, 45, 46, 47, 48, 49, 53, 54, 55, 64, 65]
  gaps := [(3, 42), (49, 53), (55, 64)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 210, 211]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨119, 212⟩]
-- usterka: art. 48e ust. 1 -> art. 48a ust. 2 pkt 1 lit. aa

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
-- luka: art. 3 -> art. 42
-- luka: art. 49 -> art. 53
-- luka: art. 55 -> art. 64

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2004_897
