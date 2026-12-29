import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1939/539: Rozporządzenie Ministra Spraw Wewnętrznych z dnia 26 sierpnia 1939 r. o zmianie granic gmin miejskich i wiejskich w powiecie czarnkowskim, województwie poznańskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1939_539
open PlLaw

def act : Act where
  eli := "DU/1939/539"
  title := "Rozporządzenie Ministra Spraw Wewnętrznych z dnia 26 sierpnia 1939 r. o zmianie granic gmin miejskich i wiejskich w powiecie czarnkowskim, województwie poznańskim."
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 lit. d", "art. 2 ust. 4", "art. 2 ust. 5", "art. 2 ust. 5 lit. a", "art. 2 ust. 6", "art. 2 ust. 6 lit. a", "art. 2 ust. 7", "art. 2 ust. 7 lit. a", "art. 2 ust. 8", "art. 2 ust. 8 lit. a", "art. 2 ust. 8 lit. b", "art. 2 ust. 8 lit. c", "art. 2 ust. 8 lit. d", "art. 2 ust. 9"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .lit⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .lit⟩, ⟨7, .ust⟩, ⟨8, .lit⟩, ⟨9, .ust⟩, ⟨10, .lit⟩, ⟨11, .ust⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .ust⟩]
  refs := []
  repealed := []
  artNums := [1, 2]
  gaps := []

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16]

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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą, numery z uchylonych rozdziałów wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_1939_539
