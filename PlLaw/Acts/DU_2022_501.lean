import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2022/501: Ustawa z dnia 24 lutego 2022 r. o wsparciu gospodarstw domowych w ponoszeniu kosztów związanych ze zmianą standardu nadawania naziemnej telewizji cyfrowej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (lawcodex, wersja 2022-06-09), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2022_501
open PlLaw

def act : Act where
  eli := "DU/2022/501"
  title := "Ustawa z dnia 24 lutego 2022 r. o wsparciu gospodarstw domowych w ponoszeniu kosztów związanych ze zmianą standardu nadawania naziemnej telewizji cyfrowej"
  addrs := #["art. 1", "art. 2", "art. 2 pkt 2", "art. 2 pkt 3", "art. 2 pkt 4", "art. 2 pkt 5", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 4 ust. 2", "art. 4 ust. 3", "art. 4 ust. 4", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 6", "art. 7", "art. 7 ust. 1", "art. 7 ust. 2", "art. 7 ust. 2 pkt 1", "art. 7 ust. 2 pkt 2", "art. 7 ust. 2 pkt 2 lit. a", "art. 7 ust. 2 pkt 2 lit. b", "art. 7 ust. 2 pkt 2 lit. c", "art. 7 ust. 2 pkt 3", "art. 7 ust. 2 pkt 4", "art. 7 ust. 2 pkt 5", "art. 7 ust. 2 pkt 6", "art. 7 ust. 3", "art. 7 ust. 4", "art. 7 ust. 5", "art. 8", "art. 9", "art. 9 ust. 1", "art. 9 ust. 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 12", "art. 13", "art. 13 ust. 1", "art. 13 ust. 2", "art. 13 ust. 3", "art. 14", "art. 14 ust. 1", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 14 ust. 3 pkt 3", "art. 14 ust. 3 pkt 4", "art. 14 ust. 3 pkt 5", "art. 14 ust. 4", "art. 15", "art. 15 ust. 1", "art. 15 ust. 1 pkt 1", "art. 15 ust. 1 pkt 1 lit. a", "art. 15 ust. 1 pkt 1 lit. b", "art. 15 ust. 1 pkt 1 lit. c", "art. 15 ust. 1 pkt 1 lit. d", "art. 15 ust. 1 pkt 1 lit. e", "art. 15 ust. 1 pkt 1 lit. f", "art. 15 ust. 1 pkt 2", "art. 15 ust. 2", "art. 16", "art. 16 ust. 1", "art. 16 ust. 2", "art. 17", "art. 18", "art. 18 ust. 1", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 ust. 1", "art. 19 ust. 2", "art. 19 ust. 2 pkt 1", "art. 19 ust. 2 pkt 2", "art. 19 ust. 3", "art. 19 ust. 4", "art. 19 ust. 5", "art. 19 ust. 6", "art. 20", "art. 20 ust. 1", "art. 20 ust. 1 pkt 1", "art. 20 ust. 1 pkt 2", "art. 20 ust. 1 pkt 3", "art. 20 ust. 1 pkt 4", "art. 20 ust. 1 pkt 5", "art. 20 ust. 1 pkt 6", "art. 20 ust. 2", "art. 20 ust. 3", "art. 20 ust. 4", "art. 20 ust. 4 pkt 1", "art. 20 ust. 4 pkt 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 24", "art. 24 ust. 1", "art. 24 ust. 2", "art. 24 ust. 3", "art. 24 ust. 4", "art. 24 ust. 5", "art. 24 ust. 5 pkt 1", "art. 24 ust. 5 pkt 2", "art. 24 ust. 6", "art. 25", "art. 25 ust. 1", "art. 25 ust. 2", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 1 lit. a", "art. 25 ust. 2 pkt 1 lit. b", "art. 25 ust. 2 pkt 1 lit. c", "art. 25 ust. 2 pkt 1 lit. d", "art. 25 ust. 2 pkt 2", "art. 25 ust. 3", "art. 25 ust. 4", "art. 25 ust. 5", "art. 26", "art. 27", "art. 27 ust. 1", "art. 27 ust. 2", "art. 27 ust. 2 pkt 1", "art. 27 ust. 2 pkt 2", "art. 27 ust. 2 pkt 3", "art. 27 ust. 3", "art. 27 ust. 4", "art. 27 ust. 5", "art. 28", "art. 29", "art. 30", "art. 31", "art. 31 pkt 1", "art. 31 pkt 2", "art. 32", "art. 32 ust. 2", "art. 32 ust. 3", "art. 33", "art. 4 ust. 1", "art. 5 ust. 6"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .art⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .ust⟩, ⟨42, .art⟩, ⟨43, .art⟩, ⟨44, .art⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .ust⟩, ⟨48, .art⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .ust⟩, ⟨58, .art⟩, ⟨59, .ust⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .ust⟩, ⟨69, .art⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .art⟩, ⟨73, .art⟩, ⟨74, .ust⟩, ⟨75, .ust⟩, ⟨76, .ust⟩, ⟨77, .art⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .ust⟩, ⟨83, .ust⟩, ⟨84, .ust⟩, ⟨85, .ust⟩, ⟨86, .art⟩, ⟨87, .ust⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .ust⟩, ⟨95, .ust⟩, ⟨96, .ust⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .art⟩, ⟨100, .ust⟩, ⟨101, .ust⟩, ⟨102, .ust⟩, ⟨103, .art⟩, ⟨104, .art⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .art⟩, ⟨108, .ust⟩, ⟨109, .ust⟩, ⟨110, .ust⟩, ⟨111, .ust⟩, ⟨112, .ust⟩, ⟨113, .pkt⟩, ⟨114, .pkt⟩, ⟨115, .ust⟩, ⟨116, .art⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .pkt⟩, ⟨120, .lit⟩, ⟨121, .lit⟩, ⟨122, .lit⟩, ⟨123, .lit⟩, ⟨124, .pkt⟩, ⟨125, .ust⟩, ⟨126, .ust⟩, ⟨127, .ust⟩, ⟨128, .art⟩, ⟨129, .art⟩, ⟨130, .ust⟩, ⟨131, .ust⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .ust⟩, ⟨136, .ust⟩, ⟨137, .ust⟩, ⟨138, .art⟩, ⟨139, .art⟩, ⟨140, .art⟩, ⟨141, .art⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .art⟩, ⟨145, .ust⟩, ⟨146, .ust⟩, ⟨147, .art⟩]
  refs := [⟨103, 13⟩, ⟨36, 20⟩, ⟨41, 20⟩, ⟨47, 20⟩, ⟨42, 21⟩, ⟨43, 21⟩, ⟨37, 22⟩, ⟨46, 25⟩, ⟨106, 32⟩, ⟨34, 36⟩, ⟨40, 36⟩, ⟨43, 36⟩, ⟨45, 36⟩, ⟨46, 36⟩, ⟨47, 36⟩, ⟨113, 36⟩, ⟨106, 42⟩, ⟨106, 43⟩, ⟨132, 43⟩, ⟨106, 44⟩, ⟨103, 49⟩, ⟨66, 50⟩, ⟨72, 50⟩, ⟨108, 50⟩, ⟨53, 59⟩, ⟨75, 65⟩, ⟨108, 72⟩, ⟨106, 82⟩, ⟨20, 99⟩, ⟨33, 99⟩, ⟨39, 99⟩, ⟨40, 99⟩, ⟨45, 99⟩, ⟨55, 99⟩, ⟨70, 99⟩, ⟨74, 99⟩, ⟨75, 99⟩, ⟨76, 99⟩, ⟨132, 99⟩, ⟨142, 99⟩, ⟨143, 99⟩, ⟨106, 100⟩, ⟨126, 112⟩, ⟨42, 118⟩, ⟨108, 126⟩, ⟨106, 135⟩]
  repealed := []
  artNums := [1, 2, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33]
  gaps := [(2, 4)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92, 93, 94, 95, 96, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 130, 131, 132, 133, 134, 135, 136, 137, 138, 139, 140, 141, 142, 143, 144, 145, 146, 147]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨125, 148⟩, ⟨125, 148⟩, ⟨134, 148⟩, ⟨134, 149⟩, ⟨138, 149⟩]
-- usterka: art. 25 ust. 3 -> art. 4 ust. 1
-- usterka: art. 25 ust. 3 -> art. 4 ust. 1
-- usterka: art. 27 ust. 2 pkt 3 -> art. 4 ust. 1
-- usterka: art. 27 ust. 2 pkt 3 -> art. 5 ust. 6
-- usterka: art. 28 -> art. 5 ust. 6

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real⟩

end PlLaw.Acts.DU_2022_501
