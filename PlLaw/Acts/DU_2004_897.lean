import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/897: Ustawa z dnia 20 kwietnia 2004 r. o organizacji rynku mleka i przetworów mlecznych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2023/1228 (obwieszczenie), aktualnosc: aktualny_tj; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2004_897
open PlLaw

def act : Act where
  eli := "DU/2004/897"
  title := "Ustawa z dnia 20 kwietnia 2004 r. o organizacji rynku mleka i przetworów mlecznych"
  addrs := #["art. 1", "art. 1 pkt 1", "art. 1 pkt 2", "art. 1 pkt 3", "art. 1a", "art. 1a ust. 1", "art. 1a ust. 2", "art. 1a ust. 3", "art. 1a ust. 4", "art. 2", "art. 2a", "art. 2a ust. 1", "art. 2a ust. 2", "art. 2a ust. 3", "art. 2a ust. 4", "art. 2a ust. 4 pkt 1", "art. 2a ust. 4 pkt 2", "art. 2a ust. 4 pkt 3", "art. 2a ust. 5", "art. 2a ust. 6", "art. 2a ust. 7", "art. 3", "art. 42", "art. 42 ust. 1", "art. 42 ust. 2", "art. 42a", "art. 42b", "art. 43", "art. 43 ust. 1", "art. 43 ust. 1 pkt 1", "art. 43 ust. 1 pkt 2", "art. 43 ust. 1 pkt 3", "art. 43 ust. 2", "art. 43 ust. 3", "art. 43 ust. 3 pkt 1", "art. 43 ust. 3 pkt 2", "art. 43 ust. 3 pkt 3", "art. 43 ust. 3 pkt 4", "art. 43 ust. 3 pkt 5", "art. 43 ust. 3 pkt 6", "art. 43 ust. 3 pkt 7", "art. 43 ust. 3 pkt 8", "art. 44", "art. 45", "art. 45a", "art. 45b", "art. 46", "art. 46a", "art. 46b", "art. 47", "art. 48", "art. 48a", "art. 48a ust. 1", "art. 48a ust. 2", "art. 48a ust. 2 pkt 1", "art. 48a ust. 2 pkt 1 lit. a", "art. 48a ust. 2 pkt 1 lit. aa", "art. 48a ust. 2 pkt 1 lit. b", "art. 48a ust. 2 pkt 1 lit. c", "art. 48a ust. 2 pkt 1 lit. d", "art. 48a ust. 2 pkt 1 lit. e", "art. 48a ust. 2 pkt 1 lit. f", "art. 48a ust. 2 pkt 2", "art. 48a ust. 2 pkt 2 lit. a", "art. 48a ust. 2 pkt 2 lit. b", "art. 48a ust. 2 pkt 2 lit. c", "art. 48a ust. 2 pkt 2 lit. d", "art. 48a ust. 2 pkt 3", "art. 48a ust. 3", "art. 48a ust. 3a", "art. 48a ust. 3b", "art. 48a ust. 3c", "art. 48a ust. 3c pkt 1", "art. 48a ust. 3c pkt 2", "art. 48a ust. 3d", "art. 48a ust. 3d pkt 1", "art. 48a ust. 3d pkt 2", "art. 48a ust. 3e", "art. 48a ust. 4", "art. 48a ust. 5", "art. 48a ust. 6", "art. 48a ust. 7", "art. 48a ust. 7 pkt 1", "art. 48a ust. 7 pkt 2", "art. 48a ust. 7 pkt 3", "art. 48b", "art. 48b ust. 1", "art. 48b ust. 1 pkt 1", "art. 48b ust. 1 pkt 2", "art. 48b ust. 2", "art. 48b ust. 2 pkt 1", "art. 48b ust. 2 pkt 2", "art. 48b ust. 2 pkt 3", "art. 48c", "art. 48c ust. 1", "art. 48c ust. 1 pkt 1", "art. 48c ust. 1 pkt 2", "art. 48c ust. 1 pkt 3", "art. 48c ust. 2", "art. 48d", "art. 48d ust. 1", "art. 48d ust. 2", "art. 48d ust. 2 pkt 1", "art. 48d ust. 2 pkt 2", "art. 48d ust. 2 pkt 3", "art. 48d ust. 2 pkt 4", "art. 48d ust. 2 pkt 5", "art. 48d ust. 2 pkt 6", "art. 48d ust. 2 pkt 7", "art. 48d ust. 2 pkt 7 lit. a", "art. 48d ust. 2 pkt 7 lit. b", "art. 48d ust. 2 pkt 8", "art. 48d ust. 2 pkt 9", "art. 48d ust. 2 pkt 10", "art. 48d ust. 3", "art. 48d ust. 4", "art. 48d ust. 5", "art. 48d ust. 6", "art. 48d ust. 7", "art. 48e", "art. 48e ust. 1", "art. 48e ust. 2", "art. 48e ust. 3", "art. 48e ust. 4", "art. 48e ust. 4 pkt 1", "art. 48e ust. 4 pkt 1 lit. a", "art. 48e ust. 4 pkt 1 lit. b", "art. 48e ust. 4 pkt 2", "art. 48e ust. 4 pkt 3", "art. 48e ust. 5", "art. 48e ust. 6", "art. 48e ust. 7", "art. 48f", "art. 48f pkt 1", "art. 48f pkt 2", "art. 48g", "art. 48g ust. 1", "art. 48g ust. 2", "art. 48g ust. 2 pkt 1", "art. 48g ust. 2 pkt 2", "art. 48g ust. 3", "art. 48g ust. 4", "art. 48h", "art. 48h ust. 1", "art. 48h ust. 2", "art. 48h ust. 3", "art. 48i", "art. 49", "art. 49 ust. 1", "art. 49 ust. 2", "art. 49 ust. 2a", "art. 49 ust. 3", "art. 49 ust. 3 pkt 1", "art. 49 ust. 3 pkt 2", "art. 53", "art. 54", "art. 54a", "art. 54b", "art. 54c", "art. 54d", "art. 54e", "art. 54f", "art. 54g", "art. 54h", "art. 54ha", "art. 54i", "art. 54j", "art. 54k", "art. 54l", "art. 54m", "art. 54n", "art. 54na", "art. 54nb", "art. 54nb pkt 1", "art. 54nb pkt 2", "art. 54nc", "art. 54nd", "art. 54ne", "art. 54o", "art. 54o ust. 1", "art. 54o ust. 1a", "art. 54o ust. 2", "art. 54o ust. 3", "art. 54o ust. 4", "art. 54o ust. 5", "art. 55", "art. 55 ust. 1", "art. 55 ust. 2", "art. 55 ust. 3", "art. 55 ust. 4", "art. 55 ust. 4 pkt 1", "art. 55 ust. 4 pkt 2", "art. 55 ust. 4 pkt 3", "art. 55 ust. 5", "art. 55 ust. 6", "art. 56", "art. 64", "art. 65", "art. 65 pkt 1", "art. 65 pkt 2", "pkt 1", "pkt 10", "pkt 11", "pkt 12", "pkt 13", "pkt 14", "pkt 15", "pkt 16", "pkt 2", "pkt 3", "pkt 4", "pkt 5", "pkt 6", "pkt 7", "pkt 8", "pkt 9"]
  units := [⟨0, .art⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .art⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .art⟩, ⟨10, .art⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .art⟩, ⟨46, .art⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .ust⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .art⟩, ⟨86, .ust⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .art⟩, ⟨94, .ust⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .ust⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .art⟩, ⟨120, .ust⟩, ⟨121, .ust⟩, ⟨122, .ust⟩, ⟨123, .ust⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .art⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .art⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .ust⟩, ⟨141, .ust⟩, ⟨142, .art⟩, ⟨143, .ust⟩, ⟨144, .ust⟩, ⟨145, .ust⟩, ⟨146, .art⟩, ⟨147, .art⟩, ⟨148, .ust⟩, ⟨149, .ust⟩, ⟨150, .ust⟩, ⟨151, .ust⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .art⟩, ⟨155, .art⟩, ⟨156, .art⟩, ⟨157, .art⟩, ⟨158, .art⟩, ⟨159, .art⟩, ⟨160, .art⟩, ⟨161, .art⟩, ⟨162, .art⟩, ⟨163, .art⟩, ⟨164, .art⟩, ⟨165, .art⟩, ⟨166, .art⟩, ⟨167, .art⟩, ⟨168, .art⟩, ⟨169, .art⟩, ⟨170, .art⟩, ⟨171, .art⟩, ⟨172, .art⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .art⟩, ⟨176, .art⟩, ⟨177, .art⟩, ⟨178, .art⟩, ⟨179, .ust⟩, ⟨180, .ust⟩, ⟨181, .ust⟩, ⟨182, .ust⟩, ⟨183, .ust⟩, ⟨184, .ust⟩, ⟨185, .art⟩, ⟨186, .ust⟩, ⟨187, .ust⟩, ⟨188, .ust⟩, ⟨189, .ust⟩, ⟨190, .pkt⟩, ⟨191, .pkt⟩, ⟨192, .pkt⟩, ⟨193, .ust⟩, ⟨194, .ust⟩, ⟨195, .art⟩, ⟨196, .art⟩, ⟨197, .art⟩, ⟨198, .pkt⟩, ⟨199, .pkt⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .pkt⟩, ⟨204, .pkt⟩, ⟨205, .pkt⟩, ⟨206, .pkt⟩, ⟨207, .pkt⟩, ⟨208, .pkt⟩, ⟨209, .pkt⟩, ⟨210, .pkt⟩, ⟨211, .pkt⟩, ⟨212, .pkt⟩, ⟨213, .pkt⟩, ⟨214, .pkt⟩, ⟨215, .pkt⟩]
  refs := [⟨150, 10⟩, ⟨177, 10⟩, ⟨150, 27⟩, ⟨150, 27⟩, ⟨198, 27⟩, ⟨90, 55⟩, ⟨126, 55⟩, ⟨120, 56⟩, ⟨127, 62⟩, ⟨91, 63⟩, ⟨120, 81⟩, ⟨148, 81⟩, ⟨100, 94⟩, ⟨101, 94⟩, ⟨114, 94⟩, ⟨115, 94⟩, ⟨118, 94⟩, ⟨129, 94⟩, ⟨179, 172⟩, ⟨179, 176⟩, ⟨180, 177⟩, ⟨198, 195⟩]
  repealed := [2, 3, 21, 25, 26, 42, 43, 45, 46, 47, 48, 49, 50, 78, 79, 117, 122, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 181, 182, 183]
  artNums := [1, 2, 3, 42, 43, 44, 45, 46, 47, 48, 49, 53, 54, 55, 56, 64, 65]
  gaps := [(3, 42), (49, 53), (56, 64)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147, 148, 149, 150, 151, 152, 153, 154, 155, 156, 157, 158, 159, 160, 161, 162, 163, 164, 165, 166, 167, 168, 169, 170, 171, 172, 173, 174, 175, 176, 177, 178, 179, 180, 181, 182, 183, 184, 185, 186, 187, 188, 189, 190, 191, 192, 193, 194, 195, 196, 197, 198, 199]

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
-- luka: art. 3 -> art. 42
-- luka: art. 49 -> art. 53
-- luka: art. 56 -> art. 64

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2004_897
