import PlLaw.Basic

set_option maxRecDepth 1000000

/-! DU/2012/829: Rozporządzenie Ministra Zdrowia z dnia 6 lipca 2012 r. w sprawie wymagań Dobrej Praktyki Klinicznej Weterynaryjnej (wygenerowane przez tools/gen_lean.py, nie edytuj) -/

namespace PlLaw.Acts.DU_2012_829
open PlLaw

def act : Act where
  eli := "DU/2012/829"
  title := "Rozporządzenie Ministra Zdrowia z dnia 6 lipca 2012 r. w sprawie wymagań Dobrej Praktyki Klinicznej Weterynaryjnej"
  addrs := #["ust. 1", "ust. 1 pkt 1", "ust. 1 pkt 2", "ust. 10", "ust. 11", "ust. 12", "ust. 13", "ust. 14", "ust. 14 pkt 1", "ust. 14 pkt 10", "ust. 14 pkt 11", "ust. 14 pkt 11 lit. a", "ust. 14 pkt 11 lit. b", "ust. 14 pkt 11 lit. c", "ust. 14 pkt 11 lit. d", "ust. 14 pkt 11 lit. e", "ust. 14 pkt 12", "ust. 14 pkt 12 lit. a", "ust. 14 pkt 12 lit. b", "ust. 14 pkt 13", "ust. 14 pkt 14", "ust. 14 pkt 15", "ust. 14 pkt 16", "ust. 14 pkt 16 lit. a", "ust. 14 pkt 16 lit. b", "ust. 14 pkt 16 lit. c", "ust. 14 pkt 16 lit. d", "ust. 14 pkt 17", "ust. 14 pkt 18", "ust. 14 pkt 19", "ust. 14 pkt 2", "ust. 14 pkt 20", "ust. 14 pkt 20 lit. a", "ust. 14 pkt 20 lit. b", "ust. 14 pkt 20 lit. c", "ust. 14 pkt 20 lit. d", "ust. 14 pkt 20 lit. e", "ust. 14 pkt 21", "ust. 14 pkt 3", "ust. 14 pkt 4", "ust. 14 pkt 5", "ust. 14 pkt 6", "ust. 14 pkt 7", "ust. 14 pkt 8", "ust. 14 pkt 9", "ust. 15", "ust. 15 pkt 1", "ust. 15 pkt 2", "ust. 16", "ust. 16 pkt 1", "ust. 16 pkt 2", "ust. 16 pkt 3", "ust. 16 pkt 4", "ust. 16 pkt 5", "ust. 17", "ust. 17 pkt 1", "ust. 17 pkt 2", "ust. 17 pkt 3", "ust. 17 pkt 4", "ust. 17 pkt 5", "ust. 18", "ust. 18 pkt 1", "ust. 18 pkt 2", "ust. 18 pkt 3", "ust. 18 pkt 4", "ust. 18 pkt 5", "ust. 18 pkt 6", "ust. 19", "ust. 19 pkt 1", "ust. 19 pkt 2", "ust. 19 pkt 3", "ust. 19 pkt 4", "ust. 2", "ust. 2 pkt 1", "ust. 2 pkt 1 lit. a", "ust. 2 pkt 1 lit. b", "ust. 2 pkt 2", "ust. 2 pkt 2 lit. a", "ust. 2 pkt 2 lit. b", "ust. 20", "ust. 21", "ust. 22", "ust. 22 pkt 1", "ust. 22 pkt 10", "ust. 22 pkt 11", "ust. 22 pkt 12", "ust. 22 pkt 13", "ust. 22 pkt 14", "ust. 22 pkt 15", "ust. 22 pkt 16", "ust. 22 pkt 16 lit. a", "ust. 22 pkt 16 lit. b", "ust. 22 pkt 16 lit. c", "ust. 22 pkt 16 lit. d", "ust. 22 pkt 16 lit. e", "ust. 22 pkt 17", "ust. 22 pkt 18", "ust. 22 pkt 19", "ust. 22 pkt 2", "ust. 22 pkt 20", "ust. 22 pkt 21", "ust. 22 pkt 22", "ust. 22 pkt 23", "ust. 22 pkt 24", "ust. 22 pkt 25", "ust. 22 pkt 3", "ust. 22 pkt 4", "ust. 22 pkt 5", "ust. 22 pkt 6", "ust. 22 pkt 7", "ust. 22 pkt 8", "ust. 22 pkt 9", "ust. 23", "ust. 24", "ust. 3", "ust. 3 pkt 1", "ust. 3 pkt 2", "ust. 3 pkt 3", "ust. 3 pkt 4", "ust. 4", "ust. 5", "ust. 5 pkt 1", "ust. 5 pkt 10", "ust. 5 pkt 11", "ust. 5 pkt 12", "ust. 5 pkt 13", "ust. 5 pkt 14", "ust. 5 pkt 15", "ust. 5 pkt 15 lit. a", "ust. 5 pkt 15 lit. b", "ust. 5 pkt 15 lit. c", "ust. 5 pkt 16", "ust. 5 pkt 17", "ust. 5 pkt 18", "ust. 5 pkt 19", "ust. 5 pkt 2", "ust. 5 pkt 20", "ust. 5 pkt 21", "ust. 5 pkt 22", "ust. 5 pkt 23", "ust. 5 pkt 3", "ust. 5 pkt 4", "ust. 5 pkt 5", "ust. 5 pkt 6", "ust. 5 pkt 7", "ust. 5 pkt 7 lit. a", "ust. 5 pkt 7 lit. b", "ust. 5 pkt 7 lit. c", "ust. 5 pkt 7 lit. d", "ust. 5 pkt 7 lit. e", "ust. 5 pkt 7 lit. f", "ust. 5 pkt 7 lit. g", "ust. 5 pkt 8", "ust. 5 pkt 9", "ust. 6", "ust. 6 pkt 1", "ust. 6 pkt 1 lit. a", "ust. 6 pkt 1 lit. b", "ust. 6 pkt 1 lit. c", "ust. 6 pkt 1 lit. d", "ust. 6 pkt 10", "ust. 6 pkt 11", "ust. 6 pkt 12", "ust. 6 pkt 13", "ust. 6 pkt 2", "ust. 6 pkt 3", "ust. 6 pkt 4", "ust. 6 pkt 5", "ust. 6 pkt 5 lit. a", "ust. 6 pkt 5 lit. b", "ust. 6 pkt 5 lit. c", "ust. 6 pkt 5 lit. d", "ust. 6 pkt 5 lit. e", "ust. 6 pkt 5 lit. f", "ust. 6 pkt 5 lit. g", "ust. 6 pkt 5 lit. h", "ust. 6 pkt 6", "ust. 6 pkt 7", "ust. 6 pkt 8", "ust. 6 pkt 9", "ust. 7", "ust. 7 pkt 1", "ust. 7 pkt 10", "ust. 7 pkt 11", "ust. 7 pkt 12", "ust. 7 pkt 2", "ust. 7 pkt 3", "ust. 7 pkt 4", "ust. 7 pkt 4 lit. a", "ust. 7 pkt 4 lit. b", "ust. 7 pkt 4 lit. c", "ust. 7 pkt 4 lit. d", "ust. 7 pkt 4 lit. e", "ust. 7 pkt 5", "ust. 7 pkt 6", "ust. 7 pkt 7", "ust. 7 pkt 8", "ust. 7 pkt 9", "ust. 8", "ust. 9", "ust. 9 pkt 1", "ust. 9 pkt 2", "ust. 9 pkt 3", "ust. 9 pkt 3 lit. a", "ust. 9 pkt 3 lit. b", "ust. 9 pkt 3 lit. c", "ust. 9 pkt 3 lit. d", "ust. 9 pkt 4", "ust. 9 pkt 4 lit. a", "ust. 9 pkt 4 lit. b", "ust. 9 pkt 4 lit. c", "ust. 9 pkt 5"]
  units := [⟨0, .ust⟩, ⟨1, .pkt⟩, ⟨2, .pkt⟩, ⟨3, .ust⟩, ⟨4, .ust⟩, ⟨5, .ust⟩, ⟨6, .ust⟩, ⟨7, .ust⟩, ⟨8, .pkt⟩, ⟨9, .pkt⟩, ⟨10, .pkt⟩, ⟨11, .lit⟩, ⟨12, .lit⟩, ⟨13, .lit⟩, ⟨14, .lit⟩, ⟨15, .lit⟩, ⟨16, .pkt⟩, ⟨17, .lit⟩, ⟨18, .lit⟩, ⟨19, .pkt⟩, ⟨20, .pkt⟩, ⟨21, .pkt⟩, ⟨22, .pkt⟩, ⟨23, .lit⟩, ⟨24, .lit⟩, ⟨25, .lit⟩, ⟨26, .lit⟩, ⟨27, .pkt⟩, ⟨28, .pkt⟩, ⟨29, .pkt⟩, ⟨30, .pkt⟩, ⟨31, .pkt⟩, ⟨32, .lit⟩, ⟨33, .lit⟩, ⟨34, .lit⟩, ⟨35, .lit⟩, ⟨36, .lit⟩, ⟨37, .pkt⟩, ⟨38, .pkt⟩, ⟨39, .pkt⟩, ⟨40, .pkt⟩, ⟨41, .pkt⟩, ⟨42, .pkt⟩, ⟨43, .pkt⟩, ⟨44, .pkt⟩, ⟨45, .ust⟩, ⟨46, .pkt⟩, ⟨47, .pkt⟩, ⟨48, .ust⟩, ⟨49, .pkt⟩, ⟨50, .pkt⟩, ⟨51, .pkt⟩, ⟨52, .pkt⟩, ⟨53, .pkt⟩, ⟨54, .ust⟩, ⟨55, .pkt⟩, ⟨56, .pkt⟩, ⟨57, .pkt⟩, ⟨58, .pkt⟩, ⟨59, .pkt⟩, ⟨60, .ust⟩, ⟨61, .pkt⟩, ⟨62, .pkt⟩, ⟨63, .pkt⟩, ⟨64, .pkt⟩, ⟨65, .pkt⟩, ⟨66, .pkt⟩, ⟨67, .ust⟩, ⟨68, .pkt⟩, ⟨69, .pkt⟩, ⟨70, .pkt⟩, ⟨71, .pkt⟩, ⟨72, .ust⟩, ⟨73, .pkt⟩, ⟨74, .lit⟩, ⟨75, .lit⟩, ⟨76, .pkt⟩, ⟨77, .lit⟩, ⟨78, .lit⟩, ⟨79, .ust⟩, ⟨80, .ust⟩, ⟨81, .ust⟩, ⟨82, .pkt⟩, ⟨83, .pkt⟩, ⟨84, .pkt⟩, ⟨85, .pkt⟩, ⟨86, .pkt⟩, ⟨87, .pkt⟩, ⟨88, .pkt⟩, ⟨89, .pkt⟩, ⟨90, .lit⟩, ⟨91, .lit⟩, ⟨92, .lit⟩, ⟨93, .lit⟩, ⟨94, .lit⟩, ⟨95, .pkt⟩, ⟨96, .pkt⟩, ⟨97, .pkt⟩, ⟨98, .pkt⟩, ⟨99, .pkt⟩, ⟨100, .pkt⟩, ⟨101, .pkt⟩, ⟨102, .pkt⟩, ⟨103, .pkt⟩, ⟨104, .pkt⟩, ⟨105, .pkt⟩, ⟨106, .pkt⟩, ⟨107, .pkt⟩, ⟨108, .pkt⟩, ⟨109, .pkt⟩, ⟨110, .pkt⟩, ⟨111, .pkt⟩, ⟨112, .ust⟩, ⟨113, .ust⟩, ⟨114, .ust⟩, ⟨115, .pkt⟩, ⟨116, .pkt⟩, ⟨117, .pkt⟩, ⟨118, .pkt⟩, ⟨119, .ust⟩, ⟨120, .ust⟩, ⟨121, .pkt⟩, ⟨122, .pkt⟩, ⟨123, .pkt⟩, ⟨124, .pkt⟩, ⟨125, .pkt⟩, ⟨126, .pkt⟩, ⟨127, .pkt⟩, ⟨128, .lit⟩, ⟨129, .lit⟩, ⟨130, .lit⟩, ⟨131, .pkt⟩, ⟨132, .pkt⟩, ⟨133, .pkt⟩, ⟨134, .pkt⟩, ⟨135, .pkt⟩, ⟨136, .pkt⟩, ⟨137, .pkt⟩, ⟨138, .pkt⟩, ⟨139, .pkt⟩, ⟨140, .pkt⟩, ⟨141, .pkt⟩, ⟨142, .pkt⟩, ⟨143, .pkt⟩, ⟨144, .pkt⟩, ⟨145, .lit⟩, ⟨146, .lit⟩, ⟨147, .lit⟩, ⟨148, .lit⟩, ⟨149, .lit⟩, ⟨150, .lit⟩, ⟨151, .lit⟩, ⟨152, .pkt⟩, ⟨153, .pkt⟩, ⟨154, .ust⟩, ⟨155, .pkt⟩, ⟨156, .lit⟩, ⟨157, .lit⟩, ⟨158, .lit⟩, ⟨159, .lit⟩, ⟨160, .pkt⟩, ⟨161, .pkt⟩, ⟨162, .pkt⟩, ⟨163, .pkt⟩, ⟨164, .pkt⟩, ⟨165, .pkt⟩, ⟨166, .pkt⟩, ⟨167, .pkt⟩, ⟨168, .lit⟩, ⟨169, .lit⟩, ⟨170, .lit⟩, ⟨171, .lit⟩, ⟨172, .lit⟩, ⟨173, .lit⟩, ⟨174, .lit⟩, ⟨175, .lit⟩, ⟨176, .pkt⟩, ⟨177, .pkt⟩, ⟨178, .pkt⟩, ⟨179, .pkt⟩, ⟨180, .ust⟩, ⟨181, .pkt⟩, ⟨182, .pkt⟩, ⟨183, .pkt⟩, ⟨184, .pkt⟩, ⟨185, .pkt⟩, ⟨186, .pkt⟩, ⟨187, .pkt⟩, ⟨188, .lit⟩, ⟨189, .lit⟩, ⟨190, .lit⟩, ⟨191, .lit⟩, ⟨192, .lit⟩, ⟨193, .pkt⟩, ⟨194, .pkt⟩, ⟨195, .pkt⟩, ⟨196, .pkt⟩, ⟨197, .pkt⟩, ⟨198, .ust⟩, ⟨199, .ust⟩, ⟨200, .pkt⟩, ⟨201, .pkt⟩, ⟨202, .pkt⟩, ⟨203, .lit⟩, ⟨204, .lit⟩, ⟨205, .lit⟩, ⟨206, .lit⟩, ⟨207, .pkt⟩, ⟨208, .lit⟩, ⟨209, .lit⟩, ⟨210, .lit⟩, ⟨211, .pkt⟩]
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

end PlLaw.Acts.DU_2012_829
