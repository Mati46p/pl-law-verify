import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2006/1364: Rozporządzenie Ministra Rozwoju Regionalnego z dnia 3 października 2006 r. zmieniające rozporządzenie w sprawie przyjęcia Uzupełnienia Sektorowego Programu Operacyjnego Wzrost konkurencyjności przedsiębiorstw, lata 2004-2006 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2006_1364
open PlLaw

def act : Act where
  eli := "DU/2006/1364"
  title := "Rozporządzenie Ministra Rozwoju Regionalnego z dnia 3 października 2006 r. zmieniające rozporządzenie w sprawie przyjęcia Uzupełnienia Sektorowego Programu Operacyjnego Wzrost konkurencyjności przedsiębiorstw, lata 2004-2006"
  addrs := #["lit. f", "pkt 2", "pkt 23", "pkt 26", "pkt 28", "pkt 3", "pkt 3 lit. a", "pkt 33", "pkt 33 lit. b", "pkt 33 lit. c", "pkt 35", "pkt 35 lit. d", "pkt 36", "pkt 8", "ust. 1", "ust. 1 lit. a", "ust. 1 lit. b", "ust. 10", "ust. 100", "ust. 100 lit. e", "ust. 11", "ust. 12", "ust. 13", "ust. 13 pkt 27", "ust. 13 pkt 27 lit. b", "ust. 2", "ust. 2 lit. a", "ust. 2 lit. b", "ust. 2 lit. c", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 3 pkt 26", "ust. 4", "ust. 4 lit. a", "ust. 4 lit. b", "ust. 4 lit. c", "ust. 4 lit. d", "ust. 4 lit. e", "ust. 4 lit. f", "ust. 4 lit. g", "ust. 4 lit. h", "ust. 4 lit. i", "ust. 4 lit. j", "ust. 5", "ust. 5 lit. a", "ust. 5 lit. b", "ust. 5 lit. c", "ust. 5 lit. d", "ust. 5 lit. e", "ust. 5 lit. f", "ust. 5 lit. g", "ust. 5 lit. h", "ust. 5 lit. i", "ust. 5 lit. j", "ust. 5 lit. k", "ust. 5 pkt 1", "ust. 5 pkt 1 lit. m", "ust. 5 pkt 1 lit. n", "ust. 5 pkt 1 lit. o", "ust. 5 pkt 1 lit. p", "ust. 5 pkt 1 lit. r", "ust. 6", "ust. 7", "ust. 7 lit. a", "ust. 7 lit. b", "ust. 8", "ust. 9"]
  units := [⟨0, .lit⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .ust⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .lit⟩, ⟨20, .ust⟩, ⟨21, .ust⟩, ⟨22, .ust⟩, ⟨23, .pkt⟩, ⟨24, .lit⟩, ⟨25, .ust⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .ust⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .pkt⟩, ⟨33, .ust⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .ust⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .ust⟩, ⟨67, .ust⟩]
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

end PlLaw.Acts.DU_2006_1364
