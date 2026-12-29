import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1946/234: Rozporządzenie Ministra Administracji Publicznej z dnia 24 lipca 1946 r. o zniesieniu gminy wiejskiej Mąkolin w powiecie płockim w województwie warszawskim i o utworzeniu gminy wiejskiej Bodzanów w tymże powiecie i województwie. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1946_234
open PlLaw

def act : Act where
  eli := "DU/1946/234"
  title := "Rozporządzenie Ministra Administracji Publicznej z dnia 24 lipca 1946 r. o zniesieniu gminy wiejskiej Mąkolin w powiecie płockim w województwie warszawskim i o utworzeniu gminy wiejskiej Bodzanów w tymże powiecie i województwie."
  addrs := #["art. 4", "art. 4 ust. 1", "art. 7", "art. 8", "art. 8 ust. 2", "art. 5", "art. 6", "art. 6 ust. 2", "art. 6 ust. 1", "art. 6 ust. 2 pkt 1", "art. 6 ust. 2 pkt 2", "art. 2"]
  units := [⟨0, .art⟩, ⟨1, .ust⟩, ⟨2, .art⟩, ⟨3, .art⟩, ⟨4, .ust⟩, ⟨5, .art⟩, ⟨6, .art⟩, ⟨7, .ust⟩, ⟨8, .ust⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩]
  refs := [⟨6, 0⟩]
  repealed := []
  artNums := []
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 7, 9, 10]

/-- dubel: art. 6 ust. 2 -/
theorem dup_0 : own[7]! = own[9]! := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨1, 11⟩]
-- usterka: art. 4 ust. 1 -> art. 2 (z: art. 1 i 2)

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą); numeracja nieciagla (czesci z osobna numeracja albo dubel): luk nie badamy. -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) ∧ own[7]! = own[9]! :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults, dup_0⟩

end PlLaw.Acts.DU_1946_234
