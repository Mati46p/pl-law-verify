import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2021/230: Ustawa z dnia 16 grudnia 2020 r. o zasadach współpracy prawnej w sprawach karnych między Rzecząpospolitą Polską i terytorium, do którego stosuje się prawo karne należące do właściwości Ministra Sprawiedliwości Tajwanu (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2021_230
open PlLaw

def act : Act where
  eli := "DU/2021/230"
  title := "Ustawa z dnia 16 grudnia 2020 r. o zasadach współpracy prawnej w sprawach karnych między Rzecząpospolitą Polską i terytorium, do którego stosuje się prawo karne należące do właściwości Ministra Sprawiedliwości Tajwanu"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 2", "art. 3", "art. 4", "art. 4 ust. 1", "art. 4 ust. 2", "art. 5", "art. 1 ust. 1", "art. 3 ust. 1", "art. 6", "art. 7", "art. 8", "art. 8 ust. 1", "art. 9", "art. 10", "art. 11", "art. 11 ust. 1", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 17", "art. 18", "art. 19", "art. 19 ust. 1"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .ust⟩, ⟨4, .art⟩, ⟨5, .art⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .art⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .art⟩, ⟨12, .art⟩, ⟨13, .art⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .ust⟩, ⟨19, .art⟩, ⟨20, .art⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩, ⟨26, .art⟩, ⟨27, .ust⟩]
  refs := [⟨6, 0⟩]
  repealed := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 0, 9, 1, 2, 4, 10, 5, 8, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25, 26, 27]

/-- dubel: art. 1 -/
theorem dup_0 : own[0]! = own[9]! := by decide +kernel
/-- dubel: art. 2 -/
theorem dup_1 : own[1]! = own[11]! := by decide +kernel
/-- dubel: art. 2 ust. 1 -/
theorem dup_2 : own[2]! = own[12]! := by decide +kernel
/-- dubel: art. 3 -/
theorem dup_3 : own[4]! = own[13]! := by decide +kernel
/-- dubel: art. 4 -/
theorem dup_4 : own[5]! = own[15]! := by decide +kernel
/-- dubel: art. 5 -/
theorem dup_5 : own[8]! = own[16]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := []

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[0]! = own[9]! ∧ own[1]! = own[11]! ∧ own[2]! = own[12]! ∧ own[4]! = own[13]! ∧ own[5]! = own[15]! ∧ own[8]! = own[16]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0, dup_1, dup_2, dup_3, dup_4, dup_5⟩

end PlLaw.Acts.DU_2021_230
