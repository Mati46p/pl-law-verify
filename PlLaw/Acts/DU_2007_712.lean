import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2007/712: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 31 maja 2007 r. zmieniające rozporządzenie w sprawie Uzupełnienia Sektorowego Programu Operacyjnego "Rybołówstwo i przetwórstwo ryb 2004-2006" (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2007_712
open PlLaw

def act : Act where
  eli := "DU/2007/712"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 31 maja 2007 r. zmieniające rozporządzenie w sprawie Uzupełnienia Sektorowego Programu Operacyjnego \"Rybołówstwo i przetwórstwo ryb 2004-2006\""
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 3 lit. c", "ust. 1 pkt 3 lit. e", "ust. 1 pkt 3 lit. f", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 6 lit. a", "ust. 1 pkt 6 lit. b", "ust. 1 pkt 6 lit. c", "ust. 1 pkt 6 lit. d", "ust. 1 pkt 7", "ust. 1 pkt 7 lit. a", "ust. 1 pkt 7 lit. b", "ust. 1 pkt 7 lit. d", "ust. 1 pkt 7 lit. e", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 1 pkt 9 lit. a", "ust. 1 pkt 9 lit. b", "ust. 1 pkt 9 lit. c", "ust. 1 pkt 9 lit. d", "ust. 2", "ust. 2 lit. e", "ust. 2 pkt 1", "ust. 2 pkt 10", "ust. 2 pkt 10 lit. a", "ust. 2 pkt 10 lit. b", "ust. 2 pkt 10 lit. c", "ust. 2 pkt 10 lit. d", "ust. 2 pkt 10 lit. e", "ust. 2 pkt 11", "ust. 2 pkt 11 lit. a", "ust. 2 pkt 11 lit. b", "ust. 2 pkt 12", "ust. 2 pkt 13", "ust. 2 pkt 13 lit. a", "ust. 2 pkt 13 lit. b", "ust. 2 pkt 13 lit. d", "ust. 2 pkt 13 lit. e", "ust. 2 pkt 14", "ust. 2 pkt 15", "ust. 2 pkt 16", "ust. 2 pkt 16 lit. a", "ust. 2 pkt 16 lit. b", "ust. 2 pkt 17", "ust. 2 pkt 17 lit. a", "ust. 2 pkt 17 lit. b", "ust. 2 pkt 18", "ust. 2 pkt 18 lit. a", "ust. 2 pkt 18 lit. b", "ust. 2 pkt 19", "ust. 2 pkt 19 lit. a", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. c", "ust. 2 pkt 2 lit. d", "ust. 2 pkt 2 lit. f", "ust. 2 pkt 20", "ust. 2 pkt 21", "ust. 2 pkt 22", "ust. 2 pkt 23", "ust. 2 pkt 23 lit. a", "ust. 2 pkt 23 lit. b", "ust. 2 pkt 23 lit. c", "ust. 2 pkt 24", "ust. 2 pkt 24 lit. a", "ust. 2 pkt 24 lit. b", "ust. 2 pkt 25", "ust. 2 pkt 26", "ust. 2 pkt 27", "ust. 2 pkt 27 lit. a", "ust. 2 pkt 27 lit. b", "ust. 2 pkt 27 lit. c", "ust. 2 pkt 45", "ust. 2 pkt 45 lit. a", "ust. 2 pkt 45 lit. b", "ust. 2 pkt 46", "ust. 2 pkt 47", "ust. 2 pkt 48", "ust. 2 pkt 49", "ust. 2 pkt 49 lit. a", "ust. 2 pkt 49 lit. b", "ust. 2 pkt 49 lit. c", "ust. 2 pkt 50", "ust. 2 pkt 50 lit. a", "ust. 2 pkt 50 lit. b", "ust. 2 pkt 50 lit. c", "ust. 2 pkt 50 lit. d", "ust. 2 pkt 51", "ust. 2 pkt 52", "ust. 2 pkt 52 lit. a", "ust. 2 pkt 53", "ust. 2 pkt 54", "ust. 2 pkt 55", "ust. 2 pkt 56", "ust. 2 pkt 57", "ust. 2 pkt 58", "ust. 2 pkt 59", "ust. 2 pkt 59 lit. a", "ust. 2 pkt 59 lit. b", "ust. 3"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .ust⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .pkt⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .pkt⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .ust⟩]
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

end PlLaw.Acts.DU_2007_712
