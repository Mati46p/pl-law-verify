import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2026/1569: Rozporządzenie Ministra Finansów i Gospodarki z dnia 23 listopada 2026 r. w sprawie szczegółowego zakresu danych zawartych w informacji o prowadzeniu OKI (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2026_1569
open PlLaw

def act : Act where
  eli := "DU/2026/1569"
  title := "Rozporządzenie Ministra Finansów i Gospodarki z dnia 23 listopada 2026 r. w sprawie szczegółowego zakresu danych zawartych w informacji o prowadzeniu OKI"
  addrs := #["ust. 1", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 4", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 7", "ust. 3", "ust. 4", "ust. 5", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 2 lit. c", "ust. 7 pkt 2 lit. d", "ust. 7 pkt 2 lit. e", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 4 lit. a", "ust. 7 pkt 4 lit. b", "ust. 7 pkt 4 lit. c", "ust. 7 pkt 4 lit. d", "ust. 7 pkt 4 lit. e", "ust. 7 pkt 5", "ust. 7 pkt 5 lit. a", "ust. 7 pkt 5 lit. b", "ust. 7 pkt 5 lit. c", "ust. 7 pkt 5 lit. d", "ust. 7 pkt 5 lit. e", "ust. 7 pkt 5 lit. f", "ust. 7 pkt 5 lit. g", "ust. 7 pkt 5 lit. h", "ust. 7 pkt 5 lit. i", "ust. 7 pkt 6", "ust. 7 pkt 6 lit. a", "ust. 7 pkt 6 lit. b", "ust. 7 pkt 6 lit. c", "ust. 7 pkt 6 lit. d", "ust. 7 pkt 6 lit. e", "ust. 7 pkt 6 lit. f", "ust. 7 pkt 6 lit. g", "ust. 7 pkt 6 lit. h", "ust. 7 pkt 6 lit. i", "ust. 7 pkt 7", "ust. 7 pkt 7 lit. a", "ust. 7 pkt 7 lit. b", "ust. 7 pkt 7 lit. c", "ust. 7 pkt 7 lit. d", "ust. 7 pkt 8", "ust. 7 pkt 9", "ust. 7 pkt 9 lit. a", "ust. 7 pkt 9 lit. b", "ust. 7 pkt 9 lit. c", "ust. 8", "ust. 9"]
  units := [⟨0, .ust⟩, ⟨1, .ust⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .ust⟩, ⟨11, .ust⟩, ⟨12, .ust⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .pkt⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .ust⟩, ⟨63, .ust⟩]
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

end PlLaw.Acts.DU_2026_1569
