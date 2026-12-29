import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2014/1397: Rozporządzenie Ministra Sprawiedliwości z dnia 7 października 2014 r. w sprawie przekazania niektórym sądom okręgowym i sądom rejonowym rozpoznawania spraw gospodarczych z obszarów właściwości innych sądów okręgowych i sądów rejonowych (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2014_1397
open PlLaw

def act : Act where
  eli := "DU/2014/1397"
  title := "Rozporządzenie Ministra Sprawiedliwości z dnia 7 października 2014 r. w sprawie przekazania niektórym sądom okręgowym i sądom rejonowym rozpoznawania spraw gospodarczych z obszarów właściwości innych sądów okręgowych i sądów rejonowych"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 12", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 1 lit. c", "ust. 2 pkt 10", "ust. 2 pkt 11", "ust. 2 pkt 11 lit. a", "ust. 2 pkt 11 lit. b", "ust. 2 pkt 11 lit. c", "ust. 2 pkt 11 lit. d", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 15 lit. a", "ust. 2 pkt 15 lit. b", "ust. 2 pkt 15 lit. c", "ust. 2 pkt 16", "ust. 2 pkt 17", "ust. 2 pkt 18", "ust. 2 pkt 18 lit. a", "ust. 2 pkt 18 lit. b", "ust. 2 pkt 18 lit. c", "ust. 2 pkt 19", "ust. 2 pkt 19 lit. a", "ust. 2 pkt 19 lit. b", "ust. 2 pkt 2", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 22 lit. a", "ust. 2 pkt 22 lit. b", "ust. 2 pkt 23", "ust. 2 pkt 24", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 27", "ust. 2 pkt 27 lit. a", "ust. 2 pkt 27 lit. b", "ust. 2 pkt 27 lit. c", "ust. 2 pkt 27 lit. d", "ust. 2 pkt 28", "ust. 2 pkt 29", "ust. 2 pkt 3", "ust. 2 pkt 30", "ust. 2 pkt 30 lit. a", "ust. 2 pkt 30 lit. b", "ust. 2 pkt 31", "ust. 2 pkt 32", "ust. 2 pkt 33", "ust. 2 pkt 34", "ust. 2 pkt 35", "ust. 2 pkt 35 lit. a", "ust. 2 pkt 35 lit. b", "ust. 2 pkt 35 lit. c", "ust. 2 pkt 36", "ust. 2 pkt 36 lit. a", "ust. 2 pkt 36 lit. b", "ust. 2 pkt 37", "ust. 2 pkt 38", "ust. 2 pkt 39", "ust. 2 pkt 39 lit. a", "ust. 2 pkt 39 lit. b", "ust. 2 pkt 4", "ust. 2 pkt 40", "ust. 2 pkt 40 lit. a", "ust. 2 pkt 40 lit. b", "ust. 2 pkt 40 lit. c", "ust. 2 pkt 41", "ust. 2 pkt 42", "ust. 2 pkt 43", "ust. 2 pkt 43 lit. a", "ust. 2 pkt 43 lit. b", "ust. 2 pkt 43 lit. c", "ust. 2 pkt 44", "ust. 2 pkt 45", "ust. 2 pkt 45 lit. a", "ust. 2 pkt 45 lit. b", "ust. 2 pkt 5", "ust. 2 pkt 6", "ust. 2 pkt 6 lit. a", "ust. 2 pkt 6 lit. b", "ust. 2 pkt 7", "ust. 2 pkt 7 lit. a", "ust. 2 pkt 7 lit. b", "ust. 2 pkt 8", "ust. 2 pkt 9", "ust. 3", "ust. 4"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .lit⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .pkt⟩, ⟨93, .pkt⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .ust⟩, ⟨102, .ust⟩]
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

end PlLaw.Acts.DU_2014_1397
