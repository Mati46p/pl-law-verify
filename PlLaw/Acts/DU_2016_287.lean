import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/287: Rozporządzenie Ministra Rozwoju z dnia 23 lutego 2016 r. w sprawie raportu o bezpieczeństwie zakładu o dużym ryzyku (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_287
open PlLaw

def act : Act where
  eli := "DU/2016/287"
  title := "Rozporządzenie Ministra Rozwoju z dnia 23 lutego 2016 r. w sprawie raportu o bezpieczeństwie zakładu o dużym ryzyku"
  addrs := #["ust. 1", "ust. 10", "ust. 10 pkt 1", "ust. 10 pkt 2", "ust. 10 pkt 3", "ust. 10 pkt 3 lit. a", "ust. 10 pkt 3 lit. b", "ust. 10 pkt 3 lit. c", "ust. 10 pkt 3 lit. d", "ust. 10 pkt 3 lit. e", "ust. 10 pkt 4", "ust. 10 pkt 5", "ust. 10 pkt 5 lit. a", "ust. 10 pkt 5 lit. b", "ust. 10 pkt 5 lit. c", "ust. 10 pkt 5 lit. d", "ust. 10 pkt 5 lit. e", "ust. 10 pkt 6", "ust. 11", "ust. 2", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 3 pkt 7", "ust. 3 pkt 8", "ust. 3 pkt 9", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 1 lit. a", "ust. 6 pkt 1 lit. b", "ust. 6 pkt 1 lit. c", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 1 lit. c", "ust. 8 pkt 1 lit. d", "ust. 8 pkt 1 lit. e", "ust. 8 pkt 1 lit. f", "ust. 8 pkt 1 lit. g", "ust. 8 pkt 1 lit. h", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 4", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .pkt⟩, ⟨18, .ust⟩, ⟨19, .ust⟩, ⟨20, .ust⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .ust⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .ust⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .ust⟩]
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

end PlLaw.Acts.DU_2016_287
