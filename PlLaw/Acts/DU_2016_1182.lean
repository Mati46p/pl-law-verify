import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2016/1182: Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 14 lipca 2016 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu "Gospodarka wodno-ściekowa" w ramach poddziałania "Wsparcie inwestycji związanych z tworzeniem, ulepszaniem lub rozbudową wszystkich rodzajów małej infrastruktury, w tym inwestycji w energię odnawialną i w oszczędzanie energii" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020 (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2016_1182
open PlLaw

def act : Act where
  eli := "DU/2016/1182"
  title := "Rozporządzenie Ministra Rolnictwa i Rozwoju Wsi z dnia 14 lipca 2016 r. w sprawie szczegółowych warunków i trybu przyznawania oraz wypłaty pomocy finansowej na operacje typu \"Gospodarka wodno-ściekowa\" w ramach poddziałania \"Wsparcie inwestycji związanych z tworzeniem, ulepszaniem lub rozbudową wszystkich rodzajów małej infrastruktury, w tym inwestycji w energię odnawialną i w oszczędzanie energii\" objętego Programem Rozwoju Obszarów Wiejskich na lata 2014-2020"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 1 pkt 3", "ust. 1 pkt 4", "ust. 1 pkt 5", "ust. 10", "ust. 11", "ust. 11 pkt 1", "ust. 11 pkt 1 lit. a", "ust. 11 pkt 1 lit. b", "ust. 11 pkt 1 lit. c", "ust. 11 pkt 10", "ust. 11 pkt 10 lit. a", "ust. 11 pkt 10 lit. b", "ust. 11 pkt 10 lit. c", "ust. 11 pkt 11", "ust. 11 pkt 11 lit. a", "ust. 11 pkt 11 lit. b", "ust. 11 pkt 11 lit. c", "ust. 11 pkt 11 lit. d", "ust. 11 pkt 12", "ust. 11 pkt 12 lit. a", "ust. 11 pkt 12 lit. b", "ust. 11 pkt 12 lit. c", "ust. 11 pkt 13", "ust. 11 pkt 13 lit. a", "ust. 11 pkt 13 lit. b", "ust. 11 pkt 13 lit. c", "ust. 11 pkt 14", "ust. 11 pkt 14 lit. a", "ust. 11 pkt 14 lit. b", "ust. 11 pkt 14 lit. c", "ust. 11 pkt 15", "ust. 11 pkt 15 lit. a", "ust. 11 pkt 15 lit. b", "ust. 11 pkt 15 lit. c", "ust. 11 pkt 16", "ust. 11 pkt 16 lit. a", "ust. 11 pkt 16 lit. b", "ust. 11 pkt 16 lit. c", "ust. 11 pkt 2", "ust. 11 pkt 2 lit. a", "ust. 11 pkt 2 lit. b", "ust. 11 pkt 2 lit. c", "ust. 11 pkt 2 lit. d", "ust. 11 pkt 3", "ust. 11 pkt 3 lit. a", "ust. 11 pkt 3 lit. b", "ust. 11 pkt 3 lit. c", "ust. 11 pkt 4", "ust. 11 pkt 4 lit. a", "ust. 11 pkt 4 lit. b", "ust. 11 pkt 4 lit. c", "ust. 11 pkt 5", "ust. 11 pkt 5 lit. a", "ust. 11 pkt 5 lit. b", "ust. 11 pkt 5 lit. c", "ust. 11 pkt 6", "ust. 11 pkt 6 lit. a", "ust. 11 pkt 6 lit. b", "ust. 11 pkt 6 lit. c", "ust. 11 pkt 7", "ust. 11 pkt 7 lit. a", "ust. 11 pkt 7 lit. b", "ust. 11 pkt 7 lit. c", "ust. 11 pkt 8", "ust. 11 pkt 8 lit. a", "ust. 11 pkt 8 lit. b", "ust. 11 pkt 8 lit. c", "ust. 11 pkt 8 lit. d", "ust. 11 pkt 8 lit. e", "ust. 11 pkt 8 lit. f", "ust. 11 pkt 9", "ust. 11 pkt 9 lit. a", "ust. 11 pkt 9 lit. b", "ust. 11 pkt 9 lit. c", "ust. 12", "ust. 12 pkt 1", "ust. 12 pkt 2", "ust. 12 pkt 3", "ust. 12 pkt 4", "ust. 12 pkt 5", "ust. 12 pkt 6", "ust. 12 pkt 7", "ust. 12 pkt 8", "ust. 13", "ust. 14", "ust. 15", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 17", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 10", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 18 pkt 4", "ust. 18 pkt 5", "ust. 18 pkt 6", "ust. 18 pkt 7", "ust. 18 pkt 8", "ust. 18 pkt 9", "ust. 19", "ust. 2", "ust. 20", "ust. 20 pkt 1", "ust. 20 pkt 1 lit. a", "ust. 20 pkt 1 lit. b", "ust. 20 pkt 1 lit. c", "ust. 20 pkt 2", "ust. 20 pkt 3", "ust. 20 pkt 4", "ust. 21", "ust. 22", "ust. 23", "ust. 24", "ust. 25", "ust. 26", "ust. 26 pkt 1", "ust. 26 pkt 2", "ust. 26 pkt 3", "ust. 27", "ust. 28", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 4", "ust. 4 pkt 1", "ust. 4 pkt 10", "ust. 4 pkt 11", "ust. 4 pkt 12", "ust. 4 pkt 13", "ust. 4 pkt 2", "ust. 4 pkt 3", "ust. 4 pkt 4", "ust. 4 pkt 4 lit. a", "ust. 4 pkt 4 lit. b", "ust. 4 pkt 4 lit. c", "ust. 4 pkt 5", "ust. 4 pkt 6", "ust. 4 pkt 7", "ust. 4 pkt 8", "ust. 4 pkt 9", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 2", "ust. 5 pkt 2 lit. a", "ust. 5 pkt 2 lit. b", "ust. 5 pkt 2 lit. c", "ust. 5 pkt 2 lit. d", "ust. 5 pkt 2 lit. e", "ust. 5 pkt 2 lit. f", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 6", "ust. 7", "ust. 8", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3", "ust. 9 pkt 3 lit. a", "ust. 9 pkt 3 lit. b", "ust. 9 pkt 3 lit. c", "ust. 9 pkt 3 lit. d", "ust. 9 pkt 3 lit. e", "ust. 9 pkt 3 lit. f", "ust. 9 pkt 4", "ust. 9 pkt 5", "ust. 9 pkt 6", "ust. 9 pkt 7", "ust. 9 pkt 8", "art. 66 lit. c"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .pkt⟩, ⟨4, .pkt⟩, ⟨5, .pkt⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .lit⟩, ⟨10, .lit⟩, ⟨11, .lit⟩, ⟨12, .pkt⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .lit⟩, ⟨20, .lit⟩, ⟨21, .pkt⟩, ⟨22, .lit⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .pkt⟩, ⟨26, .lit⟩, ⟨27, .lit⟩, ⟨28, .lit⟩, ⟨29, .pkt⟩, ⟨30, .lit⟩, ⟨31, .lit⟩, ⟨32, .lit⟩, ⟨33, .pkt⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .lit⟩, ⟨39, .lit⟩, ⟨40, .lit⟩, ⟨41, .pkt⟩, ⟨42, .lit⟩, ⟨43, .lit⟩, ⟨44, .lit⟩, ⟨45, .lit⟩, ⟨46, .pkt⟩, ⟨47, .lit⟩, ⟨48, .lit⟩, ⟨49, .lit⟩, ⟨50, .pkt⟩, ⟨51, .lit⟩, ⟨52, .lit⟩, ⟨53, .lit⟩, ⟨54, .pkt⟩, ⟨55, .lit⟩, ⟨56, .lit⟩, ⟨57, .lit⟩, ⟨58, .pkt⟩, ⟨59, .lit⟩, ⟨60, .lit⟩, ⟨61, .lit⟩, ⟨62, .pkt⟩, ⟨63, .lit⟩, ⟨64, .lit⟩, ⟨65, .lit⟩, ⟨66, .pkt⟩, ⟨67, .lit⟩, ⟨68, .lit⟩, ⟨69, .lit⟩, ⟨70, .lit⟩, ⟨71, .lit⟩, ⟨72, .lit⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .lit⟩, ⟨77, .ust⟩, ⟨78, .pkt⟩, ⟨79, .pkt⟩, ⟨80, .pkt⟩, ⟨81, .pkt⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .ust⟩, ⟨87, .ust⟩, ⟨88, .ust⟩, ⟨89, .ust⟩, ⟨90, .pkt⟩, ⟨91, .pkt⟩, ⟨92, .ust⟩, ⟨93, .ust⟩, ⟨94, .pkt⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .ust⟩, ⟨105, .ust⟩, ⟨106, .ust⟩, ⟨107, .pkt⟩, ⟨108, .lit⟩, ⟨109, .lit⟩, ⟨110, .lit⟩, ⟨111, .pkt⟩, ⟨112, .pkt⟩, ⟨113, .pkt⟩, ⟨114, .ust⟩, ⟨115, .ust⟩, ⟨116, .ust⟩, ⟨117, .ust⟩, ⟨118, .ust⟩, ⟨119, .ust⟩, ⟨120, .pkt⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .ust⟩, ⟨124, .ust⟩, ⟨125, .ust⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .pkt⟩, ⟨129, .ust⟩, ⟨130, .pkt⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .lit⟩, ⟨139, .lit⟩, ⟨140, .lit⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .pkt⟩, ⟨146, .ust⟩, ⟨147, .pkt⟩, ⟨148, .pkt⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .lit⟩, ⟨153, .lit⟩, ⟨154, .lit⟩, ⟨155, .pkt⟩, ⟨156, .pkt⟩, ⟨157, .pkt⟩, ⟨158, .ust⟩, ⟨159, .ust⟩, ⟨160, .ust⟩, ⟨161, .ust⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .lit⟩, ⟨166, .lit⟩, ⟨167, .lit⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .pkt⟩, ⟨172, .pkt⟩, ⟨173, .pkt⟩, ⟨174, .pkt⟩, ⟨175, .pkt⟩]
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
def faults : List Ref := [⟨111, 176⟩]
-- usterka: ust. 20 pkt 2 -> art. 66 ust. 1 lit. c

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

/-- Akt nie jest poprawny; usterki wyliczone jawnie (odesłania nieistniejące, uchylone, dublowane adresy). -/
theorem sound_or_faults : ¬ act.sound own faults deadFaults ∧ (∀ r ∈ faults, act.broken r) ∧ (∀ r ∈ deadFaults, act.deadRef r) :=
  ⟨fun h => absurd ((Act.sound_iff_ok act own faults deadFaults).1 h) (by decide +kernel),
   faults_broken, dead_faults⟩

end PlLaw.Acts.DU_2016_1182
