import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1998/1247: Rozporządzenie Ministra Pracy i Polityki Socjalnej z dnia 30 grudnia 1998 r. w sprawie dostosowania organizacji i obszaru działania wojewódzkich i rejonowych urzędów pracy do organizacji administracji publicznej. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1998_1247
open PlLaw

def act : Act where
  eli := "DU/1998/1247"
  title := "Rozporządzenie Ministra Pracy i Polityki Socjalnej z dnia 30 grudnia 1998 r. w sprawie dostosowania organizacji i obszaru działania wojewódzkich i rejonowych urzędów pracy do organizacji administracji publicznej."
  addrs := #["ust. 1", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 1 lit. d", "ust. 2 pkt 1 lit. e", "ust. 2 pkt 10", "ust. 2 pkt 10 lit. a", "ust. 2 pkt 11", "ust. 2 pkt 11 lit. a", "ust. 2 pkt 11 lit. b", "ust. 2 pkt 12", "ust. 2 pkt 12 lit. a", "ust. 2 pkt 13", "ust. 2 pkt 13 lit. a", "ust. 2 pkt 13 lit. b", "ust. 2 pkt 13 lit. c", "ust. 2 pkt 13 lit. d", "ust. 2 pkt 14", "ust. 2 pkt 14 lit. a", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 2 pkt 2 lit. c", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 4 lit. a", "ust. 2 pkt 4 lit. b", "ust. 2 pkt 4 lit. c", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 6 lit. c", "ust. 2 pkt 7", "ust. 2 pkt 7 lit. a", "ust. 2 pkt 7 lit. b", "ust. 2 pkt 8", "ust. 2 pkt 8 lit. a", "ust. 2 pkt 8 lit. b", "ust. 2 pkt 8 lit. c", "ust. 2 pkt 9", "ust. 2 pkt 9 lit. a", "ust. 2 pkt 9 lit. b", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 4", "ust. 5", "ust. 6"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .pkt⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .ust⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .ust⟩]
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

end PlLaw.Acts.DU_1998_1247
