import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1994/163: Ustawa z dnia 4 marca 1994 r. o zakładowym funduszu świadczeń socjalnych. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_1994_163
open PlLaw

def act : Act where
  eli := "DU/1994/163"
  title := "Ustawa z dnia 4 marca 1994 r. o zakładowym funduszu świadczeń socjalnych."
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 1 ust. 2 pkt 1", "art. 1 ust. 2 pkt 2", "art. 1 ust. 3", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 2 pkt 6", "art. 3", "art. 3 ust. 1", "art. 3 ust. 1a", "art. 3 ust. 1b", "art. 3 ust. 1c", "art. 3 ust. 2", "art. 3 ust. 3", "art. 3 ust. 3a", "art. 3 ust. 3b", "art. 3 ust. 4", "art. 3 ust. 5", "art. 3 ust. 5a", "art. 3 ust. 6", "art. 3 ust. 7", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 4 ust. 3", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 2a", "art. 5 ust. 3", "art. 5 ust. 3a", "art. 5 ust. 3b", "art. 5 ust. 4", "art. 5 ust. 5", "art. 5 ust. 5a", "art. 5 ust. 6", "art. 5 ust. 7", "art. 5 ust. 8", "art. 5 ust. 8 pkt 1", "art. 5 ust. 8 pkt 2", "art. 5 ust. 8a", "art. 5a", "art. 5b", "art. 5c", "art. 5d", "art. 5e", "art. 5f", "art. 5g", "art. 5h", "art. 5h ust. 1", "art. 5h ust. 2", "art. 5h ust. 3", "art. 5i", "art. 5j", "art. 5k", "art. 5l", "art. 5l ust. 1", "art. 5l ust. 2", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 2a", "art. 6 ust. 3", "art. 6a", "art. 6a ust. 1", "art. 6a ust. 1a", "art. 6a ust. 2", "art. 7", "art. 7 ust. 1", "art. 7 ust. 1 pkt 1", "art. 7 ust. 1 pkt 2", "art. 7 ust. 1 pkt 3", "art. 7 ust. 1 pkt 4", "art. 7 ust. 1 pkt 5", "art. 7 ust. 1 pkt 6", "art. 7 ust. 1 pkt 7", "art. 7 ust. 1 pkt 8", "art. 7 ust. 1 pkt 9", "art. 7 ust. 1a", "art. 7 ust. 2", "art. 7 ust. 3", "art. 7 ust. 3a", "art. 7 ust. 3b", "art. 7 ust. 3c", "art. 7 ust. 3d", "art. 7 ust. 4", "art. 8", "art. 8 ust. 1", "art. 8 ust. 1a", "art. 8 ust. 1b", "art. 8 ust. 1c", "art. 8 ust. 1d", "art. 8 ust. 2", "art. 8 ust. 2a", "art. 8 ust. 3", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 9 ust. 3", "art. 10", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 12a", "art. 12a ust. 1", "art. 12a ust. 2", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 20", "art. 21", "art. 21a", "art. 22", "art. 23", "art. 13i"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .ust⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .art⟩, ⟨28, .ust⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .art⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .ust⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .ust⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .art⟩, ⟨50, .art⟩, ⟨51, .art⟩, ⟨52, .art⟩, ⟨53, .art⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .art⟩, ⟨60, .art⟩, ⟨61, .art⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .art⟩, ⟨65, .ust⟩, ⟨66, .ust⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .ust⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .pkt⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .ust⟩, ⟨91, .ust⟩, ⟨92, .art⟩, ⟨93, .ust⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .art⟩, ⟨102, .ust⟩, ⟨103, .ust⟩, ⟨104, .ust⟩, ⟨105, .art⟩, ⟨106, .art⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .art⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .art⟩, ⟨114, .art⟩, ⟨115, .art⟩, ⟨116, .art⟩, ⟨117, .art⟩, ⟨118, .art⟩, ⟨119, .art⟩, ⟨120, .art⟩, ⟨121, .art⟩, ⟨122, .art⟩, ⟨123, .art⟩, ⟨124, .art⟩]
  refs := [⟨75, 7⟩, ⟨65, 13⟩, ⟨65, 13⟩, ⟨28, 14⟩, ⟨29, 14⟩, ⟨71, 17⟩, ⟨67, 19⟩, ⟨65, 27⟩, ⟨21, 30⟩, ⟨8, 31⟩, ⟨19, 31⟩, ⟨46, 31⟩, ⟨57, 31⟩, ⟨65, 31⟩, ⟨66, 31⟩, ⟨66, 32⟩, ⟨22, 33⟩, ⟨22, 33⟩, ⟨47, 33⟩, ⟨48, 33⟩, ⟨49, 33⟩, ⟨50, 33⟩, ⟨51, 33⟩, ⟨52, 33⟩, ⟨53, 33⟩, ⟨55, 33⟩, ⟨56, 33⟩, ⟨58, 33⟩, ⟨59, 33⟩, ⟨60, 33⟩, ⟨62, 33⟩, ⟨63, 33⟩, ⟨47, 42⟩, ⟨48, 42⟩, ⟨49, 42⟩, ⟨50, 42⟩, ⟨51, 42⟩, ⟨52, 42⟩, ⟨53, 42⟩, ⟨55, 42⟩, ⟨56, 42⟩, ⟨57, 42⟩, ⟨58, 42⟩, ⟨59, 42⟩, ⟨60, 42⟩, ⟨62, 42⟩, ⟨63, 42⟩, ⟨8, 66⟩, ⟨57, 66⟩, ⟨65, 69⟩, ⟨11, 98⟩, ⟨102, 98⟩, ⟨67, 108⟩]
  repealed := [9, 15, 16, 26, 36, 37, 68, 72, 77, 99, 103]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨46, 125⟩, ⟨66, 125⟩]
-- usterka: art. 5 ust. 8a -> art. 13i (z: art. 5, 13i)
-- usterka: art. 6 ust. 2 -> art. 13i (z: art. 5, 13i)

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_1994_163
