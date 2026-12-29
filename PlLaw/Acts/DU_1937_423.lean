import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1937/423: Rozporządzenie Prezydenta Rzeczypospolitej z dnia 25 czerwca 1937 r. w sprawie tymczasowego wprowadzenia w życie postanowień traktatu handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Francuską, podpisanego wraz z protokołem podpisania w Paryżu dnia 22 maja 1937 r. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1937_423
open PlLaw

def act : Act where
  eli := "DU/1937/423"
  title := "Rozporządzenie Prezydenta Rzeczypospolitej z dnia 25 czerwca 1937 r. w sprawie tymczasowego wprowadzenia w życie postanowień traktatu handlowego i nawigacyjnego pomiędzy Rzecząpospolitą Polską a Republiką Francuską, podpisanego wraz z protokołem podpisania w Paryżu dnia 22 maja 1937 r."
  addrs := #["art. 11", "art. 12", "art. 13", "art. 13 lit. b", "art. 13 lit. c", "art. 13 lit. a", "art. 13 lit. d", "art. 16", "art. 20", "art. 20 pkt 1", "art. 20 pkt 2", "art. 20 pkt 3", "art. 20 pkt 4", "art. 22", "art. 22 pkt 2", "art. 22 pkt 3", "art. 22 pkt 4", "art. 22 pkt 1", "art. 23", "art. 24", "art. 25", "art. 25 lit. a", "art. 25 lit. b", "art. 25 lit. d", "art. 25 ust. 2", "art. 25 ust. 2 lit. c", "art. 25 ust. 2 lit. a", "art. 25 ust. 2 lit. b", "art. 25 ust. 2 lit. d", "art. 25 ust. 2 pkt 5", "art. 25 ust. 2 pkt 5 lit. c", "art. 25 ust. 2 pkt 5 lit. a", "art. 25 ust. 2 pkt 5 lit. b", "art. 25 ust. 2 pkt 1", "art. 25 ust. 2 pkt 1 lit. a", "art. 25 ust. 2 pkt 1 lit. c", "art. 25 ust. 2 pkt 2", "art. 25 ust. 2 pkt 2 lit. a", "art. 25 ust. 2 pkt 2 lit. b", "art. 25 ust. 2 pkt 2 lit. c", "art. 25 ust. 2 pkt 4", "art. 25 ust. 2 pkt 4 lit. a", "art. 25 ust. 2 pkt 4 lit. b", "art. 25 ust. 2 pkt 4 lit. c", "art. 25 ust. 2 pkt 1 lit. b", "art. 25 ust. 2 pkt 3", "art. 25 ust. 2 pkt 3 lit. a", "art. 25 ust. 2 pkt 3 lit. c", "art. 25 ust. 2 pkt 5 lit. e"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .art⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .art⟩, ⟨8, .art⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .art⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .ust⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩]
  refs := []
  repealed := []
  artNums := [11, 12, 13, 16, 20, 22, 23, 24, 25]
  gaps := [(13, 16), (16, 20), (20, 22)]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 3, 4, 6, 7, 8, 9, 10, 11, 12, 13, 14, 14, 15, 16, 17, 14, 18, 19, 20, 21, 22, 21, 22, 21, 22, 23, 24, 25, 26, 27, 25, 26, 27, 26, 27, 25, 26, 27, 26, 26, 27, 28, 26, 26, 27, 25, 26, 27, 25, 26, 27, 25, 26, 27, 25, 26, 27, 25, 26, 29, 30, 31, 32, 30, 31, 30, 31, 33, 34, 35, 36, 37, 38, 39, 37, 38, 39, 40, 41, 42, 43, 33, 34, 44, 35, 45, 46, 47, 40, 41, 42, 43, 41, 42, 43, 41, 42, 43, 41, 42, 43, 41, 29, 30, 48, 31, 32, 32]

/-- dubel: art. 13 lit. b -/
theorem dup_0 : own[3]! = own[6]! := by decide +kernel
/-- dubel: art. 13 lit. c -/
theorem dup_1 : own[4]! = own[7]! := by decide +kernel
/-- dubel: art. 22 pkt 2 -/
theorem dup_2 : own[16]! = own[17]! := by decide +kernel
/-- dubel: art. 25 lit. a -/
theorem dup_3 : own[25]! = own[27]! := by decide +kernel
/-- dubel: art. 25 lit. b -/
theorem dup_4 : own[26]! = own[28]! := by decide +kernel
/-- dubel: art. 25 ust. 2 lit. c -/
theorem dup_5 : own[33]! = own[36]! := by decide +kernel
/-- dubel: art. 25 ust. 2 lit. a -/
theorem dup_6 : own[34]! = own[37]! := by decide +kernel
/-- dubel: art. 25 ust. 2 lit. b -/
theorem dup_7 : own[35]! = own[38]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 5 -/
theorem dup_8 : own[65]! = own[108]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 5 lit. c -/
theorem dup_9 : own[66]! = own[69]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 5 lit. a -/
theorem dup_10 : own[67]! = own[70]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 5 lit. b -/
theorem dup_11 : own[68]! = own[112]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 1 -/
theorem dup_12 : own[73]! = own[87]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 1 lit. a -/
theorem dup_13 : own[74]! = own[88]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 1 lit. c -/
theorem dup_14 : own[75]! = own[90]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 2 lit. a -/
theorem dup_15 : own[77]! = own[80]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 2 lit. b -/
theorem dup_16 : own[78]! = own[81]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 2 lit. c -/
theorem dup_17 : own[79]! = own[82]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 4 -/
theorem dup_18 : own[83]! = own[94]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 4 lit. a -/
theorem dup_19 : own[84]! = own[95]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 4 lit. b -/
theorem dup_20 : own[85]! = own[96]! := by decide +kernel
/-- dubel: art. 25 ust. 2 pkt 4 lit. c -/
theorem dup_21 : own[86]! = own[97]! := by decide +kernel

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
-- luka: art. 13 -> art. 16
-- luka: art. 16 -> art. 20
-- luka: art. 20 -> art. 22

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ (∀ g ∈ act.gaps, act.gapAt g) ∧ own[3]! = own[6]! ∧ own[4]! = own[7]! ∧ own[16]! = own[17]! ∧ own[25]! = own[27]! ∧ own[26]! = own[28]! ∧ own[33]! = own[36]! ∧ own[34]! = own[37]! ∧ own[35]! = own[38]! ∧ own[65]! = own[108]! ∧ own[66]! = own[69]! ∧ own[67]! = own[70]! ∧ own[68]! = own[112]! ∧ own[73]! = own[87]! ∧ own[74]! = own[88]! ∧ own[75]! = own[90]! ∧ own[77]! = own[80]! ∧ own[78]! = own[81]! ∧ own[79]! = own[82]! ∧ own[83]! = own[94]! ∧ own[84]! = own[95]! ∧ own[85]! = own[96]! ∧ own[86]! = own[97]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, gaps_real, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5, dup_6, dup_7, dup_8, dup_9, dup_10, dup_11, dup_12, dup_13, dup_14, dup_15, dup_16, dup_17, dup_18, dup_19, dup_20, dup_21⟩

end PlLaw.Acts.DU_1937_423
