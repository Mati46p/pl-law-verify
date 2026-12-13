import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/1437: Rozporządzenie Ministra Gospodarki Morskiej i Żeglugi Śródlądowej z dnia 6 września 2016 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty i zwrotu pomocy finansowej na realizację operacji w ramach Priorytetu 3. Wspieranie wdrażania Wspólnej Polityki Rybołówstwa, zawartego w Programie Operacyjnym "Rybactwo i Morze" (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_1437
open PlLaw

def act : Act where
  eli := "DU/2016/1437"
  title := "Rozporządzenie Ministra Gospodarki Morskiej i Żeglugi Śródlądowej z dnia 6 września 2016 r. w sprawie szczegółowych warunków i trybu przyznawania, wypłaty i zwrotu pomocy finansowej na realizację operacji w ramach Priorytetu 3. Wspieranie wdrażania Wspólnej Polityki Rybołówstwa, zawartego w Programie Operacyjnym \"Rybactwo i Morze\""
  addrs := #["pkt 1", "pkt 2", "pkt 3", "pkt 4", "pkt 5", "pkt 6", "pkt 7", "pkt 8", "pkt 9", "ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 1 pkt 6", "ust. 1 pkt 7", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 2", "ust. 11 pkt 3", "ust. 12", "ust. 13", "ust. 13 pkt 1", "ust. 13 pkt 2", "ust. 13 pkt 3", "ust. 13 pkt 4", "ust. 13 pkt 5", "ust. 14", "ust. 15", "ust. 16", "ust. 17", "ust. 18", "ust. 19", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 2", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 2", "ust. 21", "ust. 21 pkt 1", "ust. 21 pkt 1 lit. a", "ust. 21 pkt 1 lit. b", "ust. 21 pkt 1 lit. c", "ust. 21 pkt 1 lit. d", "ust. 21 pkt 1 lit. e", "ust. 21 pkt 1 lit. f", "ust. 21 pkt 1 lit. g", "ust. 21 pkt 1 lit. h", "ust. 21 pkt 1 lit. i", "ust. 21 pkt 2", "ust. 21 pkt 3", "ust. 22", "ust. 23", "ust. 24", "ust. 24 pkt 1", "ust. 24 pkt 1 lit. a", "ust. 24 pkt 1 lit. b", "ust. 24 pkt 1 lit. c", "ust. 24 pkt 1 lit. d", "ust. 24 pkt 2", "ust. 24 pkt 2 lit. a", "ust. 24 pkt 2 lit. b", "ust. 24 pkt 2 lit. c", "ust. 24 pkt 2 lit. d", "ust. 25", "ust. 25 pkt 1", "ust. 25 pkt 2", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 27", "ust. 27 pkt 1", "ust. 27 pkt 2", "ust. 28", "ust. 29", "ust. 3", "ust. 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 1 lit. a", "ust. 5 pkt 1 lit. b", "ust. 5 pkt 1 lit. c", "ust. 5 pkt 2", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 2", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 1 lit. a", "ust. 7 pkt 1 lit. b", "ust. 7 pkt 2", "ust. 7 pkt 2 lit. a", "ust. 7 pkt 2 lit. b", "ust. 7 pkt 2 lit. c", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 5", "ust. 8", "ust. 8 pkt 1", "ust. 8 pkt 1 lit. a", "ust. 8 pkt 1 lit. b", "ust. 8 pkt 1 lit. c", "ust. 8 pkt 1 lit. d", "ust. 8 pkt 2", "ust. 8 pkt 3", "ust. 8 pkt 3 lit. a", "ust. 8 pkt 3 lit. b", "ust. 8 pkt 3 lit. c", "ust. 8 pkt 3 lit. d", "ust. 8 pkt 3 lit. e", "ust. 8 pkt 3 lit. f", "ust. 8 pkt 3 lit. g", "ust. 8 pkt 3 lit. h", "ust. 8 pkt 3 lit. i", "ust. 8 pkt 3 lit. j", "ust. 8 pkt 4", "ust. 8 pkt 5", "ust. 8 pkt 6", "ust. 8 pkt 7", "ust. 8 pkt 8", "ust. 8 pkt 8 lit. a", "ust. 8 pkt 8 lit. b", "ust. 8 pkt 8 lit. c", "ust. 8 pkt 8 lit. d", "ust. 8 pkt 8 lit. e", "ust. 8 pkt 8 lit. f", "ust. 8 pkt 8 lit. g", "ust. 8 pkt 8 lit. h", "ust. 8 pkt 8 lit. i", "ust. 8 pkt 8 lit. j", "ust. 8 pkt 9", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 10", "ust. 9 pkt 11", "ust. 9 pkt 12", "ust. 9 pkt 13", "ust. 9 pkt 14", "ust. 9 pkt 14 lit. a", "ust. 9 pkt 14 lit. b", "ust. 9 pkt 14 lit. c", "ust. 9 pkt 15", "ust. 9 pkt 16", "ust. 9 pkt 17", "ust. 9 pkt 18", "ust. 9 pkt 19", "ust. 9 pkt 2", "ust. 9 pkt 20", "ust. 9 pkt 21", "ust. 9 pkt 22", "ust. 9 pkt 23", "ust. 9 pkt 24", "ust. 9 pkt 25", "ust. 9 pkt 26", "ust. 9 pkt 3", "ust. 9 pkt 4", "ust. 9 pkt 5", "ust. 9 pkt 6", "ust. 9 pkt 7", "ust. 9 pkt 8", "ust. 9 pkt 9"]
  units := [⟨0, .pkt⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .pkt⟩, ⟨7, .pkt⟩, ⟨8, .pkt⟩, ⟨9, .ust⟩, ⟨10, .pkt⟩, ⟨11, .pkt⟩, ⟨12, .pkt⟩, ⟨13, .pkt⟩, ⟨14, .pkt⟩, ⟨15, .pkt⟩, ⟨16, .pkt⟩, ⟨17, .ust⟩, ⟨18, .ust⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .ust⟩, ⟨23, .ust⟩, ⟨24, .pkt⟩, ⟨25, .pkt⟩, ⟨26, .pkt⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .ust⟩, ⟨30, .ust⟩, ⟨31, .ust⟩, ⟨32, .ust⟩, ⟨33, .ust⟩, ⟨34, .ust⟩, ⟨35, .ust⟩, ⟨36, .pkt⟩, ⟨37, .lit⟩, ⟨38, .lit⟩, ⟨39, .pkt⟩, ⟨40, .ust⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .ust⟩, ⟨44, .pkt⟩, ⟨45, .lit⟩, ⟨46, .lit⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .lit⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .pkt⟩, ⟨56, .ust⟩, ⟨57, .ust⟩, ⟨58, .ust⟩, ⟨59, .pkt⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .lit⟩, ⟨63, .lit⟩, ⟨64, .pkt⟩, ⟨65, .lit⟩, ⟨66, .lit⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .ust⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .pkt⟩, ⟨75, .ust⟩, ⟨76, .pkt⟩, ⟨77, .pkt⟩, ⟨78, .ust⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .ust⟩, ⟨83, .pkt⟩, ⟨84, .lit⟩, ⟨85, .lit⟩, ⟨86, .lit⟩, ⟨87, .pkt⟩, ⟨88, .ust⟩, ⟨89, .pkt⟩, ⟨90, .pkt⟩, ⟨91, .ust⟩, ⟨92, .pkt⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .lit⟩, ⟨97, .lit⟩, ⟨98, .lit⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .ust⟩, ⟨103, .pkt⟩, ⟨104, .lit⟩, ⟨105, .lit⟩, ⟨106, .lit⟩, ⟨107, .lit⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .lit⟩, ⟨111, .lit⟩, ⟨112, .lit⟩, ⟨113, .lit⟩, ⟨114, .lit⟩, ⟨115, .lit⟩, ⟨116, .lit⟩, ⟨117, .lit⟩, ⟨118, .lit⟩, ⟨119, .lit⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .lit⟩, ⟨126, .lit⟩, ⟨127, .lit⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .lit⟩, ⟨132, .lit⟩, ⟨133, .lit⟩, ⟨134, .lit⟩, ⟨135, .pkt⟩, ⟨136, .ust⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .lit⟩, ⟨144, .lit⟩, ⟨145, .lit⟩, ⟨146, .pkt⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .pkt⟩, ⟨150, .pkt⟩, ⟨151, .pkt⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .pkt⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .pkt⟩, ⟨159, .pkt⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩]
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

end PlLaw.Acts.DU_2016_1437
