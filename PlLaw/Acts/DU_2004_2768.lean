import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/2768: Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 20 grudnia 2004 r. w sprawie szczegółowego trybu postępowania regulacyjnego przed Międzykościelną Komisją Regulacyjną (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_2768
open PlLaw

def act : Act where
  eli := "DU/2004/2768"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych i Administracji z dnia 20 grudnia 2004 r. w sprawie szczegółowego trybu postępowania regulacyjnego przed Międzykościelną Komisją Regulacyjną"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 20", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 26", "ust. 27", "ust. 28", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9", "art. 50", "art. 54 pkt 6", "art. 57", "art. 64 ust. 2", "art. 68", "art. 73", "art. 74", "art. 75", "art. 91", "art. 97", "art. 116", "art. 117", "art. 104", "art. 107 ust. 4", "art. 262"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .ust⟩, ⟨25, .ust⟩, ⟨26, .ust⟩, ⟨27, .ust⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .ust⟩]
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
def faults : List Ref := [⟨37, 38⟩, ⟨37, 39⟩, ⟨3, 40⟩, ⟨27, 41⟩, ⟨27, 42⟩, ⟨9, 43⟩, ⟨9, 44⟩, ⟨10, 45⟩, ⟨27, 46⟩, ⟨12, 47⟩, ⟨0, 48⟩, ⟨0, 49⟩, ⟨19, 50⟩, ⟨19, 51⟩, ⟨21, 52⟩]
-- usterka: ust. 9 -> art. 50
-- usterka: ust. 9 -> art. 54 § 1 pkt 6
-- usterka: ust. 10 -> art. 57
-- usterka: ust. 3 -> art. 64 § 2
-- usterka: ust. 3 -> art. 68
-- usterka: ust. 16 -> art. 73
-- usterka: ust. 16 -> art. 74 (z: art. 73 i 74)
-- usterka: ust. 17 -> art. 75
-- usterka: ust. 3 -> art. 91
-- usterka: ust. 19 -> art. 97
-- usterka: ust. 1 -> art. 116
-- usterka: ust. 1 -> art. 117 (z: art. 116 i 117)
-- usterka: ust. 21 -> art. 104
-- usterka: ust. 21 -> art. 107 § 4
-- usterka: ust. 23 -> art. 262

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

end PlLaw.Acts.DU_2004_2768
