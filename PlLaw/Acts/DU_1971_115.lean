import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1971/115: Ustawa z dnia 20 maja 1971 r. przepisy wprowadzające Kodeks wykroczeń. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1971_115
open PlLaw

def act : Act where
  eli := "DU/1971/115"
  title := "Ustawa z dnia 20 maja 1971 r. przepisy wprowadzające Kodeks wykroczeń."
  addrs := #["art. i", "art. ii", "art. ii ust. 1", "art. ii ust. 2", "art. iii", "art. iv", "art. iv pkt 1", "art. iv pkt 2", "art. iv pkt 3", "art. iv pkt 4", "art. iv pkt 5", "art. iv pkt 6", "art. v", "art. v ust. 1", "art. v ust. 1 pkt 1", "art. v ust. 1 pkt 2", "art. v ust. 2", "art. vi", "art. vi pkt 1", "art. vi pkt 2", "art. vi pkt 3", "art. vi pkt 4", "art. vi pkt 5", "art. vi pkt 6", "art. vi pkt 7", "art. vi pkt 8", "art. vi pkt 9", "art. vi pkt 10", "art. vi pkt 11", "art. vi pkt 12", "art. vi pkt 13", "art. vi pkt 14", "art. vi pkt 15", "art. vi pkt 16", "art. vi pkt 17", "art. vi pkt 18", "art. vi pkt 19", "art. vi pkt 20", "art. vii", "art. vii pkt 1", "art. vii pkt 2", "art. vii pkt 3", "art. vii pkt 4", "art. vii pkt 5", "art. vii pkt 6", "art. vii pkt 7", "art. vii pkt 8", "art. viii", "art. viii ust. 1", "art. viii ust. 1 lit. a", "art. viii ust. 1 lit. b", "art. viii ust. 2", "art. viii ust. 2 lit. a", "art. viii ust. 2 lit. b", "art. viii ust. 3", "art. ix", "art. ix ust. 1", "art. ix ust. 2", "art. ix ust. 3", "art. x", "art. x ust. 1", "art. x ust. 2", "art. x ust. 2 pkt 1", "art. x ust. 2 pkt 2", "art. x ust. 2 pkt 3", "art. x ust. 2 pkt 4", "art. x ust. 2 pkt 5", "art. x ust. 2 pkt 6", "art. x ust. 2 pkt 7", "art. x ust. 2 pkt 8", "art. xi", "art. xii", "art. xii ust. 1", "art. xii ust. 2", "art. xiii", "art. xiv", "art. xiv ust. 1", "art. xiv ust. 1 pkt 1", "art. xiv ust. 1 pkt 2", "art. xiv ust. 1 pkt 3", "art. xiv ust. 2", "art. xv", "art. xvi", "art. xvii"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .art⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .art⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .art⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .art⟩, ⟨48, .ust⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .ust⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .ust⟩, ⟨55, .art⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .art⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .art⟩, ⟨71, .art⟩, ⟨72, .ust⟩, ⟨73, .ust⟩, ⟨74, .art⟩, ⟨75, .art⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .ust⟩, ⟨81, .art⟩, ⟨82, .art⟩, ⟨83, .art⟩]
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
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27, 28, 29, 30, 31, 32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 42, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83]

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

end PlLaw.Acts.DU_1971_115
