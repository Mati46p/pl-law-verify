import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2009/44: Rozporządzenie Rady Ministrów z dnia 29 grudnia 2008 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2008 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2009_44
open PlLaw

def act : Act where
  eli := "DU/2009/44"
  title := "Rozporządzenie Rady Ministrów z dnia 29 grudnia 2008 r. zmieniające rozporządzenie w sprawie programu badań statystycznych statystyki publicznej na rok 2008"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 10", "ust. 1 pkt 11", "ust. 1 pkt 12", "ust. 1 pkt 13", "ust. 1 pkt 14", "ust. 1 pkt 15", "ust. 1 pkt 16", "ust. 1 pkt 16 lit. a", "ust. 1 pkt 16 lit. b", "ust. 1 pkt 16 lit. c", "ust. 1 pkt 17", "ust. 1 pkt 18", "ust. 1 pkt 19", "ust. 1 pkt 2", "ust. 1 pkt 20", "ust. 1 pkt 21", "ust. 1 pkt 22", "ust. 1 pkt 23", "ust. 1 pkt 23 lit. b", "ust. 1 pkt 28", "ust. 1 pkt 28 lit. a", "ust. 1 pkt 28 lit. b", "ust. 1 pkt 29", "ust. 1 pkt 3", "ust. 1 pkt 30", "ust. 1 pkt 31", "ust. 1 pkt 32", "ust. 1 pkt 33", "ust. 1 pkt 34", "ust. 1 pkt 34 lit. a", "ust. 1 pkt 34 lit. b", "ust. 1 pkt 34 lit. c", "ust. 1 pkt 35", "ust. 1 pkt 36", "ust. 1 pkt 36 lit. a", "ust. 1 pkt 37", "ust. 1 pkt 37 lit. a", "ust. 1 pkt 37 lit. b", "ust. 1 pkt 37 lit. c", "ust. 1 pkt 38", "ust. 1 pkt 39", "ust. 1 pkt 4", "ust. 1 pkt 40", "ust. 1 pkt 41", "ust. 1 pkt 41 lit. a", "ust. 1 pkt 41 lit. b", "ust. 1 pkt 42", "ust. 1 pkt 43", "ust. 1 pkt 44", "ust. 1 pkt 45", "ust. 1 pkt 46", "ust. 1 pkt 47", "ust. 1 pkt 47 lit. a", "ust. 1 pkt 47 lit. b", "ust. 1 pkt 48", "ust. 1 pkt 49", "ust. 1 pkt 49 lit. b", "ust. 1 pkt 5", "ust. 1 pkt 50", "ust. 1 pkt 50 lit. a", "ust. 1 pkt 51", "ust. 1 pkt 52", "ust. 1 pkt 53", "ust. 1 pkt 54", "ust. 1 pkt 55", "ust. 1 pkt 56", "ust. 1 pkt 57", "ust. 1 pkt 57 lit. b", "ust. 1 pkt 58", "ust. 1 pkt 59", "ust. 1 pkt 59 lit. a", "ust. 1 pkt 6", "ust. 1 pkt 60", "ust. 1 pkt 60 lit. a", "ust. 1 pkt 61", "ust. 1 pkt 61 lit. a", "ust. 1 pkt 62", "ust. 1 pkt 63", "ust. 1 pkt 64", "ust. 1 pkt 64 lit. a", "ust. 1 pkt 64 lit. b", "ust. 1 pkt 64 lit. c", "ust. 1 pkt 7", "ust. 1 pkt 8", "ust. 1 pkt 9", "ust. 1 pkt 9 lit. a", "ust. 1 pkt 9 lit. b", "ust. 2"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .pkt⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .lit⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .lit⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .ust⟩]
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

end PlLaw.Acts.DU_2009_44
