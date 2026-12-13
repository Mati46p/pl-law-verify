import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/1230: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 20 lipca 2016 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu "Inwestycje w targowiska lub obiekty budowlane przeznaczone na cele promocji lokalnych produktów" w ramach poddziałania "Wsparcie inwestycji w tworzenie, ulepszanie i rozwijanie podstawowych usług lokalnych dla ludności wiejskiej, w tym rekreacji, kultury i powiązanej infrastruktury" objętych Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_1230
open PlLaw

def act : Act where
  eli := "DU/2016/1230"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 20 lipca 2016 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu \"Inwestycje w targowiska lub obiekty budowlane przeznaczone na cele promocji lokalnych produktów\" w ramach poddziałania \"Wsparcie inwestycji w tworzenie, ulepszanie i rozwijanie podstawowych usług lokalnych dla ludności wiejskiej, w tym rekreacji, kultury i powiązanej infrastruktury\" objętych Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["pkt 1", "pkt 2", "pkt 3", "pkt 4", "pkt 4 lit. a", "pkt 4 lit. b", "pkt 4 lit. c", "pkt 5", "pkt 6", "pkt 7", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 1 lit. a", "ust. 11 pkt 1 lit. b", "ust. 11 pkt 1 lit. c", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 11 pkt 4", "ust. 11 pkt 4 lit. a", "ust. 11 pkt 4 lit. b", "ust. 11 pkt 5", "ust. 11 pkt 6", "ust. 11 pkt 7", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 2", "ust. 15", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 10", "ust. 17 pkt 2", "ust. 17 pkt 3", "ust. 17 pkt 4", "ust. 17 pkt 5", "ust. 17 pkt 6", "ust. 17 pkt 7", "ust. 17 pkt 8", "ust. 17 pkt 9", "ust. 18", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 1 lit. a", "ust. 19 pkt 1 lit. b", "ust. 19 pkt 1 lit. c", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 2", "ust. 20", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 25 pkt 3", "ust. 27", "ust. 28", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 1 lit. a", "ust. 4 pkt 1 lit. b", "ust. 4 pkt 1 lit. c", "ust. 4 pkt 1 lit. d", "ust. 4 pkt 10", "ust. 4 pkt 11", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 6", "ust. 7", "ust. 8", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3", "ust. 9 pkt 3 lit. a", "ust. 9 pkt 3 lit. b", "ust. 9 pkt 3 lit. c", "ust. 9 pkt 3 lit. d", "ust. 9 pkt 4", "ust. 9 pkt 5", "ust. 9 pkt 6", "ust. 9 pkt 7", "ust. 9 pkt 8"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .lit⟩, ⟨5, .lit⟩, ⟨6, .lit⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .ust⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .ust⟩, ⟨17, .ust⟩, ⟨18, .pkt⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .lit⟩, ⟨22, .pkt⟩, ⟨23, .pkt⟩, ⟨24, .pkt⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .pkt⟩, ⟨34, .pkt⟩, ⟨35, .ust⟩, ⟨36, .ust⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .ust⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .pkt⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .pkt⟩, ⟨49, .pkt⟩, ⟨50, .ust⟩, ⟨51, .ust⟩, ⟨52, .pkt⟩, ⟨53, .lit⟩, ⟨54, .lit⟩, ⟨55, .lit⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .ust⟩, ⟨60, .ust⟩, ⟨61, .ust⟩, ⟨62, .ust⟩, ⟨63, .ust⟩, ⟨64, .ust⟩, ⟨65, .ust⟩, ⟨66, .pkt⟩, ⟨67, .pkt⟩, ⟨68, .pkt⟩, ⟨69, .ust⟩, ⟨70, .ust⟩, ⟨71, .ust⟩, ⟨72, .pkt⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .pkt⟩, ⟨76, .ust⟩, ⟨77, .pkt⟩, ⟨78, .lit⟩, ⟨79, .lit⟩, ⟨80, .lit⟩, ⟨81, .lit⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .pkt⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .ust⟩, ⟨98, .ust⟩, ⟨99, .ust⟩, ⟨100, .ust⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩]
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

/-- Numery główne artykułów, rosnąco (art. 5a i 152^6 nie wchodzą). -/
theorem art_nums_sorted : sortedB act.artNums = true := by decide +kernel

/-- `act.gaps` to dokładnie luki liczone z `act.artNums` (kolejne numery różne o więcej niż 1). -/
theorem gaps_def : gapList act.artNums = act.gaps := by decide +kernel

/-- Każda luka z `act.gaps` jest prawdziwą luką: oba końce są w akcie, a numeru między nimi nie ma. -/
theorem gaps_real : ∀ g ∈ act.gaps, act.gapAt g :=
  Act.gaps_of_check act art_nums_sorted act.gaps gaps_def

/-- Akt jest poprawny: listy w postaci kanonicznej, odesłania istnieją i są żywe, adresy się nie powtarzają. -/
theorem sound_or_faults : act.sound own faults deadFaults :=
  (Act.sound_iff_ok act own faults deadFaults).2 (by decide +kernel)

end PlLaw.Acts.DU_2016_1230
