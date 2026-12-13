import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1927/484: Rozporządzenie Ministra Reform Rolnych z dnia 21 maja 1927 r. wydane w porozumieniu z Ministrem Skarbu w sprawie opłat i świadczeń przy znoszeniu służebności w województwie kieleckiem, lubelskiem, łódzkiem, warszawskiem i w zachodniej części województwa białostockiego. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1927_484
open PlLaw

def act : Act where
  eli := "DU/1927/484"
  title := "Rozporządzenie Ministra Reform Rolnych z dnia 21 maja 1927 r. wydane w porozumieniu z Ministrem Skarbu w sprawie opłat i świadczeń przy znoszeniu służebności w województwie kieleckiem, lubelskiem, łódzkiem, warszawskiem i w zachodniej części województwa białostockiego."
  addrs := #["ust. 1", "ust. 1 lit. a", "ust. 1 lit. b", "ust. 10", "ust. 11", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 2", "ust. 13", "ust. 14", "ust. 14 lit. a", "ust. 15", "ust. 16", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 17 pkt 2 lit. a", "ust. 17 pkt 2 lit. b", "ust. 17 pkt 2 lit. c", "ust. 17 pkt 2 lit. d", "ust. 17 pkt 2 lit. e", "ust. 17 pkt 2 lit. f", "ust. 17 pkt 2 lit. g", "ust. 17 pkt 2 lit. h", "ust. 17 pkt 3", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 2", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 21", "ust. 21 pkt 1", "ust. 21 pkt 2", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 3", "ust. 25 pkt 4", "ust. 26", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 28", "ust. 29", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 30", "ust. 4", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 8", "ust. 9", "art. 45", "art. 9"]
  units := [⟨0, .ust⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .lit⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .ust⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .ust⟩, ⟨38, .ust⟩, ⟨39, .ust⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .ust⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .ust⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .ust⟩, ⟨55, .ust⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .ust⟩, ⟨64, .ust⟩]
  refs := []
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := []

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨61, 65⟩, ⟨49, 66⟩]
-- usterka: ust. 7 pkt 1 -> art. 45
-- usterka: ust. 28 -> art. 9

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

end PlLaw.Acts.DU_1927_484
