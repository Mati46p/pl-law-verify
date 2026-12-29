import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/1976/142: Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 11 czerwca 1976 r. w sprawie połączenia, zniesienia, utworzenia, zmiany granic i nazw gmin oraz ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: białostockim, ciechanowskim, elbląskim, kieleckim, słupskim, suwalskim, tarnowskim. (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_1976_142
open PlLaw

def act : Act where
  eli := "DU/1976/142"
  title := "Rozporządzenie Ministra Administracji, Gospodarki Terenowej i Ochrony Środowiska z dnia 11 czerwca 1976 r. w sprawie połączenia, zniesienia, utworzenia, zmiany granic i nazw gmin oraz ustalenia siedzib gminnych organów władzy i administracji państwowej w województwach: białostockim, ciechanowskim, elbląskim, kieleckim, słupskim, suwalskim, tarnowskim."
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 1 lit. a", "ust. 1 pkt 1 lit. b", "ust. 1 pkt 1 lit. c", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 3 lit. a", "ust. 1 pkt 3 lit. b", "ust. 1 pkt 3 lit. c", "ust. 1 pkt 3 lit. d", "ust. 1 pkt 3 lit. e", "ust. 1 pkt 3 lit. f", "ust. 2", "ust. 2 pkt 0", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. m", "ust. 2 pkt 1 lit. n", "ust. 2 pkt 2", "ust. 2 pkt 3", "ust. 2 pkt 3 lit. a", "ust. 2 pkt 3 lit. b", "ust. 2 pkt 3 lit. c", "ust. 2 pkt 3 lit. d", "ust. 2 pkt 3 lit. e", "ust. 2 pkt 3 lit. f", "ust. 2 pkt 3 lit. g", "ust. 2 pkt 3 lit. h", "ust. 2 pkt 3 lit. i", "ust. 2 pkt 3 lit. k", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 5", "ust. 3 pkt 6", "ust. 4", "ust. 4 lit. a", "ust. 4 lit. b", "ust. 4 lit. c", "ust. 4 lit. d", "ust. 4 lit. e", "ust. 4 lit. f", "ust. 4 lit. g", "ust. 4 lit. h", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. m", "ust. 4 pkt 1 lit. n", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 3 lit. a", "ust. 4 pkt 3 lit. b", "ust. 4 pkt 3 lit. c", "ust. 4 pkt 3 lit. d", "ust. 4 pkt 3 lit. e", "ust. 4 pkt 3 lit. f", "ust. 4 pkt 3 lit. g", "ust. 4 pkt 3 lit. h", "ust. 4 pkt 3 lit. i", "ust. 4 pkt 3 lit. j", "ust. 4 pkt 3 lit. k", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 1 lit. a", "ust. 5 pkt 1 lit. b", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 4 lit. a", "ust. 5 pkt 4 lit. c", "ust. 5 pkt 4 lit. d", "ust. 5 pkt 4 lit. e", "ust. 5 pkt 4 lit. f", "ust. 5 pkt 4 lit. g", "ust. 5 pkt 4 lit. h", "ust. 5 pkt 4 lit. i", "ust. 5 pkt 4 lit. j", "ust. 5 pkt 4 lit. k", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 1 lit. a", "ust. 6 pkt 1 lit. b", "ust. 6 pkt 1 lit. m", "ust. 6 pkt 3", "ust. 6 pkt 3 lit. a", "ust. 6 pkt 3 lit. b", "ust. 6 pkt 3 lit. c", "ust. 6 pkt 3 lit. d", "ust. 6 pkt 3 lit. f", "ust. 6 pkt 3 lit. g", "ust. 6 pkt 3 lit. h", "ust. 6 pkt 3 lit. i", "ust. 6 pkt 3 lit. j", "ust. 6 pkt 3 lit. k", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 1 lit. d", "ust. 7 pkt 1 lit. e", "ust. 7 pkt 1 lit. f", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 3 lit. a", "ust. 7 pkt 3 lit. b", "ust. 7 pkt 3 lit. c", "ust. 7 pkt 3 lit. d", "ust. 7 pkt 3 lit. e", "ust. 7 pkt 3 lit. f", "ust. 7 pkt 3 lit. g", "ust. 7 pkt 3 lit. h", "ust. 8", "ust. 8 lit. c"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .lit⟩, ⟨3, .lit⟩, ⟨4, .lit⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .lit⟩, ⟨8, .lit⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .ust⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .lit⟩, ⟨17, .lit⟩, ⟨18, .pkt⟩, ⟨19, .pkt⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .lit⟩, ⟨30, .ust⟩, ⟨31, .pkt⟩, ⟨32, .pkt⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .pkt⟩, ⟨36, .ust⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .lit⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .pkt⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .lit⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .ust⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .lit⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .lit⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .lit⟩, ⟨88, .lit⟩, ⟨89, .lit⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .lit⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .lit⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .lit⟩, ⟨103, .lit⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .ust⟩, ⟨111, .lit⟩]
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

end PlLaw.Acts.DU_1976_142
