import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2020/694: Ustawa z dnia 3 kwietnia 2020 r. o szczególnych rozwiązaniach wspierających realizację programów operacyjnych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst aktualny (pdf_u, wersja 2026-12-19), aktualnosc: aktualny_tj.

namespace PlLaw.Acts.DU_2020_694
open PlLaw

def act : Act where
  eli := "DU/2020/694"
  title := "Ustawa z dnia 3 kwietnia 2020 r. o szczególnych rozwiązaniach wspierających realizację programów operacyjnych"
  addrs := #["art. 1", "art. 1 ust. 1", "art. 1 ust. 2", "art. 2", "art. 2 pkt 1", "art. 2 pkt 2", "art. 2 pkt 3", "art. 3", "art. 3 ust. 1", "art. 3 ust. 2", "art. 4", "art. 4 pkt 1", "art. 4 pkt 2", "art. 5", "art. 5 ust. 1", "art. 5 ust. 2", "art. 5 ust. 3", "art. 5 ust. 4", "art. 5 ust. 5", "art. 6", "art. 6 ust. 1", "art. 6 ust. 2", "art. 6 ust. 3", "art. 6 ust. 4", "art. 6 ust. 5", "art. 7", "art. 8", "art. 9", "art. 9 pkt 1", "art. 9 pkt 2", "art. 10", "art. 10 ust. 1", "art. 10 ust. 2", "art. 10 ust. 3", "art. 11", "art. 12", "art. 12 ust. 1", "art. 12 ust. 2", "art. 13", "art. 14", "art. 14 ust. 1", "art. 14 ust. 1 pkt 1", "art. 14 ust. 1 pkt 2", "art. 14 ust. 2", "art. 14 ust. 3", "art. 14 ust. 3 pkt 1", "art. 14 ust. 3 pkt 2", "art. 15", "art. 16", "art. 16 pkt 1", "art. 16 pkt 2", "art. 17", "art. 17 ust. 1", "art. 17 ust. 2", "art. 18", "art. 18 ust. 1", "art. 18 ust. 1 pkt 1", "art. 18 ust. 1 pkt 2", "art. 18 ust. 2", "art. 18 ust. 3", "art. 19", "art. 19 pkt 1", "art. 19 pkt 2", "art. 20", "art. 20 ust. 1", "art. 20 ust. 2", "art. 21", "art. 21 ust. 1", "art. 21 ust. 2", "art. 21 ust. 3", "art. 22", "art. 23", "art. 23 ust. 1", "art. 23 ust. 2", "art. 23 ust. 3", "art. 24", "art. 25", "art. 26", "art. 27", "art. 28", "art. 29", "art. 30", "art. 31", "art. 32", "art. 33", "art. 33 ust. 1", "art. 33 ust. 1 pkt 1", "art. 33 ust. 1 pkt 2", "art. 33 ust. 1 pkt 3", "art. 33 ust. 1 pkt 4", "art. 33 ust. 2", "art. 34", "art. 35", "art. 44"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .ust⟩, ⟨3, .art⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .art⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .art⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .ust⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .art⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .art⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .art⟩, ⟨35, .art⟩, ⟨36, .ust⟩, ⟨37, .ust⟩, ⟨38, .art⟩, ⟨39, .art⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .ust⟩, ⟨44, .ust⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .art⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .art⟩, ⟨52, .ust⟩, ⟨53, .ust⟩, ⟨54, .art⟩, ⟨55, .ust⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .ust⟩, ⟨59, .ust⟩, ⟨60, .art⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .art⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .art⟩, ⟨67, .ust⟩, ⟨68, .ust⟩, ⟨69, .ust⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .ust⟩, ⟨75, .art⟩, ⟨76, .art⟩, ⟨77, .art⟩, ⟨78, .art⟩, ⟨79, .art⟩, ⟨80, .art⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩, ⟨84, .art⟩, ⟨85, .ust⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .ust⟩, ⟨91, .art⟩, ⟨92, .art⟩]
  refs := [⟨91, 7⟩, ⟨92, 7⟩, ⟨91, 10⟩, ⟨92, 10⟩, ⟨92, 13⟩, ⟨92, 19⟩, ⟨91, 25⟩, ⟨92, 25⟩, ⟨91, 26⟩, ⟨92, 26⟩, ⟨91, 27⟩, ⟨92, 27⟩, ⟨91, 30⟩, ⟨92, 30⟩, ⟨91, 34⟩, ⟨92, 34⟩, ⟨91, 35⟩, ⟨92, 35⟩, ⟨91, 39⟩, ⟨92, 39⟩, ⟨91, 47⟩, ⟨92, 47⟩, ⟨91, 48⟩, ⟨92, 48⟩, ⟨91, 51⟩, ⟨92, 51⟩, ⟨91, 54⟩, ⟨92, 54⟩, ⟨64, 60⟩, ⟨80, 60⟩, ⟨91, 60⟩, ⟨92, 60⟩, ⟨80, 63⟩, ⟨91, 63⟩, ⟨92, 63⟩, ⟨80, 66⟩, ⟨91, 66⟩, ⟨92, 66⟩, ⟨91, 70⟩, ⟨92, 70⟩, ⟨91, 71⟩, ⟨92, 71⟩, ⟨91, 75⟩, ⟨92, 75⟩, ⟨80, 76⟩, ⟨91, 76⟩, ⟨92, 76⟩, ⟨91, 77⟩, ⟨92, 77⟩, ⟨92, 78⟩, ⟨91, 79⟩, ⟨92, 79⟩, ⟨91, 80⟩, ⟨92, 80⟩, ⟨92, 81⟩, ⟨92, 84⟩]
  repealed := [12, 38]
  artNums := [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 92]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨48, 93⟩]
-- usterka: art. 16 -> art. 44 ust. 1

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2020_694
