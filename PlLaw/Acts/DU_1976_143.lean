import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1976/143: Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 24 czerwca 1976 r. w sprawie połączenia, zniesienia, utworzenia, zmiany granic i nazw gmin oraz ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: bielskim, gdańskim, kaliskim, miejskim krakowskim, krośnieńskim, łomżyńskim, miejskim łódzkim, ostrołęckim, rzeszowskim, szczecińskim, wałbrzyskim, włocławskim i zamojskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1976_143
open PlLaw

def act : Act where
  eli := "DU/1976/143"
  title := "Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 24 czerwca 1976 r. w sprawie połączenia, zniesienia, utworzenia, zmiany granic i nazw gmin oraz ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: bielskim, gdańskim, kaliskim, miejskim krakowskim, krośnieńskim, łomżyńskim, miejskim łódzkim, ostrołęckim, rzeszowskim, szczecińskim, wałbrzyskim, włocławskim i zamojskim."
  addrs := #["pkt 1", "pkt 1 lit. a", "pkt 1 lit. b", "pkt 1 lit. c", "pkt 1 lit. d", "pkt 1 lit. e", "pkt 2", "pkt 3", "pkt 3 lit. a", "pkt 3 lit. b", "pkt 3 lit. c", "pkt 3 lit. d", "pkt 3 lit. e", "pkt 4", "pkt 4 lit. a", "ust. 10", "ust. 10 lit. a", "ust. 10 lit. b", "ust. 10 lit. c", "ust. 10 lit. d", "ust. 10 lit. e", "ust. 10 lit. f", "ust. 11", "ust. 11 lit. a", "ust. 11 lit. b", "ust. 11 lit. c", "ust. 11 lit. d", "ust. 11 lit. e", "ust. 11 lit. f", "ust. 13", "ust. 13 lit. a", "ust. 13 lit. b", "ust. 13 lit. c", "ust. 13 lit. d", "ust. 13 lit. e", "ust. 13 lit. f", "ust. 13 lit. g", "ust. 13 lit. h", "ust. 13 lit. i", "ust. 13 lit. j", "ust. 13 lit. k", "ust. 13 pkt 1", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 14 pkt 2 lit. a", "ust. 14 pkt 2 lit. b", "ust. 14 pkt 2 lit. c", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 3", "ust. 3 lit. a", "ust. 3 lit. b", "ust. 3 lit. c", "ust. 3 lit. d", "ust. 3 lit. e", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 51", "ust. 3 pkt 51 lit. a", "ust. 3 pkt 51 lit. b", "ust. 4", "ust. 5", "ust. 5 lit. a", "ust. 5 lit. b", "ust. 5 lit. c", "ust. 5 lit. d", "ust. 5 lit. e", "ust. 5 lit. f", "ust. 5 lit. g", "ust. 5 lit. h", "ust. 5 lit. i", "ust. 5 lit. j", "ust. 5 lit. k", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b", "ust. 6", "ust. 6 lit. a", "ust. 6 lit. b", "ust. 6 lit. c", "ust. 6 lit. d", "ust. 6 lit. e", "ust. 6 lit. f", "ust. 6 lit. g", "ust. 6 lit. h", "ust. 6 lit. i", "ust. 6 pkt 2", "ust. 6 pkt 2 lit. a", "ust. 6 pkt 2 lit. b", "ust. 6 pkt 2 lit. c", "ust. 6 pkt 2 lit. d", "ust. 6 pkt 2 lit. e", "ust. 6 pkt 2 lit. f", "ust. 6 pkt 4", "ust. 6 pkt 4 lit. k"]
  units := [⟨0, .pkt⟩, ⟨1, .lit⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .pkt⟩, ⟨14, .lit⟩, ⟨15, .ust⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .ust⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .ust⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .ust⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .ust⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .pkt⟩, ⟨60, .pkt⟩, ⟨61, .pkt⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .pkt⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .ust⟩, ⟨82, .lit⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .pkt⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .pkt⟩, ⟨99, .lit⟩]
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

end PlLaw.Acts.DU_1976_143
