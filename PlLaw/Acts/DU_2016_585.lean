import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/585: Ustawa z dnia 14 kwietnia 2016 r. o wstrzymaniu sprzedaży nieruchomości Zasobu Własności Rolnej Skarbu Państwa oraz o zmianie niektórych ustaw (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

-- Tekst zrodlowy: tekst jednolity DU/2025/559 (obwieszczenie), aktualnosc: tj_nieaktualny; ELI aktu = akt pierwotny.

namespace PlLaw.Acts.DU_2016_585
open PlLaw

def act : Act where
  eli := "DU/2016/585"
  title := "Ustawa z dnia 14 kwietnia 2016 r. o wstrzymaniu sprzedaży nieruchomości Zasobu Własności Rolnej Skarbu Państwa oraz o zmianie niektórych ustaw"
  addrs := #["art. 1", "art. 2", "art. 2 ust. 1", "art. 2 ust. 1 pkt 1", "art. 2 ust. 1 pkt 1 lit. a", "art. 2 ust. 1 pkt 1 lit. b", "art. 2 ust. 1 pkt 1 lit. c", "art. 2 ust. 1 pkt 1 lit. d", "art. 2 ust. 1 pkt 2", "art. 2 ust. 1 pkt 3", "art. 2 ust. 1 pkt 4", "art. 2 ust. 1 pkt 5", "art. 2 ust. 2", "art. 2 ust. 2a", "art. 2 ust. 3", "art. 3–8", "art. 9", "art. 10", "art. 11", "art. 11 pkt 1", "art. 11 pkt 2", "art. 12", "art. 13", "art. 14", "art. 15", "art. 16", "art. 6"]
  units := [⟨0, .art⟩, ⟨1, .art⟩, ⟨2, .ust⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .ust⟩, ⟨13, .ust⟩, ⟨14, .ust⟩, ⟨15, .art⟩, ⟨16, .art⟩, ⟨17, .art⟩, ⟨18, .art⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .art⟩, ⟨22, .art⟩, ⟨23, .art⟩, ⟨24, .art⟩, ⟨25, .art⟩]
  refs := [⟨2, 0⟩]
  repealed := [5]

/-- Każde odesłanie wewnętrzne w `act.refs` wskazuje jednostkę, która istnieje. -/
theorem refs_valid : act.refsValid := Act.refsValid_of_check act (by decide +kernel)

/-- Odesłania z `act.refs` nie wskazują jednostek uchylonych (te są w `deadFaults`). -/
theorem refs_live_except_faults : act.refsLive :=
  Act.refsLive_of_check act (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Adres każdej jednostki z osobna, w kolejności tekstu. -/
def own : List Nat := [0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 17, 18, 19, 20, 21, 22, 23, 24, 25]

/-- Żaden numer jednostki nie powtarza się w akcie (lista ściśle rosnąca). -/
theorem own_nodup : strictInc own = true := by decide +kernel

/-- Odesłania do jednostek, których w akcie nie ma. -/
def faults : List Ref := [⟨21, 26⟩]
-- usterka: art. 12 -> art. 6

theorem faults_broken : ∀ r ∈ faults, act.broken r :=
  Act.broken_of_check act faults (by decide +kernel) (by decide +kernel) (by decide +kernel)

/-- Odesłania do jednostek, które istnieją, ale są uchylone. -/
def deadFaults : List Ref := []

theorem dead_faults : ∀ r ∈ deadFaults, act.deadRef r :=
  Act.deadRef_of_check act deadFaults (by decide +kernel) (by decide +kernel)

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2016_585
