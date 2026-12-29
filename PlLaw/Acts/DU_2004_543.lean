import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2004/543: Rozporządzenie Rady Ministrów z dnia 23 marca 2004 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2004 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2004_543
open PlLaw

def act : Act where
  eli := "DU/2004/543"
  title := "Rozporządzenie Rady Ministrów z dnia 23 marca 2004 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2004"
  addrs := #["ust. 1", "ust. 1 pkt 10", "ust. 1 pkt 10 lit. a", "ust. 1 pkt 10 lit. b", "ust. 1 pkt 11", "ust. 1 pkt 11 lit. a", "ust. 1 pkt 11 lit. b", "ust. 1 pkt 12", "ust. 1 pkt 13", "ust. 1 pkt 13 lit. a", "ust. 1 pkt 13 lit. b", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 15 lit. a", "ust. 1 pkt 15 lit. b", "ust. 1 pkt 15 lit. c", "ust. 1 pkt 16", "ust. 1 pkt 16 lit. a", "ust. 1 pkt 16 lit. b", "ust. 1 pkt 17", "ust. 1 pkt 18", "ust. 1 pkt 19", "ust. 1 pkt 2", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 21 lit. a", "ust. 1 pkt 21 lit. b", "ust. 1 pkt 21 lit. c", "ust. 1 pkt 22", "ust. 1 pkt 22 lit. a", "ust. 1 pkt 22 lit. b", "ust. 1 pkt 23", "ust. 1 pkt 24", "ust. 1 pkt 24 lit. a", "ust. 1 pkt 24 lit. b", "ust. 1 pkt 24 lit. c", "ust. 1 pkt 25", "ust. 1 pkt 25 lit. a", "ust. 1 pkt 25 lit. b", "ust. 1 pkt 25 lit. c", "ust. 1 pkt 26", "ust. 1 pkt 27", "ust. 1 pkt 27 lit. a", "ust. 1 pkt 27 lit. b", "ust. 1 pkt 27 lit. c", "ust. 1 pkt 28", "ust. 1 pkt 28 lit. a", "ust. 1 pkt 28 lit. b", "ust. 1 pkt 29", "ust. 1 pkt 29 lit. a", "ust. 1 pkt 29 lit. b", "ust. 1 pkt 3", "ust. 1 pkt 30", "ust. 1 pkt 31", "ust. 1 pkt 32", "ust. 1 pkt 33", "ust. 1 pkt 34", "ust. 1 pkt 35", "ust. 1 pkt 36", "ust. 1 pkt 37", "ust. 1 pkt 38", "ust. 1 pkt 39", "ust. 1 pkt 4", "ust. 1 pkt 40", "ust. 1 pkt 40 lit. a", "ust. 1 pkt 40 lit. b", "ust. 1 pkt 40 lit. c", "ust. 1 pkt 41", "ust. 1 pkt 42", "ust. 1 pkt 42 lit. a", "ust. 1 pkt 42 lit. b", "ust. 1 pkt 43", "ust. 1 pkt 44", "ust. 1 pkt 45", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 6 lit. a", "ust. 1 pkt 6 lit. b", "ust. 1 pkt 7", "ust. 1 pkt 7 lit. a", "ust. 1 pkt 7 lit. b", "ust. 1 pkt 8", "ust. 1 pkt 8 lit. a", "ust. 1 pkt 8 lit. b", "ust. 1 pkt 9", "ust. 1 pkt 9 lit. a", "ust. 1 pkt 9 lit. b", "ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .pkt⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .pkt⟩, ⟨29, .lit⟩, ⟨30, .lit⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .pkt⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .lit⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .pkt⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .ust⟩]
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

end PlLaw.Acts.DU_2004_543
